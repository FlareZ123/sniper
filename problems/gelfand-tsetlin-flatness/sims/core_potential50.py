#!/usr/bin/env python3
"""Exact checks of the positive-core reflection superfactorial invariant."""
from itertools import product, combinations
from math import factorial, prod
from functools import lru_cache

@lru_cache(None)
def sf(h):
    return prod(factorial(j) for j in range(1, h+1))

def height(a):
    return max(a-1,-a)

def size(t):
    p=len(t)
    return p*sum(x*x for x in t)//2+sum(r*x for r,x in enumerate(t))

def potential(t):
    return prod(sf(height(a-b)) for a,b in combinations(t,2))

def charges(t):
    return [1+t[-1]-t[0]]+[a-b for a,b in zip(t,t[1:])]

def reflect(t,i):
    t=list(t)
    if i: t[i-1],t[i]=t[i],t[i-1]
    else: t[0],t[-1]=t[-1]+1,t[0]-1
    return tuple(t)

def verify(t):
    p=len(t); q=size(t); F=potential(t)
    assert sum(t)==0 and q>=0
    assert q==sum(height(a-b)*(height(a-b)+1)//2 for a,b in combinations(t,2))
    ds=charges(t); assert sum(ds)==1
    if q: assert min(ds)<0
    else: assert not any(t)
    Q=sum(x*x for x in t); M=sum(x**4 for x in t)
    # Sharp centered fourth-moment inequality and pair-difference identity.
    assert p*(p-1)*M <= (p*p-3*p+3)*Q*Q
    pair4=sum((a-b)**4 for a,b in combinations(t,2))
    assert pair4==p*M+3*Q*Q
    assert (p-1)*pair4 <= (p*Q)**2
    checks=0
    for i,d in enumerate(ds):
        u=reflect(t,i)
        assert size(u)==q+d and charges(u)[i]==-d
        if d>0: assert potential(u)==F*factorial(d)
        if d<0: assert F==potential(u)*factorial(-d)
        if not d: assert u==t
        checks+=1
    return checks

def sweep(t,cycles=8):
    p=len(t); checks=0
    r=max(i for i,x in enumerate(t) if x==max(t))
    for i in range(r+1,p):
        assert charges(t)[i]>0
        t=reflect(t,i); checks+=1
    assert charges(t)[0]>0
    t=reflect(t,0); checks+=1
    for cycle in range(cycles):
        M=t[0]; others=t[1:]
        assert M>max(others)
        for i in range(1,p):
            assert charges(t)[i]>0
            t=reflect(t,i); checks+=1
        assert charges(t)[0]>0
        t=reflect(t,0); checks+=1
        assert t==(M+1,)+others[1:]+(others[0]-1,)
    return checks

def main():
    N=R=S=0
    for p in range(2,9):
        bound=3 if p<=5 else 2 if p<=7 else 1
        for tail in product(range(-bound,bound+1),repeat=p-1):
            if abs(sum(tail))>bound:continue
            t=tail+(-sum(tail),)
            N+=1;R+=verify(t);S+=sweep(t)
        print(p,N,R,S,flush=True)
    print('PASS',N,'zero-sum vectors;',R,'exact reflections;',S,'positive sweep steps')

if __name__=='__main__':main()
