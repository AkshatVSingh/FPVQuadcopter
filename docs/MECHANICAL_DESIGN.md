# Mechanical Design Notes

## Frame geometry

- Wheelbase: 125 mm diagonal motor-to-motor.
- Motor centers: ±44.2 mm on X and Y axes.
- Propeller class: 2.5 inch, leaving prop-to-prop clearance on adjacent motors.
- Main plate: 2.0 mm carbon/G10 recommended.
- Top plate: 1.5 mm carbon/G10 recommended.
- Flight-controller pattern: 25.5 x 25.5 mm, M2 holes.
- Motor pattern: 9 x 9 mm M2 holes, common for 1103/1104-class motors.

## Payload bay

The payload tray is designed around a 64 x 40 mm footprint and a 43 g payload ceiling. Mount the payload close to the centerline. If the payload is camera-based, isolate it with soft TPU tape or thin silicone pads to reduce high-frequency motor vibration.

## Center of gravity

The final center of gravity should sit within ±5 mm of the origin in both X and Y. Slide the battery forward/backward in the printed saddle to compensate for payload bias.

## Manufacturing choices

Best practical build:

1. Bottom plate: CNC/laser-cut carbon fiber or G10.
2. Top plate: carbon fiber or G10.
3. Camera mount: PETG/TPU depending on crash tolerance.
4. Battery saddle: PETG.
5. Prop guard: PETG/nylon, optional because it consumes payload mass.

## CAD workflow

Open `cad/scad/nano225_frame.scad` in OpenSCAD and change `PART` to export individual parts. The STL files in `cad/stl` are already provided as preview/printable versions, while the SVG files are 2D cut templates for plates.
