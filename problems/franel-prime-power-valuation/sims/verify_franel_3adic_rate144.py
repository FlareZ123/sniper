#!/usr/bin/env python3
"""Exact modular checks for the sharpened p=3 Franel lifting recurrence."""


def vp(n, p=3):
    n = abs(n)
    v = 0
    while n and n % p == 0:
        v += 1
        n //= p
    return v


def row(p, q, modulus):
    n = p**q
    u = 1
    yield u
    for k in range(1, n):
        d = p**vp(k, p)
        u = u * (1 - (n // d) * pow(k // d, -1, modulus)) % modulus
        yield u


def normalized(p, q, h, precision):
    m = vp(h, p)
    divisor = p**(q + m)
    modulus = divisor * p**precision
    s = sum(pow(u, h + 1, modulus) for u in row(p, q, modulus)) % modulus
    assert s % divisor == 0, (p, q, h, s, divisor)
    unit = h // p**m
    return (-((s // divisor) * pow(unit, -1, p**precision))) % p**precision


def sum_mod3(q, h, modulus):
    R = h + 1
    return sum(pow(u, R, modulus) for u in row(3, q, modulus)) % modulus


def check_recurrence():
    count = 0
    for h in range(1, 101):
        R = h + 1
        t = vp(R)
        for q in range(2, 8):
            precision = q + t + 1
            aq = normalized(3, q, h, precision)
            ap = normalized(3, q - 1, h, precision)
            modulus = 3**precision
            expected = (1 - R * 3**(q - 1)) * ap + R * 3**q
            assert (aq - expected) % modulus == 0, (h, q, t, aq, ap)
            count += 1
    return count


def check_sum_recurrence():
    count = 0
    for h in range(1, 61):
        R = h + 1
        m, t = vp(h), vp(R)
        for q in range(2, 7):
            modulus = 3**(m + 2*q + t + 1)
            sq = sum_mod3(q, h, modulus)
            sp = sum_mod3(q - 1, h, modulus)
            rhs = (3 - R * 3**q) * sp - h * R * 3**(2*q)
            assert (sq - rhs) % modulus == 0, (h, q, m, t)
            count += 1
    return count


def check_primitive_block_identity():
    count = 0
    for q in range(2, 8):
        modulus = 3**(q + 2)
        inv = lambda x: pow(x, -1, modulus)
        c0 = 5 * inv(2) % modulus
        for s in range(3**(q - 1)):
            L = 3 * sum(inv(3*i + 1) + inv(3*i + 2) for i in range(s))
            L += 2*inv(3*s + 1) + inv(3*s + 2)
            delta = (L - c0) % modulus
            assert delta % 27 == 0, (q, s, delta)
            assert (delta // 27 - s*(s+1)*pow(2, -1, 3)) % 3 == 0, (q, s, delta)
            count += 1
    return count


def check_difference_identity():
    count = 0
    modulus = 3**6
    inv = lambda x: pow(x, -1, modulus)
    for s in range(3**5):
        d = inv(3*s+1) + 2*inv(3*s+2) + 2*inv(3*s+4) + inv(3*s+5)
        assert (d - 27*(1+s)) % 81 == 0, (s, d)
        count += 1
    return count


def check_limit_approximation():
    count = 0
    for h in range(1, 41):
        R, t = h + 1, vp(h + 1)
        for q in range(2, 6):
            precision = q + t + 2
            aq = normalized(3, q, h, precision)
            # a_(q+3) already agrees with the limit at this precision.
            a_far = normalized(3, q + 3, h, precision)
            assert (a_far - (1 - R * 3**q) * aq) % 3**precision == 0, (h, q, t)
            count += 1
    return count


def check_direct_binomial_crosscheck():
    from math import comb
    count = 0
    for h in range(1, 7):
        R = h + 1
        for q in range(1, 5):
            modulus = 3**(vp(h) + q + 5)
            direct = sum((-1)**(k*R) * comb(3**q - 1, k)**R
                         for k in range(3**q)) % modulus
            assert direct == sum_mod3(q, h, modulus), (h, q)
            count += 1
    return count


def main():
    a = check_recurrence()
    b = check_sum_recurrence()
    c = check_primitive_block_identity()
    d = check_difference_identity()
    e = check_direct_binomial_crosscheck()
    f = check_limit_approximation()
    g = check_weighted_harmonic_moment()
    print(f"PASS: {a} normalized recurrences, {b} sum recurrences, "
          f"{c} primitive-block values, {d} block-difference values, "
          f"{e} direct binomial cross-checks, {f} limit approximations, "
          f"{g} weighted harmonic moments")


if __name__ == "__main__":
    main()
