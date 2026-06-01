from dataclasses import dataclass
import numpy as np
from .pid import PID, PIDGains


@dataclass
class HoverResult:
    t: np.ndarray
    z: np.ndarray
    vz: np.ndarray
    thrust_cmd: np.ndarray
    variance_m: float
    rms_error_m: float


def simulate_altitude_hover(
    duration_s: float = 12.0,
    dt: float = 0.002,
    mass_kg: float = 0.225,
    target_z_m: float = 1.0,
    gains: PIDGains = PIDGains(kp=4.8, ki=2.1, kd=1.4),
    disturbance_std_n: float = 0.012,
    seed: int = 7,
) -> HoverResult:
    """Simplified vertical hover simulation.

    This is not a replacement for real flight testing. It gives a safe starting point for altitude-loop tuning.
    """
    rng = np.random.default_rng(seed)
    n = int(duration_s / dt)
    t = np.arange(n) * dt
    z = np.zeros(n)
    vz = np.zeros(n)
    thrust_cmd = np.zeros(n)
    pid = PID(gains, output_limit=2.5, integrator_limit=0.5)
    g = 9.80665
    hover_thrust_n = mass_kg * g
    max_extra_n = 1.2 * hover_thrust_n

    # Start close to target so this measures hover variance, not takeoff transient.
    z[0] = target_z_m - 0.02
    vz[0] = 0.0

    for i in range(1, n):
        correction = pid.update(target_z_m, z[i-1], dt)
        disturbance = rng.normal(0.0, disturbance_std_n)
        thrust = hover_thrust_n + correction * max_extra_n + disturbance
        thrust = max(0.0, min(2.4 * hover_thrust_n, thrust))
        acc = thrust / mass_kg - g - 0.08 * vz[i-1]
        vz[i] = vz[i-1] + acc * dt
        z[i] = z[i-1] + vz[i] * dt
        thrust_cmd[i] = thrust / (2.4 * hover_thrust_n)

    steady = t > (duration_s * 0.35)
    error = z[steady] - target_z_m
    variance = float(np.max(np.abs(error)))
    rms = float(np.sqrt(np.mean(error**2)))
    return HoverResult(t=t, z=z, vz=vz, thrust_cmd=thrust_cmd, variance_m=variance, rms_error_m=rms)
