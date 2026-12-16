#!/usr/bin/env python3
"""Exact scalar tests for the one-layer zero-direction nonzero-target proof."""
from math import gcd,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def full(k,e,s):
    n=max(0,(k-s)//e+1)
    return n*(k+1-s)-e*n*(n-1)//2

def cut(p,k,e,s):return full(k,e,s)-sum(k+1-i for i in range(p,k+1,p) if i%e==s)

def check(p,e,k):
    r=k-p
    M=(r*(r+1)//2-(r==p))%p
    if e>=5:
        pairs=[(1,2),(e-2,e-1)]
        if e>=7:pairs.append(((e-1)//2,(e+1)//2))
        if e>k:pairs=[(1,2)]
        if e!=5 or r<p:
            pairs=[(a,b) for a,b in pairs if all(i%e not in (a,b) for i in range(p,k+1,p))]
            assert pairs
            a,b=pairs[0]
            delta=cut(p,k,e,a)-cut(p,k,e,b)
            assert 0<delta<p
        else:
            delta=full(k,e,1)-full(k,e,2)
            assert delta==(k+4)//5
            assert (cut(p,k,e,1)-cut(p,k,e,2))%p
    else:
        assert e==3 and p>=5
        h,s=divmod(k,3);delta=h+(s>0)
        assert full(k,3,1)-full(k,3,2)==delta
        x=cut(p,k,3,1)%p;y=cut(p,k,3,2)%p
        if x==y:
            assert r<p and p%3==1
            assert (s==0 and 2*r+3==p) or (s==1 and 2*r+1==p)
            assert x not in (0,M)
            assert (8*y)%p==(1 if s==0 else -3)%p
            assert (8*M)%p==(3 if s==0 else -1)%p
    return 1

if __name__=='__main__':
    ct=[0]*3
    for p in range(3,202,2):
        if not prime(p):continue
        for k in range(p+1,2*p+1):
            for e in range(3,2*p+14,2):
                if gcd(e,p)!=1:continue
                ct[min(2,(e-3)//2)]+=check(p,e,k)
    print('Exact profiles e=3, e=5, e>=7:',ct)

def primary_profiles():
    from itertools import product
    from high_prime_fiber81 import add,mul
    profiles=0
    for ds,p in [((9,),3),((3,3),3),((27,),3),((5,5),5),((25,),5),((49,),7),((7,7),7),((9,3),3)]:
        A=list(product(*(range(d) for d in ds)));E=list(product(range(p),repeat=len(ds)))
        z=(0,)*len(ds);aidx={x:i for i,x in enumerate(A)};eidx={x:i for i,x in enumerate(E)}
        es=(p,)*len(ds);proj=lambda x:tuple(a%p for a in x)
        for b in A[1:]:
            bq=proj(b)
            for k in range(p+1,2*p+1):
                r=k-p
                low=[[0]*len(E) for _ in E]
                for i in range(1,r+1):
                    for j in range(r-i+1):
                        jb=mul(j,bq,es)
                        for v in E:low[eidx[add(mul(i,v,es),jb,es)]][eidx[v]]+=1
                for q in range(3,k,2):
                    if q==p or not prime(q):continue
                    if k>(len(A)*q-3)//2:continue
                    raw=[[0]*len(A) for _ in A];allraw=[[0]*len(A) for _ in A]
                    for i in range(1,k+1):
                        for j in range(k-i+1):
                            jb=mul(j,b,ds)
                            for v in A:
                                t=aidx[add(mul(i,v,ds),jb,ds)];u=aidx[v]
                                allraw[t][u]+=1
                                if i%q==0:raw[t][u]+=1
                    for t in A:
                        L=low[eidx[proj(t)]];co=len(E)//p;d=aidx[t]
                        correction=[co*L[eidx[proj(v)]] for v in A]
                        vals={raw[d][u]-correction[u] for u in range(len(A))}
                        if len(vals)==1:
                            assert len({allraw[d][u]-correction[u] for u,v in enumerate(A) if v not in (z,b)})>1,(ds,p,q,k,b,t)
                        profiles+=1
    return profiles

if __name__=='__main__':print('Nonprime active primary exact raw profiles:',primary_profiles())
