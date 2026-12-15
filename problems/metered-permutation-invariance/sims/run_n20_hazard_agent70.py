#!/usr/bin/env python3
"""Run exact n=20, meter 10/11 spatial-age hazard tests and validate their logs."""
from __future__ import annotations

import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

if len(sys.argv) != 2:
    raise SystemExit("usage: run_n20_hazard_agent70.py /path/to/meter_pair_spatial43")
binary = str(Path(sys.argv[1]).resolve())
source_path = Path(__file__).with_name("meter_pair_spatial43.cpp")
source_bytes = source_path.read_bytes()
source_blob_sha = hashlib.sha1(b"blob " + str(len(source_bytes)).encode() + b"\0" + source_bytes).hexdigest()
expected_source_blob_sha = "a74bd02976819dbb6dfdde506bc12ff1696d92cc"
if source_blob_sha != expected_source_blob_sha:
    raise SystemExit(f"unexpected transfer source blob: {source_blob_sha}")
outdir = Path("artifacts")
outdir.mkdir(parents=True, exist_ok=True)
horizon = int(os.environ.get("HORIZON", "120"))
threads = int(os.environ.get("THREADS", "4"))
lower_l = int(os.environ.get("LOWER_L", "8"))
upper_l = int(os.environ.get("UPPER_L", "7"))
thresholds = [(9, 10), (19, 20), (1, 1), (21, 20), (107, 100), (108, 100), (109, 100), (11, 10), (111, 100), (112, 100)]

def parse_rows(path: Path):
    rows = []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.startswith("h="):
            continue
        row = {k: int(v) for k, v in re.findall(r"([A-Za-z_]+)=(-?\d+)", line)}
        if "h" not in row or "min" not in row or "empty" not in row or "one" not in row:
            raise RuntimeError(f"incomplete exact transfer row in {path}: {line}")
        rows.append(row)
    if not rows:
        raise RuntimeError(f"no exact transfer rows in {path}")
    if rows[0]["h"] != 0 or any(b["h"] <= a["h"] for a, b in zip(rows, rows[1:])):
        raise RuntimeError(f"non-monotone or missing horizons in {path}")
    return rows

def summarize(path: Path):
    rows = parse_rows(path)
    last = rows[-1]
    missing = []
    for m in range(23, last["h"] + 1):
        covered = any(
            (row["h"] == m and row["empty"] > 0) or
            (row["h"] + 1 == m and row["one"] > 0)
            for row in rows
        )
        if not covered:
            missing.append(m)
    return {
        "path": str(path),
        "terminal_h": last["h"],
        "terminal_min": last["min"],
        "terminal_max": last.get("max"),
        "empty": last["empty"],
        "one": last["one"],
        "positive_all_states": last["min"] > 0,
        "finite_horizon_missing": missing,
        "finite_horizon_covered": not missing,
    }

summary = []
for a, d in thresholds:
    tag = f"{a}_{d}"
    for side in ("lower", "upper"):
        if side == "lower":
            args = [20, lower_l, 1, a, d, horizon, 1, 1, 2, 2, 2, 2, 2]
        else:
            args = [20, upper_l, -1, a, d, horizon, 1, 1, 1, 2, 2, 2, 2, 2]
        path = outdir / f"{tag}-{side}.log"
        env = dict(os.environ, OMP_NUM_THREADS=str(threads), STOP="1")
        with path.open("w", encoding="utf-8") as log:
            subprocess.run([binary, *map(str, args)], check=True, stdout=log, stderr=subprocess.STDOUT, env=env)
        summary.append({"threshold": f"{a}/{d}", "side": side, **summarize(path)})

pairs = {}
for a, d in thresholds:
    tag = f"{a}/{d}"
    lower = next(x for x in summary if x["threshold"] == tag and x["side"] == "lower")
    upper = next(x for x in summary if x["threshold"] == tag and x["side"] == "upper")
    pairs[tag] = {
        "lower": lower,
        "upper": upper,
        "common_hazard_separator": (
            lower["positive_all_states"] and upper["positive_all_states"] and
            lower["finite_horizon_covered"] and upper["finite_horizon_covered"]
        ),
    }
result = {
    "problem": "metered parking n=20 adjacent meter 10->11",
    "source_blob_sha": source_blob_sha,
    "finite_prefix_source": "A34 short-word containment, m<=23",
    "lower_visible_singletons": lower_l,
    "upper_visible_singletons": upper_l,
    "horizon": horizon,
    "pairs": pairs,
    "certified_thresholds": [k for k, v in pairs.items() if v["common_hazard_separator"]],
}
(outdir / "summary.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print(json.dumps(result, indent=2))
if not result["certified_thresholds"]:
    raise SystemExit(2)
