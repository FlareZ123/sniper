#!/usr/bin/env python3
"""Independent literal double-cover diagnostic, not residue compression."""
from math import gcd
from random import Random

def threshold(a,b,s):
    if s<b-1 or gcd(a+1,b)!=1: return None
    if s>=a-1: return 1
    k,u=divmod(a-1-s,b)
    return 2*k+(1 if u==0 else 2 if u==1 else 3)

def literal(a,b,s,p):
    N=(a+1)*s+b*p
    par=list(range(2*N+2));size=[1]*(2*N+2)
    def root(x):
        while par[x]!=x:
            par[x]=par[par[x]];x=par[x]
        return x
    for i in range(s+1):
        for j in range(s+1):
            for l in range(p+1):
                x=root(i+a*j+b*l);y=root(N+1+a*i+j+b*l)
                if x!=y:
                    if size[x]>size[y]:x,y=y,x
                    par[x]=y;size[y]+=size[x]
    return all(root(k)==root(N+1+k) for k in range(N+1))

def check():
    n=0
    for a in range(3,27):
        for b in range(2,a):
            for s in range(1,a+2):
                p=threshold(a,b,s)
                for pp in ({1,3} if p is None else {1,max(1,p-1),p,p+1}):
                    assert literal(a,b,s,pp)==(p is not None and pp>=p),(a,b,s,pp,p)
                    n+=1
    rng=Random(81202612071249)
    for _ in range(160):
        a=rng.randrange(3,85);b=rng.randrange(2,a);s=rng.randrange(1,a+8)
        p=threshold(a,b,s);pp=rng.randrange(1,12) if p is None else rng.choice([max(1,p-1),p,p+1])
        assert literal(a,b,s,pp)==(p is not None and pp>=p),(a,b,s,pp,p)
    print(f'PASS {n} exhaustive boundary decisions, 160 seeded larger decisions')
if __name__=='__main__':check()
