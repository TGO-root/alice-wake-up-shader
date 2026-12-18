#version 330 compatibility
#include "/lib/settings.glsl"
uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform float frameTimeCounter;
uniform vec3 skyColor;
in vec2 texcoord;
in vec2 lmcoord;
in vec4 glcolor;
in vec3 vNormal;
in vec3 vViewPos;
in vec3 vWorld;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;

float waveH(vec2 p, float t) {
    return sin(p.x * 1.3 + t * 1.1) * 0.5
         + sin(p.y * 1.7 - t * 0.9 + p.x * 0.4) * 0.4
         + sin((p.x + p.y) * 3.1 + t * 1.7) * 0.15;
}

void main() {
    vec4 base = texture(gtexture, texcoord) * glcolor;
    if (base.a < 0.05) discard;
    vec3 lm = texture(lightmap, lmcoord).rgb;
    float t = frameTimeCounter;

    // شیب موج از روی موقعیت جهانی
    vec2 wp = vWorld.xz;
    float e = 0.1;
    float h0 = waveH(wp, t);
    float dhx = (waveH(wp + vec2(e, 0.0), t) - h0) / e;
    float dhz = (waveH(wp + vec2(0.0, e), t) - h0) / e;
    vec3 n = normalize(normalize(vNormal) + vec3(-dhx, 0.0, -dhz) * WATER_WAVE * 0.25);

    vec3 V = normalize(-vViewPos);
    float fres = pow(1.0 - max(dot(n, V), 0.0), 3.0);

    // آبی ماندگار، بازتاب با رنگ آسمان محیط
    vec3 deep = base.rgb * vec3(0.55, 0.85, 1.25);
    vec3 reflCol = mix(vec3(0.55, 0.75, 1.0), skyColor * 1.2 + vec3(0.1, 0.05, 0.2), 0.5);
    vec3 col = mix(deep, reflCol, fres * WATER_REFLECT * 0.8);
    col *= lm;

    // برق سطح
    vec3 L = normalize(vec3(0.3, 0.8, 0.4));
    vec3 H = normalize(L + V);
    float spec = pow(max(dot(n, H), 0.0), 64.0) * WATER_SHINE;
    col += spec * vec3(0.9, 0.95, 1.0) * lm;

    float alpha = mix(0.75, 0.95, fres);
    outColor = vec4(col, alpha);
}
