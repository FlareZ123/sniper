#!/usr/bin/env python3
"""Literal T/D diagnostics for exact complement-cost amplification."""
from functools import lru_cache
from itertools import combinations
from random import Random

def make(n, edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)
def bits(w):
    while w:
        x=w&-w; yield x.bit_length()-1; w^=x
def connected(a,w):
    if not w:return False
    seen=q=w&-w
    while q:
        x=q&-q;q^=x;new=a[x.bit_length()-1]&w&~seen;seen|=new;q|=new
    return seen==w
def literal_td(a):
    # Exhaustive original single-target T/D, not pair contraction.
    @lru_cache(None)
    def good(w):
        if not w:return True
        for x in bits(w):
            nbr=a[x]&w
            if not nbr:
                if good(w^(1<<x)):return True
            elif not nbr&(nbr-1):
                if good(w^nbr):return True
        return False
    return good
def greedy_td(a,w):
    while w:
        for x in bits(w):
            nbr=a[x]&w
            if not nbr:w^=1<<x;break
            if not nbr&(nbr-1):w^=nbr|(1<<x);break
        else:return False
    return True
def lift(a,t):
    h=len(a);edges=[(u,v) for u in range(h) for v in bits(a[u]) if u<v]
    for i in range(h):
        c=h+i*(t+1);edges.append((i,c));edges.extend((c,c+j) for j in range(1,t+1))
    return make(h*(t+2),edges)
def residual(a,t,w):
    h=len(a);r=w&((1<<h)-1)
    for i in range(h):
        c=h+i*(t+1);leaves=((1<<t)-1)<<(c+1)
        if w&(1<<c) and not w&leaves:r&=~(1<<i)
    return r
def optimum(a,good):
    n=len(a);b=c=n
    for w in range(1,1<<n):
        if good(w):
            s=n-w.bit_count();b=min(b,s)
            if s<c and connected(a,w):c=s
    return b,c
def ztd(a,w):
    while w:
        old=w
        for i in range(len(a)):
            q=a[i]&w
            if not q and (w>>i)&1:w^=1<<i
            elif q and not q&(q-1):w^=q
        if old==w:return False
    return True
def main():
    full_cases=states=optima=0
    for h in range(1,5):
        edge_set=list(combinations(range(h),2))
        for mask in range(1<<len(edge_set)):
            a=make(h,[e for i,e in enumerate(edge_set) if mask>>i&1])
            if not connected(a,(1<<h)-1):continue
            core_good=literal_td(a);k,_=optimum(a,core_good)
            for t in (1,2,3):
                b=lift(a,t)
                if len(b)>16:continue
                exact=literal_td(b)
                for w in range(1<<len(b)):
                    assert exact(w)==core_good(residual(a,t,w))==greedy_td(b,w),(a,t,w)
                    states+=1
                assert optimum(b,exact)==(k,t*k)
                full_cases+=1;optima+=2
    rng=Random(5403972);sampled=0
    for _ in range(1000):
        h=rng.randrange(3,10);edges=[(i,rng.randrange(i)) for i in range(1,h)]
        edges += [(i,j) for i in range(h) for j in range(i) if rng.random()<0.25]
        a=make(h,edges);t=rng.randrange(1,8);b=lift(a,t)
        for j in range(20):
            w=rng.getrandbits(len(b))
            assert greedy_td(b,w)==greedy_td(a,residual(a,t,w));sampled+=1
    a=make(7,[(0,1),(0,5),(0,6),(1,5),(1,6),(2,3),(2,6),(3,4),(3,6),(4,5),(4,6),(5,6)])
    w,c,s=47,35,6
    assert ztd(a,w) and connected(a,c) and not (w&~c&(a[0]|a[1]|a[5]))
    assert a[s]&c and not ztd(a,w|(1<<s))
    assert all(not ztd(a,(w|(1<<s))^(1<<y)) for y in bits(c))
    assert any(ztd(a,(w|(1<<s))^(1<<y)) for y in bits(w&~c))
    print(f'PASS {full_cases} complete lifts; {states} original-state tests; {optima} exact optima; {sampled} random residual checks; ZTD exchange failure')
if __name__=='__main__':main()
