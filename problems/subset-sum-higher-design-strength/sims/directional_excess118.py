#!/usr/bin/env python3
"""Exact univariate sign certificate for the large directional-excess exclusion.
All coefficients are integers. No sampling, numerical root finding or CAS.
"""
class P(tuple):
    def __new__(cls,a=0):
        if isinstance(a,int):a=[a]
        a=list(a)
        while a and a[-1]==0:a.pop()
        return tuple.__new__(cls,a)
    def __add__(a,b):
        b=P(b)
        return P((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
    __radd__=__add__
    def __neg__(a):return P(-v for v in a)
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        b=P(b);c=[0]*(len(a)+len(b))
        for i,v in enumerate(a):
            for j,w in enumerate(b):c[i+j]+=v*w
        return P(c)
    __rmul__=__mul__
    def __pow__(a,n):
        assert n>=0;c=P(1)
        while n:
            if n&1:c=c*a
            n//=2
            if n:a=a*a
        return c

def poly(m,n,j,h,shift=2200):
    # r=shift+x; scale Q,r,eta by M=4jh. Then A,B,C,T
    # scale by M^2, so the homogeneous inverse scales by M^21.
    rr=P([shift,1]);M=4*j*h
    q=m*((8*rr+n)**2-4*j*rr**2);r=M*rr;e=2*h*(8*rr+n)
    U=(2*q-r)*(4*q-r);F=r*r+n*M*q
    A=2*U+(8*q-6*r-n*M)*e;B=2*F;C=e*(e+2*q);T=F
    L=B*B*(C*j-T);N=C*A*A*j*j-B*B*T
    H=A*A*T-B*B*C;S=A*q+B*e;Z=2*A*A*j*(C*j-T)-N
    W=N-2*L;V=4*B*L*L-A*N*(N+2*L)
    return q*H*V+S*((H+2*C*B*B)*W*W-4*H*(N-L)*L)-2*C*A*(3*q-r)*B*B*W*Z
if __name__=="__main__":
    from fractions import Fraction as F
    from collections import Counter
    assert F(900)*F(47,20)/2200<4
    assert (8+F(900,2200))/(F(997,1000)*F(17,10)*F(8,9))<6
    assert (8+F(4,2200))**2/8<9
    assert (8+F(4,2200))**2/4-1<16
    count=Counter()
    for m in range(1,5):
        for n in range(1,5):
            for j in range(1,9):
                for h in range(1,16):
                    p=poly(m,n,j,h)
                    assert p and p[0],(m,n,j,h,"zero constant")
                    sign=1 if p[0]>0 else -1
                    assert all(sign*v>=0 for v in p),(m,n,j,h,"mixed sign")
                    count[m,sign]+=1
    assert sum(count.values())==1920
    print("PASS: 1920 unbounded sign certificates",sorted(count.items()))
