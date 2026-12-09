#!/usr/bin/env python3
"""Exact diagnostics for rank-two two-anchor sufficient tests, using rational Bloch projectors.

Proof is analytic. No floating point, and direct complex cycle checks are independent
of the matching/permanent recurrence on the tested supports.
"""
from fractions import Fraction as F
from itertools import permutations, combinations
from random import Random
from math import prod


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def dm(a,b):
    return (1-dot(a,b))/2


def masks(mask):
    while mask:
        bit=mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


def tables(points):
    n=len(points); N=1<<n
    d=[[dm(a,b) for b in points] for a in points]
    p=[F(0)]*N; C=[F(0)]*N; p[0]=1
    for mask in range(1,N):
        I=list(masks(mask))
        H=sum(d[i][j]*p[mask^(1<<i)^(1<<j)] for i,j in combinations(I,2))
        p[mask]=sum(p[mask^(1<<i)] for i in I)-H
        C[mask]=(p[mask]-H)/len(I)
    return d,p,C


def cmul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])


def cadd(a,b):
    return a[0]+b[0],a[1]+b[1]


def projector(u):
    x,y,z=u
    return (((1+z)/2,F(0)),(x/2,-y/2),(x/2,y/2),((1-z)/2,F(0)))


def mm(A,B):
    return tuple(cadd(cmul(A[2*i],B[j]),cmul(A[2*i+1],B[2+j])) for i in range(2) for j in range(2))


def direct(points):
    Ps=[projector(u) for u in points]
    total=(F(0),F(0))
    for order in permutations(range(1,len(Ps))):
        P=Ps[0]
        for j in order:
            P=mm(P,Ps[j])
        total=cadd(total,cadd(P[0],P[3]))
    assert total[1]==0
    return total[0]


def south(p,q):
    den=1+p*p+q*q
    return (2*p/den,2*q/den,(p*p+q*q-1)/den)


def circle(t):
    return ((1-t*t)/(1+t*t),2*t/(1+t*t))


def aux(c,s,u):
    return ((c+u[2])/(2*c),s*u[1]/(2*c))


def conv(p,q,mask):
    out=F(0); sub=mask
    while True:
        out+=p[sub]*q[mask^sub]
        if sub==0: break
        sub=(sub-1)&mask
    return out


def test(c,s,B,mode):
    a=(s,F(0),c); b=(-s,F(0),c)
    allp=[a,b]+B
    _,p,C=tables(allp)
    d,pB,CB=tables(B)
    X,Y=map(list,zip(*(aux(c,s,u) for u in B)))
    delta=max((d[i][j] for i,j in combinations(range(len(B)),2)),default=F(0))
    theta=1-delta # rational sufficient ratio root bound, delta <= 1/2
    if mode=='zero':
        assert all(x==0 for x in X)
        assert all(d[i][j]<=Y[i]*Y[j] for i,j in combinations(range(len(B)),2))
        assert all(x>=0 for x in C)
    else:
        assert delta<=F(1,2)
        assert all(0<=x<=theta for x in X)
        assert all(Y[i]*Y[j]>=0 and d[i][j]<=theta*(X[i]+X[j])+Y[i]*Y[j] for i,j in combinations(range(len(B)),2))
        for m in range(1,1<<len(B)):
            assert pB[m]>=theta*sum(pB[m^(1<<i)] for i in masks(m))
            assert C[(m<<2)|3]>=0
    # Independent trace cycle checks for the full set and every triple/quadruple.
    for I in [tuple(range(len(allp)))]+list(combinations(range(len(allp)),3))+list(combinations(range(len(allp)),4)):
        mask=sum(1<<i for i in I)
        assert C[mask]==direct([allp[i] for i in I]),(I,C[mask])
    # Explicit adjugate cross coefficient and its squarefree convolution.
    g=[F(0)]*(1<<len(B)); h=g.copy(); g[0]=1
    for m in range(1,1<<len(B)):
        g[m]=sum(X[i]*pB[m^(1<<i)] for i in masks(m))-sum(d[i][j]*pB[m^(1<<i)^(1<<j)] for i,j in combinations(masks(m),2))
        h[m]=sum(Y[i]*pB[m^(1<<i)] for i in masks(m))
    for m in range(1<<len(B)):
        assert C[(m<<2)|3]==c*c*(conv(g,g,m)+conv(h,h,m))
    return delta, sum(d[i][j]>theta*(X[i]+X[j]) and d[i][j]>Y[i]*Y[j] for i,j in combinations(range(len(B)),2))


def main():
    rng=Random(131304)
    zero=robust=split=0
    for r in [F(1,5),F(1,3),F(5,12),F(2,3)]:
        c=(1-r*r)/(1+r*r); s=2*r/(1+r*r)
        for _ in range(8):
            # Equal-latitude B points in a sufficiently narrow positive-y arc.
            B=[]
            for i in range(4):
                x,y=circle(F(90+rng.randrange(21),100))
                B.append((s*x,s*y,-c))
            if all(dm(a,b)<=aux(c,s,a)[1]*aux(c,s,b)[1] for a,b in combinations(B,2)):
                test(c,s,B,'zero'); zero+=1
        for _ in range(120):
            B=[south(F(rng.randrange(-4,5),50),r+F(rng.randrange(0,8),50)) for i in range(4)]
            delta=max(dm(a,b) for a,b in combinations(B,2)); theta=1-delta
            z=[aux(c,s,u) for u in B]
            if delta<=F(1,2) and all(0<=x<=theta for x,y in z) and all(z[i][1]*z[j][1]>=0 and dm(B[i],B[j])<=theta*(z[i][0]+z[j][0])+z[i][1]*z[j][1] for i,j in combinations(range(4),2)):
                _,count=test(c,s,B,'robust'); robust+=1; split+=count
                if robust>=40: break
        if robust>=40: break
    # Nontrivial split fixture found by a seeded search below if random cap fixtures did not exercise it.
    c=F(4,5); s=F(3,5)
    for _ in range(25000):
        B=[south(F(rng.randrange(-20,21),30),F(rng.randrange(0,31),30)) for i in range(3)]
        delta=max(dm(a,b) for a,b in combinations(B,2)); theta=1-delta
        z=[aux(c,s,u) for u in B]
        if delta<=F(1,2) and all(0<=x<=theta for x,y in z) and all(z[i][1]*z[j][1]>=0 and dm(B[i],B[j])<=theta*(z[i][0]+z[j][0])+z[i][1]*z[j][1] for i,j in combinations(range(3),2)):
            if any(dm(B[i],B[j])>theta*(z[i][0]+z[j][0]) and dm(B[i],B[j])>z[i][1]*z[j][1] for i,j in combinations(range(3),2)):
                _,count=test(c,s,B,'robust'); split+=count; robust+=1
                if split>=4: break
    assert zero>0 and robust>=40 and split>0,(zero,robust,split)
    print(f'PASS {zero} exact zero-triangle families; {robust} robust two-anchor families; {split} genuinely split edges; direct trace cycles, adjugate convolution, permanent ratios')

if __name__=='__main__': main()
