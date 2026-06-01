from dataclasses import dataclass


@dataclass
class MotorCommand:
    m1: float
    m2: float
    m3: float
    m4: float

    def clipped(self, low: float = 0.0, high: float = 1.0) -> "MotorCommand":
        return MotorCommand(
            max(low, min(high, self.m1)),
            max(low, min(high, self.m2)),
            max(low, min(high, self.m3)),
            max(low, min(high, self.m4)),
        )


def mix_x_quad(throttle: float, roll: float, pitch: float, yaw: float) -> MotorCommand:
    """X-quad mixer.

    Motor layout, top view:
        M1 front-right, CCW
        M2 rear-right,  CW
        M3 rear-left,   CCW
        M4 front-left,  CW
    Inputs are normalized around throttle, where roll/pitch/yaw corrections are typically -1..1.
    """
    return MotorCommand(
        throttle - roll + pitch - yaw,
        throttle - roll - pitch + yaw,
        throttle + roll - pitch - yaw,
        throttle + roll + pitch + yaw,
    ).clipped()
