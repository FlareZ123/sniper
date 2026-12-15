#!/usr/bin/env python3
"""Exact scalar margins and rational log-enclosure checks of real-edge response."""
from fractions import Fraction as Q
from math import comb

SCALE = 1 << 64

def atanh_log(z):
    """For 1<=z<=2, exact lower and upper bounds on log(z)."""
    r = (z - 1) / (z + 1)
    a = r*r
    p = r
    lo = Q(0)
    for i in range(24):
        lo += 2*p/(2*i+1)
        p *= a
    return lo, lo + 2*p/(49*(1-a))

LN2 = atanh_log(Q(2))

def log_interval(z):
    assert z >= 1
    e = 0
    while z > 2:
        z /= 2
        e += 1
    lo, hi = atanh_log(z)
    lo += e*LN2[0]
    hi += e*LN2[1]
    return Q((lo*SCALE).__floor__(), SCALE), Q((hi*SCALE).__ceil__(), SCALE)

def row(t, x, max_k):
    """Return exact harmonic sums and certified coefficient-log intervals."""
    v = lo = hi = Q(0)
    k = 0
    B = comb(t+max_k, t)
    want = {comb(t+j,t): j for j in range(max_k+1)}
    out = {}
    for i in range(1, B+1):
        if i in want:
            out[want[i]] = (v,lo,hi)
        if i < B:
            v += 1/(x+i)
            a,b = log_interval(1+x/i)
            lo += a
            hi += b
    return out

def test_response():
    cases = 0
    for t in (3,5,7):
        for x in (Q(1), Q(3,2), Q(5), Q(37,2), Q(25)):
            vals = row(t,x,6)
            for j in range(1,6):
                B = comb(t+j,t)
                if B < Q(6,5)*t*x:
                    continue
                v, l0, l1 = vals[j]
                w, m0, m1 = vals[j+1]
                # Exact identity (3) for arbitrary log-coefficient proxies.
                F = j*(m0-l0)-l0
                gj = l0-x*v
                gj1 = m0-x*w
                assert j*x*w-(j+1)*x*v == F+gj-j*(gj1-gj)
                # Certified lower bound on g_j - j(g_{j+1}-g_j).
                lower = (j+1)*(l0-x*v)-j*(m1-x*w)
                log1x_low,_ = log_interval(1+x)
                assert lower > x/8-log1x_low, (t,x,j)
                cases += 1
    return cases

def test_curvature():
    cases = 0
    for t in (3,5,7):
        for D in (2,9):
            base = row(t,Q(D),6)
            for s in (Q(1,4),Q(1,2),Q(1)):
                vals = row(t,Q(D)+s,6)
                for k in range(1,6):
                    # Enclose the real curvature from below and integer one above.
                    real_lo = 2*vals[k][1]-vals[k-1][2]-vals[k+1][2]
                    base_hi = 2*base[k][2]-base[k-1][1]-base[k+1][1]
                    g = Q(t,(k+1)*(t+k))
                    Bm = comb(t+k-1,t)
                    loss = 4*t*g*min(Q(1),Q(D,Bm))
                    assert real_lo > base_hi-loss,(t,D,s,k)
                    cases += 1
    return cases

if __name__ == '__main__':
    assert Q(6,5)*3/(1+Q(6,5)*3) > Q(3,4)
    assert (1-Q(5,6))*Q(3,4) == Q(1,8)
    assert Q(1,8)-Q(1,40) == Q(1,10)
    assert Q(9,10)/10-Q(1,100) > Q(1,20)
    assert Q(5,4)*Q(24,25) == Q(6,5)
    assert Q(99,100)-Q(4,1000) > Q(98,100)
    assert Q(4,1000) < Q(1,100)
    a,b = test_response(),test_curvature()
    print(f'PASS: 7 exact scalar margins, {a} response and {b} fractional-curvature log-enclosure cases')
