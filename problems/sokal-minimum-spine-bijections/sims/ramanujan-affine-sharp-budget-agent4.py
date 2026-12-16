#!/usr/bin/env python3
"""Exact directed-rounding certificate for a uniform Z scalar bound.
The arithmetic uses only integers; no float is used to establish a sign.
"""
from fractions import Fraction as F

S=1<<128
K=24
N=1<<16

def ceildiv(a,b):return (a+b-1)//b

def certificate():
    E=[S]+[0]*(K+1)
    Dl=[S]+[0]*K
    Du=Dl.copy()
    Z=[0]*(K+1)
    comparisons=0
    for n in range(1,N+1):
        if 28<=n<64:
            for k in range(K+1):
                assert 3*Z[k]<=2*E[k+1],(n,k,3*Z[k],2*E[k+1])
                comparisons+=1
        if n>=64:
            for k in range(K+1):
                assert 64*Z[k]<=n*E[k+1],(n,k,64*Z[k],n*E[k+1])
                comparisons+=1
        if n==N:break
        for k in range(K+1):
            prev=Dl[k-1] if k else 0
            Z[k]+=ceildiv(2*max(Du[k]-prev,0),n*(n+1))
        for k in range(K+1,0,-1):E[k]+=E[k-1]//n
        for _ in range(2):
            for k in range(K,0,-1):
                Dl[k]+=Dl[k-1]//n
                Du[k]+=ceildiv(Du[k-1],n)
    assert 2*(1+16*F(7,10))<K+1 # larger k have zero positive part before N
    assert N**3 >= 768**5 # analytic increment bound 12*n^(-3/5)<=1/64 beyond N
    return comparisons

def H(n):return sum((F(1,j)for j in range(1,n+1)),F(0))

def budget(r):
    # total W variation <=73; C=15 for width 4; extra low-index cost <=r
    return F(r*(r-1),2)-3-F(15*r*r,64)-73*(H(3*r+2)+1)-5*r-4*H(r+1)

if __name__=='__main__':
    print('Exact directed-rounding scalar comparisons:',certificate(),flush=True)
    assert budget(64)>0
    # For r>=64, the positive quadratic gap increments by at least this margin.
    assert F(17,64)*(2*64+1)-F(1,2)>5+F(4,66)+F(219,195)
    print('Rank-64 budget margin:',float(budget(64)),'(exact positive)')
    def width3(r):
        z=F(2,3) if r<64 else F(r,64)
        return F(r*(r-1),2)-3-7*r*z-19*(H(3*r+1)+1)-3*r-3*H(r)
    assert all(width3(r)>0 for r in range(28,65))
    print('Width-3 minimum budget margin, ranks 28..64:',float(min(width3(r) for r in range(28,65))))
