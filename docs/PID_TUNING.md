# PID Tuning Guide

## Target behavior

The design target is stable autonomous hover with under 5 cm position variance in controlled testing. For real flight, position variance depends on optical flow, range sensor, GPS/vision quality, vibration, wind, and estimator tuning.

## Suggested tuning order

1. Validate frame mechanically with props off.
2. Check motor order and motor direction.
3. Start with conservative rate PID values.
4. Tune roll and pitch rate loops first.
5. Add angle/attitude loop after rate loop feels stable.
6. Tune altitude hold only after vibration is low.
7. Add position hold using optical flow or vision after altitude hold works.

## Symptoms

| Symptom | Likely cause | Fix |
|---|---|---|
| Fast oscillation | P too high or frame vibration | Lower P, improve soft mounting |
| Slow wobble | I too high or poor CG | Lower I, fix CG |
| Overshoot after stick input | D too low or P too high | Increase D slightly or reduce P |
| Hot motors | D too high, bad filters, bent prop | Reduce D, inspect props, improve filtering |
| Drifting hover | I too low or bad calibration | Increase I slowly, recalibrate accelerometer |

## Files

- Python: `code/python/nano225/pid.py`
- Python sim: `code/python/run_hover_sim.py`
- MATLAB: `code/matlab/tune_pid_hover.m`
- MATLAB analysis: `code/matlab/hover_variance_analysis.m`
