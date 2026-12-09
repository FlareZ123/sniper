#!/usr/bin/env python3
"""Exact replay of two-part defect LC and maximum-split unimodality."""
from functools import lru_cache
from itertools import product
import random

def lc(f):
    return all(f[i]*f[i] >= f[i-1]*f[i+1] for i in range(1,len(f)-1))

def unimodal(f):
    p=f.index(max(f))
    return all(f[i-1]<=f[i] for i in range(1,p+1)) and all(f[i-1]>=f[i] for i in range(p+1,len(f)))

def good_pair(a,b):
    a,b=sorted((a,b))
    return a==b or (b==a+1 and a<=4) or (b>=a+2 and a*(a-1)//2+(b-a-1)*(a+1)<=(a+1)*(a+2))

@lru_cache(maxsize=16384)
def F(w):
    f=[0]*(sum(w)+1);f[0]=1
    for j in range(1,max(w,default=0)+1):
        i=next(i for i,t in enumerate(w) if t>=j)
        for k,x in enumerate(F(w[i+1:])): f[k+j]+=x
    return tuple(f)

def B(f,m):
    b=[0]*(len(f)+m);b[0]=1
    for n,x in enumerate(f):
        b[n]-=x
        for j in range(1,m+1):b[n+j]+=x
    return tuple(b)

def flat(w):return len(w)<=1 or max(w,default=0)<=1

def member(w):
    if flat(w):return True
    m=max(w);parts=[[]]
    for t in w:
        if t==m:parts.append([])
        else:parts[-1].append(t)
    nonflat=[tuple(t) for t in parts if not flat(t)]
    if len(nonflat)<=1:return not nonflat or member(nonflat[0])
    exceptions=[t for t in nonflat if len(t)!=2 or not good_pair(*t)]
    if not exceptions:return True
    if len(exceptions)>1:return False
    t=exceptions[0]
    return member(t) and lc(B(F(t),m))

def check(w):
    f=F(w);assert unimodal(f),(w,f)
    p=f.index(max(f))
    for m in {max(2,max(w,default=0)),max(2,max(w,default=0))+3}:
        b=B(f,m);assert min(b)>=0
        assert all(b[i-1]<=b[i] for i in range(1,p+1)),(w,p,b)

def test():
    total=0
    for m in range(2,61):
        for a in range(1,m):
            for b in range(a,m):
                f=F((a,b));d=B(f,m)
                assert lc(d)==good_pair(a,b),(m,a,b,d)
                assert unimodal(f)
                p=f.index(max(f))
                assert all(0<=f[i-1]-f[i]<=1 for i in range(p+1,len(f)))
                assert all(d[i-1]<=d[i] for i in range(1,p+1))
                total+=1
    print('pair classification:',total,'PASS',flush=True)
    total=0
    for n in range(8):
        for w in product(range(1,5),repeat=n):
            if member(w):check(w);total+=1
    print('recursive exhaustive hosts:',total,'PASS',flush=True)
    rng=random.Random(1414);total=0
    for _ in range(1200):
        m=rng.randrange(3,25);blocks=[]
        for _ in range(rng.randrange(2,12)):
            t=rng.randrange(4)
            if t==0:b=[]
            elif t==1:b=[rng.randrange(1,m)]
            elif t==2:b=[1]*rng.randrange(1,6)
            else:
                while True:
                    a,b=rng.randrange(1,m),rng.randrange(1,m)
                    if good_pair(a,b):break
                b=[a,b]
            blocks.append(b)
        w=tuple(t for i,block in enumerate(blocks) for t in ([m] if i else [])+block)
        assert member(w);check(w);total+=1
    print('seeded max-separated hosts:',total,'PASS',flush=True)

if __name__=='__main__':test()
