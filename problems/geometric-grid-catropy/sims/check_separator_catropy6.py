#!/usr/bin/env python3
"""Exact rational certificate for the L-grid unique optimizer.

No numerical optimizer or floating arithmetic enters the assertions. The
analytic existence/uniqueness and series formulas are in the manuscript.
"""
from fractions import Fraction as Q
from functools import lru_cache


@lru_cache(None)
def log_unit(x, n=24):
    """Natural log enclosure on 1<=x<=2 using the atanh series."""
    assert 1 <= x <= 2
    z = (x - 1) / (x + 1)
    lo = 2 * sum((z ** (2*j+1) / (2*j+1) for j in range(n)), Q(0))
    tail = 2*z**(2*n+1) / ((2*n+1)*(1-z*z))
    return lo, lo + tail


@lru_cache(None)
def log_bounds(x):
    x = Q(x)
    assert x > 0
    if x < 1:
        l, u = log_bounds(1/x)
        return -u, -l
    m = 0
    while x > 2:
        m += 1
        x /= 2
    l, u = log_unit(x)
    l2, u2 = log_unit(Q(2))
    return l+m*l2, u+m*u2


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def scale(a,c):
    return (a[0]*c,a[1]*c) if c>=0 else (a[1]*c,a[0]*c)


def sub(a,b):
    return add(a,scale(b,-1))


def mul(a,b):
    vals = [x*y for x in a for y in b]
    return min(vals),max(vals)


def div(a,b):
    assert b[0]>0
    return mul(a,(1/b[1],1/b[0]))


@lru_cache(None)
def f_bounds(t, k=80):
    """E log N!, N geometric mean t, by P(N>=j)=r^j."""
    r = t/(1+t)
    ans = (Q(0), Q(0))
    for j in range(1,k+1):
        ans = add(ans,scale(log_bounds(Q(j)),r**j))
    tail = r**(k+1)*((k+1)/(1-r)+r/(1-r)**2)
    return ans[0], ans[1]+tail


@lru_cache(None)
def fp_bounds(t,k=80):
    r = t/(1+t)
    ans = (Q(0),Q(0))
    for j in range(1,k+1):
        ans = add(ans,scale(log_bounds(Q(j)),j*r**(j-1)/(1+t)**2))
    tail = r**k*((k+1)**2/(1-r)+2*(k+1)*r/(1-r)**2+r*(1+r)/(1-r)**3)/(1+t)**2
    return ans[0], ans[1]+tail


def d_bounds(t):
    # sign of the derivative of h(t) with h in natural-log units
    return add(add(scale(log_bounds(t),-1),sub(f_bounds(2*t),scale(f_bounds(t),2))),
               scale(sub(fp_bounds(t),fp_bounds(2*t)),1+2*t))


def h_bounds(lo,hi):
    # All coefficients and logs are separately enclosed on the root interval;
    # f is increasing by its nonnegative-coefficient series.
    s=(1+2*lo,1+2*hi)
    ln_s=(log_bounds(s[0])[0],log_bounds(s[1])[1])
    ln_t=(log_bounds(lo)[0],log_bounds(hi)[1])
    f2=(f_bounds(2*lo)[0],f_bounds(2*hi)[1])
    f1=(f_bounds(lo)[0],f_bounds(hi)[1])
    num=add(sub(sub(mul(s,ln_s),mul((2*lo,2*hi),ln_t)),f2),scale(f1,2))
    return div(div(num,s),log_bounds(Q(2)))


def main():
    lo,hi=Q(57759664,10**8),Q(57759666,10**8)
    dl,dh=d_bounds(lo),d_bounds(hi)
    assert dl[0]>0 and dh[1]<0
    p0=(1/(1+2*hi),1/(1+2*lo))
    assert Q(46399549,10**8)<p0[0]<p0[1]<Q(46399551,10**8)
    h=h_bounds(lo,hi)
    assert Q(13484404,10**7)<h[0]<h[1]<Q(13484408,10**7)
    # Display only non-authoritative decimals; assertions above use exact Q.
    print('exact root bracket:',lo,hi)
    print('derivative sign intervals:',*(tuple(map(float,x)) for x in (dl,dh)))
    print('separator mass interval:',tuple(map(float,p0)))
    print('catropy interval (bits):',tuple(map(float,h)))
    print('PASS: all assertions exact rational, analytic logarithm/tail bounds in proof')

if __name__=='__main__':
    main()
