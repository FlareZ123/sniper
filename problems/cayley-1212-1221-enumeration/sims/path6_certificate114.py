#!/usr/bin/env python3
"""Exact rational certificate for the six-type saturated 1221 lower bound.

No numerical quadrature or floating-point comparison is used.  Taylor
polynomials and explicit uniform error bounds enclose the radius and its
logarithmic derivatives.  See path-optimization-infinite-agent114.md.
"""
from fractions import Fraction as Q
from math import comb, factorial

# Polynomial helpers (ascending powers, exact rational coefficients).
def add(p, q):
    z = [Q(0)] * max(len(p), len(q))
    for i, x in enumerate(p): z[i] += x
    for i, x in enumerate(q): z[i] += x
    return z

def mul(p, q):
    z = [Q(0)] * (len(p)+len(q)-1)
    for i, x in enumerate(p):
        if x:
            for j, y in enumerate(q): z[i+j] += x*y
    return z

def scale(p, x): return [x*y for y in p]

def int01(p): return sum(x/Q(i+1) for i,x in enumerate(p))

def int_v1(p): return [int01(p)] + [-x/Q(i+1) for i,x in enumerate(p)]

def one_minus_square(k):
    p = [Q(0)]*(2*k+1)
    for j in range(k+1): p[2*j] = Q((-1)**j*comb(k,j))
    return p

# Exact rational intervals, inclusive endpoints.
def iv(x): return (Q(x),Q(x))

def plus(x,y): return (x[0]+y[0],x[1]+y[1])

def neg(x): return (-x[1],-x[0])

def sub(x,y): return plus(x,neg(y))

def prod(x,y):
    t=[a*b for a in x for b in y]
    return min(t),max(t)

def div(x,y):
    assert y[0]>0
    return prod(x,(1/y[1],1/y[0]))

def around(x,e): return x-e,x+e

def total(xs):
    r=iv(0)
    for x in xs: r=plus(r,x)
    return r

# For 1<=x<=2 use log x = 2 sum z^(2k+1)/(2k+1), z=(x-1)/(x+1).
# The remainder after N terms is at most 2 z^(2N+1)/((2N+1)(1-z^2)).
def log_unit(x,N=36):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    w=2*sum(z**(2*k+1)/Q(2*k+1) for k in range(N))
    return (w,w+2*z**(2*N+1)/(Q(2*N+1)*(1-z*z)))

LOG2=log_unit(Q(2))

def log_point(x):
    assert x>0
    # Round argument outwards to keep exact intermediate fractions small.
    D=10**30
    lo=Q(x.numerator*D//x.denominator,D)
    hi=lo+Q(1,D)
    assert lo>0
    def bound(y):
        k=0
        while y<1: y*=2; k-=1
        while y>2: y/=2; k+=1
        return plus(log_unit(y),prod(iv(k),LOG2))
    return bound(lo)[0],bound(hi)[1]

def log_iv(x): return log_point(x[0])[0],log_point(x[1])[1]


def certificate():
    eta=Q(183,5000); rho=Q(133,500); a=eta/2
    p=[Q(x,10**6) for x in (17,4552,113594,381837,381837,113594,4552,17)]
    assert sum(p)==1 and 0<a<1 and rho/(1-a)<1
    N=8; M=14
    # I(v) = integral_v^1 du/(1-a(1-u^2)).
    # Ie(v) = partial_eta I(v) = integral_v^1 (1-u^2)/(2 A(u)^2) du.
    I=[Q(0)]; Ie=[Q(0)]
    for k in range(N+1):
        I=add(I,scale(int_v1(one_minus_square(k)),a**k))
        Ie=add(Ie,scale(int_v1(one_minus_square(k+1)),Q(k+1,2)*a**k))
    err_I=a**(N+1)/(1-a)
    # sum_{k=N+1}^infty (k+1) a^k / 2
    err_Ie=a**(N+1)*((N+2)-(N+1)*a)/(2*(1-a)**2)
    # B(v)=exp(-rho I(v)), I_pol is nonnegative on [0,1].
    # Lipschitz bound |exp(-rho I)-exp(-rho I_pol)| <= rho*err_I.
    # Alternating Taylor remainder bounded by (rho/(1-a))^(M+1)/(M+1)!.
    z=scale(I,-rho); power=[Q(1)]; B=[Q(1)]
    for k in range(1,M+1):
        power=mul(power,z)
        B=add(B,scale(power,Q(1,factorial(k))))
    err_B=rho*err_I+(rho/(1-a))**(M+1)/factorial(M+1)
    # Integral of v times each quantity. |B|<=1, |I_pol|<=1/(1-a),
    # |Ie_pol|<=1/(2(1-a)^2).
    v=[Q(0),Q(1)]
    R=around(int01(mul(v,B)),err_B/2)
    K=around(int01(mul(mul(v,B),I)),(err_I+err_B/(1-a))/2)
    Ke=around(int01(mul(mul(v,B),Ie)),(err_Ie+err_B/(2*(1-a)**2))/2)
    T1=div(prod(iv(eta*rho),Ke),R)
    T2=div(prod(iv(rho),K),R)
    theta=[prod(iv(Q(1,2)),t) for t in (T1,T2,sub(iv(1),plus(T1,T2)),sub(iv(1),plus(T1,T2)),T2,T1)]
    u=[total(theta[max(0,i-2):min(i+1,6)]) for i in range(8)]
    assert all(t[0]>0 for t in theta+u)
    J=sub(sub(neg(log_iv(R)),prod(T1,log_iv(iv(eta)))),prod(T2,log_iv(iv(rho))))
    H=neg(total(prod(iv(x),log_iv(iv(x))) for x in p))
    logC=plus(plus(prod(iv(3),log_iv(iv(3))),J),total(prod(x,sub(log_iv(iv(y)),log_iv(x))) for x,y in zip(u,p)))
    logG=sub(logC,prod(iv(2),log_iv(H)))
    threshold=Q(130366,100000)
    assert logG[0]>log_iv(iv(threshold))[1]
    assert logG[1]<log_iv(iv(Q(130367,100000)))[0]
    print('Exact certificate: 1.30366 < Gamma^2 < 1.30367')
    print('Radius interval:',float(R[0]),float(R[1]))
    print('Total outer mass:',float(T1[0]),float(T1[1]))
    print('Total middle mass:',float(T2[0]),float(T2[1]))
    print('Width(log Gamma^2):',float(logG[1]-logG[0]))

if __name__=='__main__': certificate()
