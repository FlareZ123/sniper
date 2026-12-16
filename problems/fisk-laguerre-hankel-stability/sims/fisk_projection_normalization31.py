#!/usr/bin/env python3
"""Independent exact Hankel/Schur normalization checks. No external dependencies."""
from fractions import Fraction as Q
from math import comb, factorial, prod
from itertools import product

def det(A):
    A = [[Q(x) for x in row] for row in A]
    result=Q(1)
    for i in range(len(A)):
        k=next((k for k in range(i,len(A)) if A[k][i]),None)
        if k is None: return Q(0)
        if k!=i: A[k],A[i]=A[i],A[k]; result=-result
        d=A[i][i]; result*=d
        for k in range(i+1,len(A)):
            t=A[k][i]/d
            for j in range(i+1,len(A)): A[k][j]-=t*A[i][j]
            A[k][i]=0
    return result

def parts(m,n):
    if m==0:
        yield ()
    else:
        for k in range(n+1):
            for tail in parts(m-1,k): yield (k,)+tail

def transpose(lam): return tuple(sum(r>j for r in lam) for j in range(max(lam,default=0)))
def dim(lam,d):
    lam=lam+(0,)*(d-len(lam))
    assert len(lam)==d
    return prod((Q(lam[i]-lam[j]+j-i,j-i) for i in range(d) for j in range(i+1,d)),start=Q(1))
def poch(lam,b): return prod(b+j-i for i,k in enumerate(lam) for j in range(k))
def laguerre(k,x): return sum(Q(comb(k,j),factorial(j))*x**j for j in range(k+1))
def schur_diag_coeffs(m,n,b):
    ans=[Q(0)]*(m*n+1)
    for lam in parts(m,n): ans[sum(lam)]+=dim(lam,m)*dim(transpose(lam),n)/poch(lam,b)
    return ans

def check():
    checks=0
    for m in range(1,7):
        for n in range(0,6):
            b=2*m-1; a=schur_diag_coeffs(m,n,b)
            # Exact value after cancellation at x=0, directly from factorial matrix.
            q0=det([[Q(1,factorial(m-1-i+j)) for j in range(m)] for i in range(m)])
            K=Q(prod(factorial(j) for j in range(m)),prod(factorial(n+m-1+j) for j in range(m)))
            assert q0*a[-1]==K,(m,n,q0,a[-1],K)
            # m*n+1 distinct nonzero evaluations determine the reduced degree <=m*n.
            for j in range(m*n+1):
                x=Q((-1)**j*(j+1),3)
                H=det([[laguerre(n+i+k,x) for k in range(m)] for i in range(m)])
                sign=(-1)**(m*(m-1)//2)
                F=sum(t*x**i for i,t in enumerate(a))
                assert H==sign*x**(m*(m-1))*q0*F,(m,n,x)
                checks+=1
    print('Exact original Hankel vs independent diagonal Schur normalization:',36,'families,',checks,'evaluations, 36 leading constants; PASS')
if __name__=='__main__': check()
