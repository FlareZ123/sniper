#!/usr/bin/env python3
"""Exact diagnostics for A108's rectangular Wronskian discriminant theorem.

Uses the literal Laguerre coefficients, derivative rows and polynomial
Bareiss determinants, not the tableau coefficient formula or the
normalization recurrence. The degree and scalar identities are separately
checked on a larger integer grid. Tested with Python 3 and SymPy 1.14.0.
"""
from fractions import Fraction
from math import factorial, prod
import argparse
import sympy as sp
from sympy.polys.rings import ring
from sympy import QQ

R, z = ring('z', QQ)

def binom_integer(a, k):
    return prod(a-i for i in range(k))//factorial(k)

def laguerre_scaled(h, alpha):
    return sum(((-1)**k*(factorial(h)//factorial(k))*binom_integer(h+alpha,h-k)*z**k
                for k in range(h+1)), R.zero)

def determinant(M):
    M = [row[:] for row in M]
    n = len(M)
    if n == 0:
        return R.one
    prev, sign = R.one, 1
    for k in range(n-1):
        if not M[k][k]:
            i = next((i for i in range(k+1,n) if M[i][k]), None)
            if i is None:
                return R.zero
            M[k], M[i] = M[i], M[k]
            sign = -sign
        pivot = M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j] = (pivot*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
            M[i][k] = R.zero
        prev = pivot
    return sign*M[-1][-1]

def wronskian(part, alpha):
    h = [part[i]+len(part)-i-1 for i in range(len(part))]
    row = [laguerre_scaled(k,alpha) for k in h]
    M = []
    for _ in part:
        M.append(row)
        row = [x.diff(z) for x in row]
    W = determinant(M)
    return W.exquo(R(W.LC))

def mult(a,b,j):
    return min(a,b,j,a+b-j)

def D(a,b,j):
    p = mult(a,b,j)
    return p*p*abs(a-j)+2*(p**3-p)//3

def E(a,b,j):
    p = mult(a,b,j)
    return j*(p*p-2*max(a-j,0)*max(b-j,0))

def predicted(a,b,alpha):
    return (-1)**(b*(a//2))*prod(Fraction(j)**E(a,b,j)*(alpha+j)**D(a,b,j)
                                for j in range(1,a+b))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--size',type=int,default=5)
    parser.add_argument('--scalar',type=int,default=50)
    args=parser.parse_args()
    scalar=0
    for a in range(1,args.scalar+1):
        for b in range(1,args.scalar+1):
            assert sum(D(a,b,j) for j in range(1,a+b)) == a*b*(a*b-1)//2
            if b>=2:
                for j in range(2,a+b):
                    L=E(a,b,j)+D(a,b,j+1)
                    Rhs=(E(a,b-1,j)+D(a,b-1,j-1)+2*a*mult(a,b-1,j-1)
                        +(a-1)*((j<=a)+(j<a)+(j<b)-1)+a*(j==a))
                    assert L==Rhs,(a,b,j,L,Rhs)
                    scalar+=1
    print(f'scalar: {args.scalar**2} rectangular degree identities, {scalar} normalization exponent identities')
    checks=0
    x=sp.Symbol('z')
    for a in range(1,args.size+1):
        for b in range(1,args.size+1):
            for alpha in sorted(set([-a-b-1,-b,-1,0,1,2]+list(range(1-a-b,0)))):
                P=wronskian([b]*a,alpha)
                assert P.degree()==a*b and P.LC==1
                d=sp.discriminant(P.as_expr(),x)
                expected=predicted(a,b,alpha)
                assert d==sp.Rational(expected.numerator,expected.denominator),(a,b,alpha,d,expected)
                checks+=1
    print(f'{checks} literal Wronskian discriminants matched (a,b <= {args.size})')

if __name__=='__main__':
    main()
