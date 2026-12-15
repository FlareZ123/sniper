#!/usr/bin/env python3
"""Exact finite regression for Agent136's two-exit and private-arm formulas."""
from itertools import product
checks = 0
for ell, x, y in product(range(1, 80), repeat=3):
    left = min(1 + x, ell + 1 + y)
    right = min(ell + 1 + x, 1 + y)
    assert (left == right) == (x == y), (ell, x, y, left, right)
    checks += 1
for L, delta, da, db in product(range(2, 60), range(1, 60), range(0, 60), range(0, 60)):
    if delta >= L or da == db:
        continue
    if da < db:
        own = min(delta + da, 2 * L - delta + min(da, db))
        other = min(delta + db, 2 * L - delta + min(da, db))
        assert own == delta + da and other > own
    else:
        own = min(delta + db, 2 * L - delta + min(da, db))
        other = min(delta + da, 2 * L - delta + min(da, db))
        assert own == delta + db and other > own
    checks += 1
print(f"two-exit and private-arm exact checks: {checks} PASS")
