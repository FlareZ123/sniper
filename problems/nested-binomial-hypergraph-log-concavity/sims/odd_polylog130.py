#!/usr/bin/env python3
"""Exact scalar checks and certified odd-root counts from the polylog theorem.

The integer count uses the analytic theorem, conditional on its cited bulk
input. This code does not perform numerical complex root finding.
"""
from fractions import Fraction as F
from math import comb, factorial, floor, ceil
import argparse


def exp_bounds(x, terms=120):
    x = F(x)
    assert 0 <= x < terms + 1
    p = total = F(1)
    for i in range(1, terms + 1):
        p *= x / i
        total += p
    first = p * x / (terms + 1)
    return total, total + first / (1 - x / (terms + 2))


def log_unit(x, terms=48):
    """Outward dyadic atanh series on [1,2], with exact integer rounding."""
    x = F(x)
    assert 1 <= x <= 2
    scale = 1 << 192
    divup = lambda p,q: (p+q-1)//q
    y = (x - 1) / (x + 1)
    yl = y.numerator*scale//y.denominator
    yu = divup(y.numerator*scale,y.denominator)
    pl,pu = yl,yu
    yl2,yu2 = yl*yl//scale,divup(yu*yu,scale)
    lo=hi=0
    for i in range(terms):
        lo += 2*pl//(2*i+1)
        hi += divup(2*pu,2*i+1)
        pl,pu = pl*yl2//scale,divup(pu*yu2,scale)
    # y <= 1/3, hence 2/(1-y*y) <= 9/4 < 3.
    hi += divup(3*pu,2*terms+1)
    return F(lo,scale),F(hi,scale)


def log_bounds(x, terms=48):
    x = F(x)
    assert x > 0
    k = x.numerator.bit_length() - x.denominator.bit_length()
    u = x / (F(2)**k)
    if u < 1:
        k -= 1
        u *= 2
    assert 1 <= u < 2
    lo, hi = log_unit(u, terms)
    l2, h2 = log_unit(2, terms)
    if k < 0:
        return lo+k*h2, hi+k*l2
    return lo+k*l2, hi+k*h2


def s0(x): return x/(1-x)
def s1(x): return x/(1-x)**2
def s2(x): return x*(1+x)/(1-x)**3


def scalar_checks():
    D = 10**8
    H = 38
    q = F(1,1000)
    l, r = 2*q, q
    # Endpoint bounds; monotonic extension is in the written proof.
    assert exp_bounds(18)[0] > 1000*39**3
    assert exp_bounds(18)[1] < D
    assert exp_bounds(F(62,10))[1] < 540
    assert exp_bounds(9)[0] > 6480
    assert exp_bounds(F(288,100))[1] < 18
    assert exp_bounds(F(69,100))[1] < 2
    assert exp_bounds(4)[0] > 37
    assert exp_bounds(F(15,100))[0] > F(100,87)
    assert exp_bounds(F(212,100))[1] < F(84,10)
    assert exp_bounds(F(7,10))[0] > F(1000,497)
    assert exp_bounds(F(111,1000))[1] < F(5,4)
    assert F(31,3)*F(62,10)-9-54 > 0
    assert F(2,3)*F(62,10)-F(7,3)-F(11,54) > 0
    assert F(37**2,6480) < F(212,1000)
    assert F(37,6480) < F(6,1000)
    assert F(37**2,2*6480)+F(37**3,6*6480**2) < F(11,100)
    assert F(18,6*19)-F(6,6000) > F(15,100)
    assert F(42,10)**2 < 18
    assert F(84,10)/(20*F(42,10)) == F(1,10)
    assert F(1,2)-F(288+69,200)+F(1,1000) < -F(5,4)
    assert 18-1-F(4,2)-F(11,100) > 10
    assert F(3,100) > F(1,2*H)
    assert F(24,1)/(F(3,100)**4*D**2) < F(1,1000)
    assert F(500**3*H**6,6) > 1000*H**4
    assert F(1,30*H**2) < q
    assert F(H+4,1000*H**4)*(H-1) < F(1,1000)
    assert 2*s0(r)+s1(r)/18+F(1,1000) < F(1,10)
    assert s0(l)+F(19,18)*s0(r)+s1(r)/18 < 4*q
    assert (s1(l)+s2(r)+3*s1(r)+2*s0(r))/2 < F(5,1000)
    assert 1+F(19,18)+s0(l)+F(19,18)*s0(r)+s1(r)/18 < 4
    assert 15+F(36,1000) < 20
    assert F(9,10)/(2*(1+F(6,1000))**2) > F(44,100)
    assert F(44,100)-F(5,1000)-F(1,1000)-F(2,D**2) > F(2,5)
    assert F(142,100)*(1-F(2,1000)) > F(140,100)
    assert (F(2)/F(5,4))**12 > 16
    # Independent factor identity checks over nonintegral real parameters.
    checked = 0
    for T in (F(7,3), F(11,2), F(20), F(1001,7)):
        B = [F(1)]
        for k in range(1,13):
            B.append(B[-1]*(T+k-1)/k)
        for k in range(1,12):
            for j in (0,1,7,21,91):
                g = (T-1)/((k+1)*(T+k-1))
                f = (1-j*(T-2)/B[k])/(1+j/B[k])**2
                assert (B[k-1]+j)*(B[k+1]+j)/(B[k]+j)**2 == 1-g*f
                checked += 1
    print(f"scalar inequalities PASS; {checked} exact factor identities PASS")


