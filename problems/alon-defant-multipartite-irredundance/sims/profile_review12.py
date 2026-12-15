#!/usr/bin/env python3
"""Independent exact regression for Alon--Defant's arbitrary profile theorem.

The literal oracle enumerates actual vertex sets or all touched clone cells,
without assuming compression or downward closure.  The Ferrers DP is a
separate implementation of the theorem's formula, not an input to the oracle.
"""
from itertools import product, combinations_with_replacement
from math import prod
from random import Random


def suffix_min(a):
    a = a[:]
    for i in range(len(a)-2, -1, -1):
        a[i] = min(a[i], a[i+1])
    return a


def literal_profile(parts, clones=False):
    # Vertex labels on each factor, with literal clones or one weighted cell.
    axes = [[i for i, w in enumerate(p) for _ in range(w)] if clones
            else list(range(len(p))) for p in parts]
    cells = list(product(*axes))
    weights = [1 if clones else prod(p[x] for p, x in zip(parts, c))
               for c in cells]
    n = len(cells)
    assert n <= 17, n
    N = sum(weights)
    nbr = [sum(1 << j for j, t in enumerate(cells)
               if all(a != b for a, b in zip(c, t))) for c in cells]
    masses = [0] * (1 << n)
    bounds = [0] * (1 << n)
    best = [N+1] * (N+1)
    best[0] = 0
    for s in range(1, 1 << n):
        bit = s & -s
        j = bit.bit_length()-1
        prev = s ^ bit
        masses[s] = masses[prev] + weights[j]
        bounds[s] = bounds[prev] | nbr[j]
    for s, m in enumerate(masses):
        best[m] = min(best[m], masses[bounds[s]])
    return suffix_min(best)


def ferrers_profile(parts):
    a = [max(p) for p in parts]
    b = [sum(p)-x for p, x in zip(parts, a)]
    N = prod(x+y for x, y in zip(a, b))
    if 0 in b:
        return [0]*(N+1)
    A = [i for i in range(len(a)) if b[i] <= a[i]]
    from fractions import Fraction
    B = sorted((i for i in range(len(a)) if b[i] > a[i]),
               key=lambda i: Fraction(b[i],a[i]), reverse=True)
    def mass(J, mask):
        return prod(b[j] if mask >> i & 1 else a[j]
                    for i, j in enumerate(J))
    R,C = 1 << len(A), 1 << len(B)
    aorder = sorted(range(R), key=lambda s: (-mass(A,s),s.bit_count(),s))
    P,Q = [0],[0]
    for s in range(C):
        P.append(P[-1]+mass(B,s))
        Q.append(Q[-1]+mass(B,(C-1)^s))
    inf = N+1
    old = [[inf]*(N+1) for _ in range(C+1)]
    old[C][0] = 0
    for s in aorder:
        x,y = mass(A,s),mass(A,(R-1)^s)
        suffix = [inf]*(N+1)
        new = [[inf]*(N+1) for _ in range(C+1)]
        for h in range(C,-1,-1):
            suffix = [min(z,w) for z,w in zip(suffix,old[h])]
            shift,cost = x*P[h],y*Q[h]
            for m in range(N+1-shift):
                if suffix[m] != inf:
                    new[h][m+shift] = suffix[m]+cost
        old = new
    return suffix_min([min(row[m] for row in old) for m in range(N+1)])


def downsets(d):
    # Construct every ideal exactly once by its two last-bit sections.
    if d == 0:
        return [0,1]
    smaller = downsets(d-1)
    return [a | (b << (1 << (d-1))) for a in smaller for b in smaller
            if b & ~a == 0]


def check_prefix():
    # Integer source and complemented costs avoid floating point and ratios.
    from fractions import Fraction
    candidates = [(a,b) for a in range(1,5) for b in range(a,5)]
    checked = 0
    for d in range(1,5):
        ideals = downsets(d)
        n = 1 << d
        for pairs in combinations_with_replacement(candidates,d):
            pairs = sorted(pairs,key=lambda p: Fraction(p[1],p[0]),reverse=True)
            w = [prod(b if s>>i&1 else a for i,(a,b) in enumerate(pairs))
                 for s in range(n)]
            v = w[::-1]
            pp,qq = [0],[0]
            for x,y in zip(w,v):
                pp.append(pp[-1]+x); qq.append(qq[-1]+y)
            for f in ideals:
                k = f.bit_count()
                assert sum(w[s] for s in range(n) if f>>s&1) <= pp[k]
                assert sum(v[s] for s in range(n) if f>>s&1) >= qq[k]
                checked += 1
    return checked


def main():
    cases = set()
    factors = [(1,), (2,), (1,1),(2,1),(3,1),(2,2), (1,1,1),
               (2,1,1),(3,1,1),(1,1,1,1),(3,2,1),(4,1,1)]
    for d in range(1,4):
        for p in combinations_with_replacement(factors,d):
            if prod(map(len,p)) <= 16:
                cases.add(p)
    rng = Random(20261215)
    for _ in range(60):
        p = tuple(tuple(rng.randint(1,4) for _ in range(2)) for _ in range(4))
        cases.add(p)
    cell_cases = clone_cases = thresholds = clone_thresholds = 0
    for p in sorted(cases):
        expected = ferrers_profile(p)
        got = literal_profile(p)
        assert expected == got,(p,expected,got)
        cell_cases += 1
        thresholds += len(got)
        if prod(map(sum,p)) <= 14:
            assert literal_profile(p,clones=True) == got,p
            clone_cases += 1
            clone_thresholds += len(got)
    print('PASS:',check_prefix(),'binary ideal/weight pairs; ',
          cell_cases,'literal cell graphs;',thresholds,'cell thresholds;',
          clone_cases,'literal clone graphs;',clone_thresholds,'clone thresholds')
    assert ferrers_profile(((3,1),)*3)[46] == 10

if __name__ == '__main__':
    main()
