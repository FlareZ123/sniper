#!/usr/bin/env python3
"""Exact Gaussian-integer diagnostics for Agent49 rank-two cycle identities."""
import itertools, math, random
from fractions import Fraction

def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def cj(a): return (a[0],-a[1])
def norm2(a): return a[0]*a[0]+a[1]*a[1]
def prod(xs):
    a=(1,0)
    for x in xs: a=mul(a,x)
    return a
def gs(xs):
    a=(0,0)
    for x in xs: a=add(a,x)
    return a
def cycle(K,S):
    i,*rest=S
    return gs(prod(K[a][b] for a,b in zip((i,)+p,p+(i,))) for p in itertools.permutations(rest))
def permanent(K,S):
    return gs(prod(K[a][b] for a,b in zip(S,p)) for p in itertools.permutations(S))
def elementary(w,k):
    return gs(prod(v) for v in itertools.combinations(w,k))

def exact_test(seed=4911,reps=200):
    rng=random.Random(seed)
    for _ in range(reps):
        n=rng.randrange(2,8)
        w=[(rng.randrange(-2,3),rng.randrange(-2,3)) for i in range(n)]
        K=[[add((1,0),mul(cj(a),b)) for b in w] for a in w]
        S=tuple(range(n)); C=cycle(K,S)
        rhs=(math.factorial(n-1)*(1+norm2(prod(w))),0)
        for k in range(1,n):
            v=k*norm2(elementary(w,k))-sum(norm2(w[i])*norm2(elementary(w[:i]+w[i+1:],k-1)) for i in S)
            rhs=add(rhs,(math.factorial(k-1)*math.factorial(n-k-1)*v,0))
        assert C==rhs
        P=permanent(K,S); assert P[1]==0
        D=sum(norm2((w[i][0]-w[j][0],w[i][1]-w[j][1]))*permanent(K,tuple(k for k in S if k!=i and k!=j))[0] for i,j in itertools.combinations(S,2))
        assert n*C[0]==P[0]-D
    q=Fraction(4,7)
    assert 1-Fraction(6,5)*(q+q**5+q*q/(4*(1-q)))==Fraction(1059,84035)
    assert Fraction(3,14)-Fraction(3,14)**3/6==Fraction(1167,5488)>Fraction(5,24)
    assert Fraction(7,12)**2<Fraction(5,14)
    print("PASS exact Gaussian-integer rank-two identities",reps)

if __name__=="__main__":
    exact_test()
