#!/usr/bin/env python3
"""Exact certificate for the three-full-block chainlink theorem.
Dependency: SymPy. All calculations rational/integer, no floating point.
"""
from math import comb, gcd
from itertools import permutations
import sympy as sp

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def det3(a):
    return sum((-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3)) *
               a[0][p[0]]*a[1][p[1]]*a[2][p[2]] for p in permutations(range(3)))

def omega(R,m):
    return det3([[choose(m+R+j-i-1,R+2*(j-i))
                  for j in range(3)] for i in range(3)])

def hpoly(R):
    n=3*R;D=n-R
    a=[omega(R,m) for m in range(1,D//2+2)]
    h=[sum((-1)**i*comb(n+1,i)*a[k-i] for i in range(k+1)) for k in range(D//2+1)]
    h+=h[:(D+1)//2][::-1]
    for m in range(1,D+2):
        assert omega(R,m)==sum(h[k]*choose(m+n-1-k,n) for k in range(D+1))
    assert h[0]==h[-1]==1 and min(h)>0
    return h

def gamma(h):
    d=len(h)-1;v=h[:];g=[]
    for j in range(d//2+1):
        g.append(v[j]);c=v[j]
        for k in range(j,d-j+1):v[k]-=c*comb(d-2*j,k-j)
    assert not any(v)
    return g

def variations(p):
    signs=[1 if x>0 else -1 for x in p if x]
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def shift2(p):
    # p(1+2x), ascending integer coefficients.
    a=p[:];d=len(a)-1
    for k in range(d-1,-1,-1):
        for j in range(k,d):a[j]+=a[j+1]
    return [v<<i for i,v in enumerate(a)]

def isolate(p):
    # Descartes subdivision of (0,infinity); each step bisects the
    # projective coordinate x/(1+x) by replacing x with 1+2x or x/(2+x).
    stack=[p];count=0;nodes=0
    while stack:
        a=stack.pop();nodes+=1
        assert nodes<1000000
        while len(a)>1 and a[-1]==0:a.pop()
        v=variations(a)
        if v==0:continue
        if v==1:count+=1;continue
        right=shift2(a)
        mult=0
        while len(right)>1 and right[0]==0:
            right=right[1:];mult+=1
        assert mult<=1
        count+=mult
        left=shift2(a[::-1])[::-1]
        for b in (left,right):
            gg=0
            for vv in b:
                gg=gcd(gg,vv)
                if gg==1:break
            if gg>1:b=[vv//gg for vv in b]
            stack.append(b)
    return count

def verify_finite(cutoff=40):
    roots=0
    for R in range(1,cutoff):
        g=gamma(hpoly(R))
        assert all(c>0 for c in g),(R,g)
        assert isolate([(-1)**i*c for i,c in enumerate(g)])==len(g)-1,(R,g)
        roots+=len(g)-1
    print(f'finite R=1..{cutoff-1}, {roots} distinct strictly negative gamma roots')

def verify_algebra():
    R,Y,v,c,t=sp.symbols('R Y v c t');rows=[]
    for i in range(1,4):
        a=R+3-2*i
        rows.append([(a+3)*(a+2)*(a+1)*a,(a+3)*(a+2)*(Y-a*a),(Y-a*a)*(Y-(a+2)**2)])
    P=(8*R**3+24*R**2+10*R+3)*Y**3+(24*R**4+44*R**3-99*R**2-116*R-33)*Y**2+(18*R**5+21*R**4-124*R**3-78*R**2+106*R+57)*Y+3*R**6-33*R**4+57*R**2-27
    assert sp.expand(sp.Matrix(rows).det()-16*P)==0
    for u,sgn in [(0,1),(sp.Rational(1,2),-1),(1,1),(sp.Rational(97,50),-1)]:
        coeffs=sp.Poly(P.subs(Y,-u*(R+1)).subs(R,40+v),v).all_coeffs()
        assert all(sgn*c0>0 for c0 in coeffs)
    d=sp.Rational(9,5)*c+t
    moment=20*(d-1)*(2*d+3*c-4)-27*(d+c-1)*(d+c-2)
    assert all(a>0 for a in sp.Poly(moment.subs(c,41+v),v,t).coeffs())
    assert 2-sp.Rational(25,423)>sp.Rational(97,50)
    z=sp.Symbol('z');expr=1+z+sp.Rational(9,5)*(1-z)**2/z
    assert sp.Rational(14,5)-sp.Rational(9,5)/sp.Rational(3,5)**2<0
    assert expr.subs(z,sp.Rational(3,5))>sp.Rational(97,50)
    print('all shifted polynomial, moment and threshold certificates exact')

if __name__=='__main__':
    verify_algebra()
    verify_finite()
