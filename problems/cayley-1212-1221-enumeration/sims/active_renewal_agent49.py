#!/usr/bin/env python3
"""Exact rational leading-excursion certificates for Agent49.
No floating point is used in the asserted bounds. The integer recurrence
A_m(i)=(m+1)! a_m(i) avoids expensive Fraction-valued tables.
"""
from fractions import Fraction as F
from math import factorial


def coeffs(N):
    """Return B_L=L! b_L for 2<=L<=N."""
    a = list(range(2*N+1))
    out = []
    for m in range(N-1):
        out.append(a[1])
        s = 0
        nxt = []
        for i in range(len(a)-2):
            s += a[i]
            nxt.append(i*a[i+2]+(m+2)*s)
        a = nxt
    return out


def partial(bs, z):
    p, q = z.numerator, z.denominator
    N = 0
    pp = p
    for L, b in enumerate(bs, 2):
        pp *= p
        N = N * L*q + b*pp
    M = len(bs)+1
    return F(N, factorial(M)*q**M)


def exp_upper(x, n=20):
    """For 0<=x<=1, bound e^x by Taylor terms through n plus 2/(n+1)! ."""
    assert 0 <= x <= 1
    return sum((x**k / factorial(k) for k in range(n+1)),F(0)) + F(2,factorial(n+1))


def rise2(j,k):
    p=1
    for s in range(k):p*=j+2*s
    return p


def main():
    # z=7/25 is reached with inverse exponent at least 3/50,
    # starting at u0=99/100 in the analytic characteristic.
    u0,u,z0=F(99,100),F(3,50),F(7,25)
    z_lower=((u*u-3*u+3)-(u0*u0-3*u0+3)*exp_upper(u0-u))/(1-u)
    assert z_lower>z0
    # C(z)=1+100z, D>=1/2, a<=50/3; Q(z0)<=z0*A_1(z0)/2.
    bound=z0/2*(1+100*z0)*2/u
    assert bound < 136
    bs=coeffs(1024)
    assert bs[:5]==[1,5,42,501,7765]
    for k in range(1,21):
        for j in range(1,51):
            assert (k+1)*sum(rise2(h,k) for h in range(1,j+1)) <= rise2(j,k+1)
    def bracket(z, M):
        lo=partial(bs[:M-1],z)
        return lo,lo+136*(z/z0)**(M+1)
    lo,hi=bracket(F(1,4),220)
    tc_lo,tc_hi=F(1,2)+2*lo,F(1,2)+2*hi
    assert F(630169,1000000)<tc_lo<=tc_hi<F(630171,1000000)
    print('balanced renewal/top crossing t_c in [0.630169,0.630171] (rigorous)')
    lam=F(36,5)
    lo,hi=bracket(2/lam,1024)
    # Q(1/lam) <= Q(2/lam)/4 because every degree is >=2.
    assert 3/lam+F(5,4)*hi<1
    print('full all-active at t=1: uniform renewal upper test PASS at lambda=36/5')
    # A stricter point gives a lower bound from the short-excursion mechanism
    # at t=1/2: target lambda=7/2 > top constant 3.
    t,lam=F(1,2),F(7,2)
    assert 3/lam+(2/t)*partial(bs[:20],F(3,2)*t/lam)>1
    print('full all-active at t=1/2: lower growth > 7/2 by finite renewal')
    print('PASS 1000 rising-factorial inequalities and exact rational tail certificates')

if __name__=='__main__':main()
