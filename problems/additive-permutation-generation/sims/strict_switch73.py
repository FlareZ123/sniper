"""Exact productivity-probability bounds for the degree-three forcing theorem."""
from fractions import Fraction as F
from itertools import product

masks = (1, 2, 4, 3, 5, 6)
mins = {}
patterns = 0
for mult in product(range(3), repeat=6):
    sizes = tuple(sum(m for s, m in zip(masks, mult) if s & (1 << i))
                  for i in range(3))
    if not all(s in (1, 2) for s in sizes):
        continue
    q = F(0)
    for subset in range(1, 8):
        union = sum(m for s, m in zip(masks, mult) if s & subset)
        q += F((-1)**(subset.bit_count()+1), union+1)
    key = tuple(sorted(sizes))
    mins[key] = min(q, mins.get(key, F(1)))
    patterns += 1
clean = {}
for key in mins:
    q = F(0)
    for subset in range(1, 8):
        union = sum(key[i] for i in range(3) if subset & (1 << i))
        q += F((-1)**(subset.bit_count()+1), union+1)
    clean[key] = q
expected = {(1,1,1):F(2,3), (1,1,2):F(7,12),
            (1,2,2):F(7,12), (2,2,2):F(7,15)}
assert mins == expected
assert all(clean[k] - mins[k] <= F(1,8) for k in mins)
assert clean[(1,1,1)] == F(3,4)
assert clean[(2,2,2)] == F(19,35)
for k in sorted(mins):
    print(k, "clean", clean[k], "min", mins[k], "loss", clean[k]-mins[k])
print("PASS", patterns, "exact incidence-membership multiplicity patterns")
