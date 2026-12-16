#!/usr/bin/env python3
"""Generate every irreducible fixed-total B-minor not covered by the analytic center criterion, up to prescribed displacement."""
from math import isqrt, comb, factorial, prod
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import sys

def shapes(d):
    # First column-only index is 0, last index is row-only; positive-height excursion.
    def rec(t,height,area,H,J):
        if height==0:
            yield area,tuple(H),tuple(J);return
        if area+height*(height-1)//2>d:return
        for dh,h,j in [(-1,True,False),(0,False,False),(0,True,True),(1,False,True)]:
            new=height+dh
            if area+new<=d:
                yield from rec(t+1,new,area+new,H+[t]*h,J+[t]*j)
    yield from rec(1,1,1,[],[0])

def smax(H,J):
    C={}
    for i,(h,j) in enumerate(zip(H,J)):
        for x in range(j,h):
            k=x-i
            if k in C:C[k][1]+=1
            else:C[k]=[x,1]
    return sum(min(x,k) for x,k in C.values())

def candidates(d):
    for D,H0,J0 in shapes(d):
        if len(H0)<2:continue
        for t in range(1,5*D):
            H=tuple(x+t for x in H0);J=tuple(x+t for x in J0);S=sum(H);C=sum(J);M=H[-1]
            assert S-C==D and all(j<=h for h,j in zip(H,J))
            if 5*D<=S:break
            K=max(0,D+2*smax(H,J)-2)
            if K<=1:continue
            m=K-1;v=64*M*M*D*m;v=isqrt(v)+(isqrt(v)**2<v)
            a=m*(8+3*M)+v-4*sum(j*(j-1) for j in J);b=4*(S+C)
            n0=max(M,(a+b-1)//b)
            for n in range(M,n0):yield n,H,J,K,D

@lru_cache(None)
def b1(n,h,j):
    if j>h:return 0
    return prod(range(1,2*h,2))*comb(h-1,j-1)*comb(n+j,h+j)

def make(d,out):
    out.mkdir(exist_ok=True,parents=True)
    meta=defaultdict(lambda:[0,0,0,0]);files={};counts=Counter()
    for n,H,J,K,D in candidates(d):
        m=len(H);Draw=2*(n-1)*sum(H)+sum(J)
        bound=factorial(m)*prod(max(b1(n,h,j) for j in J) for h in H)*comb(Draw,min(K,Draw//2))
        bits=bound.bit_length()+1
        a=meta[n];a[0]+=1;a[1]=max(a[1],H[-1]);a[2]=max(a[2],K);a[3]=max(a[3],bits)
        if n not in files:files[n]=open(out/f'{n}.txt','w')
        print(m,K,D,*H,*J,file=files[n]);counts[D]+=1
    for f in files.values():f.close()
    with open(out/'meta.txt','w') as f:
        for n,a in sorted(meta.items()):print(n,*a,file=f)
    print('candidate counts',sorted(counts.items()),'total',sum(counts.values()),flush=True)
    print('maxima n,H,K,b',max(meta),max(a[1] for a in meta.values()),max(a[2] for a in meta.values()),max(a[3] for a in meta.values()),flush=True)

if __name__=='__main__':make(int(sys.argv[1]),Path(sys.argv[2]))
