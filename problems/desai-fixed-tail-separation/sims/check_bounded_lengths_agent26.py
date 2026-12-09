#!/usr/bin/env python3
"""Exact multiplicity recovery for bounded cycle lengths using beta moments."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from random import Random
from check_bounded_cycle_agent26 import parts
from check_involution_rationality_agent26 import beta_poly, mul, beta_law, marked


def shift(p,k): return {i+k:c for i,c in p.items()}
def deriv(p): return {i-1:i*c for i,c in p.items() if i}
def prodpol(ps):
    p={0:F(1)}
    for q in ps: p=mul(p,q)
    return p


def half_integral(p,T):
    return sum(a*b/F(i+j+1) for i,a in p.items() for j,b in T.items())


def solve(mat,rhs):
    a=[list(map(F,row))+[F(b)] for row,b in zip(mat,rhs)]
    d=len(a)
    for j in range(d):
        i=next(i for i in range(j,d) if a[i][j])
        a[j],a[i]=a[i],a[j]
        v=a[j][j]
        a[j]=[x/v for x in a[j]]
        for i in range(d):
            if i==j: continue
            v=a[i][j]
            if v: a[i]=[x-v*y for x,y in zip(a[i],a[j])]
    return [row[-1] for row in a]

@lru_cache(None)
def gram_polys(D,eps):
    factors={i:beta_poly((i,)) for i in range(2,D+1)}
    num={i:shift(deriv(factors[i]),1) for i in factors}
    def residual(i,j=None):
        return prodpol(factors[k] for k in factors for _ in range(2-(k==i)-(k==j)))
    tests=[shift(mul(num[i],residual(i)),eps+1) for i in factors]
    entries=[[shift(mul(mul(num[i],num[j]),residual(i,j)),eps) for j in factors] for i in factors]
    return tests,entries


def recover(mu,D,eps,moments=None):
    tests,entries=gram_polys(D,eps)
    T=beta_poly(mu)
    def integ(p):
        if moments is None: return half_integral(p,T)
        assert all((j-eps)%2==0 and j>=eps for j in p)
        return sum(c*moments[j-eps] for j,c in p.items())
    mat=[[integ(p) for p in row] for row in entries]
    rhs=[sum(p.values())-integ(deriv(p)) for p in tests]
    return solve(mat,rhs)


def recover_from_laws(mu,D):
    """Recover weighted moments by triangular one-block adjoint basis, then counts."""
    n=sum(mu)
    K=D*(D-1)+2
    assert n>=K
    eps=sum(d%2==0 for d in mu)%2
    # W_k(y)=(1+y)Q_k(y). Divide polynomial by (1+y), then solve triangularly.
    I=[]
    for k in range(2,K+1):
        G,W,_=marked(n,(k,))
        q={}
        for j in range(k-1): q[j]=W.get(j,0)-q.get(j-1,0)
        assert W.get(k-1,0)==q[k-2]
        from math import prod, factorial
        target=F(2,n*(n+1))*(beta_law(mu,(k,))*F(prod(range(n-k+1,n+1)),factorial(k-1))-G)
        I.append((target-sum(q[j]*I[j] for j in range(k-2)))/q[k-2])
    moments={j:I[j]/2 for j in range(0,K-1,2)}
    return recover(mu,D,eps,moments)


def test_all():
    count=0
    for n in range(1,17):
        for mu in parts(n):
            c=Counter(mu)
            if max(mu)>7: continue
            D=max(2,max(mu))
            eps=sum(d%2==0 for d in mu)%2
            assert recover(mu,D,eps)==[c[i] for i in range(2,D+1)],mu
            count+=1
    return count


def test_random():
    rng=Random(261204448)
    count=0
    for D in range(2,11):
        for _ in range(15):
            c=[rng.randrange(8) for i in range(D)]
            mu=tuple(i for i in range(1,D+1) for _ in range(c[i-1])) or (1,)
            eps=sum(d%2==0 for d in mu)%2
            assert recover(mu,D,eps)==c[1:],(D,c)
            count+=1
    return count


def test_finite_mark_cutoff():
    rng=Random(260412)
    count=0
    for D in range(2,6):
        for _ in range(4):
            c=[rng.randrange(1,5) for i in range(D)]
            mu=tuple(i for i in range(1,D+1) for _ in range(c[i-1]))
            K=D*(D-1)+2
            mu=mu+(1,)*max(0,K-sum(mu))
            assert recover_from_laws(mu,D)==c[1:],(D,c)
            count+=1
    return count

if __name__=='__main__':
    print('exhaustive exact Gram count recoveries:',test_all(),flush=True)
    print('larger random exact Gram recoveries:',test_random(),flush=True)
    print('full finite-mark-to-count reconstructions:',test_finite_mark_cutoff(),flush=True)
    print('PASS')
