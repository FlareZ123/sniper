"""Exact rational sign certificates for bipartite even-involution density below 2.
Run from the same directory as involution_agent44.py.
"""
from fractions import Fraction as Q
from math import log
from involution_agent44 import F, polyF, gcd

# Base: two K_m,n copies share two same-side terminals. The involution
# interchanges the terminals and one pair of leaves in just one copy.
def base(m,n,x):
    y=x-1
    A=F(m-1,n,x)/x
    B=(F(m,n,x)-F(m-1,n,x))/(x*y)
    P=x*(A*A+y*B*B)
    Qpoly=F(m-1,n,x)*F(m-1,n-1,x)/x
    return P,Qpoly

def factors(m,n,x):
    P,Qpoly=base(m,n,x)
    f1=(x-1)**2-(x-1)+1
    f2=P/(x*(x-1))
    return f1,f2,-Qpoly/P

# OP sign is that of f1**a*f2**b - R, because P*f1**a*f2**b>0.
# Logarithms only select candidate exponents; assertions use exact rationals.
for u,v,n in [(Q(1009,1000),Q(1011,1000),3), (Q(109,100),Q(111,100),3),
              (Q(119,100),Q(121,100),3), (Q(139,100),Q(141,100),3),
              (Q(179,100),Q(181,100),5)]:
    m=5
    assert gcd(polyF(m,n),polyF(m-1,n))==[0,-1,1]
    f,g,R=factors(m,n,u)
    Fv,Gv,Rv=factors(m,n,v)
    assert 0<f<1 and 0<Fv<1 and g>1 and Gv>1 and R>0 and Rv>0
    # For each x, sign crosses at a=(b log f2 - log R)/(-log f1).
    for b in range(1,1001):
        a0=(b*log(float(g))-log(float(R)))/(-log(float(f)))
        a1=(b*log(float(Gv))-log(float(Rv)))/(-log(float(Fv)))
        a=round((a0+a1)/2)
        if a>0 and min(a0,a1)+1<a<max(a0,a1)-1:
            break
    else: raise AssertionError('no exponents')
    s0=f**a*g**b-R
    s1=Fv**a*Gv**b-Rv
    assert s0*s1<0
    Vbase=2*(m+n-2)+2
    V=Vbase+2*a*(4-2)+2*b*(Vbase-2)
    assert V%2==0
    print('PASS',m,n,a,b,'order',V,'root bracket',u,v,'signs',s0>0,s1>0)
