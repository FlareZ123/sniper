#!/usr/bin/env python3
"""Integer-only upper bound for existence of sharp dijoin asymmetry."""
from functools import lru_cache
from math import comb, factorial
import sys

@lru_cache(None)
def ordered(m, k):
    z=1
    for i in range(k): z *= (1<<m)-(1<<i)
    return z

@lru_cache(None)
def gauss(m,k):
    if not 0<=k<=m:return 0
    return ordered(m,k)//ordered(k,k)

@lru_cache(None)
def isotropic(m,k):
    if not 0<=k<=m:return 0
    z=1
    for i in range(k): z *= (1<<(2*m-i))-(1<<i)
    return z//ordered(k,k)

def lagrange(n):
    L=[1]
    for i in range(1,n+1): L.append(L[-1]*((1<<i)+1))
    return L

def high_table(n,L):
    # C[w] bounds ordered independent isotropic prefixes S_i
    # with W_i=S_i+H S_i isotropic and dimension w, uniformly in H.
    C={0:1}; T=[L[n]]
    for i in range(n):
        E={}
        for w,c in C.items():
            cap=(1<<(2*n-w))-(1<<i)
            b0=(1<<w)-(1<<i)
            b1=min(cap,b0+2*((1<<n)-(1<<i)))
            b2=cap
            for g,b in enumerate((b0,b1,b2)):
                if b and i+1<=w+g<=min(n,2*(i+1)):
                    E[w+g]=E.get(w+g,0)+c*b
        C=E
        T.append(sum(c*L[n-w] for w,c in C.items()))
    return T

def low_mid(n,d,L):
    t=d//2
    cmax=0
    for r0 in range(d%2,min(d,2*n-d)+1,2):
        m=(d-r0)//2
        c=sum(gauss(r0,a)*isotropic(m,t-a)<<( (t-a)*(r0-a))
              for a in range(max(0,t-m),min(t,r0)+1))
        cmax=max(cmax,c)
    return cmax*L[n-t]

def count_by_rank(N,d,total):
    count=2*N
    for b in range(1,min(2*d,N)+1):
        count += N*comb(N,b)*factorial(b-1)*(1<<b)
    count *= comb(N,d)*(1<<d)
    return min(total,count)

def bound(n, verbose=False):
    L=lagrange(n); T=high_table(n,L); N=2*n
    total=factorial(N)*(1<<N); den=1<<(n*(n+1)//2-2)
    B=0;mx=(0,0,0,0)
    for d in range(2,N+1):
        r=N-d+1
        lo=low_mid(n,d,L)
        hi,j=min(((T[j]//ordered(n-r,j),j) for j in range(1,n-r+1)),default=(L[n],0))
        b=min(L[n],lo,hi)
        c=count_by_rank(N,d,total)
        B+=c*b
        mx=max(mx,(c*b,d,j,lo<hi))
    if verbose:
        print('n',n,'upper bound bits', B.bit_length(),'allowed bits',den.bit_length(),'largest rank',mx[1:],'success',B<den)
        print('B/den < 2^',B.bit_length()-den.bit_length()+1,sep='')
    return B<den,B.bit_length()-den.bit_length(),mx[1:]

if __name__=='__main__':
    for n in map(int,sys.argv[1:] or [129,130]):
        result=bound(n,True)
        if n in (129,130): assert result[0]
        ordered.cache_clear();gauss.cache_clear();isotropic.cache_clear()
