#!/usr/bin/env python3
"""Check that every w=8 and w=9 run-length partition has a row-space receipt."""
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])
missing = []
wide = []
line_bounds = []
plane_bounds = []
exceptions = []
complete = 0
for w, count in ((8, 21), (9, 26)):
    for part in range(1, count + 1):
        stem = f"w{w}-p{part}"
        out = root / f"{stem}.out"
        err = root / f"{stem}.err"
        if not out.exists() or not err.exists():
            missing.append(stem)
            continue
        text = out.read_text(errors="replace")
        log = err.read_text(errors="replace")
        if f"PASS partition={part} " not in log:
            missing.append(stem)
            continue
        complete += 1
        wide.extend((stem, x) for x in re.findall(r"^WIDELINE .*?$", text, re.M))
        line_bounds.extend((stem, int(x)) for x in re.findall(r"^LINEBOUND (\d+)", text, re.M))
        plane_bounds.extend((stem, int(x)) for x in re.findall(r"^PLANEBOUND (\d+)", text, re.M))
        for line in text.splitlines():
            if re.match(r"^\d+ (18|19|20|21) (8|9) ", line):
                exceptions.append((stem, line))
print(f"completed_partitions={complete}/47")
print(f"missing_or_incomplete={missing}")
print(f"wide_line_models={len(wide)}")
print(f"line_bounds_over_256={line_bounds}")
print(f"plane_bounds_over_256={plane_bounds}")
print(f"modular_line_exceptions={exceptions}")
if missing:
    raise SystemExit(1)
