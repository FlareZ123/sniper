#!/usr/bin/env python3
"""Exact tuple/set reconstruction of the mixed-primary algebraic facts.

No Lean, numerical linear algebra, certificate generator or previous
research code is imported. This checks every finite group-algebra identity
used in the analytic proof, together with the two sharpness constructions.
The arbitrary finite-group reduction is supplied by the manuscript.
"""
from collections import Counter
from itertools import product
import json

Q = tuple(product(range(4), range(2)))
ODD = tuple(q for q in Q if q[0] % 2)
EVEN = tuple(q for q in Q if q[0] % 2 == 0)
ZERO = (0, 0)
HALF = (2, 0)

def add(a, b):
    return ((a[0] + b[0]) % 4, (a[1] + b[1]) % 2)

def neg(a):
    return ((-a[0]) % 4, (-a[1]) % 2)

def sub(a, b):
    return add(a, neg(b))

def algebra(ds):
    # Coefficient support of product(1 + X^d) in F2[Q].
    support = {ZERO}
    for d in ds:
        support = support.symmetric_difference({add(a, d) for a in support})
    return support

def mask(support):
    return sum(1 << (x + 4*y) for x, y in support)

def signed_sums(a, b):
    return {add(aa, bb) for aa in (a, neg(a)) for bb in (b, neg(b))}

def marker_relation_minimum(differences):
    # Independent C5 markers force each relation to select either no
    # endpoint or both endpoints with opposite signs in each pair.
    best = None
    count = 0
    for signs in product((-1, 0, 1), repeat=len(differences)):
        x = sum(e*d[0] for e, d in zip(signs, differences)) % 8
        y = sum(e*d[1] for e, d in zip(signs, differences)) % 4
        if (2*x) % 8 == 0 and (2*y) % 4 == 0 and (x, y) != ZERO:
            length = 2*sum(e != 0 for e in signs)
            count += 1
            best = length if best is None else min(best, length)
    return best, count

def main():
    histogram = Counter()
    for ds in product(ODD, repeat=4):
        result = algebra(ds)
        expected = set(Q) if sum(d[1] for d in ds) % 2 else set()
        assert result == expected
        histogram[mask(result)] += 1
    for ds in product(ODD, repeat=3):
        assert not algebra((HALF,) + ds)
    for u, v, a, b in product(EVEN, EVEN, ODD, ODD):
        assert not algebra((u, v, a, b))
    for u, v in product(EVEN, repeat=2):
        if u != ZERO and v != ZERO and u != v:
            assert mask(algebra((u, v))) == 85
            assert HALF in (u, v, sub(u, v))
    for bits in product(range(2), repeat=5):
        assert any(sum(bits[:i] + bits[i+1:]) % 2 == 0 for i in range(5))
    for u, b, c in product(EVEN, ODD, ODD):
        if u[1] == 1 and b[1] != c[1]:
            assert u in signed_sums(b, c)
    span_count = 0
    for u, v, b, c in product(EVEN, EVEN, ODD, ODD):
        if v not in (ZERO, HALF):
            assert u in signed_sums(b, c) | signed_sums(sub(b, v), c)
            span_count += 1
    barrier = []
    for b in ((0,1), (1,0), (1,1)):
        for c in ((1,0), (2,1), (1,1)):
            value = mask(algebra(((1,0), b, c)))
            assert value != 0
            barrier.append(value)
    sharp_bound = marker_relation_minimum([(1,0)]*3 + [(0,1)])
    sharp_budget = marker_relation_minimum([(1,0)]*4 + [(0,1)])
    assert sharp_bound == (None, 0)
    assert sharp_budget[0] == 8
    print(json.dumps({
        'status': 'PASS',
        'four_odd_cases': 256,
        'four_odd_masks': dict(sorted(histogram.items())),
        'half_turn_three_odd_cases': 64,
        'two_even_two_odd_cases': 256,
        'internal_span_cases': span_count,
        'matching_only_barrier_masks': barrier,
        'sharp_deletion_D4': 'no nonzero involutive relation at any length',
        'sharp_budget_D5': 'minimum nonzero involutive relation length 8',
        'scope': 'exact finite identities and constructions; ambient group theorem analytic'
    }, sort_keys=True, indent=2))

if __name__ == '__main__':
    main()
