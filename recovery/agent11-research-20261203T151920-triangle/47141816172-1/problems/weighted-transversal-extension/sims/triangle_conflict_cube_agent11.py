#!/usr/bin/env python3
"""Complete exact three-dimensional profile-cube dominance certificate."""
from fractions import Fraction as F
from itertools import permutations

def value(f, M):
    total = 0
    for R in range(8):
        if not (f >> R & 1) or R & M:
            continue
        missing = sum(1 for i in range(3)
                      if M >> i & 1 and not (f >> (R | (1 << i)) & 1))
        total += 2 - missing
    return F(total, 2 * f.bit_count())

def downset(f):
    return all(not (f >> R & 1) or
               all(not (R >> i & 1) or f >> (R ^ (1 << i)) & 1
                   for i in range(3))
               for R in range(8))

def relabel(f, p):
    out = 0
    for R in range(8):
        if f >> R & 1:
            S = sum(1 << p[i] for i in range(3) if R >> i & 1)
            out |= 1 << S
    return out

def run():
    vals = {f: tuple(value(f, M) for M in range(8)) for f in range(1, 256)}
    ds = [f for f in vals if downset(f)]
    assert len(ds) == 19
    for f in vals:
        assert any(all(a <= b for a, b in zip(vals[f], vals[g])) for g in ds), f
    table = {
        1: (F(0),F(0),F(0),F(0)),
        3: (F(1),F(1),F(0),F(0)),
        7: (F(4,3),F(2,3),F(2,3),F(0)),
        15: (F(1),F(1),F(1),F(1)),
        23: (F(1),F(1),F(1),F(0)),
        31: (F(4,5),F(6,5),F(6,5),F(4,5)),
        63: (F(1),F(1),F(4,3),F(4,3)),
        127: (F(8,7),F(8,7),F(8,7),F(12,7)),
        255: (F(1),F(1),F(1),F(1)),
    }
    reps = sorted({min(relabel(f,p) for p in permutations(range(3))) for f in ds})
    assert reps == list(table)
    for f, (qab,qac,qbc,p) in table.items():
        for M in range(8):
            a,b,c = (F(1,2) if M >> i & 1 else F(0) for i in range(3))
            assert value(f,M) == 1-a-b-c+qab*a*b+qac*a*c+qbc*b*c-p*a*b*c
    print("PASS: 255 families, 19 downsets, nine polynomial orbits, 72 exact vertex evaluations")

if __name__ == "__main__":
    run()
