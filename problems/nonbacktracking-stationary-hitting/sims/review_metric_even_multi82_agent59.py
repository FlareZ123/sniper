"""Independent replay gate for Agent 82's exact d=24,26,32 certificates.

The upstream parameter wrapper intentionally relaxes the d=22 hard-coded
profile-count assertions so it can instantiate other degrees. This driver
restores degree-specific exhaustive-count and zero-residual assertions.
"""
import runpy
import sys
from pathlib import Path

EXPECTED = {24: 9_566_414, 26: 8_774_494, 32: 11_324_088}
if len(sys.argv) != 2:
    raise SystemExit("usage: review_metric_even_multi82_agent59.py DEGREE")
degree = int(sys.argv[1])
if degree not in EXPECTED:
    raise SystemExit(f"unsupported degree: {degree}")
namespace = runpy.run_path(
    str(Path(__file__).with_name("metric_even_multi82.py")),
    run_name="__main__",
)
assert namespace.get("D") == degree, (namespace.get("D"), degree)
assert namespace.get("checked") == EXPECTED[degree], (
    degree, namespace.get("checked"), EXPECTED[degree]
)
unclosed = namespace.get("unclosed")
assert unclosed is not None and len(unclosed) == 0, (
    degree, None if unclosed is None else len(unclosed)
)
print(
    f"INDEPENDENT REPLAY PASS: d={degree}, "
    f"profiles={EXPECTED[degree]}, residual=0",
    flush=True,
)
