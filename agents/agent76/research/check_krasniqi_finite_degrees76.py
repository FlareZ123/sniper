#!/usr/bin/env python3
"""Krasniqi finite-degree certificate. Rigorous Arb balls + analytic global bounds.

All decision inputs rational. No floating-point sample or quadrature assumption.
The analytic implication is documented at main commit a00f0cd331c6be93160b20913f6e0a27e5ca1a6f.
"""
import argparse
from fractions import Fraction as Q
from functools import lru_cache
from math import factorial, prod
from flint import arb, acb, ctx

ctx.prec = 192
K = 64
I = acb(0, 1)

def aq(x):
    x = Q(x)
    return arb(x.numerator) / x.denominator

def rising(p, r):
    return prod(range(p, p+r))

def C(p, r):
    # sum k^(-4-r) <= 1 + 1/(3+r)
    return rising(p,r) * (1+Q(1,3+r))

@lru_cache(maxsize=16384)
def Z(p,d,t,a):
    # Z_d = E[V^d F_p^(d+1)(tV)], V~Beta(1,1-a).
    # Euler's integral formula, with z on the negative imaginary axis.
    r=d+1
    beta=Q(factorial(d))
    for j in range(2,d+2):
        beta /= j-a
    sm=acb(0)
    for k in range(1,K+1):
        z=acb(0,-aq(t)/k)
        term=z.hypgeom_2f1(p+r,d+1,aq(d+2-a))
        if not term.is_finite():
            raise ArithmeticError(f"nonfinite 2F1 p={p},d={d},t={t},a={a},k={k}")
        sm += term / k**(4+r)
    val=(-(-I)**r * rising(p,r) * aq(beta) * sm).real
    if not val.is_finite() or not val.rad() < arb("1e-14"):
        raise ArithmeticError(f"inadequate finite-sum ball p={p},d={d},t={t},a={a}: {val}")
    tail=Q(rising(p,r),(3+r)*K**(3+r))
    # Constructor radius is rounded outward; rational string is exact input.
    val += arb(0, str(tail))
    return val

def require(cond, label, enclosure=None):
    if not cond:
        raise AssertionError(f"{label}: {enclosure}")
    print(f"PASS {label}: {enclosure}", flush=True)

def alpha_err(p,d,lo,hi):
    return aq((hi-lo)*C(p,d+1)/(1-hi))

def cover(p,d,left,right,lo,hi,threshold):
    """Cover the entire rational rectangle by exact dyadic subintervals."""
    mid_a=(lo+hi)/2
    ae=alpha_err(p,d,lo,hi)
    st=[(left,right,0)]
    accepted=0
    visited=0
    smallest=None
    maxdepth=0
    while st:
        l,r,depth=st.pop()
        x=(l+r)/2
        h=aq((r-l)/2)
        z0=Z(p,d,x,mid_a)
        # Second-order Taylor with global third derivative bound.
        # E|V^(d+3) F^(d+4)| <= C_(d+4).
        z1=Z(p,d+1,x,mid_a)
        z2=Z(p,d+2,x,mid_a)
        lb=(z0.lower()-abs(z1).upper()*h
            -abs(z2).upper()*h*h/2-aq(C(p,d+4))*h**3/6-ae)
        visited+=1
        if lb > aq(threshold):
            accepted+=1
            qlb=lb.lower()
            smallest=qlb if smallest is None or qlb < smallest else smallest
            maxdepth=max(maxdepth,depth)
        else:
            if depth>=18 or visited>100000:
                raise AssertionError(f"unresolved rectangle p={p}, d={d}, [{l},{r}], lb={lb}, target={threshold}")
            st.extend([(x,r,depth+1),(l,x,depth+1)])
    require(accepted>0,f"complete rectangle p={p}, d={d}, [{left},{right}]",
            f"leaves={accepted}, visits={visited}, maxdepth={maxdepth}, uniform lower={smallest}")

def analytic_tails():
    # log 12 < 5/2, log 6 < 9/5 by positive exponential series.
    require(sum(Q(5,2)**j/factorial(j) for j in range(10))>12,"log(12)<5/2")
    require(sum(Q(9,5)**j/factorial(j) for j in range(10))>6,"log(6)<9/5")
    require((1+Q(5,2)+Q(12,11)**3/3)/12**3 < Q(1,400),"amplitude envelope at t>=12")
    require(3*(1+Q(9,5)+Q(6,5)**4/4)/6**3 < Q(47,1000),"p=3 logarithmic slope t>=6")
    require(4*(1+Q(6,5)**4/4)/6**3 < Q(29,1000),"p=4 logarithmic slope t>=6")
    require(Q(3,4)-2*Q(1,400)-14*Q(47,1000)>0,"p=3 global large-t positivity")
    require(Q(1,2)-2*Q(1,400)-14*Q(29,1000)>0,"p=4 global large-t positivity")

def prove(p):
    if p==3:
        lo,hi=Q(866700,10**6),Q(866710,10**6)
        left,right=Q(33,20),Q(21,10)
        curvature=Q(1,100)
        t0=Q(1825484,10**6)
    else:
        lo,hi=Q(798430,10**6),Q(798440,10**6)
        left,right=Q(23,20),Q(29,20)
        curvature=Q(1,10)
        t0=Q(1279291,10**6)
    require(0<lo<hi<Q(7,8),"alpha band within analytic tail range")
    require(left<t0<right,"rational witness inside contact window")
    mid=(lo+hi)/2
    cover(p,0,Q(1,2),left,lo,hi,Q(0))
    cover(p,0,right,Q(12),lo,hi,Q(0))
    cover(p,2,left,right,lo,hi,curvature)
    e1=alpha_err(p,1,lo,hi)
    zl=Z(p,1,left,mid)+e1
    zr=Z(p,1,right,mid)-e1
    require(zl<0,"negative derivative at left window boundary",zl)
    require(zr>0,"positive derivative at right window boundary",zr)
    v=Z(p,0,t0,lo)
    w=Z(p,1,t0,lo)
    low=v.lower()-abs(w).upper()**2/(2*aq(curvature))
    require(low>0,"strong-convexity lower bound at alpha_lo",low)
    high=Z(p,0,t0,hi)
    require(high<0,"negative witness at alpha_hi",high)
    print(f"CERTIFIED UNIQUE GLOBAL CONTACT p={p}, alpha in ({lo},{hi}), t in ({left},{right})",flush=True)
    print(f"degree in ({p-1+lo},{p-1+hi})",flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--p",type=int,choices=(3,4),required=True)
    args=parser.parse_args()
    analytic_tails()
    prove(args.p)
