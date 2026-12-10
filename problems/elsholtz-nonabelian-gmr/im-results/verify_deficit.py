#!/usr/bin/env python3
"""Check exact cyclic-shift support formula and one literal finite-group product."""
from itertools import product
from math import prod

def parameters(r):
    q = r*r
    L = q+2
    X = set(range(1,r+1))
    Y = {(-j*r)%L for j in range(r)}
    assert len(X)==len(Y)==r
    counts=[len(X & {(y+k)%L for y in Y}) for k in range(L)]
    assert counts==[0]+[1]*q+[0], (r,counts)
    M=q**(2*r)
    sizes=[q**(2*r-c) for c in counts]
    S=sum(sizes)
    middle=max(sum(sizes[:-1]),sum(sizes[1:]))
    end=L*q**r
    assert (S,middle)==(3*M,2*M)
    # Exact rational ratio equality without floating point
    assert S**(q+2)*2**(q+1)*L**2 == 3**(q+2)*end**2*middle**(q+1)
    return q,L,X,Y,S,end,middle

def literal(r):
    q,L,X,Y,S,end,middle=parameters(r)
    e=((0,)*L,0)
    t=((0,)*L,1)
    def mul(a,b):
        v,k=a
        w,l=b
        return (tuple((v[j]+w[(j-k)%L])%q for j in range(L)),(k+l)%L)
    def subgroup(Z):
        out=set()
        Z=sorted(Z)
        for vals in product(range(q),repeat=r):
            v=[0]*L
            for j,a in zip(Z,vals): v[j]=a
            out.add((tuple(v),0))
        return out
    H,J=subgroup(X),subgroup(Y)
    B={e,t}
    factors=[H]+[B]*(q+1)+[J]
    def multiply(fs):
        p={e}
        for f in fs: p={mul(a,b) for a in p for b in f}
        return p
    full=multiply(factors)
    maxima=[max(len(multiply(factors[:i]+[{a}]+factors[i+1:]))
                for a in f) for i,f in enumerate(factors)]
    assert len(full)==S
    assert maxima==[end]+[middle]*(q+1)+[end]
    print("literal r",r,"S",S,"N_i",maxima)

if __name__=="__main__":
    for r in range(2,65): parameters(r)
    literal(2)
    q,L,X,Y,S,end,middle=parameters(64)
    assert 3**(q+1)>2**(q+1)*L**2*q**128
    assert S**(q+1)>end**2*middle**(q+1)
    print("r=64: exponent N-2 violated; all exact checks PASS")
