from pathlib import Path
import csv

root = Path(__file__).resolve().parents[1]
path = root / "hardware" / "MASS_BUDGET.csv"

total = 0.0
with path.open() as f:
    reader = csv.DictReader(f)
    for row in reader:
        total += float(row["target_mass_g"])

print(f"Target total mass: {total:.1f} g")
if total > 225:
    raise SystemExit("Mass budget exceeds 225 g. Reduce frame, guard, battery, or payload mass.")
