#!/usr/bin/env python3
"""Exact scalar and q=11 endpoint checks for the rank-three transition theorem.
No numerical threshold/sign inference is used in the theorem. Python stdlib only.
"""
from fractions import Fraction as F
from math import comb


def shifted(p, at=11):
    """Ascending coefficients p evaluated at at+v."""
    return [sum(F(p[j])*comb(j,i)*at**(j-i) for j in range(i,len(p)))
            for i in range(len(p))]


def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return r


def add(*ps):
    r=[F(0)]*max(map(len,ps))
    for p in ps:
        for i,a in enumerate(p): r[i]+=a
    return r


def scale(p,k): return [k*a for a in p]


def cubic_at(x):
    # f_q(x), for x a polynomial in q
    return add(mul(mul(x,x),x), scale(mul([1,1,1],mul(x,x)),-1),
               mul([-4,2,2,3],x), [1,2,2,-6])


def f(q,x):
    return x**3-(q*q+q+1)*x*x+(3*q**3+2*q*q+2*q-4)*x-6*q**3+2*q*q+2*q+1


def h_coeffs(m,n):
    h=[1]
    for j in range(1,n+1):
        h.append(sum((-1)**(k-1)*m[k]*h[j-k]
                     for k in range(1,min(6,j)+1)))
    return h


def det3(a):
    return (a[0][0]*(a[1][1]*a[2][2]-a[1][2]*a[2][1])
           -a[0][1]*(a[1][0]*a[2][2]-a[1][2]*a[2][0])
           +a[0][2]*(a[1][0]*a[2][1]-a[1][1]*a[2][0]))


def bareiss(a):
    a=[row[:] for row in a]; prev=1; sign=1
    for k in range(len(a)-1):
        j=next((i for i in range(k,len(a)) if a[i][k]),None)
        if j is None:return 0
        if j!=k:a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%prev==0
                a[i][j]=x//prev
        for i in range(k+1,len(a)):a[i][k]=0
        prev=p
    return sign*a[-1][-1]


def main():
    # Strict signs on q>=11, by coefficient shifts, including the original
    # cubic root brackets and two new t-brackets.
    for x,sgn in [([F(19,10)],-1),([2],1),([0,3],1),
                  ([0,F(9,2)],-1),([1,1,1],1)]:
        coeff=shifted(scale(cubic_at(x),sgn))
        assert coeff[0]>0 and all(c>=0 for c in coeff)
    for p in [[-8,60,-84,-57,90], mul([1,-2,1],[1,-3,-2,1])]:
        coeff=shifted(p);assert coeff[0]>0 and all(c>=0 for c in coeff)
    q=11
    assert F(q,2)>F(14,3)+F(4,3*q)
    assert F(43,66)>F(16,25)
    assert F(3,2)*F(9,2)*q+1 < q*q-F(7,2)*q-1
    assert q*q-8*q-1>F(q*q,4)
    assert F(18,q)+F(12,q*q)<2
    assert q*q-F(7,2)*q-3>F(13,20)*q*q
    assert 3*q-2>F(14,5)*q
    A=F(13,20)*q*q; B=F(14,5)*q
    delta_ratio=2*(1/A+1/B+F(22,5)*q*((2*q+4)/A**2+13/B**2))
    assert delta_ratio==F(140570,77077)<2
    assert F(2*q+4,1)/A < F(5,q) and F(13,3*q-1)<F(5,q)
    assert F(33,32)**4<2
    # Compare derivative remainder to (r-1)/(8 q^(3/2)), using
    # sqrt(11)<4, and q^(3/2)<44 at q=11 for the endpoint remainder.
    assert 18*3**9*(512+25*9)*4 < 32**9
    assert 18*3**9*44*45 < 4*32**9
    # A50's earlier uniform error bound, base n=9.
    assert 19*3**9*10*16 < 4*32**9
    # First partial band: exact interval arithmetic for H_0..H_11.
    lo,hi=F(1930248654,10**9),F(1930248655,10**9)
    assert f(q,lo)<0<f(q,hi)
    H=[(F(1),F(1)),(lo,hi)]
    for j in range(2,12):
        a,b=H[-1]; c,d=H[-2]
        v=[lo*a,lo*b,hi*a,hi*b]
        H.append((min(v)-d,max(v)-c))
    assert all(a>0 for a,b in H[:11]) and H[11][1]<0
    m=[1,133,4256,7987,4256,133,1]
    h=h_coeffs(m,13)
    C=det3([[h[11+j-i] for j in range(3)] for i in range(3)])
    M=[[m[3+j-i] if 0<=3+j-i<=6 else 0 for j in range(11)] for i in range(11)]
    assert C==bareiss(M)==-331088933230336596078108769006460332000
    print('PASS: 7 shifted-polynomial sign certificates, derivative and endpoint budgets, q=11 exact angle and central determinant')
    print('delta derivative ratio bound',delta_ratio,'; C_11(11)=',C)


if __name__=='__main__':main()
