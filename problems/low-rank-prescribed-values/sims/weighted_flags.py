"""Exact sufficient affine-flag certificate scheme; Python 3.8+.

Run: python weighted_flags.py 5 7 11 13 17 19
Each positive witness is a path of affine maps in F_p, checked by replay.
Negative entries exclude only this sufficient flag scheme, not all matrices.
"""
from collections import deque
from itertools import combinations
from math import comb
from coverage import prime, subgroup


def canon(S,p):
    return min(tuple(sorted(t*pow(x,-1,p)%p for t in S)) for x in S if x)


def verify_path(p,T,k,path,d):
    flags=[{0} for _ in range(k)]
    x=0
    for a,b in path:
        assert 1<=a<p and 0<=b<p
        flags=[{0}]+[flags[j]|{(a*t+b)%p for t in flags[j-1]}
                    for j in range(1,k)]
        assert flags[-1]<=set(T)
        x=(a*x+b)%p
    assert x==d


def attainable(p,T,k):
    T=tuple(T); ts=set(T); n=len(T)
    ind={x:i for i,x in enumerate(T)}; z=ind[0]
    maps=[]
    for a in range(1,p):
        for b in T:
            vals=[1<<ind[(a*t+b)%p] if (a*t+b)%p in ts else -1
                  for t in T]
            im=[0]*(1<<n)
            for s in range(1,1<<n):
                c=s&-s
                v=vals[c.bit_length()-1];old=im[s-c]
                im[s]=old|v if old>=0 and v>=0 else -1
            maps.append((a,b,im))
    start=(1<<z,)*(k-1)+(0,)
    seen={start:None}; queue=deque([start]); ds={}
    while queue:
        s=queue.popleft();d=s[-1]
        if d not in ds: ds[d]=s
        if len(ds)==p: break
        for a,b,im in maps:
            if im[s[-3] if k>=3 else 1<<z]<0:continue
            v=tuple(s[j]|im[s[j-1] if j else 1<<z]
                    for j in range(k-1))+((a*d+b)%p,)
            if v not in seen:
                seen[v]=(s,(a,b))
                queue.append(v)
    paths={}
    for d,s in ds.items():
        seq=[]
        while seen[s] is not None:
            s,m=seen[s];seq.append(m)
        path=seq[::-1]
        verify_path(p,T,k,path,d)
        paths[d]=path
    return paths,len(seen)


def coverage(p,k):
    shapes={}
    for rest in combinations(range(2,p),k-2):
        T=(0,1)+rest
        if canon(T,p)!=T:continue
        shapes[T]=attainable(p,T,k)
    allL={}
    for T,(paths,_) in shapes.items():
        for d in set(paths)-set(T):
            L=[(t-d)%p for t in T]
            for x in L:
                C=tuple(sorted(t*pow(x,-1,p)%p for t in L))
                allL[C]=(T,d,paths[d])
    return allL,shapes


def moore_coverage(p,k):
    """Integer-lift criterion from Moore exact-lifts proof."""
    families={}
    for rho in range(1,p):
        H=subgroup(rho,p)
        T=[0]
        for j in range(1,k):
            T.append((T[-1]+pow(rho,j-1,p))%p)
        D={(u-1)*pow(rho-1,-1,p)%p for u in H} if rho!=1 else set(range(p))
        Ta=[0]+[pow(rho,j,p) for j in range(k-1)]
        for S,Ds,kind in [(set(T),D,'P'),(set(Ta),H,'A')]:
            if len(S)!=k:continue
            for d in Ds-S:
                L={(t-d)%p for t in S}
                for x in L:
                    C=tuple(sorted(t*pow(x,-1,p)%p for t in L))
                    families[C]=(kind,rho,d)
    return families


if __name__=='__main__':
    import sys
    for p in list(map(int,sys.argv[1:])) or [5,7,11,13,17,19]:
        assert prime(p)
        for k in range(3,min(p,7)):
            cov,shapes=coverage(p,k)
            moore=moore_coverage(p,k)
            assert set(moore)<=set(cov)
            total=comb(p-2,k-1)
            missing={canon((1,)+T,p) for T in combinations(range(2,p),k-1)
                     if (1,)+T not in cov}
            if p==11 and k==4:
                assert len(moore)==len(cov)==total==84
            if p==13 and k==4:
                assert len(cov)==144 and len(missing)==6 and total==165
            print(p,k,'flags',len(cov),'Moore',len(moore),'total',total,
                  'scaling classes missing',len(missing),'example',
                  min(missing) if missing else None,
                  'states',sum(s for _,s in shapes.values()))
