#!/usr/bin/env python3
"""Exact rational certificate for CDH first-zero endpoint slopes.
No external libraries or floating-point decisions. See endpoint-review-agent86.md.
"""
from fractions import Fraction as Q
from math import factorial


def add(a,b):
    return a[0]+b[0], a[1]+b[1]

def neg(a):
    return -a[1],-a[0]

def sub(a,b):
    return add(a,neg(b))

def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v),max(v)

def exact(x):
    return Q(x),Q(x)

def scale(a,x):
    return mul(a,exact(x))


def atan_bounds(z,n):
    assert 0<z<1 and n%2==0
    s=sum(((-1)**k*z**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0))
    return s,s+z**(2*n+1)/Q(2*n+1)


def log_unit(x,n=42):
    assert 1<=x<=2
    z=(x-1)/(x+1)
    s=2*sum((z**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0))
    r=2*z**(2*n+1)/(Q(2*n+1)*(1-z*z))
    return s,s+r


def log_unit_interval(x):
    return log_unit(x[0])[0],log_unit(x[1])[1]


def round_out(x,scale=10**30):
    lo=x[0]*scale; hi=x[1]*scale
    return Q(lo.numerator//lo.denominator,scale),Q(-(-hi.numerator//hi.denominator),scale)

# Machin identity + alternating bounds. Rounding outward reduces denominator size.
PI=round_out(sub(scale(atan_bounds(Q(1,5),26),16),scale(atan_bounds(Q(1,239),26),4)))
LN2=log_unit(Q(2))

def euler_gamma():
    # gamma = - integral_0^infty e^{-x} log x dx.
    # Integrate the degree-N Taylor polynomial on [0,M] exactly.
    M,N=64,320
    A=B=Q(0)
    term=Q(M)
    for k in range(N+1):
        A+=term/(k+1)
        B+=term/(k+1)**2
        term*=-Q(M,k+1)
    val=sub(exact(B),scale(scale(LN2,6),A))
    # Lagrange error |R_N(x)|<=x^(N+1)/(N+1)!; log M<6.
    error=(Q(1,(N+2)**2)+Q(6*M**(N+2),N+2))/factorial(N+1)
    # |positive tail|<= (M+1)e^{-M} < (M+1)(2/5)^M, e>5/2.
    tail=(M+1)*Q(2,5)**M
    return round_out((val[0]-error-tail,val[1]+error))

GAMMA=euler_gamma()


def positive_power(t,n):
    assert t[0]>=0
    return t[0]**n,t[1]**n


def ci_si(t,ln_t):
    # Ci=gamma+ln t+sum_{k>=1} (-1)^k t^(2k)/(2k(2k)!)
    # Si=sum_{k>=0} (-1)^k t^(2k+1)/((2k+1)(2k+1)!).
    assert 0<t[0]<=t[1]<Q(22,7)
    ci=add(GAMMA,ln_t); si=exact(0)
    # Alternating tails: ratio<1 for all terms at these t.
    assert (Q(22,7)**2)*2 < 4*3*4
    assert Q(22,7)**2 < 3*2*3
    N=20
    for k in range(1,N+1):
        ci=add(ci,scale(positive_power(t,2*k),Q((-1)**k,2*k*factorial(2*k))))
    # k=N+1 negative; remainder in [-next,0].
    k=N+1
    ci=add(ci,(-t[1]**(2*k)/Q(2*k*factorial(2*k)),Q(0)))
    for k in range(N):
        si=add(si,scale(positive_power(t,2*k+1),Q((-1)**k,(2*k+1)*factorial(2*k+1))))
    # k=N positive; remainder in [0,next].
    k=N
    si=add(si,(Q(0),t[1]**(2*k+1)/Q((2*k+1)*factorial(2*k+1))))
    return ci,si


def show(name,x,lo,hi):
    lo,hi=Q(lo),Q(hi)
    assert lo<x[0]<=x[1]<hi,(name,x)
    # No numeric predicate below: displayed interval is integer-rounded outward.
    q=10**16
    v=round_out(x,q)
    print(name, v[0],v[1], 'inside',lo,hi)


def main():
    show('gamma',GAMMA,'0.5772156649015328','0.5772156649015330')
    t=PI
    log_half=log_unit_interval(scale(PI,Q(1,2)))
    ci,si=ci_si(t,add(LN2,log_half))
    c2=scale(add(mul(t,ci),si),Q(1,2))
    ca=scale(sub(mul(t,ci),si),Q(1,2))
    t=scale(PI,Q(1,2))
    ci,_=ci_si(t,log_half)
    c1=scale(sub(mul(t,ci),exact(1)),Q(1,2))
    show('C2',c2,'1.0416858116364','1.0416858116365')
    show('Cdiag',ca,'-0.8102512403461','-0.8102512403460')
    show('C1',c1,'-0.1292915552370','-0.1292915552369')
    assert c2[0]>1
    print('All three independent Ci/Si endpoint slope enclosures passed.')

if __name__=='__main__': main()
