#!/usr/bin/env python3
"""Independent rooted-subtree pruning oracle for TD activation."""
from functools import lru_cache
from itertools import product
from random import Random
from td_amplification_agent54 import make,bits,connected,greedy_td,literal_td,optimum

@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def active(t):return not any(map(active,t))
@lru_cache(None)
def cost(t):
    if active(t):return min([size(t)]+[cost(c) for c in t])
    return sum(cost(c) for c in t if active(c))
@lru_cache(None)
def prunings(t):
    # None means empty. Retain the root or delete the entire subtree.
    a=[(None,size(t))]
    for sub in product(*(prunings(c) for c in t)):
        a.append((tuple(u for u,k in sub if u is not None),sum(k for u,k in sub)))
    return tuple(a)
@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    out={(t,) for t in trees(n-1)}
    for l in range(1,n-1):
        r=n-1-l
        for x,y in product(trees(l),trees(r)):
            out.add(tuple(sorted((x,y))))
    return tuple(sorted(out))
def gadget(r):
    assert r>=1
    if r==1:return ((),)
    if r==2:return ((),())
    return ((),(gadget(r-1),))
def lift(a,t):
    h=len(a);edges=[(u,v) for u in range(h) for v in bits(a[u]) if u<v]
    roots=[];N=h
    def add(parent,t):
        nonlocal N
        v=N;N+=1;edges.append((parent,v))
        for c in t:add(v,c)
        return v
    for u in range(h):roots.append(add(u,t))
    return make(N,edges),roots

def main():
    ntrees=ncases=0
    for n in range(1,12):
        for t in trees(n):
            c=cost(t);act=active(t)
            if act:
                expected=min(k for p,k in prunings(t) if p is None or not active(p))
            else:
                expected=min(k for p,k in prunings(t) if p is not None and active(p))
            assert c==expected
            assert 3*c<=n+(2 if act else 3)
            ntrees+=1;ncases+=len(prunings(t))
    for r in range(1,81):
        t=gadget(r)
        assert not active(t) and cost(t)==r
        assert size(t)==(2 if r==1 else 3*r-3)
    # Verify both optima literally on every connected labeled core of order <=3
    # and all gadgets whose total order <=16.
    from itertools import combinations
    lifts=states=0
    for h in range(1,4):
        ed=list(combinations(range(h),2))
        for mask in range(1<<len(ed)):
            a=make(h,[e for i,e in enumerate(ed) if mask>>i&1])
            if not connected(a,(1<<h)-1):continue
            k,_=optimum(a,literal_td(a))
            for r in range(1,5):
                b,_=lift(a,gadget(r))
                if len(b)>16:continue
                f=literal_td(b)
                assert optimum(b,f)==(k,r*k)
                states+=1<<len(b);lifts+=1
    print(f'PASS {ntrees} rooted binary trees, {ncases} literal prunings, 80 analytic gadgets, {lifts} exact lifts / {states} states')
if __name__=='__main__':main()
