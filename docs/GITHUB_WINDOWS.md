# Upload to the Existing GitHub Repository from Windows

Target repository:

```text
https://github.com/AkshatVSingh/FPVQuadcopter
```

That repository is currently suitable for a first push because it has no existing project files.

## Option A: Clean first upload into the empty repository

Open PowerShell in the extracted project folder, then run:

```powershell
cd "C:\path\to\Nano225-FPV-Quad"

git init
git add .
git commit -m "Initial Nano225 FPV quadcopter showcase"
git branch -M main
git remote add origin https://github.com/AkshatVSingh/FPVQuadcopter.git
git push -u origin main
```

## Option B: If Git says the remote already exists

```powershell
git remote set-url origin https://github.com/AkshatVSingh/FPVQuadcopter.git
git push -u origin main
```

## Option C: If GitHub rejects the push because the remote has files

Use this safer pull-merge-push flow:

```powershell
git pull origin main --allow-unrelated-histories
git add .
git commit -m "Add Nano225 FPV quadcopter showcase package"
git push -u origin main
```

## Option D: If you want to overwrite the empty remote completely

Only use this if the GitHub repo has nothing important in it.

```powershell
git push -u origin main --force
```

## GitHub About section to paste

Description:

```text
225 g FPV nano quadcopter design with 43 g payload reserve, parametric CAD, PID hover simulation, embedded control snippets, and full assembly documentation.
```

Topics:

```text
fpv-quadcopter uav drone pid-control matlab simulink openscad cad embedded-cpp betaflight flight-control nano-drone
```

## Recommended commit message

```text
Initial Nano225 FPV quadcopter showcase
```
