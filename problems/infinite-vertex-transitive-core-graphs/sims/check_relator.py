#!/usr/bin/env python3
"""Explicit even-degree core relator construction and independent finite checks.
Positive integers encode generators, negative integers their inverses.
The mathematical proof is uniform; this program only illustrates instances.
"""
from itertools import combinations

def parameters(n):
    if n < 2: raise ValueError('at least two free generators')
    other = [i for j in range(2,n+1) for i in (j,-j)]
    required = [(1,(-s,t)) for s,t in combinations(other,2)]
    required += [(sign,(t,)) for sign in (1,-1) for t in other]
    return required

def relator(n,p):
    blocks = parameters(n)
    t = len(blocks)
    h = sum(len(w)-1 for _,w in blocks)
    k = max(30,2*t+2)
    def low(k): return k*(k+3)//2+h
    while p > low(k)+2*(k-t): k+=1
    if not (p%2 and p>=low(k)):
        raise ValueError('need odd p at least '+str(low(max(30,2*t+2))))
    remaining = p-low(k)
    for _ in range(k-t):
        extra=min(remaining,2); remaining-=extra
        blocks.append((1,(2,)*(1+extra)))
    assert remaining==0
    return tuple(x for j,(sign,w) in enumerate(blocks,1) for x in (sign,)*j+w)

def check(n,p):
    w=relator(n,p); assert len(w)==p
    assert all(x!=-y for x,y in zip(w,w[1:]+w[:1]))
    corners={frozenset((-x,y)) for x,y in zip(w,w[1:]+w[:1])}
    target={frozenset((x,y)) for x,y in combinations([i for j in range(1,n+1) for i in (j,-j)],2)}
    assert corners==target
    rev=tuple(-x for x in reversed(w))
    # Compare cyclic words by sorting rotations: max common prefix occurs
    # between adjacent sorted strings. This also detects proper powers.
    rotations=sorted(x[i:]+x[:i] for x in (w,rev) for i in range(p))
    maxpiece=0
    for a,b in zip(rotations,rotations[1:]):
        z=next((i for i,(x,y) in enumerate(zip(a,b)) if x!=y),p)
        maxpiece=max(maxpiece,z)
    assert 6*maxpiece<p
    return len(corners),maxpiece

if __name__=='__main__':
    for n in range(2,7):
        b=parameters(n); t=len(b); k=max(30,2*t+2); p=k*(k+3)//2+sum(len(w)-1 for _,w in b)
        p+=1-p%2
        # Only run full rotations for small instances (quadratic memory).
        if p<=3000:
            for q in (p,p+2,p+20):
                c,m=check(n,q)
                print(f'degree={2*n}, girth={q}, corners={c}, maxpiece={m}')
        # Check all odd lengths near the interval junction by direct generation.
        for q in range(p,p+3*k,2):
            w=relator(n,q)
            assert len(w)==q and all(x!=-y for x,y in zip(w,w[1:]+w[:1]))
    print('PASS')
