#pragma once

struct MotorOutputs {
    float m1;
    float m2;
    float m3;
    float m4;
};

static inline float clamp01(float x) {
    return x < 0.0f ? 0.0f : (x > 1.0f ? 1.0f : x);
}

// X quad layout:
// M1 front-right, M2 rear-right, M3 rear-left, M4 front-left
static inline MotorOutputs mixXQuad(float throttle, float roll, float pitch, float yaw) {
    MotorOutputs out;
    out.m1 = clamp01(throttle - roll + pitch - yaw);
    out.m2 = clamp01(throttle - roll - pitch + yaw);
    out.m3 = clamp01(throttle + roll - pitch - yaw);
    out.m4 = clamp01(throttle + roll + pitch + yaw);
    return out;
}
