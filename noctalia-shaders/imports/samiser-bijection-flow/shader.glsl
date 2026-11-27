const float TAU = 6.28318531;
const int STEPS = 12;
const int HARMONICS = 7;
const float FLOW_TIME = 1.0;
const float SEED_TIME_RANGE = 40.0;
const float CHANNEL_SPREAD = 0.08;

float shift(float c, vec2 t, int i, float phase) {
    float P = float(i) * 0.61803399 + phase;
    vec2 r = t * 9.0 * sin(P * TAU);
    t += P;
    vec2 C = vec2(c * TAU);
    C += 0.5 * sin(C + t * 0.1);
    vec3 v = vec3(320.0 * min(umbriel_size.x, umbriel_size.y) / 720.0, 1.0, 0.14);
    float j = 0.1;
    for (int k = 0; k < HARMONICS; k++) {
        r += v.x * cos(v.y * C + v.z * t + j);
        v *= vec3(0.45, 2.0, -1.1);
        j += 0.02;
    }
    r = floor(r + 0.5);
    return r.x - r.y;
}

vec2 flow(vec2 p, float total, float offset, float phase, float dir) {
    for (int s = STEPS - 1; s >= 0; s--) {
        vec2 t = total * vec2(float(s + 1), float(s)) / float(STEPS) + offset;
        for (int i = 0; i < 3; i++) {
            p.x = mod(p.x - dir * shift(p.y / umbriel_size.y, t, 2 * i, phase), umbriel_size.x);
            p.y = mod(p.y - dir * shift(p.x / umbriel_size.x, t, 2 * i + 1, phase), umbriel_size.y);
        }
    }
    return p;
}

vec4 animation(vec2 uv) {
    float total = FLOW_TIME * sin(3.14159265 * umbriel_clamped_progress);
    float offset = umbriel_random_seed.x * SEED_TIME_RANGE;
    float phase = umbriel_random_seed.y;
    float dir = umbriel_random_seed.z < 0.5 ? -1.0 : 1.0;
    vec2 p = uv * umbriel_size;
    vec4 r = umbriel_sample(flow(p, total, offset, phase, dir) / umbriel_size);
    vec4 g = umbriel_sample(flow(p, total, offset + CHANNEL_SPREAD, phase, dir) / umbriel_size);
    vec4 b = umbriel_sample(flow(p, total, offset + 2.0 * CHANNEL_SPREAD, phase, dir) / umbriel_size);
    float a = (r.a + g.a + b.a) / 3.0;
    return vec4(min(vec3(r.r, g.g, b.b), vec3(a)), a);
}
