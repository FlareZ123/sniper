#!/usr/bin/env python3
"""Independent finite diagnostics for fixed-lucky-support and synchronization lemmas.
No finite search is used as the proof of the asymptotic statements.
"""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations
from math import comb


def place(n, mask, p, right, lucky=False):
    if not mask >> p & 1:
        return mask | (1 << p) if lucky and right else None
    step = 1 if right else -1
    q = p + step
    while 0 <= q < n and mask >> q & 1:
        q += step
    return mask | (1 << q) if 0 <= q < n else None


def mask2(s):
    l,a,b,r=s
    return ((1 << (a-l+1))-1)<<l | ((1 << (r-b+1))-1)<<b


def step2(n,s,p,d):
    l,a,b,r=s
    if l<=p<=a:
        return (l,a+1,b,r) if d else (l-1,a,b,r) if l else None
    if b<=p<=r:
        return (l,a,b,r+1) if d and r+1<n else (l,a,b-1,r) if not d else None
    return None


def states(n):
    return [(l,a,b,r) for l in range(n) for a in range(l,n)
            for b in range(a+2,n) for r in range(b,n)]


def counts(n,word):
    @lru_cache(None)
    def go(t,mask,k):
        if t==n: return int(k<=2)
        p=word[t]; free=not (mask>>p & 1)
        if free and k==2: return 0
        return sum(go(t+1,q,k+free) for d in (False,True)
                   if (q:=place(n,mask,p,d,True)) is not None)
    return go(0,0,0)


def check():
    literal=sync=groups=0
    for n in range(3,10):
        ss=states(n)
        for s in ss:
            for p,d in product(range(n),(False,True)):
                x=step2(n,s,p,d); y=place(n,mask2(s),p,d)
                assert (None if x is None else mask2(x))==y
                literal+=1
        for s in ss:
            l,a,b,r=s
            for delta in range(1,b-a-1):
                t=(l+delta,a+delta,b,r)
                for p,d in product(range(n),(False,True)):
                    u,v=step2(n,s,p,d),step2(n,t,p,d)
                    if u is None or v is None: continue
                    assert v==(u[0]+delta,u[1]+delta,u[2],u[3])
                    assert not (u[1]+1==u[2] and v[1]+1==v[2])
                    sync+=1
        if n>7: continue
        for b in range(1,n):
            for length in range(1,b+1):
                fam=[((l,l+length-1,b,b),mask2((l,l+length-1,b,b)))
                     for l in range(b-length+1)]
                m=n-length-1
                @lru_cache(None)
                def finish(mask,w):
                    if not w:return 1
                    return sum(finish(q,w[1:]) for d in (False,True)
                               if (q:=place(n,mask,w[0],d)) is not None)
                bound=sum((1<<j)*comb(m-j,(m-j)//2) for j in range(m+1))
                for w in product(range(n),repeat=m):
                    val=sum(finish(mask,w) for _,mask in fam)
                    assert val<=bound
                    groups+=1
                finish.cache_clear()
    print('literal two-component transitions',literal,'synchronized live pairs',sync,
          'fixed-word suffix averaging instances',groups,flush=True)
    for n in range(1,7):
        best=0; ws=0; histogram=Counter()
        for w in product(range(n),repeat=n):
            x=counts(n,w);histogram[x]+=1
            if x>best:best=x;ws=1
            elif x==best:ws+=1
        print('n',n,'words',n**n,'max <=2 lucky',best,'attainers',ws,flush=True)


if __name__=='__main__':check()
