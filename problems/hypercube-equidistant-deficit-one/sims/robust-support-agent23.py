#!/usr/bin/env python3
"""Exact robust-support bounds, no third-party dependencies."""
from itertools import combinations
from math import comb, factorial, isqrt
from fractions import Fraction

def primes(n):
    return [p for p in range(3,n+1,2)
            if all(p%d for d in range(3,isqrt(p)+1,2))]

def kernels(n):
    m=n//2-1
    out={}
    for r in range(m+1):
        a=(-1)**r*factorial(2*r)*factorial(2*m-2*r)
        b=factorial(r)*factorial(m-r)*factorial(m)
        assert a%b==0
        out[2*r+1]=a//b
    return out

def count_bound(n):
    m=n//2-1; K=kernels(n); D=2**(n-1)
    out=[]
    for p in primes(n):
        A=sum(comb(n,d) for d,k in K.items() if k%p)
        C=sum(comb(n,d) for d,k in K.items()
              if k%p or (n-2*d)%p==0)
        if not A:
            assert D<=m*C
            continue
        out.append(((D-m*C+A-1)//A,p))
    return max(out)

def rounding_bound(n):
    m=n//2-1; K=kernels(n); best=(0,0)
    for p in primes(n):
        A={n//2-d for d,k in K.items() if k%p}
        C=A|{n//2-d for d in K if (n-2*d)%p==0}
        a=c=Fraction(0); lb=0
        for l in range(2,n+1):
            for j in range(1,l//2+1):
                w=[(s-j,comb(l,s)*j**s*(l-j)**(l-s))
                   for s in range(l+1) if (s-j)%2]
                D=sum(v for t,v in w)
                a=max(a,Fraction(sum(v for t,v in w if t in A),D))
                c=max(c,Fraction(sum(v for t,v in w if t in C),D))
            if l<m:
                continue
            u=l-m
            if m*c+u*a<1:
                lb=u+1
            else:
                break
        else:
            if m*c<1:
                assert a>0
                x=(1-m*c)/a
                lb=max(lb,-(-x.numerator//x.denominator))
        best=max(best,(lb,p))
    return best

def witness(n, B):
    V=[x for x in range(1<<(n-1)) if x.bit_count()%2==0]
    return [x for x in V if x not in B and
            all((x^b).bit_count()!=n//2 for b in B)]

def n8():
    V=[x for x in range(128) if x.bit_count()%2==0]
    hist={}
    for b,c in combinations(V[1:],2):
        u=len(witness(8,[0,b,c]))
        hist[u]=hist.get(u,0)+1
    assert hist=={4:945,6:1008},hist
    assert witness(8,[0,3,12])==[5,6,9,10]
    return hist

if __name__=="__main__":
    print("n8 exhaustive",n8())
    assert len(witness(12,[0,1731,1331,783,255]))==20
    expected=[1,11,8,44,4,16,87,553,301,1749,128,618,2941,
              16382,8878,49353,3755,16700,79039,440243,5318,21661]
    for n,e in zip(range(16,101,4),expected):
        a,b=count_bound(n),rounding_bound(n)
        assert max(a[0],b[0])==e,(n,a,b,e)
        print(n,a,b,"lower",e)
