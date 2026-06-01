#pragma once

struct PIDGains {
    float kp;
    float ki;
    float kd;
};

class PIDController {
public:
    PIDController(PIDGains gains, float outLimit, float iLimit)
        : gains_(gains), outLimit_(outLimit), iLimit_(iLimit) {}

    void reset() {
        integrator_ = 0.0f;
        previousError_ = 0.0f;
        previousMeasurement_ = 0.0f;
        hasPrevious_ = false;
    }

    float update(float setpoint, float measurement, float dt) {
        if (dt <= 0.0f) return 0.0f;
        const float error = setpoint - measurement;
        integrator_ += error * dt;
        integrator_ = clamp(integrator_, -iLimit_, iLimit_);

        float derivative = 0.0f;
        if (hasPrevious_) {
            derivative = -(measurement - previousMeasurement_) / dt;
        }

        float output = gains_.kp * error + gains_.ki * integrator_ + gains_.kd * derivative;
        output = clamp(output, -outLimit_, outLimit_);

        previousError_ = error;
        previousMeasurement_ = measurement;
        hasPrevious_ = true;
        return output;
    }

private:
    static float clamp(float x, float low, float high) {
        return x < low ? low : (x > high ? high : x);
    }

    PIDGains gains_;
    float outLimit_;
    float iLimit_;
    float integrator_ = 0.0f;
    float previousError_ = 0.0f;
    float previousMeasurement_ = 0.0f;
    bool hasPrevious_ = false;
};
