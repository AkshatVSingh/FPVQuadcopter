from dataclasses import dataclass


@dataclass
class PIDGains:
    kp: float
    ki: float
    kd: float


class PID:
    """Discrete PID with anti-windup and derivative-on-measurement option."""

    def __init__(self, gains: PIDGains, output_limit: float | None = None, integrator_limit: float | None = None):
        self.gains = gains
        self.output_limit = output_limit
        self.integrator_limit = integrator_limit
        self.integrator = 0.0
        self.prev_error = 0.0
        self.prev_measurement = None

    def reset(self) -> None:
        self.integrator = 0.0
        self.prev_error = 0.0
        self.prev_measurement = None

    def update(self, setpoint: float, measurement: float, dt: float, derivative_on_measurement: bool = True) -> float:
        if dt <= 0:
            raise ValueError("dt must be positive")

        error = setpoint - measurement
        self.integrator += error * dt
        if self.integrator_limit is not None:
            self.integrator = max(min(self.integrator, self.integrator_limit), -self.integrator_limit)

        if derivative_on_measurement:
            if self.prev_measurement is None:
                derivative = 0.0
            else:
                derivative = -(measurement - self.prev_measurement) / dt
        else:
            derivative = (error - self.prev_error) / dt

        output = (
            self.gains.kp * error
            + self.gains.ki * self.integrator
            + self.gains.kd * derivative
        )

        if self.output_limit is not None:
            output = max(min(output, self.output_limit), -self.output_limit)

        self.prev_error = error
        self.prev_measurement = measurement
        return output
