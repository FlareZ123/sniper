#!/usr/bin/env python3
"""Literal-word replay of suffix increment and strong LC, for arbitrary allowed sets."""
from collections import Counter
from functools import lru_cache
from itertools import product
import random

@lru_cache(None)
def profiles(w, A):
    words = {()}
    for mask in w:
        words |= {u+(a,) for u in words for a in range(A) if mask >> a & 1}
    out = [Counter() for _ in range(len(w)+1)]
    for u in words:
        out[len(u)][tuple(u.count(a) for a in range(A))] += 1
    return tuple(out)

ZERO = Counter()
def at(p,k): return p[k] if k<len(p) else ZERO

def mul(p,q):
    r=Counter()
    for a,c in p.items():
        for b,d in q.items():
            r[tuple(x+y for x,y in zip(a,b))] += c*d
    return r

def dominates(p,q):
    return all(p[a]>=v for a,v in q.items())

def check(w,A):
    n=len(w)
    prof=[profiles(w[i:],A) for i in range(n+1)]+[()]
    p=prof[0]
    count=0
    for i in range(n):
        for j in range(i+1,n+1):
            for v in prof:
                ej=at(p,j)-at(v,j);ei=at(p,i)-at(v,i)
                for s in prof:
                    assert dominates(mul(ej,at(s,i)),mul(ei,at(s,j))), (w,A,i,j,v,s)
                    count+=1
    lc=0
    for i in range(1,n):
        for j in range(i,n):
            assert dominates(mul(at(p,i),at(p,j)),mul(at(p,i-1),at(p,j+1))), (w,A,i,j)
            lc+=1
    return count,lc

def main():
    rng=random.Random(20261202)
    N=inc=lc=0
    for A,L in [(2,4),(3,3)]:
        for n in range(L+1):
            for w in product(range(1<<A),repeat=n):
                x,y=check(w,A);N+=1;inc+=x;lc+=y
    for A in [2,3,4]:
        for _ in range(50):
            n=rng.randrange(4,8)
            w=tuple(rng.randrange(1<<A) for _ in range(n))
            x,y=check(w,A);N+=1;inc+=x;lc+=y
    print(f'PASS: {N} hosts; {inc} increment inequalities; {lc} strong LC inequalities')
    p=profiles((1,1,3,1,1),2);q=profiles((1,1,1,1),2)
    assert [sum(t.values()) for t in p]==[1,2,3,4,3,2]
    assert [sum(t.values()) for t in q]==[1,1,1,1,1]

if __name__=='__main__':main()
