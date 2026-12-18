#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/snow.glsl"

uniform sampler2D colortex0;
uniform float viewWidth;
uniform float viewHeight;
uniform float frameTimeCounter;
uniform int worldTime;

in vec2 texcoord;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// سبک کلاسیک (نسخه ۰.۵.۱): لایه‌های ثابت که آرام بالا می‌روند
vec2 oldParticle(vec2 p, float seed, float t) {
    p += seed * 13.1;
    vec2 id = floor(p);
    vec2 f = fract(p) - 0.5;
    float h = hash(id);
    vec2 off = vec2(hash(id + 3.1) - 0.5, hash(id + 7.7) - 0.5) * 0.6;
    float d = length(f - off);
    float size = 0.02 + 0.03 * hash(id + 1.3);
    float core = smoothstep(size, 0.0, d);
    float halo = smoothstep(size * 4.0, 0.0, d) * 0.25;
    float tw = 0.5 + 0.5 * sin(t * 2.0 + h * 40.0);
    return vec2((core + halo) * tw * step(1.0 - PARTICLE_DENSITY, h), h);
}

// سبک جدید (نسخه ۱.۰): ذره‌های کوچک تصادفی که ظاهر و محو می‌شوند
vec2 sparkle(vec2 p, float seed, float t) {
    p += seed * 17.3;
    vec2 id = floor(p);
    vec2 f = fract(p);
    float h = hash(id + seed);
    float ph = t * PARTICLE_RATE * (0.6 + 0.8 * h) + h * 7.0;
    float cyc = floor(ph);
    float life = fract(ph);
    float on = step(1.0 - PARTICLE_DENSITY, hash(id + cyc * 1.31));
    vec2 pos = vec2(hash(id + cyc * 0.37), hash(id + cyc * 0.73 + 5.0)) * 0.8 + 0.1;
    float size = PARTICLE_SIZE * (0.5 + hash(id + cyc * 2.1));
    float d = length(f - pos);
    float core = smoothstep(size, 0.0, d);
    float halo = smoothstep(size * 3.0, 0.0, d) * 0.3;
    float fade = sin(life * 3.14159);
    fade *= fade;
    return vec2((core + halo) * fade * on, hash(id + cyc * 3.7));
}

void main() {
    float aspect = viewWidth / viewHeight;
    vec2 px = 1.0 / vec2(viewWidth, viewHeight);
    float t = frameTimeCounter;

    // ----- تونل -----
    vec2 c = texcoord - 0.5;
    vec2 cc = c * vec2(aspect, 1.0);
    float r2 = dot(cc, cc);
    float k = TUNNEL_STRENGTH * DREAM_INTENSITY * (1.0 + 0.08 * sin(t * 0.3));
    cc *= (1.0 - k * r2);
    vec2 tc = clamp(0.5 + cc / vec2(aspect, 1.0), vec2(0.0), vec2(1.0));
    // کشیدگی افقی به‌سمت لبه‌ها (فقط در واید): اجزای کناری کشیده‌تر دیده می‌شوند
    vec2 hc = tc - 0.5;
    hc.x *= 1.0 - FOCAL_STRETCH * 4.0 * hc.x * hc.x;
    tc = clamp(0.5 + hc, vec2(0.0), vec2(1.0));

    float ab = 0.004 * r2 * DREAM_INTENSITY;
    vec3 col;
    col.r = texture(colortex0, tc + c * ab).r;
    col.g = texture(colortex0, tc).g;
    col.b = texture(colortex0, tc - c * ab).b;

    // ----- خطوط نوری افقی -----
    vec3 streak = vec3(0.0);
    float ws = 0.0;
    for (int i = -6; i <= 6; i++) {
        float w = exp(-abs(float(i)) * 0.35);
        vec3 sc = texture(colortex0, tc + vec2(float(i) * px.x * 4.0, 0.0)).rgb;
        streak += max(sc - vec3(STREAK_THRESHOLD), vec3(0.0)) * w * snowWeight(sc);
        ws += w;
    }
    streak /= ws;
    col += streak * STREAK_AMOUNT * vec3(0.6, 0.8, 1.0) * DREAM_INTENSITY * 4.0;

    // ----- ذرات نور -----
    float night = 1.0 - smoothstep(-0.15, 0.15, sin(float(worldTime) / 24000.0 * 6.2831853));
    float nightBoost = mix(0.6, 1.0, night);
    vec2 pu = c * vec2(aspect, 1.0);
    float rr = length(pu);
    vec3 gold = vec3(1.0, 0.8, 0.5);
    vec3 cyan = vec3(0.5, 1.0, 0.9);

#if PARTICLE_STYLE == 0
    vec2 s1 = oldParticle(vec2(pu.x * 6.0, pu.y * 6.0 - t * 0.05 * PARTICLE_SPEED), 1.0, t);
    vec2 s2 = oldParticle(vec2(pu.x * 12.0, pu.y * 12.0 - t * 0.12 * PARTICLE_SPEED), 2.0, t);
    vec2 s3 = oldParticle(vec2(pu.x * 22.0, pu.y * 22.0 - t * 0.25 * PARTICLE_SPEED), 3.0, t);
    float w2 = 0.6;
    float w3 = 0.35;
#else
    vec2 s1 = sparkle(pu / 0.07, 1.0, t);
    vec2 s2 = sparkle(pu / 0.12, 2.0, t);
    vec2 s3 = sparkle(pu / 0.20, 3.0, t);
    float w2 = 0.7;
    float w3 = 0.5;
#endif
    vec3 pAcc = s1.x * mix(gold, cyan, s1.y)
              + s2.x * w2 * mix(gold, cyan, s2.y)
              + s3.x * w3 * mix(gold, cyan, s3.y);
    col += pAcc * PARTICLE_AMOUNT * nightBoost * DREAM_INTENSITY;

    // ----- ذرات جداشونده از لبه‌ها -----
    vec2 dirp = pu / max(rr, 0.001);
#if PARTICLE_STYLE == 0
    vec2 se = oldParticle(pu * 9.0 - dirp * t * 0.6 * PARTICLE_SPEED, 5.0, t);
#else
    vec2 se = sparkle((pu - dirp * t * 0.12 * PARTICLE_SPEED) / 0.09, 4.0, t);
#endif
    float emask = smoothstep(0.45, 0.85, rr);
    col += se.x * emask * EDGE_PARTICLE_AMOUNT * mix(gold, cyan, se.y) * nightBoost * DREAM_INTENSITY;

    // ----- تاریک شدن گوشه‌ها -----
    float edge = smoothstep(0.3, 1.0, sqrt(r2) * 1.4);
    col *= 1.0 - edge * (VIGNETTE_STRENGTH + TUNNEL_DARKEN * DREAM_INTENSITY);

    gl_FragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
