#!/usr/bin/env python3
"""Exact rational certificate sharpening the vertical-width cap at T=37/100.

No floating point or external packages are used by this verifier. The only
analytic inputs are the established pointwise thickness bound and A60's
two-slice inequality for the difference body. The finite LP dual is checked
directly over Fraction.
"""
from fractions import Fraction as F
from math import isqrt

N = 80
Q = 10**9
W = F(6581, 5000)
D = W - 1
T = F(37, 100)
UPPER = 2*T + 8*T*T


def floor_sqrt(x, q=Q):
    """Largest k/q with (k/q)^2 <= x, computed by integer arithmetic."""
    assert x >= 0
    k = isqrt((x.numerator * q*q) // x.denominator)
    y = F(k, q)
    assert y*y <= x < (y + F(1, q))**2
    return y


def pair_radicands(a, b):
    assert 0 < a <= 1 and 0 < b <= 1
    u = min(F(1, 2), 1-a)
    v = min(F(1, 2), 1-b)
    r2 = (a+b-2*max(F(0), a+b-1))/(a*b)
    s2 = u/(2*a*a) + v/(2*b*b) + min(u, v)/(a*b)
    return r2, s2


def lower(i):
    x = F(i, N)
    if i <= N//2:
        return F(1)
    if x <= 1-D:
        return floor_sqrt(2*(1-x))
    return floor_sqrt(1/(2*D))*(W-x)


def c(i):
    return F(2, N) if 0 < i < N else F(1, N)


# Concavity row C_k is v[k-1] - 2*v[k] + v[k+1] <= 0.
CONCAVITY = {
    25: F(334553, 4606056),
    26: F(63967, 354312),
    27: F(168533, 639730),
    28: F(264313, 822510),
    29: F(8158583, 23030280),
    30: F(556043, 1535352),
    31: F(794695, 2303028),
    32: F(3488749, 11515140),
    33: F(1810763, 7676760),
    34: F(3311323, 23030280),
    35: F(2195, 82251),
    36: F(1203, 91390),
    37: F(77, 14820),
    38: F(1, 780),
    46: F(3, 40),
    47: F(1, 8),
    48: F(3, 20),
    49: F(3, 20),
    50: F(1, 8),
    51: F(3, 40),
}

# Pair row P_i is -(1-a)*v[i] - a*v[N-i] <= -a*(1-a)*rhs_i.
PAIRS = {
    35: F(8, 35),
    36: F(1, 18),
    37: F(2, 37),
    38: F(1, 19),
    39: F(2, 39),
}


def residual(k):
    z = c(k)
    z += CONCAVITY.get(k-1, F(0))
    z -= 2*CONCAVITY.get(k, F(0))
    z += CONCAVITY.get(k+1, F(0))
    if k in PAIRS:
        a = F(k, N)
        z -= PAIRS[k]*(1-a)
    if N-k in PAIRS:
        a = F(N-k, N)
        z -= PAIRS[N-k]*a
    return z


def main():
    assert W == F(1) + D and D == F(1581, 5000)
    assert T == F(37, 100) and UPPER == F(1147, 625)
    slope = floor_sqrt(1/(2*D))
    tail = floor_sqrt(D**3/2)
    lows = [lower(i) for i in range(N+1)]

    pair_rhs = {}
    for i in PAIRS:
        j = N-i
        a, b = F(i, N), F(j, N)
        r2, s2 = pair_radicands(a, b)
        rr, ss = floor_sqrt(r2), floor_sqrt(s2)
        pair_rhs[i] = rr+ss
        assert rr*rr <= r2 and ss*ss <= s2

    assert all(w > 0 for w in CONCAVITY.values())
    assert all(w > 0 for w in PAIRS.values())
    residuals = [residual(i) for i in range(N+1)]
    assert all(r >= 0 for r in residuals)

    # Exact LP-dual lower bound for 2*integral_0^1 v plus the tail integral.
    dual = -sum(PAIRS[i] * (-F(i,N)*F(N-i,N)*pair_rhs[i]) for i in PAIRS)
    dual += sum(residuals[i]*lows[i] for i in range(N+1))
    dual += tail

    expected = F(422652485821054043629, 230302800000000000000)
    assert dual == expected
    assert dual > UPPER

    print('PASS: exact 80-cell coupled-slice LP dual')
    print('grid points:', N+1, 'pair constraints:', len(PAIRS),
          'concavity multipliers:', len(CONCAVITY))
    print('slope lower:', slope, 'tail lower:', tail)
    print('pair RHS lower bounds:')
    for i in PAIRS:
        print(' ', i, N-i, pair_rhs[i])
    print('minimum residual:', min(residuals))
    print('area lower:', dual, float(dual))
    print('area upper at T=37/100:', UPPER, float(UPPER))
    print('strict margin:', dual-UPPER, float(dual-UPPER))
    print('CONCLUSION: if area(K) <= 37/100 then width(K-K) < 6581/5000')


if __name__ == '__main__':
    main()
