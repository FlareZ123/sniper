"""Exact sanity checks for the constructive arbitrary-genus collision theorem.

Proof is analytic. No full code-enumerator expansion (which is enormous).
Run: python3 check_family.py
"""
from collections import Counter
from itertools import combinations
from math import comb

def gauss(n, d):
    if not 0 <= d <= n:
        return 0
    a = b = 1
    for i in range(d):
        a *= (1 << (n-i)) - 1
        b *= (1 << (d-i)) - 1
    assert a % b == 0
    return a // b

def span(xs):
    s = {0}
    for x in xs:
        s |= {x ^ y for y in s}
    return frozenset(s)

def all_spaces(k, d):
    s = {frozenset({0})}
    for _ in range(d):
        s = {u | frozenset(v ^ x for x in u)
             for u in s for v in range(1, 1 << k) if v not in u}
    return s

def run(g):
    k = g+2
    M = k+1
    Vs = range(1 << k)
    bases = [1 << i for i in range(k)]
    spectra = []
    spaces = [all_spaces(k, d) for d in range(g+1)] if g <= 4 else None
    for ell in (k-1, k):
        S = set(bases + [(1 << ell)-1])
        for j in range(1, g+2):
            assert all(len(span(t)) == 1 << j for t in combinations(S, j))
        m = [M+sum((-1)**((p & s).bit_count()%2) for s in S) for p in Vs]
        assert all(x >= 0 and x%2 == 0 for x in m)
        assert m.count(0) == ell%2
        n = sum(m)
        assert n == M*(1 << k)
        for a in Vs:
            w = sum(m[p]*((p & a).bit_count()%2) for p in Vs)
            assert w%4 == 0 and (n-w)%4 == 0
            if a:
                assert w == (1 << (k-1))*(M-int(a in S))
                assert min(w,n-w)>4
        roots = Counter(2*x for x in m if x)
        assert sum(r*c for r,c in roots.items()) == 2*n
        print("genus",g,"ell",ell,"rank",2*n,"root multiplicities",sorted(roots.items()))
        if spaces is not None:
            rows = []
            for d, us in enumerate(spaces):
                assert len(us) == gauss(k,d)
                c = Counter(len(S & u) for u in us)
                for u in us:
                    t = S & u
                    assert len(span(t)) == 1 << len(t)
                for j in range(d+1):
                    assert sum(comb(t,j)*num for t,num in c.items() if t>=j) == comb(M,j)*gauss(k-j,d-j)
                rows.append(sorted(c.items()))
            spectra.append(rows)
    if spectra:
        assert spectra[0] == spectra[1]
        print("intersection spectra",spectra[0])
for g in range(1,5):
    run(g)