def index_data(d):
    assert d >= 10**8
    Llo,Lhi = log_bounds(d)
    a,m = floor(Llo),ceil(2*Llo)
    assert floor(Lhi) == a and ceil(2*Lhi) == m
    return Llo,Lhi,a,m


def normalized_peak_bounds(d,T,n,Llo,Lhi,m):
    """Enclose log(M_n/d!)/d, using explicit proof constants."""
    if T is None:
        # W_n(0) = p_n [(n+1)^n/n!]^d.
        ulo,uhi = log_bounds(F((n+1)**n, factorial(n)))
        Rup = F(0)
    else:
        Bn = comb(T+n-1,n)
        # B_n^(n+1)/B_{n+1}^n = B_n ((n+1)/(T+n))^n.
        ulo,uhi = log_bounds(Bn*F(n+1,T+n)**n)
        Rup = F((n+1)*(d-1),2*Bn)
    plo,phi = log_bounds(F(n**n,(n+1)**(n+1)))
    l2,_ = log_bounds(2)
    factlo = (1+F(1,2*d))*Llo-1+l2/(2*d)
    facthi = (1+F(1,2*d))*Lhi-1+F(1,d)
    # q and p <= 1/(1000 H^4), so use their common universal bound.
    eta = F(m+6,1000*(m+2)**4)
    err = 20*(n+1)*eta
    assert err < F(1,2)
    return ulo+plo/d-facthi-2*err/d, uhi+phi/d+Rup-factlo+err/d


def count_interval(d,T):
    Llo,Lhi,a,m = index_data(d)
    if T is not None:
        assert T%2==0 and T>=20*Lhi**2, "outside certified region"
    low = high = 2*(a//2)
    undecided = []
    for n in range(a|1,m,2):
        lo,hi = normalized_peak_bounds(d,T,n,Llo,Lhi,m)
        if hi<0:
            low += 2
            high += 2
        elif lo>0:
            pass
        else:
            high += 2
            undecided.append(n)
    assert high-low<=2
    return low,high,undecided


def count_checks():
    # Intentionally include enormous d; no polynomial is constructed.
    cases = [(10**8,7000),(10**8,10**8),(10**9,9000),(10**12,16000),(10**20,50000),(10**40,180000)]
    for d,T in cases:
        x=count_interval(d,T)
        y=count_interval(d,None)
        assert x[0]>=y[0] and x[1]<=y[1]+2
        print(f"d={d} T={T} N={x[:2]} limit={y[:2]} undecided={x[2]}")
    for d,ta,tb,na,nb in [(115985840,18892,18894,20,18),(817451626,22970,22972,22,20)]:
        assert tb == ta+2
        assert count_interval(d,ta) == (na,na,[])
        assert count_interval(d,tb) == (nb,nb,[])
        print(f"exact adjacent transition PASS: d={d} T={ta}->{tb}, N={na}->{nb}")


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--d',type=int)
    ap.add_argument('--T',type=int,help='even t+1; omit for limiting count')
    args=ap.parse_args()
    if args.d is None:
        scalar_checks()
        count_checks()
    else:
        print(count_interval(args.d,args.T))


if __name__=='__main__':
    main()
