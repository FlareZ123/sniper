#!/usr/bin/env python3
"""Finite diagnostics of the parity/mean lemma and strengthened ratio; not a proof."""
from itertools import product
from math import isqrt
from random import Random

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

def support(f,p,a):
    n=p**a; out=set()
    if sum(f):out.add(0)
    for j in range(1,a+1):
        d=p**j; D=d//p; v=[0]*d
        for k,x in enumerate(f):v[k%d]+=x
        if any(len({v[r+i*D] for i in range(p)})>1 for r in range(D)):
            out.update(k for k in range(n) if k and k%(n//d)==0 and (k//(n//d))%p)
    return out

def main():
    rng=Random(6205846);tests=profiles=oldfails=0
    for p,a,K,V in product([3,5,7],[0,1,2],[4,8,16],[3,5,9,11]):
        R=p**a
        if R>1 and V%p==0:continue
        # All values scaled by 2*K*V.  Force the even-sum identity.
        for trial in range(100):
            A=[rng.randrange(-2*K*V,2*K*V+1) for _ in range(R)]
            M=[0]*R;A[0]=2*V;M[0]=2*V-K*(V-1)
            if trial%5==0:A=[2*V]*R
            if trial%5==1:A=[2*V]+[0]*(R-1)
            for t in range(1,(R+1)//2):
                M[t]=rng.randrange(-2*K*V,2*K*V+1)
                M[R-t]=(4-K)*2*V-A[t]-A[R-t]-M[t]
            SA=support(A,p,a);SM=support(M,p,a)
            assert len(SA|SM)==R and len(SA)+len(SM)>=R+1
            tests+=1
    ps=[p for p in range(3,60,2) if prime(p)]
    for p,q,a,b in product(ps,ps,range(2,7),range(3,36)):
        if p==q:continue
        P=p**a;H=2**(b-1)
        if H<max(P,q):continue
        assert H-P>=3
        assert (p-1)*(H-q)+(q-1)*(H-P)>=2*H-1
        profiles+=1
        if (p*(p-1)-1)*H<p*(p-1)*q-1:oldfails+=1
    print(f'PASS parity_mean={tests} binary_dominant_profiles={profiles} newly_covered={oldfails}')
if __name__=='__main__':main()
