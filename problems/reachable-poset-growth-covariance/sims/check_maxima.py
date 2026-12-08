#!/usr/bin/env python3
"""Exact factorial moments and sharp local stability for scalar CSG laws."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb
from check_covariance import posets, ideals, sub, maxima

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def homogeneous(xs,k):
    h=[1]+[0]*k
    for x in xs:
        for j in range(1,k+1):h[j]+=x*h[j-1]
    return h[k]

def check_law(t,N):
    t=list(t)+[0]*(N+1-len(t))
    lam=[sum(C(n,k)*t[k] for k in range(n+1)) for n in range(N+1)]
    L=[1]
    for z in lam:L.append(L[-1]*z)
    W={0:1};tests=0
    for n in range(N+1):
        assert sum(W.values())==L[n]
        for k in range(n+1):
            v=sum(w*C(m,k) for m,w in W.items())
            assert v==L[n-k]*homogeneous(lam[:n-k+1],k),(t,n,k,v)
            tests+=1
        if n>=2:
            x=F(sum(lam[:n-1]),lam[n-1]);R=F(sum(z*z for z in lam[:n-1]),lam[n-1]**2)
            q=F(lam[n-2],lam[n-1]);mean=F(sum(m*w for m,w in W.items()),L[n]);var=F(sum(m*m*w for m,w in W.items()),L[n])-mean**2
            assert mean==1+x and var==(1/q-1)*x*x+R/q-x
        if n==N:break
        W2=defaultdict(int)
        for m,v in W.items():
            for k in range(n+1):
                if not t[k]:continue
                for l in range(min(m,k)+1):
                    W2[m+1-l]+=v*C(m,l)*C(n-m,k-l)*t[k]
        W=W2
    return tests

def check_sharp(N):
    # Prescribe Z(C)=lambda_n*2^(n-number of minima); choose lambda_n
    # large enough inductively so all raw weights are strictly positive.
    a={():1};z={():1};lam=[1];diamonds=0
    for n in range(1,N+1):
        partial={c:sum(a[sub(c,s)] for s in ideals(c) if s!=(1<<n)-1) for c in posets(n)}
        lam.append(1+max(partial.values()))
        for c,P in partial.items():
            e=sum(bool(p) for p in c);z[c]=lam[n]*2**e;a[c]=z[c]-P
            assert a[c]>0
            assert sum(a[sub(c,s)] for s in ideals(c))==z[c]
            for i in maxima(c):
                h=sub(c,((1<<n)-1)^(1<<i))
                cp=h+(0,)
                assert z[c] in (z[cp],2*z[cp]) if cp in z else True
            if n>1:
                ratios=[F(z[sub(c,((1<<n)-1)^(1<<i))],z[c]) for i in maxima(c)]
                q=F(lam[n-1],lam[n]);drift=sum(ratios,F(0))/len(ratios)
                assert q/2<=drift<=q
        for h in posets(n-1):
            for I in ideals(h):
                for J in ideals(h):
                    x=z[h+(I,)];y=z[h+(J,)];assert x<=2*y and y<=2*x;diamonds+=1
        chain=tuple((1<<i)-1 for i in range(n));assert z[chain]==lam[n]*2**(n-1)
    return diamonds

def main():
    fam=[[1],[1,1],[1,0,2],[1,2,0,1],[1,0,0,0,3],[1,4,0,2,0,1],[2**k for k in range(25)],[1,0,0,7,0,0,0,2,0,0,3]]
    print('Exact factorial-moment checks:',sum(check_law(t,24) for t in fam))
    print('Sharp all-positive diamond checks:',check_sharp(5))
    for d in range(1,6):
        n=10000;lam=[1+C(j,d) for j in range(n)];x=F(sum(lam[:-1]),lam[-1]);R=F(sum(z*z for z in lam[:-1]),lam[-1]**2);q=F(lam[-2],lam[-1]);v=(1/q-1)*x*x+R/q-x
        print(d,'mean/n',float((1+x)/n),'var/n',float(v/n),'limiting variance',float(F(d*d,(2*d+1)*(d+1)**2)))

if __name__=='__main__':main()
