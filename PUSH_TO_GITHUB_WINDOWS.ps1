# Upload Nano225 FPV Quadcopter to the existing GitHub repository.
# Run this from the root folder of the extracted project.

$ErrorActionPreference = "Stop"

$remote = "https://github.com/AkshatVSingh/FPVQuadcopter.git"

if (-not (Test-Path ".git")) {
    git init
}

git add .

try {
    git commit -m "Initial Nano225 FPV quadcopter showcase"
} catch {
    Write-Host "No new changes to commit, continuing..."
}

git branch -M main

$existingRemote = git remote 2>$null
if ($existingRemote -contains "origin") {
    git remote set-url origin $remote
} else {
    git remote add origin $remote
}

git push -u origin main
