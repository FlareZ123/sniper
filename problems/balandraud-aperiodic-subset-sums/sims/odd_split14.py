#!/usr/bin/env python3
"""Independent exact simultaneous index-3/5/7 split certificate for 1125<M<10000."""
from math import isqrt, comb
from functools import lru_cache
def F(m):return 1+(m+1)**2//4
def factors(M):
    p=2;out=[]
    while p*p<=M:
        if M%p==0:
            power=1
            while M%p==0:M//=p;power*=p
            out.append((p,power))
        p+=1
    if M>1:out.append((M,M))
    return dict(out)
def cap(M,h,m):
    return isqrt(4*min(h-1,(F(m)-1)//(M//h))-1)-1
@lru_cache(None)
def badnum(n,T):
    # Numerator over 2**n for failure to receive T marked terms.
    if n<2*T:return 2**n
    return max(4**j*sum(comb(n-2*j,i) for i in range(T-j))
               for j in range(T))
def check(M,m,fac):
    active=[]
    for p,T in ((3,6),(5,8),(7,10)):
        if p not in fac:continue
        R=fac[p]
        if p==3:
            while R>1 and (m*m-M)*R>M*(m-1):R//=3
        if R==1:return True # no possible rank of the p-primary subgroup
        n=m-cap(M,M//p,m)-(1 if m%2 else 2)
        assert n>=0
        active.append((p,T,n,(R-1)//(p-1)))
    r=len(active)
    if all(c==1 for p,T,n,c in active):
        if all((n-2**(r-1))//2>=T for p,T,n,c in active):return True
    D=max(n for p,T,n,c in active)
    return 2*sum(c*badnum(n,T)*2**(D-n) for p,T,n,c in active)<2**D
rows=0
for M in range(1131,10000,6):
    fac=factors(M)
    if len(fac)<2:continue
    m=1
    while 2*F(m)<=M+1:m+=1
    for m in range(m,isqrt(4*M-5)+1):
        assert check(M,m,fac),(M,m)
        rows+=1
print('robust split',rows,'PASS')
