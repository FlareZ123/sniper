#!/usr/bin/env python3
"""Exact scalar and literal graph checks; asymptotic proof is analytic."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import isqrt


def tails(weights):
    n = len(weights)
    h = Counter(weights)
    out = []
    for t in range(max(weights, default=0)+1):
        n -= h[t]
        out.append(n)
    return out


def symmetric_base(m):
    """Integer greedy capacity profile; same weights on both sides."""
    c0 = isqrt(2*m+1)-1
    while c0*c0 < 2*(m-c0):
        c0 += 1
    c = [c0]
    nonzero = []
    conv = defaultdict(int)
    R = m-c0
    W = 2*R
    t = 1
    while R:
        x = max(0, (2*R-conv[t]+2*(c0+1)-1)//(2*(c0+1)))
        assert x <= R
        c.append(x)
        R -= x
        assert 2*c0*x + conv[t] >= 2*R
        W += 2*R
        if x:
            for i, v in nonzero:
                conv[t+i] += 2*x*v
            conv[2*t] += x*x
            nonzero.append((t,x))
        t += 1
    assert sum(c)==m and W==2*sum(i*x for i,x in enumerate(c))
    return c,W


def literal_edges(X,Y):
    T=tails(X+Y)
    buckets=defaultdict(list)
    for i,x in enumerate(X):
        for j,y in enumerate(Y,len(X)):
            buckets[x+y].append((i,j))
    assert all(len(buckets[t])>=z for t,z in enumerate(T))
    return {edge for t,z in enumerate(T) for edge in buckets[t][:z]}


def check(X,Y,E):
    w=X+Y
    e=Counter(w[i]+w[j] for i,j in E)
    assert all(0<=i<len(X)<=j<len(w) for i,j in E)
    assert e==Counter({t:z for t,z in enumerate(tails(w)) if z})
    assert len(E)==sum(w)
    # F=1+z*V(1-z)+z^2*E(1-z); V(y)+(1-y)E(y)=s.
    v=Counter(w)
    assert v[0]+e[0]==len(w)
    for t in range(1,max(w,default=0)+2):
        assert v[t]+e[t]-e[t-1]==0


def reduce_all(X,Y,E):
    w=X+Y
    while True:
        check(w[:len(X)],w[len(X):],E)
        if max(w)==0:
            return
        L=max(w); i=w.index(L)
        assert all(i not in edge for edge in E)
        edge=next(edge for edge in E if w[edge[0]]+w[edge[1]]==L-1)
        E.remove(edge)
        w[i]-=1


def scaled(X,Y,t):
    """Deterministic block amplification, reservoir on left."""
    s=len(X)+len(Y); f=Y.count(0)
    Z=((t-1)*s+f-1)//f
    U=[t*w+r for w in X for r in range(t)]+[0]*Z
    V=[t*w+r for w in Y for r in range(t)]
    return U,V


def fractional_profile(R,L):
    """R=sqrt(1+S0) integral; exact binomial coefficient recurrence."""
    S0=R*R-1
    a=Fraction(S0,S0+1)
    b=Fraction(1,2)
    c=[Fraction(R-1)]
    for j in range(1,L+1):
        c.append(c[-1]-R*b*a**j)
        b*=Fraction(2*j-1,2*(j+1))
    assert all(v>0 for v in c)
    S=2*sum(c); D=Fraction(S0)-S
    assert D>0
    for q in range(L+1):
        C=sum(c[i]*c[q-i] for i in range(q+1))
        T=2*sum(c[q+1:])
        assert C-T==D
    return S,2*sum(i*x for i,x in enumerate(c)),D


if __name__=='__main__':
    for m in (1,2,5,10,20,50,100,200,500,1000):
        c,W=symmetric_base(m)
        if m<=20:
            X=[i for i,n in enumerate(c) for _ in range(n)]
            E=literal_edges(X,X)
            check(X,X,E)
            if m<=10:
                reduce_all(X,X,E.copy())
                for t in (1,2,3,4):
                    U,V=scaled(X,X,t)
                    check(U,V,literal_edges(U,V))
        print('base',m,'zero count',c[0],'max weight',len(c)-1,'W',W)
    c,W=symmetric_base(1000)
    assert c[0]==44 and W==856564
    s=2000
    K=Fraction(W+Fraction(s,2),1)/(s+Fraction(s,c[0]))**2
    assert K>Fraction(1,5)
    print('deterministic amplified capacity ratio',K,float(K))
    for R,L in [(2,8),(3,15),(4,30),(8,60)]:
        S,W,D=fractional_profile(R,L)
        print('fractional',R,L,'slack',float(D),'capacity',float(W/S**2))
    print('PASS: literal bipartite tail identities, all-W reductions, exact block amplification, rational fractional-profile slack.')
