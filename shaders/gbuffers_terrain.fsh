#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/snow.glsl"
uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform float frameTimeCounter;
in vec2 texcoord;
in vec2 lmcoord;
in vec4 glcolor;
in vec3 vNormal;
in vec3 vViewPos;
in float vGrass;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec4 c = texture(gtexture, texcoord) * glcolor;
    if (c.a < 0.1) discard;
    float snowW = snowWeight(c.rgb);
    vec3 base0 = c.rgb;
    vec3 lm = texture(lightmap, lmcoord).rgb;
    c.rgb *= lm;
#if EXPERIMENTAL_GRASS == 1
    // چمن درخشان (آزمایشی): تپش آرام نور سبز روی بلوک‌های چمن
    float pulse = 0.85 + 0.15 * sin(frameTimeCounter * 1.2 + gl_FragCoord.x * 0.02);
    c.rgb += base0 * vec3(0.4, 1.2, 0.8) * GRASS_GLOW * vGrass * pulse;
#endif
    vec3 L = normalize(vec3(0.3, 0.8, 0.4));
    vec3 H = normalize(L + normalize(-vViewPos));
    float gl = pow(max(dot(normalize(vNormal), H), 0.0), 24.0) * GLOSS_AMOUNT * snowW;
    c.rgb += gl * lm * vec3(1.0, 0.9, 1.0) * 0.5;
    outColor = c;
}
