#!/usr/bin/env python3
"""All coefficient signs, exact integer interpolation and rational tail bounds."""
from fractions import Fraction as F
from math import comb,factorial
from check_polygon_pop_agent60 import all_samples,diffs

def scaled_coeffs(v):
    D=len(v)-1; fac=factorial(D);out=[0]*(D+1);b=[1]
    for k,d in enumerate(diffs(v)):
        q=d*fac
        for i,c in enumerate(b):out[i]+=q*c
        nb=[0]*(len(b)+1)
        for i,c in enumerate(b):nb[i]-=k*c;nb[i+1]+=c
        b=nb;fac//=k+1
    return out

def expected_negative(n,k):
    if k==0:return False
    if k%2:
        m=2*n+1-k
        return m>=26 and m%4==2
    m=2*n+2-k
    return m>=28 and m%4==0

def bernoulli(n):
    B=[F(1)]
    for k in range(1,n+1):
        B.append(-sum(comb(k+1,j)*B[j] for j in range(k))/(k+1))
    return B

def gap_values(N):
    B=bernoulli(N)
    for m in range(0,N+1,2):
        b=B[m]*(F(2)**(1-m)-1)/factorial(m)
        o=F(5,2)*b; e=(1-m)*b
        if m>=2:
            o+=(2*F(1,2)**(m-1)+F(3,2)**(m-1))/factorial(m-1)
            e+=(2*F(1,2)**(m-2)+F(3,2)**(m-2))/factorial(m-2)
        yield m,o,e

def verify_bounds():
    p=F(22,7)
    def Ro(m):return 2*p*(2*p**(m-1)+(3*p)**(m-1))/factorial(m-1)
    def Re(m):return (2*p)**2*(2*p**(m-2)+(3*p)**(m-2))/factorial(m-2)/(m-1)
    assert (3*p)**2<12*13
    assert Ro(26)<1 and Re(28)<F(1,10)
    assert 5*(1-F(1,2**26))-1>1
    assert 2*(1-F(1,2**28))-F(1,10)>1
    for m,o,e in gap_values(26):
        assert (o>0 if m<=24 else o<0) and e>0,(m,o,e)
    U=[12,41,174,655,1994,4703,8249,11000,11000,11000]
    for d,u in enumerate(U,1):
        assert all(5+Ro(m)<u for m in range(max(2,26-2*d),28,2))
        assert all(2+Re(m)<u for m in range(max(2,28-2*d),30,2))
        assert F(5,2)<u and F(1)<u
    assert max([5+Ro(m) for m in range(2,14,2)]+[2+Re(m) for m in range(2,14,2)])<11000
    assert F(25,101)*F(13,63)<F(1,19)
    s=F(5,4)*(sum(F(u,19**d*factorial(d)) for d,u in enumerate(U,1))+F(11000,4**11)*F(4,3))
    assert s<1
    print('PASS: rational envelope bound',s)

def certify(N=150):
    a=all_samples(N)
    count=0
    for n in range(3,N+1):
        c=scaled_coeffs(a[n]);assert len(c)==2*n+3
        assert all(x!=0 and (x<0)==expected_negative(n,k) for k,x in enumerate(c)),n
        assert sum(x<0 for x in c)==max(0,n-12),n
        count+=len(c)
    print('PASS:',N-2,'polynomials,',count,'individual exact coefficient signs')
    verify_bounds()

if __name__=='__main__':certify()
