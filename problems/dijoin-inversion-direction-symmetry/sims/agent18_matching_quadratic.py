#!/usr/bin/env python3
"""Integer-only finite existence bounds for directional dijoin asymmetry."""
from functools import lru_cache
from math import comb, factorial
import sys

@lru_cache(None)
def ordered(m,k):
    z=1
    for i in range(k):
        z *= (1<<m)-(1<<i)
    return z

@lru_cache(None)
def gauss(m,k):
    return ordered(m,k)//ordered(k,k) if 0<=k<=m else 0

@lru_cache(None)
def isotropic(m,k):
    if not 0<=k<=m:
        return 0
    z=1
    for i in range(k):
        z *= (1<<(2*m-i))-(1<<i)
    return z//ordered(k,k)

def lagrange(n):
    L=[1]
    for i in range(1,n+1):
        L.append(L[-1]*((1<<i)+1))
    return L

def high_table(n,L):
    C={0:1}; T=[L[n]]
    for i in range(n):
        E={}
        for w,c in C.items():
            cap=(1<<(2*n-w-1))+(1<<(n-1))-(1<<i)
            b0=(1<<w)-(1<<i)
            b1=min(cap,b0+2*((1<<n)-(1<<i)))
            for g,b in enumerate((b0,b1,cap)):
                if b and i+1<=w+g<=min(n,2*(i+1)):
                    E[w+g]=E.get(w+g,0)+c*b
        C=E
        T.append(sum(c*L[n-w] for w,c in C.items()))
    return T

def low_mid(n,d,L,g):
    t=(d-g+2)//2
    cmax=0
    for r0 in range(d%2,min(d,2*n-d)+1,2):
        m=(d-r0)//2
        c=sum(gauss(r0,a)*isotropic(m,t-a)<<( (t-a)*(r0-a))
              for a in range(max(0,t-m),min(t,r0)+1))
        cmax=max(cmax,c)
    return cmax*L[n-t]

def cycle_counts(N):
    a=[1]
    for i in range(N):
        b=[0]*(len(a)+1)
        for c,x in enumerate(a):
            b[c]+=2*i*x
            b[c+1]+=x
        a=b
    return a

def count_by_rank(N,d,total,cycles):
    count=2*N
    for b in range(1,min(2*d,N)+1):
        count += N*comb(N,b)*factorial(b-1)*(1<<b)
    count *= comb(N,d)*(1<<d)
    cycle_bound=2*N*sum(cycles[max(1,N-d):min(N,N-d+2)+1])
    return min(total,count,cycle_bound)

def bound(n,g):
    L=lagrange(n); T=high_table(n,L); N=2*n
    total=factorial(N)*(1<<N); den=1<<(n*(n+1)//2-2)
    B=0; cycles=cycle_counts(N)
    for d in range(2,N+1):
        r=N-d+g-1
        lo=low_mid(n,d,L,g)
        hi=min((T[j]//ordered(n-r,j) for j in range(1,n-r+1)),default=L[n])
        B+=count_by_rank(N,d,total,cycles)*min(L[n],lo,hi)
    return B,den

if __name__=='__main__':
    pairs=[tuple(map(int,x.split(','))) for x in sys.argv[1:]] or [(120,2),(116,1)]
    for n,g in pairs:
        assert n>=4 and g in (1,2)
        B,den=bound(n,g)
        print(n,g,B.bit_length(),den.bit_length(),B<den)
        if (n,g)==(120,2): assert (B.bit_length(),den.bit_length())==(7239,7259) and B<den
        if (n,g)==(116,1): assert (B.bit_length(),den.bit_length())==(6780,6785) and B<den
        ordered.cache_clear();gauss.cache_clear();isotropic.cache_clear()
