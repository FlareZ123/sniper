"""Exact rational certificate for the Gao lower-value companion.

No numerical special-function evaluation is used.  The analytic Euler bounds
and strong-convexity argument are proved in the accompanying manuscript.
"""
from fractions import Fraction as F
from math import isqrt
import json


def small_log_bounds(x, terms=32):
    assert F(1) <= x <= F(2)
    t = (x - 1) / (x + 1)
    lo = 2 * sum((t ** (2*j + 1) / (2*j + 1)
                  for j in range(terms)), F(0))
    hi = lo + 2 * t ** (2*terms + 1) / ((2*terms + 1) * (1 - t*t))
    return lo, hi


def integer_log_bounds(n):
    assert n >= 1
    k = n.bit_length() - 1
    a, b = small_log_bounds(F(n, 2**k))
    c, d = small_log_bounds(F(2))
    return a + k*c, b + k*d


def inverse_sqrt_bounds(n):
    scale = 10**14
    a = isqrt(n * scale**2)
    lo = F(a, scale)
    hi = lo if a*a == n*scale**2 else F(a+1, scale)
    assert lo*lo <= n <= hi*hi
    return 1/hi, 1/lo


def decimal_enclosure(lo, hi, scale=10**9):
    floor = lo.numerator * scale // lo.denominator
    ceil = -((-hi.numerator * scale) // hi.denominator)
    return [str(F(floor, scale)), str(F(ceil, scale))]


def main():
    N = 64
    rootN = 8
    a_sum = b_sum = c_sum = d_sum = F(0)
    for n in range(1, N):
        a, b = inverse_sqrt_bounds(n)
        c, d = integer_log_bounds(n)
        a_sum += a
        b_sum += b
        c_sum += a*c
        d_sum += b*d

    Llo, Lhi = integer_log_bounds(N)
    log2lo, log2hi = integer_log_bounds(2)
    assert Lhi < F(21, 5)

    # Euler B3 estimates at s=1/2, q=N.
    ez = F(1, 128 * N*N*rootN)
    zp_constant = -4*rootN + F(1, 12*N*rootN)
    zp_log_coeff = 2*rootN - F(1, 2*rootN) - F(1, 24*N*rootN)
    ezp = F(23, 24 * 16 * N*N*rootN)
    assert ez == F(1, 4194304)
    assert ezp == F(23, 12582912)
    z_constant = -2*rootN + F(1, 2*rootN) + F(1, 24*N*rootN)
    zlo, zhi = a_sum + z_constant - ez, b_sum + z_constant + ez
    zplo = -d_sum + zp_constant + zp_log_coeff*Llo - ezp
    zphi = -c_sum + zp_constant + zp_log_coeff*Lhi + ezp

    # Laurent constant at s=1, q=N and Hurwitz shift.
    harmonic = sum((F(1, n) for n in range(1, N)), F(0))
    eg = F(1, 48*N**3)
    gamma_base = harmonic + F(1, 2*N) + F(1, 12*N*N)
    gamma_lo, gamma_hi = gamma_base - Lhi - eg, gamma_base - Llo + eg

    # Euler B3 bound for zeta(2).
    z2_base = sum((F(1, n*n) for n in range(1, N)), F(0))
    z2_base += F(1, N) + F(1, 2*N*N) + F(1, 6*N**3)
    e2 = F(1, 16*N**4)
    z2lo, z2hi = z2_base - e2, z2_base + e2

    glo = zlo + gamma_lo + 2*log2lo - F(1, 2)
    ghi = zhi + gamma_hi + 2*log2hi - F(1, 2)
    dlo, dhi = zplo + 3*z2lo - 1, zphi + 3*z2hi - 1
    assert glo > F(3153, 10**6)
    assert ghi < F(3156, 10**6)
    assert dlo > F(3, 250)
    assert dhi < F(1217, 100000)
    assert gamma_lo > F(57, 100)
    assert gamma_hi < F(3, 5)
    assert F(8, 5) < z2lo < z2hi < F(5, 3)

    # Strong convexity: H(1)>2*(6/5)-2-1/24 =43/120.
    z3lower = sum((F(1, n**3) for n in range(1, 7)), F(0)) + F(1, 98)
    assert z3lower > F(6, 5)
    curvature = F(12, 5) - 2 - F(1, 24)
    assert curvature == F(43, 120)
    delta = F(1, 500)
    slope = F(1217, 100000) - delta
    lower_margin = F(3153, 10**6) - F(3, 2)*delta - slope*slope/(2*curvature)
    assert lower_margin > 0

    # Upper threshold witness at q=401/400, s=1/2.
    qmax = F(401, 400)
    lower0, lower1, lower2, lowertail = F(249,250), F(441,1250), F(961,5000), F(2499,2500)
    assert qmax**3 * lower0**2 < 1
    assert (qmax+1)**3 * lower1**2 < 1
    assert (qmax+2)**3 * lower2**2 < 1
    assert (qmax+3) * lowertail**2 < 4
    assert (lower0 + lower1 + lower2 + lowertail)/2 > F(127, 100)
    upper_margin = F(1, 400)*F(127, 100) - F(3156, 10**6)
    assert upper_margin == F(19, 10**6) > 0

    print(json.dumps({
        'status': 'PASS',
        'scope': 'rational series, Euler remainder arithmetic, and threshold margins',
        'G_1_half_interval': decimal_enclosure(glo, ghi),
        'G_1_prime_half_interval': decimal_enclosure(dlo, dhi),
        'gamma_interval': decimal_enclosure(gamma_lo, gamma_hi),
        'uniform_G_501_over_500_lower_margin': str(lower_margin),
        'negative_G_401_over_400_half_margin': str(upper_margin),
        'T_enclosure': '(501/500,401/400)'
    }, indent=2))


if __name__ == '__main__':
    main()
