#!/usr/bin/env python3
"""Exact trace polarization certificates for energy-inclusive pencils."""
from fractions import Fraction as F
from math import comb
from random import Random


def mul(A,B):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]


def add(A,B):
    return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]


def poly_mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): out[i+j]+=a*b
    return out


def roots_poly(roots):
    p=[1]
    for a in roots: p=poly_mul(p,[-a,1])
    return p


def moments(A,B,kmax):
    n=len(A); Z=[[0]*n for _ in range(n)]
    polys=[[[int(i==j) for j in range(n)] for i in range(n)]]
    L={(0,0):F(1)}
    for k in range(1,kmax+1):
        polys=[add(mul(polys[j],A) if j<len(polys) else Z,
                   mul(polys[j-1],B) if j>0 else Z) for j in range(k+1)]
        for j,M in enumerate(polys):
            L[k-j,j]=F(sum(M[i][i] for i in range(n)),n*comb(k,j))
    return L


def evaluate(L,p,j):
    return sum(c*L[i,j] for i,c in enumerate(p))


def integral_monomial(a,b,k):
    return F(sum(a**i*b**(k-i) for i in range(k+1)),k+1)


def check(A_diag,B):
    n=len(B); roots=sorted(set(A_diag)); s=len(roots)
    A=[[a*int(i==j) for j in range(n)] for i,a in enumerate(A_diag)]
    L=moments(A,B,2*s)
    for k in range(2*s-1):
        expected=sum(B[i][j]**2*integral_monomial(a,b,k)
                     for i,a in enumerate(A_diag) for j,b in enumerate(A_diag))/n
        assert L[k,2]==expected
    p=roots_poly(roots); q=roots_poly(roots[1:-1])
    assert evaluate(L,poly_mul(p,p),0)==0
    cross=evaluate(L,poly_mul(p,q),2)
    noncommuting=any(B[i][j] and a!=b for i,a in enumerate(A_diag) for j,b in enumerate(A_diag))
    if noncommuting:
        assert cross<0
        d=evaluate(L,poly_mul(q,q),4)
        eps=-cross/(abs(d)+1)
        value=2*eps*cross+eps**2*d
        assert value<0
        return True
    assert cross==0
    return False


def main():
    rng=Random(20261203); count=0
    for n in range(2,7):
        for trial in range(12):
            diag=[rng.randint(-3,4) for _ in range(n)]
            if len(set(diag))<2: diag[0]=min(diag)-1
            B=[[0]*n for _ in range(n)]
            for i in range(n):
                for j in range(i,n):
                    v=rng.randint(-3,3) if trial%4 or diag[i]==diag[j] else 0
                    B[i][j]=B[j][i]=v
            count+=check(diag,B)
    print(f'PASS: 60 rational pencils; {count} explicit negative polarized squares; commuting controls exact.')


if __name__=='__main__': main()
