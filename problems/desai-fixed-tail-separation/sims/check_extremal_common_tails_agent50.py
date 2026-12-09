#!/usr/bin/env python3
"""Exact diagnostics for common-tail likelihood extremizers.
Uses only rational arithmetic. The analytic proof handles unbounded C.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache

@lru_cache(None)
def partitions(n,lo=2):
    if n==0: return ((),)
    if n<lo: return ()
    return tuple((l,)+q for l in range(lo,n+1) for q in partitions(n-l,l))

def parity(p): return sum(l%2==0 for l in p)%2

def upper(n,p):
    for r in ([(),(4,)] if n%2==0 else [(3,),(5,)]):
        rem=n-sum(r)
        if rem>=0 and rem%2==0:
            q=r+(2,)*(rem//2)
            if parity(q)==p: return tuple(sorted(q))
    return None

def odd_candidates(n):
    return [tuple(sorted(r+(3,)*((n-sum(r))//3)))
            for r in [(),(5,),(7,),(5,5)] if n>=sum(r) and (n-sum(r))%3==0]

def lower(n,p):
    if p==0:
        return [(2,2)] if n==4 else odd_candidates(n)
    return [tuple(sorted((l,)+r)) for l in (2,4,6,8) for r in odd_candidates(n-l)]

# Use t=(1-y)/(1+y), and remove common positive derivative factor.
# For fixed mass the signed difference of these corrections has exactly the
# same sign as the difference of the logarithmic derivatives.
@lru_cache(None)
def corr(l,t):
    z=t**l
    return l*z/(1-z) if l%2==0 else -l*z/(1+z)

def score(p,t): return sum((corr(l,t) for l in p),Q(0))

def reduction(q,high):
    q=list(q)
    def move(a,b):
        r=q.copy()
        for l in a:
            if l not in r:return None
            r.remove(l)
        return tuple(sorted(r+list(b)))
    if high:
        for l in q:
            if l>=6 and l%2==0 or l>=7 and l%2==1:
                return move((l,),(l-4,2,2))
        moves=[((4,4),(2,2,2,2)),((3,5),(2,2,2,2)),((5,5),(3,3,2,2)),((3,3),(4,2)),((3,4),(5,2)),((4,5),(3,2,2,2))]
    else:
        ev=[l for l in q if l%2==0]; od=[l for l in q if l%2]
        if len(ev)>=2:
            a,b=ev[:2] if ev[-1]==2 else (ev[0],ev[-1])
            if a+b>=6:return move((a,b),(3,a+b-3))
            if od:return move((2,2,od[0]),(od[0]+4,))
            if len(ev)>=3:return move((2,2,2),(6,))
        for l in ev:
            if l>=10:return move((l,),(l-6,3,3))
        for l in od:
            if l>=9:return move((l,),(l-6,3,3))
        moves=[((5,7),(3,3,3,3)),((7,7),(3,3,3,5)),((5,5,5),(3,3,3,3,3))]
    for a,b in moves:
        r=move(a,b)
        if r is not None:return r
    return None

def main():
    ts=tuple(Q(i,j) for j in (7,11) for i in range(1,j))
    checked=steps=signs=0
    for n in range(31):
        for p in partitions(n):
            e=parity(p); u=upper(n,e); low=lower(n,e)
            assert u is not None and low, (n,p,e,u,low)
            for high in (False,True):
                cur=p; seen={cur}
                while (r:=reduction(cur,high)) is not None:
                    assert r not in seen and sum(r)==n and parity(r)==e
                    for t in ts:
                        delta=score(r,t)-score(cur,t)
                        assert delta>0 if high else delta<0,(cur,r,t,high,delta)
                        signs+=1
                    seen.add(r);cur=r;steps+=1
                assert cur==u if high else cur in low,(p,cur,u,low)
            checked+=1
    print(f'PASS {checked} tails through C=30; {steps} local reductions; {signs} exact strict comparisons')
    # Crossings between the two lower canonical odd alternatives really occur.
    a=(3,7);b=(5,5)
    assert score(a,Q(1,10))<score(b,Q(1,10))
    assert score(a,Q(9,10))>score(b,Q(9,10))
    print('PASS lower envelope need not have a single likelihood-minimal tail: (3,7) vs (5,5)')

if __name__=='__main__':main()
