#!/usr/bin/env python3
"""Construct tight divisor-label kernels of size j-1+binom(k,j)."""
from itertools import combinations
from math import gcd,lcm,prod,comb,isqrt

def prime_stream():
    p=3
    while True:
        if all(p%d for d in range(2,isqrt(p)+1)):
            yield p
        p+=2

def crt(pairs):
    x,m=0,1
    for a,n in pairs:
        assert gcd(m,n)==1
        x+=m*((a-x)*pow(m,-1,n)%n);m*=n;x%=m
    return x,m

def construction(k,j):
    subs=list(combinations(range(k),j))
    it=prime_stream();ps=[next(it) for _ in subs]
    priv=[];E=[]
    for i in range(k):
        b=prod(p for S,p in zip(subs,ps) if i in S)
        pairs=[(1 if i in S else 2*pow(b,-1,p)%p,p) for S,p in zip(subs,ps)]
        pairs += [(1,r) for r in priv]
        x,m=crt(pairs);r=x+m;priv.append(r);E.append(r*b)
    V=[]
    for S in subs:
        x,m=crt([(1 if R==S else 2,p) for R,p in zip(subs,ps)]+[(1,r) for r in priv]);V.append(x+m)
    L=lcm(*V);M=lcm(*E);assert gcd(L,M)==1
    C,step=crt([(0,L),(1,M)]);C+=step*max(1,(2*max(E+V)-C)//step+1)
    D=[1]*(j-1)+V;W=E+D
    assert all(0<2*w<C for w in W)
    assert all(C%w for w in E) and all(C%w==0 for w in D)
    nums=[C-w for w in W]
    tested=0;tight=0;essential=set()
    for s in range(1,k+1):
        for I in combinations(range(k),s):
            g=gcd(*(E[i] for i in I));tested+=1
            if C%g==0:continue
            cov=[t for t,n in enumerate(nums) if n%g==0]
            assert len(cov)>=s
            if s==j:
                assert len(cov)==s and all(t>=k for t in cov)
                tight+=1;essential.update(cov)
    assert tight==comb(k,j) and essential==set(range(k,len(W)))
    return len(D),tested,tight,C.bit_length()

if __name__=='__main__':
    ncases=checks=tights=0
    for k in range(1,7):
        for j in range(1,k+1):
            d,t,s,bits=construction(k,j);assert d==j-1+comb(k,j)
            ncases+=1;checks+=t;tights+=s
            print(k,j,d,bits)
    print('PASS',ncases,checks,tights)
