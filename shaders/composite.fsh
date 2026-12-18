#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/snow.glsl"

uniform sampler2D colortex0;
uniform sampler2D colortex4;
uniform sampler2D depthtex0;
uniform float frameTime;
uniform float frameTimeCounter;
uniform vec3 cameraPosition;
uniform vec3 previousCameraPosition;
uniform vec3 fogColor;

in vec2 texcoord;

/* RENDERTARGETS: 0,4 */
layout(location = 0) out vec4 outColor;
layout(location = 1) out vec4 outState;

float luminance(vec3 c) {
    return dot(c, vec3(0.299, 0.587, 0.114));
}

void main() {
    vec2 prev = texture(colortex4, texcoord).rg;
    float moved = distance(cameraPosition, previousCameraPosition);
    float idle = (moved < IDLE_MOVE_EPS) ? min(prev.r + frameTime, 100000.0) : 0.0;
    float target = IDLE_ON * smoothstep(IDLE_START, IDLE_START + 20.0, idle);
    float rate = (target > prev.g) ? 0.5 : 4.0;
    float strength = mix(prev.g, target, 1.0 - exp(-frameTime * rate));
    float s = clamp(strength * IDLE_STRENGTH, 0.0, 1.0) * DREAM_INTENSITY;

    vec2 uv = texcoord;
    vec2 wobble = vec2(
        sin(uv.y * 18.0 + frameTimeCounter * 1.3),
        cos(uv.x * 14.0 + frameTimeCounter * 1.1)
    ) * 0.006 * s;
    vec3 col = texture(colortex0, uv + wobble).rgb;
    col = mix(col, col.gbr, 0.25 * s);

    vec2 px = 1.0 / vec2(textureSize(colortex0, 0));
    vec3 blur = (texture(colortex0, uv + vec2(px.x, 0.0)).rgb
               + texture(colortex0, uv - vec2(px.x, 0.0)).rgb
               + texture(colortex0, uv + vec2(0.0, px.y)).rgb
               + texture(colortex0, uv - vec2(0.0, px.y)).rgb) * 0.25;
    col += (col - blur) * CLARITY;

    float lum = luminance(col);
    vec3 graded = mix(col * SHADOW_TINT * 1.35, col * HIGH_TINT, smoothstep(0.25, 0.9, lum));
    graded = mix(vec3(luminance(graded)), graded, PALETTE_SATURATION);
    col = mix(col, graded, PALETTE_STRENGTH);

    // مه با تم رنگی محیط
    float d = texture(depthtex0, uv).r;
    float notSky = step(d, 0.9999);
    vec3 fogC = mix(FOG_COLOR, fogColor * 1.2, SKY_TINT);
    float fogMask = smoothstep(0.75, 0.999, d) * DREAM_FOG * DREAM_INTENSITY * notSky;
    col = mix(col, fogC, fogMask);

    vec3 glow = vec3(0.0);
    float wsum = 0.0;
    for (int i = 0; i < 12; i++) {
        float ang = float(i) * 0.5236;
        vec2 dir = vec2(cos(ang), sin(ang));
        for (int k = 1; k <= 2; k++) {
            float rad = float(k) * 7.0;
            vec3 sc = texture(colortex0, uv + dir * px * rad).rgb;
            vec3 bright = max(sc - vec3(BLOOM_THRESHOLD), vec3(0.0)) * snowWeight(sc);
            float w = 1.0 / float(k);
            glow += bright * w;
            wsum += w;
        }
    }
    glow = glow / wsum * BLOOM_STRENGTH * 4.0;
    glow = min(glow, vec3(BLOOM_MAX));
    col += glow * vec3(1.0, 0.85, 0.6);

    outColor = vec4(clamp(col, 0.0, 1.0), 1.0);
    outState = vec4(idle, strength, 0.0, 1.0);
}
