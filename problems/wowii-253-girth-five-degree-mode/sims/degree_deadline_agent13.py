"""Exact arithmetic for the degree-deadline girth-six companion."""
from fractions import Fraction as Q
from math import comb, isqrt


def hall_upper(k, t):
    """Integer upper bound for total number of outside vertices."""
    assert k >= t >= 2
    B, m = t - 1, k // 2
    rad = k * B * k * (k - 1)
    rt = isqrt(rad)
    R = k * B + rt + (rt * rt != rad)
    C = 2 * B * B * m * (m + 1) + 2 * B * R
    return min(k * B, (isqrt(B * B + 4 * C) - B) // 2)


def prefix_sum(E, t):
    """sum_{m=1}^t min(E, binom(m,2))."""
    assert 0 <= E <= comb(t, 2)
    q = min(t, (1 + isqrt(1 + 8 * E)) // 2)
    return comb(q + 1, 3) + (t - q) * E


def deadline_filter(k, f, b, beta=None):
    """True means necessary inequalities pass; False excludes a profile.

    f = F-degrees of proposed high vertices, b = closed F-radius-two sizes.
    beta optionally bounds degrees of outside vertices touching the high set.
    This is only a necessary filter, not a graph-realizability test.
    """
    t = len(f)
    assert len(b) == t and k >= t >= 2
    B = t - 1
    N = hall_upper(k, t)
    if beta is not None:
        N = min(N, B * beta)
    E = max(0, k * t - sum(f) - N)
    if E > comb(t, 2):
        return False
    Fstar = sum((t - i) * v for i, v in enumerate(sorted(f, reverse=True)))
    lhs = B * (2 * E + sum(b)) + k * t * (t + 1) // 2
    rhs = Fstar + prefix_sum(E, t) + min(
        B * t * (k + h) + t * (t * B // (h * (h + 1)))
        for h in range(1, t + 1))
    return lhs <= rhs


def main():
    checks = 0
    for t in range(2, 51):
        old = -1
        for E in range(comb(t, 2) + 1):
            s = prefix_sum(E, t)
            assert s == sum(min(E, comb(m, 2)) for m in range(1, t + 1))
            val = 2 * (t - 1) * E - s
            assert val >= old
            old = val
            checks += 1
    # Limit threshold: a rational piecewise majorant of the integral.
    T, D = Q(747, 1000), Q(58578, 100000)
    A, B = Q(283, 1000), Q(886, 1000)
    assert (2 - D) ** 2 > 2 and D < 2
    P = lambda x: x - x*x/2 + T*x**3/6
    R = lambda x: x - x*x/2 + D*x/2
    I = T*A + P(B)-P(A) + R(Q(1))-R(B)
    assert D-I == Q(352604019, 2000000000000) > 0
    # Explicit exclusion of covers <=17 for k>=2^18.
    K, d, r = 2**18, Q(5856,10000), Q(7652,10000)
    sq2upper = Q(707107,500000)
    assert sq2upper**2 > 2 and 2-sq2upper-Q(31,K) > d
    assert r*r < d and d*r/6 > Q(1,17)
    err = Q(2,4096) + Q(11,K) + Q(2550,K*K)
    assert d/2 + d*r/3 + Q(1,17) > Q(1,2) + err
    print(f"PASS {checks} exact prefix sums/monotonicity; threshold gap {D-I}; cover gap {d/2+d*r/3+Q(1,17)-Q(1,2)-err}")


if __name__ == '__main__':
    main()
