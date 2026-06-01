# Nano225 FPV Quadcopter

![Nano225 mechanical top view](cad/renders/nano225_top_view.png)

A showcase-ready design package for a **225 g FPV nano quadcopter** with a reserved **43 g payload bay**, parametric CAD, mass budget, MATLAB/Python PID tuning scripts, embedded control snippets, and assembly documentation.

This repository is structured as an engineering portfolio project: it shows the aircraft concept, design decisions, mass control, control-system workflow, CAD deliverables, simulation, and firmware-ready control logic in one clean package.

> Safety note: this project is intended for benign hobby, academic, control-system, and aerial-imaging experimentation in legal flying areas only. Do not fly near people, roads, airports, restricted airspace, or private property without permission.

## Project summary

The Nano225 is a compact 2.5-inch X-frame FPV quadcopter designed around a strict mass ceiling. The core design target is a fully equipped nano aircraft that stays within a **225 g maximum takeoff mass** while preserving a **43 g payload allowance** for a lightweight camera, sensor module, or research payload.

The control workflow uses PID tuning scripts and a hover simulation path to produce safe starting gains before transferring them to real flight-controller firmware. The CAD system is parametric, so the wheelbase, arm width, motor mount pattern, payload tray, and plate geometry can be adjusted without redrawing the frame from scratch.

## Key specifications

| Parameter | Target / design value |
|---|---:|
| Maximum takeoff mass | 225 g |
| Payload reserve | 43 g |
| Baseline aircraft mass with battery | about 182 g |
| Frame type | True-X nano FPV quad |
| Wheelbase | 125 mm diagonal motor-to-motor |
| Propeller class | 2.5 inch |
| Battery | 2S 450 to 650 mAh LiPo, XT30 |
| Flight controller | 25.5 x 25.5 mm AIO F4/F7 FC with 4-in-1 ESC |
| Control loop target | 1 kHz gyro/PID loop |
| Hover target | under 5 cm variance after tuning in controlled test conditions |
| Payload tray | 43 g reserved mass envelope |

## What is included

```text
cad/
  scad/       Editable OpenSCAD parametric frame model
  stl/        Exported printable/preview mechanical parts
  svg/        2D cut templates for carbon fiber or G10 plates
  renders/    Mechanical top-view preview
code/
  python/     PID controller, motor mixer, hover simulation, tests
  embedded/   C++ PID and X-quad mixer snippets
  matlab/     MATLAB tuning and hover-analysis scripts
config/       Betaflight-style starter CLI configuration
hardware/     BOM and mass-budget files
docs/         Assembly, wiring, tuning, GitHub upload, and showcase notes
scripts/      Mass-budget validation utility
```

## CAD deliverables

| Part | Purpose |
|---|---|
| `nano225_bottom_frame_2mm.stl` | Main 125 mm X-frame plate |
| `nano225_top_plate_1p5mm.stl` | Electronics stack top plate |
| `nano225_payload_tray_43g.stl` | Payload tray for 43 g reserved module |
| `nano225_battery_saddle_2s450.stl` | Lightweight battery saddle |
| `nano225_20deg_fpv_camera_mount.stl` | 20 degree nano FPV camera mount |
| `nano225_printable_prop_guard_2p5in.stl` | Optional guarded indoor test part |
| `nano225_frame.scad` | Editable parametric CAD source |

## Control and simulation workflow

The repository includes a small control-system stack for demonstrating the design process:

1. Define mass and thrust assumptions.
2. Validate the 225 g mass ceiling with `scripts/check_mass_budget.py`.
3. Tune hover PID gains using the MATLAB and Python scripts.
4. Simulate vertical hover response and stability.
5. Transfer conservative starting gains to firmware.
6. Perform restrained bench testing before real flight.

Run the Python simulation and tests:

```powershell
cd code\python
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
python run_hover_sim.py
pytest
```

Validate the mass budget:

```powershell
python scripts\check_mass_budget.py
```

Expected mass-budget output:

```text
Target total mass: 225.0 g
```

## Repository showcase angle

This project is designed to demonstrate:

- Lightweight UAV mechanical packaging under a strict mass budget
- Parametric CAD design for a nano FPV frame
- PID-based stabilization workflow using MATLAB/Python simulations
- Embedded-ready flight-control snippets for PID and motor mixing
- Clear engineering documentation for assembly, wiring, tuning, and testing
- GitHub-ready project organization suitable for portfolio review

## Suggested GitHub repository description

**225 g FPV nano quadcopter design with 43 g payload reserve, parametric CAD, PID hover simulation, embedded control snippets, and full assembly documentation.**

Suggested topics:

```text
fpv-quadcopter, drone, uav, pid-control, matlab, simulink, openscad, cad, embedded-cpp, betaflight, flight-control, nano-drone
```

## Important honesty note

The included hover result is a software simulation and tuning demonstration. Real under-5 cm hover variance must be validated with flight logs, motion-capture data, optical-flow telemetry, or controlled indoor testing after physical assembly.

## Build path

1. Cut the frame plates from 1.5 to 2.0 mm carbon fiber or G10.
2. Print the camera mount, payload tray, and battery saddle in PETG, nylon, or lightweight TPU where appropriate.
3. Assemble the aircraft without payload and confirm the mass is below the baseline target.
4. Configure the flight controller with conservative starting PID gains.
5. Perform restrained motor tests with props removed.
6. Perform low-altitude hover tuning in a safe netted or open test area.
7. Add the 43 g payload only after stable unloaded flight is achieved.

## License

See [LICENSE](LICENSE).
