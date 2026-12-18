// وزن درخشش بر اساس اشباع رنگ: برف و سطوح تقریباً سفید درخشش کمتری می‌گیرند
float snowWeight(vec3 c) {
    float mx = max(c.r, max(c.g, c.b));
    float mn = min(c.r, min(c.g, c.b));
    float sat = (mx - mn) / (mx + 0.001);
    return mix(1.0 - SNOW_DAMP, 1.0, smoothstep(0.05, 0.35, sat));
}
