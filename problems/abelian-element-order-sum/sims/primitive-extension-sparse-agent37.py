#!/usr/bin/env python3
"""Count coprime abelian-group extensions without a length-K factor sieve."""
from functools import lru_cache
from math import gcd,isqrt
import sys
N=21069103104

def copcount(n):
    q,r=divmod(n,42)
    return 12*q+sum(gcd(i,42)==1 for i in range(1,r+1))

def iroot(n,j):
    lo,hi=0,1<<(n.bit_length()//j+1)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**j<=n: lo=m
        else: hi=m
    return lo

@lru_cache(None)
def alltypes(j,n):
    # Allowed bases are >=5 unless 1; skip automatically trivial factors.
    while j>1 and 5**j>n: j-=1
    if j<=1: return copcount(n)
    return sum(alltypes(j-1,n//a**j) for a in range(1,iroot(n,j)+1) if gcd(a,42)==1)

def counts(B):
    K=B//N
    if K==0: return (0,0,0,0,0)
    E=0
    while 5**(E+1)<=K: E+=1
    P=[1]+[0]*E
    for j in range(1,E+1):
        for i in range(j,E+1): P[i]+=P[i-j]
    # Every powerful order is a^2 b^3, uniquely with squarefree b.
    spf=list(range(isqrt(K)+1))
    for i in range(2,isqrt(len(spf)-1)+1):
        if spf[i]==i:
            for k in range(i*i,len(spf),i):
                if spf[k]==k: spf[k]=i
    @lru_cache(None)
    def factors(n):
        d={}
        while n>1:
            p=spf[n];e=0
            while n%p==0: n//=p;e+=1
            d[p]=e
        return d
    power_orders=power_types=0
    for b in range(1,iroot(K,3)+1):
        if gcd(b,42)!=1: continue
        fb=factors(b)
        if any(e!=1 for e in fb.values()): continue
        A=isqrt(K//b**3)
        power_orders+=copcount(A)
        for a in range(1,A+1):
            if gcd(a,42)!=1: continue
            fa=factors(a); t=1
            for p,e in fa.items(): t*=P[2*e+3*(p in fb)]
            for p in fb:
                if p not in fa: t*=P[3]
            power_types+=t
    return K,copcount(K),alltypes(E,K),power_orders,power_types

if __name__=='__main__':
    for v in sys.argv[1:] or ['10000000000000000','100000000000000000']:
        B=int(v); print(B,*counts(B))
