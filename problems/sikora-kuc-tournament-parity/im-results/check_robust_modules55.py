#!/usr/bin/env python3
"""Finite diagnostics of colored phase / sparse-error identities; exact rational arithmetic."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
from random import Random


def stochastic_tournament(k,rng):
    W=[[F(1,2) for _ in range(k)] for _ in range(k)]
    for i,j in combinations(range(k),2):
        W[i][j]=F(rng.randrange(5),4)
        W[j][i]=1-W[i][j]
    return W


def weighted_labels(k,n,p):
    for X in product(range(k),repeat=n):
        w=F(1)
        for x in X:w*=p[x]
        yield X,w


def phase_trial(rng):
    k=rng.choice([2,3]); n=rng.randrange(0,5)
    W=stochastic_tournament(k,rng)
    p=[F(1,k)]*k; eta=[rng.choice([-1,1]) for _ in range(k)]
    pairs=list(combinations(range(n),2)); literal=F(0)
    for X,w in weighted_labels(k,n,p):
        for edges in product([0,1],repeat=len(pairs)):
            signs=[1]*n; pr=w
            for (i,j),b in zip(pairs,edges):
                pr*=W[X[i]][X[j]] if b else 1-W[X[i]][X[j]]
                signs[i]*=(-1)**b; signs[j]*=(-1)**(1-b)
            if all(signs[i]==eta[X[i]] for i in range(n)):literal+=pr
    expansion=F(0)
    for r in range(n+1):
        d=n-r; moment=F(0)
        for Y,w in weighted_labels(k,d,p):
            R=F(0)
            for x in range(k):
                v=p[x]*eta[x]
                for y in Y:v*=1-2*W[x][y]
                R+=v
            moment+=w*R**r
        sg=(-1)**(r*(r-1)//2)
        assert sg==(1 if r%4<2 else -1)
        expansion+=comb(n,r)*sg*moment
        for e in [0,1]:
            cs=1 if r%4==0 else -1 if r%4==2 else 0
            sn=1 if r%4==1 else -1 if r%4==3 else 0
            assert (sg if (r+d)%2==e else 0)==(cs if d%2==e else sn)
    assert 2**n*literal==expansion


def error_graph_trial(rng):
    n=rng.randrange(0,11)
    es=[(i,j) for i,j in combinations(range(n),2) if rng.randrange(3)==0]
    adj=[set() for _ in range(n)]
    for i,j in es:adj[i].add(j);adj[j].add(i)
    R=sum(bool(a) for a in adj)
    matched=set()
    for i,j in es:
        if i not in matched and j not in matched:matched.update([i,j])
    Z=sum(i not in matched and bool(adj[i]&matched) for i in range(n))
    assert R<=len(matched)+Z
    left={i for i in range(n) if adj[i]}; sizes=[]
    while left:
        todo=[left.pop()]; size=0
        while todo:
            i=todo.pop();size+=1
            new=adj[i]&left;left-=new;todo+=new
        sizes.append(size)
    rhs=1
    for s in sizes:rhs*=1+2**s
    lhs=0
    for mask in range(1<<n):
        S={i for i in range(n) if mask>>i&1}
        if all(adj[i] & S and adj[i]<=S for i in S):lhs+=2**len(S)
    assert lhs==rhs<=3**R


def tilt_trial(rng):
    k=rng.randrange(2,5); W=stochastic_tournament(k,rng);V=stochastic_tournament(k,rng)
    p=[F(1,k)]*k; anchors=[rng.randrange(k) for _ in range(rng.randrange(0,5))]
    f=[]; zero=[]; one=[]
    for y in range(k):
        z=F(0);o=F(0)
        for b in product([0,1],repeat=len(anchors)):
            w=F(1)
            for x,bit in zip(anchors,b):
                # common shared-uniform orientations, incoming bit at y
                w*=min(W[y][x],V[y][x]) if bit else 1-max(W[y][x],V[y][x])
            if sum(b)%2:z+=w
            else:o+=w
        v=F(1)
        for x in anchors:v*=1-abs(W[y][x]-V[y][x])
        assert z+o==v
        f.append(v);zero.append(z);one.append(o)
    mass=sum(a*b for a,b in zip(p,f))
    loss=sum(p[y]*sum(abs(W[y][x]-V[y][x]) for x in anchors) for y in range(k))
    assert 1-mass<=loss
    for r in range(4):
        literal=sum(w*prod_exact(f[x] for x in X) for X,w in weighted_labels(k,r,p))
        assert literal==mass**r


def prod_exact(xs):
    out=F(1)
    for x in xs:out*=x
    return out


if __name__=='__main__':
    rng=Random(550491503)
    for _ in range(400):phase_trial(rng)
    for _ in range(3000):error_graph_trial(rng)
    for _ in range(2500):tilt_trial(rng)
    print('PASS: 400 exact stochastic colored phase, 3000 error component/matching, 2500 exact tilt trials')
