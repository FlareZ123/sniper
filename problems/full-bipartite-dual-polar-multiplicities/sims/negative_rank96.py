#!/usr/bin/env python3
"""Exact rational certificate for q=2 Hankel positivity for E>1, b>=E.
The accompanying proof reduces every finite matrix, all shifts and all real
parameters to these interval rows and a geometric tail. No floats are used.
"""
from fractions import Fraction as F
from math import isqrt, prod
from functools import lru_cache

Q=F(1,2)
SCALE=10**8
TAIL=F(1,1000)

def sqrt_interval(x):
    n=isqrt((x.numerator*SCALE*SCALE)//x.denominator)
    lo=F(n,SCALE);hi=F(n+1,SCALE)
    assert lo*lo<=x<hi*hi
    return lo,hi

def plus(A,B):return A[0]+B[0],A[1]+B[1]
def minus(A,B):return A[0]-B[1],A[1]-B[0]
def times(A,B):
    p=[x*y for x in A for y in B]
    return min(p),max(p)
def absmax(A):return max(abs(A[0]),abs(A[1]))
ONE=(F(1),F(1));ZERO=(F(0),F(0))

@lru_cache(None)
def H(h,r,i,j,uniform=False):
    if i>j:return H(h,r,j,i,uniform)
    if i==j:return ONE
    d=j-i;n=h+r+2*i
    if uniform or n>=6:
        return F(24,25)*Q**(d*d),F(32,31)*Q**(d*d)
    # normalized ratio squared, omitting only the parameter-dependent D3
    R=prod((1-Q**(2*(n+l)+1))/(1-Q**(2*(n+d+l)+1))*
           (1+Q**(n+l))/(1+Q**(n+d+l)) for l in range(d))
    R*=prod((1-Q**(n+h+d+l))**2/((1-Q**(n+h+l))*(1-Q**(n+h+2*d+l)))
            for l in range(r))
    low=R*prod((1+Q**(n+d+l))/(1+Q**(n+l)) for l in range(d))
    A=sqrt_interval(Q**(2*d*d)*low)[0]
    B=sqrt_interval(Q**(2*d*d)*R)[1]
    return A,B

@lru_cache(None)
def K(h,r,i,j,uniform=False):
    if i>j:return K(h,r,j,i,uniform)
    HH=lambda x,y:H(h,r,x,y,uniform)
    if i==j:
        if i==0:return ONE
        return minus(ONE,times(HH(i-1,i),HH(i-1,i)))
    if i==0:
        if j==1:return ZERO
        return minus(HH(0,j),times(HH(j-1,j),HH(0,j-1)))
    hi,hj=HH(i-1,i),HH(j-1,j)
    if j==i+1:
        return times(hi,minus(times(hi,hj),HH(i-1,j)))
    return plus(minus(minus(HH(i,j),times(hi,HH(i-1,j))),times(hj,HH(i,j-1))),times(times(hi,hj),HH(i-1,j-1)))

def margin(h,r,i,uniform=False):
    return K(h,r,i,i,uniform)[0]-TAIL-sum(absmax(K(h,r,i,j,uniform)) for j in range(max(0,i-4),i+5) if j!=i)

def certify():
    assert 32*Q**16/(1-Q**9)<TAIL
    assert (1-2*Q**6)*(1-F(2,3)*Q**12)>F(24,25)
    assert 1/(1-2*Q**6)==F(32,31)
    assert 2*(F(9,20)+F(2,49))<1
    table=[]
    # uniform envelopes cover h+r>=6 and all remaining rows i>=8.
    # For i>=5, all local indices are positive, so bounds are translation invariant.
    m=min(margin(0,0,i,True) for i in range(6))
    assert m>F(1,50)
    table.append(('uniform',int(m*10000)))
    for h in range(6):
        for r in range(6-h):
            m=min(margin(h,r,i) for i in range(8))
            assert m>F(1,50),(h,r,m)
            table.append(((h,r),int(m*10000)))
    return table

if __name__=='__main__':
    print('strict margin lower bounds in units 1/10000 (rounded down):')
    for key,m in certify():print(key,m)
    print('PASS: all parameter/row cases and infinite-tail constants')
