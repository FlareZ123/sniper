#!/usr/bin/env python3
"""Exact F2 diagnostics for one singular matching block."""
from chain_defects47 import *

def formula(As,B,dims,cs):
    p,q=dims[0],dims[-1];l=len(dims)-2
    assert l>=1
    S=composed(As[1:]);P=composed(As[:-1]);T=mul(As[0],S)
    H=xor(B,T);dh=rank(H+S)-rank(H)
    dg=rank(hstack(B,P,q))-rank(B)
    d=dh+dg;t0=p+q-rank(B)
    R=max(t0,max(x+y-rank(X) for x,y,X in zip(dims,dims[1:],As)))
    k=sum(c+1 for c in cs)
    return max(R,ceildiv(t0+sum((c+1)*t for c,t in zip(cs,dims[1:-1]))-d,k))

def exact(As,B,dims,cs):
    p,q=dims[0],dims[-1];R=max(p+q-rank(B),max(x+y-rank(X) for x,y,X in zip(dims,dims[1:],As)))
    for r in range(R,sum(dims)+p+q+1):
        if B in reachable(As,dims,cs,r):return r
    raise AssertionError('no completion')

if __name__=='__main__':
    rng=Random(471239);n=0
    for p,t,q in product(range(1,3),repeat=3):
        for A,C,B in product(matrices(p,t),matrices(t,q),matrices(p,q)):
            for cs in [[0],[1],[2]]:
                a,b=formula([A,C],B,[p,t,q],cs),exact([A,C],B,[p,t,q],cs)
                assert a==b,(p,t,q,A,C,B,cs,a,b)
                n+=1
    for i in range(5000):
        l=rng.randrange(1,5);dims=[rng.randrange(1,4) for _ in range(l+2)];p,q=dims[0],dims[-1]
        As=[tuple(rng.randrange(1<<j) for _ in range(k)) for k,j in zip(dims,dims[1:])];B=tuple(rng.randrange(1<<q) for _ in range(p));cs=[rng.randrange(3) for _ in range(l)]
        a,b=formula(As,B,dims,cs),exact(As,B,dims,cs)
        assert a==b,(dims,As,B,cs,a,b)
        n+=1
    print('PASS',n,'exact one-singular-diagonal rank comparisons')
