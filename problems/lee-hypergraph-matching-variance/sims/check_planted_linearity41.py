#!/usr/bin/env python3
"""Exact small finite checks for the overlap and planted collision formulas.
No sampling. The asymptotic avoidance theorem is proved in the manuscript.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import comb


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def overlap_checks():
    cases = 0
    for N, d in [(2, 2), (3, 2), (4, 2), (3, 3)]:
        L = N*d
        slots = range(L)
        for m in range(1, N+1):
            S = frozenset(i*d for i in range(m))
            for l in range(1, N+1):
                h = Counter(len(S.intersection(T)) for T in combinations(slots, l))
                valid = [frozenset(T) for T in combinations(slots, l)
                         if len({x//d for x in T}) == l]
                q = Counter(len(S.intersection(T)) for T in valid)
                mu = F(m*l, L)
                for r in range(min(m,l)+1):
                    hh = C(m,r)*C(L-m,l-r)
                    qq = C(m,r)*sum(C(m-r,t)*C(N-m,l-r-t)*
                                     (d-1)**t*d**(l-r-t)
                                     for t in range(l-r+1))
                    assert h[r] == hh and q[r] == qq
                for counts in (h,q):
                    total = sum(counts.values())
                    mean = sum(F(r*v,total) for r,v in counts.items())
                    var = sum((r-mean)**2*F(v,total) for r,v in counts.items())
                    assert mean == mu and var <= mu
                # For an arbitrary fixed S, average the indicator of validity
                # of S and a fixed overlapping T over all label assignments.
                labels = set(permutations(tuple(i//d for i in slots)))
                bm = F(C(N,m)*d**m,C(L,m))
                bl = F(C(N,l)*d**l,C(L,l))
                for r in range(min(m,l)+1):
                    A = tuple(range(m))
                    B = tuple(range(r))+tuple(range(m,m+l-r))
                    assert max(B, default=0)<L
                    count = sum(len({x[i] for i in A})==m and
                                len({x[i] for i in B})==l for x in labels)
                    assert F(count,len(labels))/(bm*bl) == F(q[r],sum(q.values()))/F(h[r],sum(h.values()))
                cases += 1
    return cases


def collision_checks():
    cases=0
    for N,d in [(2,2),(3,2),(3,3)]:
        L=N*d
        labels = sorted(set(permutations(tuple(i//d for i in range(L)))))
        for h in range(min(2*N,L-2)+1):
            T=L-h
            # Fix marked slot labels, multiplicity at most two.
            heads = sorted({x[:h] for x in labels if max(Counter(x[:h]).values(), default=0)<=2})
            for u in heads:
                cu=Counter(u)
                ru=[d-cu[v] for v in range(N)]
                Bu=sum(x*(x-1) for x in ru)
                assert Bu==(d-1)*(L-2*h)+2*sum(c==2 for c in cu.values())
                for v in heads:
                    cv=Counter(v)
                    rv=[d-cv[w] for w in range(N)]
                    Bv=sum(x*(x-1) for x in rv)
                    # No collisions entirely inside the planted union.
                    if len(set(zip(u,v))) != h:
                        continue
                    expected=F(Bu*Bv,2*T*(T-1))+F(sum(ru[x]*rv[y] for x,y in zip(u,v)),T)
                    # The outside-only and marked/outside expectations can
                    # be counted exactly with single/pair marginal sums.
                    cross=sum(F(ru[x]*rv[y],T*T)*T for x,y in zip(u,v))
                    outer=F(comb(T,2))*F(Bu,T*(T-1))*F(Bv,T*(T-1))
                    assert expected == cross+outer
                    D=d-1
                    Ca=sum(c==2 for c in cu.values())
                    Cb=sum(c==2 for c in cv.values())
                    Dab=sum(cu[x]==2 and cv[y]==2 for x,y in zip(u,v))
                    assert sum(ru[x]*rv[y] for x,y in zip(u,v))==h*D*D-2*D*(Ca+Cb)+Dab
                    cases+=1
    return cases


if __name__ == '__main__':
    print('overlap cases:',overlap_checks())
    print('planted collision identities:',collision_checks())
