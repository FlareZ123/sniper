#!/usr/bin/env python3
"""Exact polynomial arithmetic with SymPy; no numerical root decisions."""
from math import comb, factorial, gcd
from fractions import Fraction
import argparse
import sympy as sp
from sympy.polys.rings import ring
from sympy import ZZ
R,x=ring('x',ZZ)

def primitive(f):
    g=f.primitive()[1]
    return g if g.LC>0 else -g

def signed_hankel(a,m,alternating=False):
    if m==0:return R.one
    D0=[R.one]*(2*m+1);D1=a
    for k in range(2,m+1):
        if alternating:
            D2=[(D1[s+1]**2-D1[s]*D1[s+2]).exquo(D0[s+2]) for s in range(2*m-2*k+1)]
        else:
            D2=[(D1[s]*D1[s+2]-D1[s+1]**2).exquo(D0[s+2]) for s in range(2*m-2*k+1)]
        D0,D1=D1,D2
    return primitive(D1[0])

def direct(m,n):
    L=factorial(n+2*m-2)
    a=[R.from_dict({(k,):comb(n,k)*(L//factorial(k+s)) for k in range(n+1)}) for s in range(2*m-1)]
    return signed_hankel(a,m,True)

def dual(m,n):
    if n==0:return R.one
    base=factorial(m-1)
    a=[R.from_dict({(k,):comb(m,k)*(factorial(2*m-1+s-k)//base) for k in range(m+1)}) for s in range(2*n-1)]
    return signed_hankel(a,n)

def routh(c):
    if len(c)<=2:return all(v>0 for v in c),None
    n=len(c)-1;r=c[::2];s=c[1::2];s += [0]*(len(r)-len(s))
    if r[0]<=0 or s[0]<=0:return False,0
    for k in range(n-1):
        t=[s[0]*r[j+1]-r[0]*s[j+1] for j in range(len(r)-1)]+[0]
        if t[0]<=0:return False,k+2
        g=gcd(*t);t=[v//g for v in t];r,s=s,t
    return True,None

def coefficients(f):return [int(f.get((i,),0)) for i in range(f.degree(),-1,-1)]

def generic_obstruction():
    z=sp.Symbol('z');F=z**4*(z+1)**30
    D=[sp.diff(F,z,j) for j in range(5)]
    U=-sp.Matrix([[D[i+j] for j in range(3)] for i in range(3)]).det(method='domain-ge')
    P=3179*z**6+2244*z**5+1590*z**4+480*z**3+150*z**2+24*z+4
    assert sp.Poly(U-24*z**6*(z+1)**84*P,z).is_zero
    c=list(map(Fraction,[3179,2244,1590,480,150,24,4]));a=c[::2];b=c[1::2]+[Fraction(0)];pivots=[a[0],b[0]]
    for _ in range(5):
        t=[a[j+1]-a[0]*b[j+1]/b[0] for j in range(len(a)-1)]+[Fraction(0)]
        pivots.append(t[0]);a,b=b,t
    assert pivots==[3179,2244,910,Fraction(88248,455),Fraction(182652,3677),Fraction(-22552,15221),4]
    L=[sp.assoc_laguerre(j,sp.Rational(1,2),-z) for j in range(5)]
    U=sp.Matrix([[L[i+j] for j in range(3)] for i in range(3)]).det()
    assert sp.Poly(U+(64*z**6+192*z**5+336*z**4+96*z**3-612*z**2-180*z-45)/9216,z).is_zero
    print('Generic derivative-chain obstruction and noninteger-parameter obstruction: exact PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-order',type=int,default=5);p.add_argument('--max-shift',type=int,default=30);a=p.parse_args()
    for m in range(1,min(4,a.max_order)+1):
        for n in range(min(4,a.max_shift)+1):assert direct(m,n)==dual(m,n),(m,n)
    generic_obstruction();count=0
    for m in range(1,a.max_order+1):
        for n in range(a.max_shift+1):
            f=dual(m,n) if 0<n<m else direct(m,n);c=coefficients(f)
            assert f.degree()==m*n and min(c)>0,(m,n)
            assert routh(c)[0],(m,n,routh(c),f)
            count+=1
        print(f'order {m}, shifts 0..{a.max_shift}: all exact Routh pivots positive; cumulative {count}',flush=True)
