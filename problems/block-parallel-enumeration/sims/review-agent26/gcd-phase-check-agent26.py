"""Independent finite diagnostic for the cyclic gcd transversal.

This checks minimum-column phase vectors, not the author's schedule generator.
The general correctness argument is analytic in core-review.md.
"""
from itertools import product
from math import gcd, lcm, prod

SUPPORTS = [
    (1,),
    (4, 2),
    (6, 4, 3),
    (10, 6, 4),
    (15, 10, 6),
    (21, 14, 6),
    (30, 21, 20),
    (12, 10, 9, 7),
    (16, 12, 10, 9),
    (8, 6, 4, 3, 2),
]

total_vectors = 0
total_orbits = 0
for js in SUPPORTS:
    assert tuple(sorted(set(js), reverse=True)) == js
    bounds = []
    b = 1
    for j in js:
        bounds.append(gcd(j, b))
        b = lcm(j, b)
    remaining = set(product(*(range(j) for j in js)))
    vectors = len(remaining)
    orbits = 0
    while remaining:
        phase = next(iter(remaining))
        orbit = {
            tuple((r + h) % j for r, j in zip(phase, js))
            for h in range(b)
        }
        assert len(orbit) == b
        assert orbit <= remaining
        normalized = [
            x for x in orbit
            if all(r < a for r, a in zip(x, bounds))
        ]
        assert len(normalized) == 1, (js, phase, normalized)
        remaining.difference_update(orbit)
        orbits += 1
    assert orbits == prod(bounds) == vectors // b
    total_vectors += vectors
    total_orbits += orbits
    print(js, "period", b, "bounds", tuple(bounds),
          "phase_vectors", vectors, "orbits", orbits)
print("PASS", total_vectors, "phase vectors;", total_orbits,
      "orbits; exactly one gcd-normalized phase in every orbit")
