from nano225.pid import PID, PIDGains
from nano225.mixer import mix_x_quad


def test_pid_output_reduces_error_direction():
    pid = PID(PIDGains(1.0, 0.1, 0.0), output_limit=10, integrator_limit=1)
    assert pid.update(1.0, 0.0, 0.01) > 0
    assert pid.update(0.0, 1.0, 0.01) < 0


def test_mixer_clips_outputs():
    cmd = mix_x_quad(0.5, 1.0, 1.0, 1.0)
    for v in [cmd.m1, cmd.m2, cmd.m3, cmd.m4]:
        assert 0.0 <= v <= 1.0
