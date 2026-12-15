#!/usr/bin/env python3
"""Exact rational regression checks for the corrected small-deficit bound."""
from fractions import Fraction as F
from pathlib import Path
import sys

def f(x: F) -> F:
    return x * (3 - x) / (1 + x)

def g(x: F) -> F:
    return (3 * x - x**3) / 2

m = F(1, 4)
a = g(m)
assert a == F(47, 128)
assert f(F(1, 8)) == F(23, 72)
assert a - f(F(1, 8)) == F(55, 1152)
assert f(F(3, 20)) == F(171, 460)
assert f(F(3, 20)) - a == F(67, 14720)

# The corrected lower envelope coefficient still strictly beats the
# D=4 boundary upper coefficient on 0 < m <= 1/4.
lower = 4 * F(47, 96) ** 3 / F(23, 20) ** 2
upper = F(10, 29)
assert lower == F(2595575, 7312896)
assert lower - upper == F(2142715, 212073984)
assert lower > upper
assert F(40, 29) * F(1, 4) == upper

# At the endpoint a=47/128, f(m_s)=a and f is strictly increasing,
# so f(1/8)<a<f(3/20) certifies 1/8 < m_s < 3/20.
assert F(23, 72) < a < F(171, 460)

if len(sys.argv) != 2:
    raise SystemExit("usage: verify_singleton_small_deficit_agent13.py <pinned-manuscript.md>")
doc = Path(sys.argv[1]).read_text(encoding="utf-8")
start = doc.index("### Explicit small-deficit regime")
end = doc.index("### Revised central checker", start)
section = doc[start:end]
for token in ("m_s<3/20", "23/20", "2595575/7312896", "2142715/212073984"):
    assert token in section, f"corrected manuscript is missing {token}"
assert "/(9/8)^2" not in section, "obsolete invalid denominator bound remains"
print("PASS: exact small-deficit rational bounds and pinned manuscript text")
