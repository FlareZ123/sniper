#!/usr/bin/env python3
"""Exact degree-local charges for paired priority strategies (Python 3.10+)."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial, lcm

def patterns(d, t):
    for s in range(1, 1 << d):
        cap = [t - ((s >> i) & 1) for i in range(d)]
        multi = [m for m in range(1, 1 << d) if m.bit_count() > 1]
        def visit(j, left, masks):
            if j == len(multi):
                yield (s,) + tuple(masks + [1 << i for i in range(d)
                                              for _ in range(left[i])])
                return
            m = multi[j]
            inds = [i for i in range(d) if m >> i & 1]
            for k in range(min(left[i] for i in inds) + 1):
                new = left[:]
                for i in inds:
                    new[i] -= k
                yield from visit(j + 1, new, masks + [m] * k)
        yield from visit(0, cap, [])

def charge(C, D):
    if C & 1 and D & 1:
        return max(C.bit_count(), D.bit_count()) + (C & D).bit_count()
    return C.bit_count() if C & 1 else D.bit_count() if D & 1 else 0

def independent(d, masks):
    L = lcm(*range(1, len(masks) + 1))
    dist = defaultdict(int)
    def visit(rem, chosen, w, depth):
        if not rem:
            dist[chosen] += w * L ** (d-depth)
            return
        eligible = [j for j, m in enumerate(masks) if rem & m]
        for j in eligible:
            visit(rem & ~masks[j], chosen | (1 << j),
                  w * (L // len(eligible)), depth+1)
    visit((1 << d)-1, 0, 1, 0)
    den = L ** d
    assert sum(dist.values()) == den
    blocked = [(c, w, c.bit_count()) for c, w in dist.items() if c & 1]
    baseline = sum(w*k for c,w,k in blocked)*den
    savings = sum(w*v*(min(k,j)-(c&e).bit_count())
                  for c,w,k in blocked for e,v,j in blocked)
    return F(2*baseline-savings, 2*den*den)

def bucket(d, masks, p, reverse_prefix):
    n = len(masks)
    def chosen(order):
        rem = (1 << d)-1
        C = 0
        for j in order:
            if rem & masks[j]:
                C |= 1 << j
                rem &= ~masks[j]
                if not rem:
                    break
        return C
    sums = [0]*(n+1)
    for order in permutations(range(n)):
        C = chosen(order)
        for i in range(n+1):
            pre, suf = order[:i], order[i:]
            D = chosen(pre[::-1]+suf if reverse_prefix else pre+suf[::-1])
            sums[i] += charge(C,D)
    return sum(F(v*comb(n,i), 2*factorial(n))*p**i*(1-p)**(n-i)
               for i,v in enumerate(sums))

def mixtures(d,m):
    return (F(27,100)*bucket(d,m,F(1,10),False)
            + F(66,100)*bucket(d,m,F(1,8),False)
            + F(7,100)*bucket(d,m,F(9,10),True),
            F(7,8)*bucket(d,m,F(1,4),False)
            + F(1,8)*bucket(d,m,F(3,4),True))

def main():
    expected_i = [F(1,6), F(557,1452), F(5303,8448)]
    expected_m1 = [F(1,2),F(6127891,6400000),F(724374177,512000000)]
    expected_m2 = [F(1,2),F(961,1024),F(72893,49152)]
    for d in (1,2,3):
        pats = list(patterns(d,6))
        assert len(pats)==[1,18,1284][d-1]
        mx = max(independent(d,m) for m in pats)
        assert mx==expected_i[d-1]
        print('independent',d,len(pats),mx)
        pats = list(patterns(d,2))
        assert len(pats)==[1,6,50][d-1]
        vals = [mixtures(d,m) for m in pats]
        mx1,mx2 = (max(v[i] for v in vals) for i in range(2))
        assert (mx1,mx2)==(expected_m1[d-1],expected_m2[d-1])
        print('mixtures',d,len(pats),mx1,mx2)
    assert expected_m1[1]<F(23,24) and expected_m1[2]<F(17,12)
    print('PASS all exact rational charge bounds')

if __name__ == '__main__':
    main()
