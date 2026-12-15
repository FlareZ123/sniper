#!/usr/bin/env python3
"""Exact incidence and separator-arithmetic checks for the A120 theorem.

The graph proof is analytic. These finite checks are not a host census.
Translation in F2^d makes it sufficient to use the row x=0, flipping signs
of the columns correspondingly. Every mask label is checked in that chart.
"""
from collections import Counter
from itertools import combinations
from math import comb


def bits(x, masks):
    return sum(((x & a).bit_count() & 1) << j for j, a in enumerate(masks))


def incidence(t):
    q, N = 6*t, 1 << (4*t)
    triangles = [(3 << (4*i), 13 << (4*i), 14 << (4*i))
                 for i in range(t)] + [(7 << (4*i), 11 << (4*i), 12 << (4*i))
                                       for i in range(t)]
    masks = tuple(a for tr in triangles for a in tr)
    assert len(set(masks)) == q
    assert all(a ^ b == c for a, b, c in triangles)
    code = [bits(x, masks) for x in range(N)]
    assert len(set(code)) == N
    assert set(Counter(w.bit_count() for w in code)) == set(range(0, 4*t+1, 2))
    assert Counter(w.bit_count() for w in code) == {
        2*j: comb(2*t, j)*3**j for j in range(2*t+1)
    }
    near = [w for w in code if w.bit_count() == 2]
    assert len(near) == q
    for j in range(q):
        # q-1 selected neighbors of zero row, omit mask j.
        assert sum(not (w >> j & 1) for w in near) == q-2
        assert sum(bool(w >> j & 1) for w in near) == 2
        assert sum(bool(w >> j & 1) for w in code) == N//2
        for k in range(j+1, q):
            c = Counter(((w >> j) & 1, (w >> k) & 1) for w in code)
            assert all(c[a, b] == N//4 for a in (0, 1) for b in (0, 1))
    if t >= 2:
        assert 12*t-3 < N//4-1
        assert N//4-1 >= 24*t-8
        assert 12*t-3 < N//2
    print(f't={t}: rows={N}, masks={q}, near={len(near)}, conditioned={q-2}; PASS')
    return N, q*(q-1)//2


def arithmetic():
    # Exhaust all realizable cardinality triples of two subsets of [s].
    # Checks the implications, not the existence of a saturated host.
    checked = 0
    for b in range(3, 10):
        for s in range(b, 2*b):
            for p in range(s+1):
                for q in range(s+1):
                    for c in range(max(0, p+q-s), min(p, q)+1):
                        if max(p-c, q-c) < b:
                            continue
                        assert (p >= b and q <= s-b) or (q >= b and p <= s-b)
                        if p >= b and s == 2*b-2 and q == b-2 and c == q:
                            assert p == s
                        if p >= b and s == 2*b-1 and c >= b-2:
                            assert p >= s-1
                        checked += 1
    return checked


if __name__ == '__main__':
    rows = maskpairs = 0
    for t in range(1, 5):
        a, b = incidence(t)
        rows += a
        maskpairs += b
    print(f'PASS {rows} affine rows, {maskpairs} mask-pair distributions, '
          f'{arithmetic()} exact separator cardinality cases')
