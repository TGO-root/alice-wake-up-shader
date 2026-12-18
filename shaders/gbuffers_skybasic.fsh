#version 330 compatibility
#include "/lib/settings.glsl"

uniform float viewWidth;
uniform float viewHeight;
uniform float frameTimeCounter;
uniform int worldTime;
uniform vec3 skyColor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float vnoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * vnoise(p);
        p *= 2.02;
        a *= 0.5;
    }
    return v;
}

vec3 dreamPalette(float t) {
    vec3 a = vec3(0.5, 0.4, 0.6);
    vec3 b = vec3(0.5, 0.4, 0.5);
    vec3 c = vec3(1.0, 1.0, 0.8);
    vec3 d = vec3(0.1, 0.4, 0.7);
    return a + b * cos(6.2831 * (c * t + d));
}

void main() {
    vec2 screen = gl_FragCoord.xy / vec2(viewWidth, viewHeight);
    vec2 p = screen - 0.5;
    p.x *= viewWidth / viewHeight;
    float t = frameTimeCounter;

    float ang = float(worldTime) / 24000.0 * 6.2831853;
    float daylight = smoothstep(-0.15, 0.15, sin(ang));
    float night = 1.0 - daylight;
    float dusk = exp(-pow(sin(ang) / 0.25, 2.0));

    float a = t * SKY_SPEED;
    vec2 r = mat2(cos(a), -sin(a), sin(a), cos(a)) * p;
    float y = r.y + 0.5 + sin(r.x * 4.0 + t * 0.2) * 0.1;

    vec3 dayLow    = vec3(0.55, 0.30, 0.70);
    vec3 dayHigh   = vec3(1.00, 0.70, 0.85);
    vec3 nightLow  = vec3(0.02, 0.02, 0.10);
    vec3 nightHigh = vec3(0.15, 0.25, 0.45);
    vec3 dayC   = mix(dayLow, dayHigh, smoothstep(0.2, 1.0, y));
    vec3 nightC = mix(nightLow, nightHigh, smoothstep(0.2, 1.0, y));
    vec3 sky = mix(nightC, dayC, daylight);

    // تم رنگی محیط: آسمان بازی روی رنگ رویایی اثر می‌گذارد
    sky = mix(sky, sky * (skyColor * 1.4 + vec3(0.1)), SKY_TINT * 0.7);

    vec3 horizonC = mix(vec3(1.0, 0.5, 0.6), vec3(0.4, 1.0, 0.9), 0.5 + 0.5 * sin(r.x * 2.0 + t * 0.1));
    sky += horizonC * HORIZON_GLOW * (dusk + 0.3 * night) * exp(-abs(y - 0.5) * 6.0);

    float cn = fbm(r * vec2(3.0, 6.0) + vec2(t * 0.02, 0.0));
    float cloud = smoothstep(0.5, 0.8, cn) * SKY_CLOUDS * smoothstep(0.45, 0.6, y);
    vec3 cloudCol = mix(vec3(1.0, 0.8, 0.9), vec3(0.45, 0.4, 0.8), night);
    sky = mix(sky, cloudCol * (0.7 + 0.3 * cn), cloud * 0.6);

    float au = sin(r.x * 3.0 + fbm(vec2(r.x * 2.0, t * 0.05)) * 4.0 + t * 0.1);
    float band = exp(-pow((y - 0.75) * 5.0, 2.0));
    float aurora = smoothstep(0.2, 1.0, au) * band * SKY_AURORA * night;
    vec3 auroraC = mix(vec3(0.2, 1.0, 0.7), vec3(0.8, 0.4, 1.0), 0.5 + 0.5 * sin(r.x + t * 0.1));
    sky += aurora * auroraC;

    // کهکشان (بدون Moiré): نوار رنگی با رنگ‌های متغیر
    float band2 = exp(-pow((r.y - sin(r.x * 2.0 + t * 0.05) * 0.12) * 4.0, 2.0));
    float galaxyMask = band2 * GALAXY_AMOUNT * mix(0.35, 1.0, night);
    float hueT = r.x * 0.6 + r.y * 0.4 + sin(t * 0.03 + r.y * 3.0) * 0.5;
    sky += dreamPalette(hueT) * 0.6 * galaxyMask;

    vec2 cell = floor(gl_FragCoord.xy / 2.0);
    float s = hash(cell);
    float twinkle = 0.7 + 0.3 * sin(t * 0.8 + s * 40.0);
    float star = step(STAR_DENSITY, s) * twinkle * night;
    sky += vec3(star) * vec3(0.9, 0.85, 1.0);

    sky += (hash(gl_FragCoord.xy + t) - 0.5) / 255.0;
    outColor = vec4(max(sky, 0.0), 1.0);
}
