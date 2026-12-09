#!/usr/bin/env python3
"""Exact rational certificate for Lee--Noel Q7.2 interval (1.964,1.9653).
No numerical optimization or third-party dependency is needed.
"""
from fractions import Fraction as Q
from math import isqrt


def rising(r, n):
    z = Q(1)
    for i in range(n):
        z *= (r+i)/(i+1)
    return z


def binom(r, n):
    z = Q(1)
    for i in range(n):
        z *= (r-i)/(i+1)
    return z


def sum_upper(x, r, n=16):
    assert 0 < x < 1 and 0 <= r <= 2 and n % 2 == 0
    z = 2*sum(rising(r,j)*x**j for j in range(0,n+1,2))
    m = n+2
    return z + 2*x**m*((m+1)-m*x)/(1-x)**2


def sqrt_upper(v, den=10**14):
    return Q(isqrt((v.numerator*den**2)//v.denominator)+1, den)


def tri_lower(x):
    v = 1-3*x
    assert 0 <= v <= 1
    return Q(4,9)*(1+9*x-v*sqrt_upper(v))


def pow_plus_lower(x,r,n=13):
    assert 0 < x < 1 and 1 < r < 2 and n%2==1
    return sum(binom(r,j)*x**j for j in range(n+1))


def pow_plus_upper(x,r,n=14):
    assert 0 < x < 1 and 1 < r < 2 and n%2==0
    return sum(binom(r,j)*x**j for j in range(n+1))


def pow_minus_upper(x,r,n=16):
    assert 0 < x < 1 and 1 < r < 2
    return sum(binom(r,j)*(-x)**j for j in range(n+1))+x**(n+1)/(1-x)


def check():
    for x,r in [(Q(3,16),Q('1.93')),(Q('.1355'),Q('1.9637')),(Q('.135'),Q('1.964'))]:
        d=2+6*x*x-sum_upper(x,r)
        assert d>0
        print('sum exclusion',str(x),str(r),'certified margin >',float(d))
    for x,r in [(Q('.1355'),Q('1.93')),(Q('.135'),Q('1.9637'))]:
        d=tri_lower(x)*pow_plus_lower(x,r)-1
        assert d>0
        print('triangle exclusion',str(x),str(r),'certified margin >',float(d))
    p=Q('0.5663934'); q=1-p; x=p-q; r=Q('1.9653')
    sizes=[q,p/2,p/2]; M=[[Q(0),Q(1),Q(1)],[Q(1),Q(0),2*x/p],[Q(1),2*x/p,Q(0)]]
    assert all(0<=M[i][j]<=1 for i in range(3) for j in range(3))
    assert all(sum(sizes[j]*M[i][j] for j in range(3))==p for i in range(3))
    def tri(M):
        return sum(sizes[i]*sizes[j]*sizes[k]*M[i][j]*M[j][k]*M[k][i] for i in range(3) for j in range(3) for k in range(3))
    a=tri(M); b=tri([[1-z for z in row] for row in M])
    assert a==3*p*q*x and b==2*q**3+x**3
    da=1-8*a*pow_plus_upper(x,r); db=1-8*b*pow_minus_upper(x,r)
    assert da>0 and db>0
    print('strict upper witness: p=',p,'r=',r,'red margin >',float(da),'blue margin >',float(db))
    print('PASS: all comparisons were exact rational arithmetic')


if __name__=='__main__': check()
