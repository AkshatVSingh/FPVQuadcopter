# Repository Structure

This repository is organized to make the project readable as a portfolio showcase.

```text
README.md
  Main project landing page.

cad/
  scad/
    Parametric OpenSCAD source for the frame.
  stl/
    Exported 3D-printable or preview CAD parts.
  svg/
    2D cut templates for carbon fiber or G10 plates.
  renders/
    Mechanical preview images used in the README.

code/
  python/
    PID simulation, mixer logic, hover simulation, and tests.
  embedded/
    C++ PID and mixer snippets for firmware-level experimentation.
  matlab/
    MATLAB scripts for PID tuning and hover response analysis.

config/
  Betaflight starter CLI configuration.

hardware/
  BOM and mass budget.

docs/
  Assembly, wiring, tuning, GitHub upload, and showcase notes.

scripts/
  Utility scripts such as mass-budget validation.
```

The root README is intentionally written as the main showcase page. Detailed engineering notes are placed inside `docs/` so the landing page stays clean.
