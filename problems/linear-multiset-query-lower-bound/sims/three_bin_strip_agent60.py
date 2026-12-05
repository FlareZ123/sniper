#!/usr/bin/env python3
"""Finite diagnostics; the manuscript's bounds are analytic."""
from collections import Counter
from itertools import accumulate, product
from random import Random

TRIPLES = ('100', '010', '001')

def prefix(w):
    return list(accumulate(map(int, w), initial=0))

def heights(w):
    return [3*x-i for i, x in enumerate(prefix(w))]

def literal(w, s):
    return Counter(sum(map(int, w[i:i+s])) for i in range(len(w)-s+1))

def fast(w, s):
    h = heights(w)
    return Counter((s+h[i+s]-h[i])//3 for i in range(len(w)-s+1))

def strip_dp(n, a, b, c, width):
    # a/b slope; scaled lower endpoint c and width in units of 1/b.
    assert 0 <= a <= b and 0 <= 2*width < 3*b
    states = [{t for t in range(n+1) if c <= b*t-a*i <= c+width}
              for i in range(n+1)]
    if 0 not in states[0] or any(not S for S in states):
        return
    d = {0: 1}
    for S in states[1:]:
        d = {t:d.get(t,0)+d.get(t-1,0) for t in S}
    count = sum(d.values())
    runs = []
    k = 0
    for S in states+[set()]:
        assert len(S) <= 2
        if len(S) == 2:
            k += 1
        elif k:
            runs.append(k)
            k = 0
    cap = 1
    for k in runs:
        cap *= k+1
    assert count <= cap and cap**3 <= 3**(n+2)


def main():
    hist_checks = 0
    for m in range(1,7):
        for ts in product(TRIPLES, repeat=m):
            for tail in ('', '1', '10'):
                w = ''.join(ts)+tail
                n = len(w)
                h = heights(w)
                assert min(h) >= -2 and max(h) <= 2
                for s in range(1,n+1):
                    d = literal(w,s)
                    assert d == fast(w,s) and len(d) <= 3
                    assert max(d)-min(d) <= 2
                    assert 3*sum(k*v for k,v in d.items()) == s*(n-s+1)+sum(h[n-s+1:])-sum(h[:s])
                    hist_checks += 1
    rng = Random(6043)
    sensitivity = 0
    for L in (3,6,9,12):
        for K in (2,3,7):
            for _ in range(20):
                groups = []
                for j in range(K):
                    g = list(TRIPLES)*(L//3)
                    rng.shuffle(g)
                    groups.append(''.join(g))
                w = ''.join(groups)+'10'
                h = heights(w)
                assert max(abs(x) for x in accumulate(h)) <= 3*L+3
                j = rng.randrange(K)
                g = list(TRIPLES)*(L//3)
                rng.shuffle(g)
                new = ''.join(groups[:j])+''.join(g)+''.join(groups[j+1:])+'10'
                for s in range(1,len(w)+1):
                    lo = (s-4+2)//3
                    assert abs(fast(w,s)[lo]-fast(new,s)[lo]) <= 4*L
                    sensitivity += 1
    strips = 0
    for n in (5,10,20,30):
        for b in range(1,13):
            for a in range(b+1):
                for width in range((3*b+1)//2):
                    for c in range(-width,1):
                        strip_dp(n,a,b,c,width)
                        strips += 1
    print('PASS',hist_checks,'literal histogram/first moments,',sensitivity,'bounded differences,',strips,'strip DP instances')

if __name__ == '__main__':
    main()
