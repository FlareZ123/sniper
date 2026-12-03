"""Exhaustive final finite subcase of the cubic-linear pair theorem."""
from itertools import product
from fractions import Fraction as F

lo, hi = F(33, 56), F(79, 56)
assert 4 * hi / 7 + 4 / (lo**2 * 200) + 27 / (49 * lo**2 * 200**2) + 18 / (7 * lo * 200) < F(9, 10)
assert F(8, 264) + F(36, 89) + F(243, 88**2 * 89**2) + F(54, 88 * 89) < F(1, 2)
count = 0
for V in range(8, 200):
    for W in range(1, (V - 1) // 7 + 1):
        for R in range(1, (V - 1) // 7 + 1):
            for sv, sw, sr in product((-1, 1), repeat=3):
                v, w, r = sv * V, sw * W, sr * R
                u = r - 1 - v - w
                delta = abs(v*v*u*u - 4*w*u**3 - 4*v**3 - 27*w*w + 18*w*v*u)
                p = abs(1 + 2*u + 4*v + 8*w)
                count += 1
                assert delta < 23 or p <= W * delta * R * R, (u, v, w, r, delta, p)
assert count == 406896
print(f"{count} checked triples, zero violations")
