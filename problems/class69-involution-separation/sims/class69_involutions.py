#!/usr/bin/env python3
"""Exact Class 69 high-count fibers on permutations and involutions."""
from collections import Counter
from itertools import permutations
import argparse
P,Q=177,114

def involutions(n):
    p=[-1]*n
    def rec(mask):
        if not mask:
            yield tuple(p);return
        b=mask&-mask;i=b.bit_length()-1;rest=mask^b;p[i]=i
        yield from rec(rest)
        while rest:
            c=rest&-rest;j=c.bit_length()-1;rest^=c;p[i]=j;p[j]=i
            yield from rec(mask^b^c)
    yield from rec((1<<n)-1)

def count(p,mask):
    return sum(v<w and all(not(mask>>(int(x>i)+int(x>j)+3*(int(y>v)+int(y>w)))&1)
       for x,y in enumerate(p) if x not in (i,j))
       for i,v in enumerate(p) for j,w in enumerate(p) if i<j)

def fast(p):
    n=len(p);a=b=0;cur=n
    for i,v in enumerate(p):
        if v<cur:
            cur=v;cand=[w for w in p[i+1:] if w>v]
            if cand and cand[0]==min(cand):a+=1
    for j,w in enumerate(p):
        i=next((i for i in range(j-1,-1,-1) if p[i]<w),-1)
        if i>=0 and all(v<w for v in p[:i]) and all(p[x]<=p[i] or p[x]>=w for x in range(i+1,n)):
            b+=1
    return a,b

def fibers(n):
    # Construct using one-based values, then normalize to zero-based.
    rawP=[(n,*range(n-2,0,-1),n-1),( *range(n-1,1,-1),n,1)]
    for B in range(2,n):
        for j in range(n-B+1,n):
            v=list(range(n-1,0,-1));v.remove(B);v.insert(j-1,B)
            rawP.append((*v,n))
    for C in range(2,n-1):rawP.append((*range(n-1,C,-1),n,*range(C-1,0,-1),C))
    rawQ=[(*range(1,r),*range(r+1,s+1),r,*range(s+1,n+1)) for r in range(1,n) for s in range(r+1,n+1)]
    return tuple({tuple(v-1 for v in p) for p in raw} for raw in (rawP,rawQ))

def isinv(p):return all(p[p[i]]==i for i in range(len(p)))

def check(n,source,restrict):
    got=[set(),set()];N=0
    for p in source:
        a,b=fast(p);N+=1
        if n<=7:assert (a,b)==(count(p,P),count(p,Q)),p
        if a==n-2:got[0].add(p)
        if b==n-2:got[1].add(p)
    want=fibers(n)
    if restrict:want=tuple({p for p in F if isinv(p)} for F in want)
    assert tuple(got)==want
    assert tuple(map(len,got))==((n//2,n-1) if restrict else (n*(n-1)//2,)*2)
    print(n,'I' if restrict else 'S',N,*(len(F) for F in got),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--all',type=int,default=8);p.add_argument('--involutions',type=int,default=12);a=p.parse_args()
    for n in range(3,a.all+1):check(n,permutations(range(n)),False)
    for n in range(3,a.involutions+1):check(n,involutions(n),True)
    for n in (20,31,50,100):
        pp,qq=fibers(n);assert len(pp)==len(qq)==n*(n-1)//2
        for f,mask in ((pp,0),(qq,1)):
            v=[p for p in f if isinv(p)];assert len(v)==(n//2 if mask==0 else n-1)
            assert all(fast(p)[mask]==n-2 for p in v)
    print('All exact fiber checks passed.')
