#!/usr/bin/env python3
"""Exact rational certificates for the finite sprinkling inequalities.
All sums are rounded UP termwise to multiples of 10^-12.
No sampling or floating-point decisions are used.
"""
from fractions import Fraction as F
from math import comb, factorial
SCALE=10**12

def up(x):
    return (x.numerator*SCALE+x.denominator-1)//x.denominator

def maxe(k,l):
    # floor(k log_2 k / 2), with no floating arithmetic.
    return min(k*(k-1)//2, ((k**k).bit_length()-1)//2+l*(k//2))

def tree(n,D,k):
    if k==1:return F(n)
    return F(n*D*comb((D-1)*k,k-2),k*(k-1))

def small(n,d,l,q,K):
    D=d+l
    return F(sum(up(tree(n,D,k)*(1-q)**(k-1)*q**(D*k-2*maxe(k,l)))
                 for k in range(2,K)),SCALE)

def tail(n,d,l,q,T):
    D=d+l
    a=[F(0)]+[tree(n,D,k)*q**(D*k-maxe(k,l)) for k in range(1,T+2)]
    c=[F(1)]
    for t in range(1,T+2):c.append(sum(r*a[r]*c[t-r] for r in range(1,t+1))/t)
    return F(up(c[T+1]),SCALE)

def merge(n,d,l,q,T,K):
    D=d+l;s=n//K; q2=1/(2*q)
    # Truncating the cut exponent only increases the bound (0<q2<1).
    cap=(d+1)*(s+64)
    z=0
    for j in range(1,s//2+1):
        a=j*K
        b=min(d*a-((a**a).bit_length()-1),n//2) if d<=8 else min(a*(d-(a-1).bit_length()),n//2)
        z+=up(comb(s,j)*q2**min(b,cap))
    return F(up(F(z,SCALE)*min(q2**(-D*T),2**T)),SCALE)

def isolate_lower(n,D):
    p=F(1,2**D);m=n*D//2
    return 1-n*p+(comb(n,2)+m)*p*p-(comb(n,3)+m*(n-2)+n*comb(D,2)+F(n*D*(D-1),6))*p**3

def verify(d,l,q,T,K):
    n=2**d;D=d+l
    assert 1<T<K<=n//2 and F(1,2)<q<1
    terms=(small(n,d,l,q,K),tail(n,d,l,q,T),merge(n,d,l,q,T,K),small(n,d,l,F(1,2),T+1))
    L=isolate_lower(n,D)-sum(terms)
    assert L>F(1,2),(d,l,L,terms)
    lower=(L.numerator*10**6)//L.denominator
    print(d,l,str(q),T,K,lower, [float(t) for t in terms],flush=True)
    return L

if __name__=='__main__':
    d=20;N=2**d;t=d//2+1
    B=F(18*d,N)+F(6912*d*d,N*N)+F(3456*d**3,2**(5*d//3))+F(1,2**(3*d))+2*F(3,2)**t/factorial(t)+F(3,4)**d/(1-F(3,4)**d)
    assert B<F(1,100)
    assert F(3**8,4*N)<F(1,500)
    assert F(29,48)-F(7*d+9,16*N)-F(12,1000)>F(59,100)
    for d in range(9,20):verify(d,1,F(d+1,2*d),6,2**((d+1)//2))
    verify(8,2,F(23,40),4,16)
    verify(7,4,F(159,250),3,8)
    verify(6,5,F(13,20),2,8)
