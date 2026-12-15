"""Exact degree-28 certificate for the k=4 exceptional density p_4.
Pure Python: exact integer Sylvester determinants and finite-field Rabin test.
"""
from math import comb
from fractions import Fraction

F = [
    1, -8, 33, -96, 205, -328, 313, 192, -1855, 5752, -13414,
    26872, -48590, 81384, -128224, 191960, -274952, 378632,
    -503052, 646552, -805589, 974720, -1146925, 1313960,
    -1466995, 1597280, -1696855, 1759368, -1780683, 1759368,
    -1696855, 1597280, -1466995, 1313960, -1146925, 974720,
    -805589, 646552, -503052, 378632, -274952, 191960,
    -128224, 81384, -48590, 26872, -13414, 5752, -1855, 192,
    313, -328, 205, -96, 33, -8, 1,
]


def poly_add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    return out


def poly_scale(a, c):
    return [c * x for x in a]


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return out


def trim(a):
    while len(a) > 1 and a[-1] == 0: a.pop()
    return a


def determinant_bareiss(matrix):
    a = [row[:] for row in matrix]
    n = len(a)
    sign, previous = 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot_row = next((i for i in range(k + 1, n) if a[i][k]), None)
            if pivot_row is None: return 0
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n): a[i][k] = 0
        previous = pivot
    return sign * a[-1][-1]


def resultant_k4(beta):
    g = sum(beta ** (2 * j) for j in range(5))
    P = [1, 0, 0, 0, 0, 0, 0, 0, -g]
    Q = [1 - beta**4, 0, -(1 - beta**6), 0, 0, -beta**4 * (1 + beta)]
    rows = []
    for i in range(5): rows.append([0] * i + P + [0] * (4 - i))
    for i in range(8): rows.append([0] * i + Q + [0] * (7 - i))
    assert len(rows) == 13 and all(len(row) == 13 for row in rows)
    return determinant_bareiss(rows)


def derive_p_polynomial():
    S = [[2], [0, 1]]
    for i in range(2, 29):
        S.append(trim(poly_add(poly_mul([0, 1], S[-1]), poly_scale(S[-2], -1))))
    G = [F[28]]
    for i in range(1, 29): G = poly_add(G, poly_scale(S[i], F[28 + i]))
    P = [0] * 29
    for j, coeff in enumerate(G):
        for r in range(j + 1): P[28 - j + r] += coeff * comb(j, r)
    return trim(P), trim(G)


def mod_trim(a, p):
    while len(a) > 1 and a[-1] % p == 0: a.pop()
    return [x % p for x in a]


def mod_sub(a, b, p):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] -= x
    return mod_trim(out, p)


def mod_mul(a, b, p):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] = (out[i + j] + x * y) % p
    return mod_trim(out, p)


def mod_divmod(a, b, p):
    a = mod_trim(a[:], p)
    b = mod_trim(b[:], p)
    assert b != [0]
    inv = pow(b[-1], p - 2, p)
    while len(a) >= len(b) and a != [0]:
        c = a[-1] * inv % p
        shift = len(a) - len(b)
        for i, x in enumerate(b): a[i + shift] = (a[i + shift] - c * x) % p
        a = mod_trim(a, p)
    return a


def mod_gcd(a, b, p):
    a = mod_trim(a[:], p)
    b = mod_trim(b[:], p)
    while b != [0]: a, b = b, mod_divmod(a, b, p)
    inv = pow(a[-1], p - 2, p)
    return [(x * inv) % p for x in a]


def mod_mul_reduce(a, b, f, p):
    return mod_divmod(mod_mul(a, b, p), f, p)


def mod_pow_reduce(a, exponent, f, p):
    result, base = [1], mod_divmod(a[:], f, p)
    while exponent:
        if exponent & 1: result = mod_mul_reduce(result, base, f, p)
        base = mod_mul_reduce(base, base, f, p)
        exponent >>= 1
    return result


def irreducible_rabin(poly, p):
    f = mod_trim(poly[:], p)
    inv = pow(f[-1], p - 2, p)
    f = [(x * inv) % p for x in f]
    n = len(f) - 1
    x = [0, 1]
    # The prime divisors of 28 are 2 and 7: use n/2=14 and n/7=4.
    for exponent in (p**14, p**4):
        xp = mod_pow_reduce(x, exponent, f, p)
        assert mod_gcd(f, mod_sub(xp, x, p), p) == [1]
    assert mod_pow_reduce(x, p**n, f, p) == x


def root_interval(g, n, bits=120):
    lo, hi = Fraction(1), Fraction(n + 1)
    for _ in range(bits):
        mid = (lo + hi) / 2
        if mid**n < g: lo = mid
        else: hi = mid
    return lo, hi


def sqrt_interval(x, bits=120):
    lo, hi = Fraction(1), Fraction(2)
    while hi * hi < x: hi *= 2
    for _ in range(bits):
        mid = (lo + hi) / 2
        if mid * mid < x: lo = mid
        else: hi = mid
    return lo, hi


def sign_A_minus_B_k4(beta):
    b = beta * beta
    g = sum(b ** j for j in range(5))
    xlo, xhi = root_interval(g, 4)
    sqrt_lo, _ = sqrt_interval(xlo)
    _, sqrt_hi = sqrt_interval(xhi)
    coeff = beta ** (-4) - 1
    A_lo = coeff * (xlo - 1) * xlo * sqrt_lo
    A_hi = coeff * (xhi - 1) * xhi * sqrt_hi
    B_lo = (1 - b) * xlo * sqrt_lo + 1 + beta
    B_hi = (1 - b) * xhi * sqrt_hi + 1 + beta
    if A_lo > B_hi: return 1
    if A_hi < B_lo: return -1
    raise AssertionError("rational interval did not decide A-B sign")


def main():
    assert F == F[::-1]
    P, _ = derive_p_polynomial()
    expected = [
        1, 20, 167, 718, 1397, -912, -11254, -23372, -10137,
        39388, 72041, 30658, -44441, -78096, -62878, -6132,
        69478, 75640, 1264, -43952, -23405, 3472, 8165, 3118,
        -202, -528, -187, -30, -2,
    ]
    assert P == expected

    # The Sylvester determinant has beta-degree at most 5*8+8*6=88.
    # 89 exact integer evaluations certify this polynomial identity.
    for beta in range(89):
        candidate = -beta**4 * (beta + 1)**8 * sum(c * beta**i for i, c in enumerate(F))
        assert resultant_k4(beta) == candidate, beta

    irreducible_rabin(P, 43)
    beta_lo = Fraction(35141647280717, 10**14)
    beta_hi = Fraction(35141647280718, 10**14)
    assert sign_A_minus_B_k4(beta_lo) == 1
    assert sign_A_minus_B_k4(beta_hi) == -1
    p_lo = beta_lo / (1 - beta_lo + beta_lo * beta_lo)
    p_hi = beta_hi / (1 - beta_hi + beta_hi * beta_hi)

    print("PASS: resultant identity at 89 exact points (degree bound 88)")
    print("PASS: degree-28 p4 polynomial irreducible mod 43 (Rabin certificate)")
    print("PASS: exact rational beta4 bracket:", beta_lo, beta_hi)
    print("PASS: exact rational p4 bracket:", p_lo, p_hi)
    print("p4 polynomial coefficients, low-to-high:", P)


if __name__ == "__main__":
    main()
