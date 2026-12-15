#!/usr/bin/env python3
"""Check that the interval replay output matches the manuscript's certificate manifest."""
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parent
verify_log = (root / "verify.log").read_text()
precompute_log = (root / "precompute.log").read_text()

expected = [
    "central tail derivative",
    "late stationary curvature",
    "central early stationary curvature",
    "low order excludes early",
    "central early dominates outside",
    "high order excludes early",
    "lower band outside windows",
    "upper band outside windows",
    "lower band early slope",
    "lower band late slope",
    "upper band early slope",
    "upper band late slope",
]
pattern = re.compile(
    r"^PASS (.+?) boxes=(\\d+) subdivisions=(\\d+) min widths",
    re.MULTILINE,
)
matches = pattern.findall(verify_log)
names = [name for name, _, _ in matches]
if names != expected:
    raise SystemExit(f"unexpected verifier task manifest: {names!r}")
box_count = sum(int(boxes) for _, boxes, _ in matches)
if box_count != 9421:
    raise SystemExit(f"expected 9421 accepted boxes, got {box_count}")
if "UNRESOLVED" in verify_log or "FAIL" in verify_log:
    raise SystemExit("verifier log contains an unresolved or failed obligation")
small_time = re.findall(
    r"^PASS small-time positivity 112 rational intervals plus Taylor origin$",
    precompute_log,
    re.MULTILINE,
)
if len(small_time) != 1:
    raise SystemExit(
        "expected exactly one small-time positivity certificate "
        "covering 112 rational intervals plus the Taylor origin"
    )
print("PASS certificate manifest: 12 tasks, 9421 accepted boxes, 112 small-time cells")
