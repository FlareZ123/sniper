#!/usr/bin/env python3
"""Small exact diagnostics for dual polar entry equivalence and Schur rank.
The proofs are uniform; these tests enumerate tiny charts only.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from functools import lru_cache
from chart_restriction58 import Charts, gauss, mu, qint
from flat_kernel58 import rho
import sys


def expected(family,wdim,m):
    if m==0:return 1
    if family=='S' or (family=='Q' and wdim==1):return 1 if m%2 else 2
    if family=='Q' and wdim==0:return int(m%2==0)
    if family=='H' and wdim==0:return 1
    if family=='H':return 1 if m==1 else 3
    if m==1:return 1
    if m==2:return 3
    return 2 if m%2 else 4


def types(sigma,m):
    return sum(0<=2*a-m<=sigma for a in range(m+1))


def sigma(C):return 2 if C.family=='S' else 2*C.wdim if C.family=='Q' else 1+2*C.wdim


@lru_cache(None)
def alpha(q,i,j,h,d,c):
    return sum(gauss(q,h-c,b-c)*mu(q,b-c)*gauss(q,i-b,d-b)*gauss(q,j-b,d-b) for b in range(c,min(h,d)+1))


def profile(C,I,a,b):
    return tuple(sorted(Counter((len(J),rho(C,C.restrict(I,a,J),C.restrict(I,b,J))) for J in C.sub[I]).items()))


def pair_data(C,S,a,T,b):
    I=C.inter[S,T];h=len(I);i,j=len(S),len(T)
    x=C.restrict(S,a,I);y=C.restrict(T,b,I)
    return i,j,h,profile(C,I,x,y)


def dist(C,S,a,T,b):
    I=C.inter[S,T];h=len(I)
    return len(S)+len(T)-2*h+rho(C,C.restrict(S,a,I),C.restrict(T,b,I))


def zero_profiles(C):
    cases=0
    for h in range(C.D+1):
        I=next(S for S in C.spaces if len(S)==h)
        z=C.charts[I][0]
        got=defaultdict(set)
        for b in C.charts[I]:
            m=rho(C,z,b);got[m].add(profile(C,I,z,b));cases+=1
        assert [len(got[m]) for m in range(h+1)]==[expected(C.family,C.wdim,m) for m in range(h+1)],(C.family,C.q,C.wdim,h,[len(got[m]) for m in range(h+1)])
    return cases


def check_pairs(C,coherence=False):
    N=len(C.vertices);D=C.D;q=C.q
    P={};dchecks=kchecks=0
    amb=[C.ambient(S,a) for S,a in C.vertices]
    source=[i for i,(S,a) in enumerate(C.vertices) if a==C.charts[S][0]]
    if N>500:
        source += [C.index[S,C.charts[S][-1]] for S in C.spaces[:min(5,len(C.spaces))]]
    else:
        source += [C.index[S,C.charts[S][-1]] for S in C.spaces]
    if coherence:source=list(range(N))
    sigs=set()
    for i0 in source:
        S,a=C.vertices[i0]
        for j0,(T,b) in enumerate(C.vertices):
            i,j,h,p=pair_data(C,S,a,T,b);p=dict(p)
            sig=(i,j,h,tuple(sorted(p.items())))
            sigs.add(sig)
            if coherence:P[i0,j0]=sig
            assert dist(C,S,a,T,b)==len(C.f.rref(amb[i0]+amb[j0],2*D+C.wdim))-D
            dchecks+=1
            if i0 in source[:min(3,len(source))] or (j0%max(1,N//20)==0):
                for d in range(1,min(i,j)+1):
                    K=Counter(dist(C,U,C.restrict(S,a,U),V,C.restrict(T,b,V)) for U in C.sub[S] if len(U)==d for V in C.sub[T] if len(V)==d)
                    pred=Counter()
                    for (c,r),cnt in p.items():
                        if c<=d:pred[2*(d-c)+r]+=alpha(q,i,j,h,d,c)*cnt
                    assert +K==+pred,(C.family,C.q,D,S,T,d,K,pred)
                    if d==1:assert K[0]+K[1]==qint(q,h)
                    kchecks+=1
    want=sum(expected(C.family,C.wdim,m)*comb(D-m+3,3) for m in range(D+1))
    assert len(sigs)==want,(C.family,C.q,D,len(sigs),want)
    ntypes=sum(types(sigma(C),m)*comb(D-m+3,3) for m in range(D+1))
    deficit=want-ntypes
    wantdef=comb(D+2,4) if C.family=='H' and C.wdim==1 else sum(comb(D-m+3,3) for m in range(2,D+1,2)) if C.family=='Q' and C.wdim==2 else 0
    assert deficit==wantdef
    print('pair',C.family,C.q,D,C.wdim,'N',N,'signature rank',want,'algebra rank',ntypes,'deficit',deficit,'distance',dchecks,'reconstruction',kchecks,flush=True)
    if coherence:
        import numpy as np
        labels={s:k for k,s in enumerate(sorted(sigs))}
        Cmat=np.array([[labels[P[i,j]] for j in range(N)] for i in range(N)],dtype=np.int16)
        mats=[(Cmat==k).astype(np.int32) for k in range(want)]
        for a,b in product(range(want),repeat=2):
            X=mats[a]@mats[b]
            for k,M in enumerate(mats):
                v=X[M.astype(bool)]
                if v.min()!=v.max():
                    print('not coherent',a,b,k,'values',v.min(),v.max(), 'sig',sorted(sigs)[k],flush=True)
                    return dchecks,kchecks,False
        print('coherent!',flush=True)
    return dchecks,kchecks,True


if __name__=='__main__':
    mode=sys.argv[1] if len(sys.argv)>1 else 'default'
    cases=[('S',2,2,0),('S',3,2,0),('S',4,2,0),('Q',2,2,0),('Q',2,2,1),('Q',2,2,2),('Q',3,2,2),('H',4,2,0),('H',4,2,1),('S',2,3,0),('Q',2,3,0),('Q',2,3,1),('Q',2,3,2),('H',4,3,0)]
    if mode=='coherence':cases=[('Q',2,2,2),('H',4,2,1)]
    if mode=='quick':cases=cases[:9]
    zs=ds=ks=0
    for case in cases:
        C=Charts(*case);zs+=zero_profiles(C)
        d,k,_=check_pairs(C,mode=='coherence');ds+=d;ks+=k
    print('PASS',len(cases),'cases; zero-chart tests',zs,'distance',ds,'reconstruction',ks,flush=True)
