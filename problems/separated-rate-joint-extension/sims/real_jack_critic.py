#!/usr/bin/env python3
"""Independent exact negative-coefficient replay and new Pieri-bound diagnostics.
Uses literal monomial permutations, not the author's orbit-count formula.
The finite Pieri checks are regression diagnostics, not the all-degree proof.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations
from collections import defaultdict
from math import prod


def partitions(total, d, cap=None):
    if d == 0:
        if total == 0:
            yield ()
        return
    cap = min(total, total if cap is None else cap)
    for first in range((total+d-1)//d, cap+1):
        for tail in partitions(total-first, d-1, first):
            yield (first,)+tail


def squeeze_literal(lam):
    # For each unordered pair of variables, select the term with high exponent
    # first, thereby choosing one representative of the paired monomials.
    # Extract the coefficient of each descending output monomial directly.
    d = len(lam)
    out = defaultdict(int)
    for a in set(permutations(lam)):
        for i,j in combinations(range(d),2):
            if a[i] <= a[j]+1:
                continue
            for k in range(1,a[i]-a[j]):
                b = list(a)
                b[i] -= k
                b[j] += k
                if all(b[r]>=b[r+1] for r in range(d-1)):
                    out[tuple(b)] += a[i]-a[j]
    return out


def eigen(lam):
    return sum(x*(x-1+len(lam)-i-1) for i,x in enumerate(lam))


def negative_coefficient():
    d,k=4,16
    ps=sorted(partitions(d*k,d))
    assert len(ps)==2280 and ps[0]==(k,)*d
    e0=eigen(ps[0]); f={ps[0]:Q(1)}
    for p in ps[1:]:
        assert eigen(p)>e0
        f[p]=-sum((v*f[q] for q,v in squeeze_literal(p).items()),Q(0))/(eigen(p)-e0)
    t,a=Q(11,5),Q(999,1000)
    h=t+a
    v=[Q(4,7)*sum((h/(t+1))**j for j in range(i+1))+
       Q(6,7)*(t+1)/(t+2)*sum((h/(t+2))**j for j in range(i+1))
       for i in range(d*k+1)]
    result=sum((z*prod(v[i] for i in p) for p,z in f.items()),Q(0))
    assert Q(-2,10**6)<result<Q(-1,10**6)
    print('PASS independent literal-monomial coefficient:', len(ps), float(result))


def hook_b(lam,i,j):
    A=lam[i]-j-1
    L=sum(p>j for p in lam[i+1:])
    return Q(2*A+L+1,2*A+L+2)


def coeff_I(lam):
    d=len(lam)
    return prod(Q(d+2*j-i,2*(p-j)+sum(r>j for r in lam[i+1:]))
                for i,p in enumerate(lam) for j in range(p))


def pieri(lam,kap):
    rows=[i for i in range(len(lam)) if lam[i]!=kap[i]]
    assert all(lam[i]==kap[i]+1 for i in rows)
    cols=set(kap[i] for i in rows)
    return prod(hook_b(lam,i,j)/hook_b(kap,i,j)
                for i,p in enumerate(kap) if i not in rows
                for j in cols if j<p)


def hook_diagnostics():
    tested=0; strip_count=0; equality=0
    for d in range(1,8):
        for N in range(1,18):
            for lam in partitions(N,d):
                L=[Q(2*x+d-i-1,2) for i,x in enumerate(lam)]
                w=[prod((L[i]-L[j]-Q(1,2))/(L[i]-L[j])
                         for j in range(d) if i!=j) for i in range(d)]
                assert all(x>=0 for x in w) and sum(w)==d
                qlam=coeff_I(lam); R=Q(0)
                for i in range(d):
                    if lam[i]==0 or (i+1<d and lam[i]==lam[i+1]):
                        continue
                    kap=tuple(x-(r==i) for r,x in enumerate(lam))
                    term=pieri(lam,kap)*coeff_I(kap)/qlam
                    assert term==L[i]/(L[i]-Q(1,2))*w[i]
                    R+=term
                assert R<=2*d
                if R==2*d: equality+=1
                tested+=1
                # For every valid vertical strip, split off its lowest row.
                for k in range(2,min(N,d)+1):
                    for rows in combinations(range(d),k):
                        kap=tuple(x-(r in rows) for r,x in enumerate(lam))
                        if kap[-1]<0 or any(kap[r]<kap[r+1] for r in range(d-1)):
                            continue
                        mid=tuple(x-(r==rows[-1]) for r,x in enumerate(lam))
                        assert all(mid[r]>=mid[r+1] for r in range(d-1))
                        assert pieri(lam,kap)<=pieri(mid,kap)*pieri(lam,mid)
                        strip_count+=1
    print('PASS Pieri hook diagnostics:',tested,'partitions;',strip_count,'strips;',equality,'equalities')

if __name__=='__main__':
    negative_coefficient()
    hook_diagnostics()
