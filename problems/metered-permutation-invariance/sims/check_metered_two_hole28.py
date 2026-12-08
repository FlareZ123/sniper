#!/usr/bin/env python3
"""Exact scalar checks and small independent dynamic-programming diagnostics."""
from fractions import Fraction as Q
from itertools import permutations
from math import prod

C, D, N0 = Q(883,1000), Q(887,1000), 18000

def upper(x):
    u = min(3*x/(5*b*b)+2*b**3/5 for b in (Q(j,20) for j in range(14,21)))
    return max(4*x/3, x+(1-x)*u)

def scalar_checks():
    ratios=[upper(Q(j,300))/C for j in range(61,301)]
    assert prod(ratios) < Q(2,3)
    assert prod(max(Q(1),y) for y in ratios) < 2**34
    assert Q(2,3)**60 * 2**34 < 1
    assert Q(2,5)**2 <= Q(5,9)**3
    assert Q(201,1000)**2/(4*Q(4,5)**2) < Q(2,125)
    assert D**2 < Q(4,5)*(1-Q(2,125))
    assert (Q(79,100)*Q(4,883))**4*N0**3/24 > 2/C
    assert upper(Q(1,5)) < C
    print('PASS 8 exact scalar checks; bin product and rounding',float(prod(ratios)),float(prod(max(Q(1),y) for y in ratios)))

def transitions(n,q):
    p=0
    for h in range(1,n+1):
        if h not in q:
            yield q[1:]+(h,), h-p
            p=h

def diagnostics():
    short=upper_count=carry=0
    for n in range(3,9):
        for t in range(1,n):
            c=n-t
            states=list(permutations(range(1,n+1),t))
            tr={q:list(transitions(n,q)) for q in states}
            F={q:1 for q in states}
            for k in range(1,t+2):
                F={q:sum(w*F[r] for r,w in tr[q]) for q in states}
                lower=prod(range(c,c+k))
                assert min(F.values())==lower
                assert F[tuple(range(c+1,n+1))]==lower
                short+=len(F)
                if t==n-2:
                    for q,v in F.items():
                        holes=sorted(set(range(1,n+1))-set(q))
                        a,b=holes
                        # Normalized carry distribution: no integer parking simulation.
                        P={b:Q(1),a:1-Q(a,b)}
                        for r in q[:k-1]:
                            P2={}
                            for h,w in P.items():
                                lo,hi=sorted((r,h)); assert lo<hi
                                P2[hi]=P2.get(hi,Q(0))+w
                                P2[lo]=P2.get(lo,Q(0))+w*(1-Q(lo,hi))
                            P=P2
                        U=a*b*prod(q[:k-1]); V=U*sum(w/h for h,w in P.items())
                        assert V==v
                        carry+=1
                        bound=2*n*n*prod(n*upper(Q(r,n)) for r in q[:k-1])
                        assert v<=bound
                        upper_count+=1
    print('PASS',short,'sharp short-block states;',carry,'exact carry identities;',upper_count,'two-hole upper checks')

if __name__=='__main__':
    scalar_checks(); diagnostics()
