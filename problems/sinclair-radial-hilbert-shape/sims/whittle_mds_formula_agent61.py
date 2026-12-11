#!/usr/bin/env python3
"""Uniform q-lift formula by restrictions of minweight Reed-Solomon words."""
from itertools import combinations
from math import comb,prod
from whittle_fourier_agent61 import profiles

def formula(q,X,r):
    n=len(X);d=n-r;R=r+1;h=[1]*(R+1);h[1]=h[-2]=q*n+1
    for k in range(2,R//2+1):
        L=0
        if d:
            for I in combinations(range(n),k):
                zz=set()
                for Z in combinations([i for i in range(n) if i not in I],d-1):
                    v=[prod((X[i]-X[z])%q for z in Z)%q for i in I]
                    a=pow(v[0],-1,q);zz.add(tuple(a*w%q for w in v[1:]))
                L+=len(zz)
        h[k]=h[R-k]=(1+k*(q-1))*comb(n,k)+comb(n,k-1)+(q-1)*L
    return h

if __name__=='__main__':
    cases=[(2,2,2),(3,2,3),(5,3,5),(5,4,5),(7,3,7),(7,4,6),(7,4,7),(5,5,5)]
    for q,r,n in cases:
        X=list(range(n));vs=[sum(pow(t,i,q)*q**i for i in range(r)) for t in X]
        a,b=profiles(q,r,vs,False);h=formula(q,X,r);assert a==b==h,(q,r,n,a,b,h)
        print('PASS',q,r,n,h,flush=True)
    print('PASS',len(cases),'exact uniform formula checks')
