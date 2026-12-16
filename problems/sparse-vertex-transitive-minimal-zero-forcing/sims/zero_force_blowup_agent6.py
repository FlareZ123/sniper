#!/usr/bin/env python3
"""Exact small-graph checks for the independent blowup/skew forcing theorem.
Pure Python; deterministic seed; no network or optional dependencies.
"""
from collections import Counter
from itertools import combinations
from math import gcd
from random import Random


def neighbors(n, edges):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a


def blowup(a, sizes):
    groups=[]
    offset=0
    for t in sizes:
        groups.append(((1<<t)-1)<<offset)
        offset+=t
    b=[]
    for i, t in enumerate(sizes):
        adj=sum(groups[j] for j in range(len(a)) if a[i]>>j&1)
        b.extend([adj]*t)
    return b,groups


def closures(a, skew=False):
    n=len(a)
    allmask=(1<<n)-1
    cl=[0]*(1<<n)
    for s in range(allmask,-1,-1):
        w=allmask^s
        for i,row in enumerate(a):
            if not skew and not (s>>i&1):
                continue
            q=row&w
            if q and not q&(q-1):
                cl[s]=cl[s|q]
                break
        else:
            cl[s]=s
    return cl


def minimal_hist(a, skew=False):
    cl=closures(a,skew)
    allmask=len(cl)-1
    h=Counter()
    for s,c in enumerate(cl):
        if c!=allmask: continue
        d=s
        while d:
            bit=d&-d
            if cl[s^bit]==allmask: break
            d-=bit
        else:
            h[s.bit_count()]+=1
    return h,cl


def compare(a,sizes):
    b,groups=blowup(a,sizes)
    h,cl=minimal_hist(b)
    sh,scl=minimal_hist(a,True)
    pred=Counter()
    n=len(a); allmask=(1<<n)-1
    for s,c in enumerate(scl):
        if c!=allmask: continue
        if any(scl[s^(1<<i)]==allmask for i in range(n) if s>>i&1): continue
        mul=1
        for i,t in enumerate(sizes):
            if not s>>i&1:mul*=t
        pred[sum(t-1 for t in sizes)+s.bit_count()]+=mul
    assert h==pred,(a,sizes,h,pred)
    for s,c in enumerate(cl):
        whites=[(g&~s).bit_count() for g in groups]
        if max(whites)>1:
            assert c!=len(cl)-1
            continue
        d=sum(1<<i for i,k in enumerate(whites) if not k)
        q=scl[d]
        lift=s
        for i,g in enumerate(groups):
            if q>>i&1: lift|=g
        assert c==lift,(a,sizes,s,c,lift)
    return len(cl),sum(h.values())


def main():
    cases=subsets=minsets=0
    for m in range(3,10):
        for t in range(2,4):
            if m*t>18:continue
            a=neighbors(m,[(i,(i+1)%m) for i in range(m)])
            s,k=compare(a,[t]*m)
            g=gcd(m,2)
            h,_=minimal_hist(blowup(a,[t]*m)[0])
            assert h=={m*(t-1)+g:(m//g)**g*t**(m-g)}
            cases+=1;subsets+=s;minsets+=k
    for n in range(1,5):
        ed=list(combinations(range(n),2))
        for mask in range(1<<len(ed)):
            a=neighbors(n,[e for j,e in enumerate(ed) if mask>>j&1])
            for sizes in ([2]*n,[2+(i%2) for i in range(n)]):
                s,k=compare(a,sizes)
                cases+=1;subsets+=s;minsets+=k
    rng=Random(60146)
    for _ in range(100):
        n=rng.randrange(2,7)
        a=neighbors(n,[e for e in combinations(range(n),2) if rng.random()<0.45])
        sizes=[rng.randrange(2,4) for _ in range(n)]
        s,k=compare(a,sizes)
        cases+=1;subsets+=s;minsets+=k
    print(f'PASS: {cases} cases, {subsets} actual seeds, {minsets} minimal sets.')

if __name__=='__main__':main()
