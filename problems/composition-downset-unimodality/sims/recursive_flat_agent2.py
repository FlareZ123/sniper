#!/usr/bin/env python3
"""Exact replay of recursive flat-block class and full two-valued rank equivalence."""
from itertools import product
import random
from functools import lru_cache

def rank(w):
    m=max(w,default=1);f=(1,);nxt=[None]*(m+1);total=0
    for a in reversed(w):
        total+=a
        for j in range(1,a+1):nxt[j]=f
        g=[0]*(total+1);g[0]=1
        for j in range(1,m+1):
            if nxt[j] is not None:
                for i,x in enumerate(nxt[j]):g[i+j]+=x
        f=tuple(g)
    return f

def flat(w):return len(w)<=1 or all(a==1 for a in w)
def split(w,m):
    p=[[]]
    for a in w:
        if a==m:p.append([])
        else:p[-1].append(a)
    return tuple(map(tuple,p))
@lru_cache(None)
def recclass(w):
    if flat(w):return True
    p=[v for v in split(w,max(w)) if not flat(v)]
    return len(p)<=1 and (not p or recclass(p[0]))
def defect(f,M):
    def at(i):return f[i] if 0<=i<len(f) else 0
    return tuple(int(i==0)-at(i)+sum(at(i-j) for j in range(1,M+1)) for i in range(len(f)+M))
def check(w):
    f=rank(w);p=f.index(max(f));m=max(w,default=1)
    assert all(f[i]>=f[i-1] for i in range(1,p+1)),(w,f)
    assert all(f[i]<=f[i-1] for i in range(p+1,len(f))),(w,f)
    for M in (m,m+1,m+4):
        b=defect(f,M);assert all(b[i]>=b[i-1] for i in range(1,p+1)),(w,M,b,p)
def random_member(rng,m,depth):
    if depth==0 or m<=1:return (1,)*rng.randrange(6)
    k=rng.randrange(1,5);v=random_member(rng,m-1,depth-1);j=rng.randrange(k+1);out=[]
    for i in range(k+1):
        if i:out.append(m)
        if i==j:out.extend(v)
        elif rng.randrange(2):out.extend([1]*rng.randrange(6))
        else:out.append(rng.randrange(1,m))
    return tuple(out)
if __name__=='__main__':
    c=allc=0
    for n in range(8):
        for w in product(range(1,5),repeat=n):
            allc+=1
            if recclass(w):check(w);c+=1
    rng=random.Random(212)
    for j in range(1000):
        w=random_member(rng,rng.randrange(2,15),rng.randrange(1,6));assert recclass(w);check(w);c+=1
    equiv=0
    for r in range(2,5):
        for m in range(r+1,7):
            seen={};rev={}
            for n in range(11):
                for w in product((r,m),repeat=n):
                    f=rank(w);a=tuple(sorted(map(len,split(w,m))));b=defect(f,m)
                    K=len(a);N=sum(a)
                    assert len(b)-1==r*N+m*K and b[-1]==1 and b[-2]==N+K
                    assert f not in seen or seen[f]==a,(w,a,seen[f]);seen[f]=a
                    assert a not in rev or rev[a]==f,(w,a,rev[a]);rev[a]=f
                    equiv+=1
    print('PASS',c,'recursive-class hosts (from',allc,'exhaustive words and 1000 seeded members);',equiv,'complete rank-equivalence cases for r>=2')
