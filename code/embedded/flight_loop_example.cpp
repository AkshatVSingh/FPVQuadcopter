#include "pid_controller.hpp"
#include "x_quad_mixer.hpp"

// This is a minimal educational loop, not complete flight firmware.
// Use Betaflight/INAV/ArduPilot for real flight unless you are building a certified test rig.

PIDController rollRatePid({0.085f, 0.120f, 0.0018f}, 0.30f, 0.20f);
PIDController pitchRatePid({0.085f, 0.120f, 0.0018f}, 0.30f, 0.20f);
PIDController yawRatePid({0.060f, 0.080f, 0.0000f}, 0.25f, 0.20f);

MotorOutputs updateFlightLoop(
    float throttle,
    float desiredRollRate,
    float desiredPitchRate,
    float desiredYawRate,
    float measuredRollRate,
    float measuredPitchRate,
    float measuredYawRate,
    float dt
) {
    const float rollCorrection = rollRatePid.update(desiredRollRate, measuredRollRate, dt);
    const float pitchCorrection = pitchRatePid.update(desiredPitchRate, measuredPitchRate, dt);
    const float yawCorrection = yawRatePid.update(desiredYawRate, measuredYawRate, dt);

    return mixXQuad(throttle, rollCorrection, pitchCorrection, yawCorrection);
}
