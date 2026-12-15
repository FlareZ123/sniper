#!/usr/bin/env python3
"""Independent exact rational certificate for max_n [sqrt(2 log n)-E max of n Gaussians].
No floating point or unverified special-function approximations enter decisions.
See ../im-results/gaussian-gap-agent86.md for the analytic bounds.
This uses a finer grid than the compact Lean certificate, handling n=4 by integration too.
"""
from fractions import Fraction as F
from math import isqrt, factorial

S = 10**15
H = 8192
L = 6
CUT = 1000
GAP = F(636, 1000)


def cdiv(n, d):
    return -(-n // d)


def atan_bounds(z, terms=40):
    assert 0 < z < 1 and terms % 2 == 0
    s = sum(((-1)**j * z**(2*j+1) / (2*j+1) for j in range(terms)), F(0))
    return s, s + z**(2*terms+1)/(2*terms+1)


def pi_bounds():
    l5, u5 = atan_bounds(F(1,5))
    l239, u239 = atan_bounds(F(1,239))
    return 16*l5-4*u239, 16*u5-4*l239


def log_unit_bounds(q, terms=22):
    assert 1 <= q <= 2
    z = (q-1)/(q+1)
    s = 2*sum((z**(2*j+1)/(2*j+1) for j in range(terms)), F(0))
    rem = 2*z**(2*terms+1)/((2*terms+1)*(1-z*z))
    return s, s+rem


LOG2 = log_unit_bounds(F(2))
PI = pi_bounds()


def log_int_bounds(n):
    k = n.bit_length()-1
    lo, hi = log_unit_bounds(F(n, 2**k))
    return k*LOG2[0]+lo, k*LOG2[1]+hi


def sqrt_floor(q):
    return isqrt(q.numerator*S*S//q.denominator)


def sqrt2log_up(n):
    return sqrt_floor(2*log_int_bounds(n)[1])+1


def sqrt2log_lo(n):
    return sqrt_floor(2*log_int_bounds(n)[0])


def exp_neg_upper(i):
    # z=(i/H)^2/(2*64) in [0,9/32].  Even Taylor sum is an upper bound.
    num, den = i*i, 128*H*H
    lo = hi = S
    upper = S
    for k in range(1,13):
        lo = lo*num//(den*k)
        hi = cdiv(hi*num,den*k)
        upper += -lo if k % 2 else hi
    upper = min(upper,S)
    for _ in range(6):
        upper = cdiv(upper*upper,S)
    return upper


def cdf_upper_grid():
    # f'' bound 2 yields trapezoid error <= x/(6 H^2).
    # C = upper bound on 1/sqrt(2*pi), in fixed-point units.
    C = cdiv(S*S,sqrt_floor(2*PI[0]))
    vals = []
    tr = 0
    prev = S
    for i in range(1,L*H+1):
        v = exp_neg_upper(i)
        tr += prev+v
        integral_up = cdiv(tr,2*H) + cdiv(i*S,6*H**3)
        vals.append(min(S, S//2 + cdiv(C*integral_up,S)))
        prev = v
    return vals


def power_up(x,n):
    y = S
    while n:
        if n & 1:
            y = cdiv(y*x,S)
        n >>= 1
        if n:
            x = cdiv(x*x,S)
    return y


def max_mean_lower(n, cdf):
    # Monotone nonnegative integrand: 1-F^n-(1-F)^n for t>=0.
    # F upper bound in [1/2,1], rounded powers above; right Riemann sum below.
    total = sum(max(0,S-power_up(f,n)-power_up(S-f,n)) for f in cdf)
    return F(total,H*S)


def main():
    assert PI[0] > 3
    c3lo = F(sqrt2log_lo(3),S) - F(cdiv(3*S*S,2*sqrt_floor(PI[0])),S)
    assert c3lo > GAP
    print('c3 lower scaled:', (c3lo*S).numerator//(c3lo*S).denominator, '/ ', S)
    # Tail: b_n=Phi^(-1)(1-1/n) <= mu_n for n>=2 (analytic proof).
    # Mills gives Q(t-delta) > 1/n for t>=3.7, n>=1000.
    t0, delta = F(37,10), F(127,200)
    x0 = t0-delta
    assert 2*log_int_bounds(CUT)[0] > t0*t0
    assert delta*x0 > 1 and delta < GAP
    E = delta*t0-delta*delta/2
    exp_lo = sum((E**k/factorial(k) for k in range(18)),F(0))
    sqrt2pi_up = F(sqrt_floor(2*PI[1])+1,S)
    assert exp_lo*x0 > sqrt2pi_up*(1+x0*x0)
    print('tail n>=1000: strict bound 0.635')
    # All finite integers except 3 are covered by contiguous certified blocks.
    cdf = cdf_upper_grid()
    covered = 0
    worst = F(0)
    for start, stop in ((2,2),(4,CUT-1)):
        a = start
        while a <= stop:
            mu = max_mean_lower(a,cdf)
            assert F(sqrt2log_up(a),S)-mu < GAP, ('failed singleton',a)
            # sqrt(2 log n) is increasing, mu_n is increasing.
            # Use binary search for largest b with this exact certified inequality.
            l,r=a,stop+1
            while r-l>1:
                m=(l+r)//2
                if F(sqrt2log_up(m),S)-mu < GAP:
                    l=m
                else:
                    r=m
            b=l
            gap_up = F(sqrt2log_up(b),S)-mu
            assert gap_up < GAP
            worst=max(worst,gap_up)
            covered += b-a+1
            print(f'[{a},{b}] gap upper {cdiv(gap_up.numerator*10**9,gap_up.denominator)}/1e9')
            a=b+1
    assert covered==CUT-3
    print('finite n=2,4,...,999 covered:',covered)
    print('worst finite block bound < 0.636:',cdiv(worst.numerator*10**12,worst.denominator),'/1e12')
    print('PASS: n=3 uniquely maximizes the Gaussian gap (n=1 has gap zero)')


if __name__ == '__main__':
    main()
