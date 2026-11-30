#!/usr/bin/env python3
"""Exhaustive equality test for central elementary K and bijective c.
All quadratic square maps over F_2^d, d <= 3. No solver/dependencies.
"""
from itertools import product

def rank(vs):
    piv = {}
    for v in vs:
        while v:
            j = v.bit_length()-1
            if j in piv:
                v ^= piv[j]
            else:
                piv[j] = v
                break
    return len(piv)

def check(d):
    h = 1 << d
    pairs = [(i,j) for i in range(d) for j in range(i+1,d)]
    basis = [1<<i for i in range(d)]
    sq_masks = [[i for i in range(d) if q>>i&1] +
                [d+t for t,(i,j) in enumerate(pairs) if q>>i&1 and q>>j&1]
                for q in range(h)]
    polar_masks = [[tuple(t for t,(i,j) in enumerate(pairs)
                          if (((q>>i)&1)*((r>>j)&1)^((q>>j)&1)*((r>>i)&1)))
                    for r in basis] for q in range(h)]
    equal = []
    max_n = seen = 0
    for bv in product(range(h), repeat=len(pairs)):
        weights = []
        for q in range(h):
            images = []
            for i, inds in enumerate(polar_masks[q]):
                v = 1 << i
                for t in inds:
                    v ^= bv[t]
                images.append(v)
            weights.append(h >> rank(images))
        for sv in product(range(h), repeat=d):
            coeff = sv + bv
            vals = []
            for inds in sq_masks:
                s = 0
                for t in inds:
                    s ^= coeff[t]
                vals.append(s)
            n = sum(weights[q] for q in range(h) if vals[q] == q)
            seen += 1
            max_n = max(max_n, n)
            assert n <= 1+h*h//4, (d, coeff, n)
            if n == 1+h*h//4:
                equal.append(tuple(vals))
    expected = {tuple(q if (q&l).bit_count()%2 else 0 for q in range(h))
                for l in range(1,h)}
    assert len(equal) == len(expected) and set(equal) == expected
    print(f'd={d}: {seen} quadratic maps, maximum N={max_n}, equality maps={len(equal)}; precisely S(q)=ell(q)q for nonzero ell',flush=True)

if __name__ == '__main__':
    for d in (1,2,3):
        check(d)
