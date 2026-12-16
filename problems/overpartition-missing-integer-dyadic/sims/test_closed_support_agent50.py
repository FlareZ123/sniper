from functools import lru_cache
from math import isqrt


@lru_cache(maxsize=None)
def factorization(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return tuple(out)


def omega(n):
    return len(factorization(n))


def closed_low_support(n):
    odd = []
    even = []
    for _, e in factorization(n):
        if e & 1:
            odd.append((e - 1) // 2)
        else:
            even.append(e // 2)
    a = 1
    for s in odd:
        a *= s + 1
    o = len(odd)
    e1 = sum(even)
    e2 = sum(even[i] * even[j]
             for i in range(len(even)) for j in range(i + 1, len(even)))
    return (
        a if o == 1 else 0,
        (a * e1 if o == 1 else 0) + (a if o == 2 else 0),
        (a * e2 if o == 1 else 0)
        + (a * e1 if o == 2 else 0)
        + (a if o == 3 else 0),
    )


def literal_low_support(n):
    counts = [0, 0, 0]
    for v in range(1, isqrt(n) + 1):
        vv = v * v
        if n % vv == 0:
            m = n // vv
            w = omega(m)
            if 1 <= w <= 3:
                counts[w - 1] += 1
    return tuple(counts)


def f_z(n, z):
    value = 1
    for _, e in factorization(n):
        value *= ((e + 1) // 2) * z if e & 1 else 1 + (e // 2) * z
    return value


def odd_ray(n, z):
    return sum(f_z((1 << n) - u * u, z)
               for u in range(1, isqrt((1 << n) - 1) + 1, 2))


def all_u_ray(n, z):
    return sum(f_z((1 << n) - u * u, z)
               for u in range(0, isqrt((1 << n) - 1) + 1))


def check_convolution(n, z):
    rhs = ((n + 1) // 2) * z
    rhs += sum((1 + k * z) * odd_ray(n - 2 * k, z)
               for k in range((n - 1) // 2 + 1))
    lhs = all_u_ray(n, z)
    assert lhs == rhs, (n, z, lhs, rhs)


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def invariant_line_count(t, u, p):
    q = pow(2, t, p)
    return sum(1 for y in range(p) if (q * y * y + u * y + 1) % p == 0)


def check_local_isogeny_dictionary():
    for t in range(1, 32, 2):
        for u in range(1, 100, 2):
            delta = u * u - 4 * (1 << t)
            for p in (3, 5):
                assert delta % p != 0, (t, u, p, delta)
                expected = 1 + legendre(delta, p)
                actual = invariant_line_count(t, u, p)
                assert actual == expected, (t, u, p, actual, expected)
    for t in (45, 135, 405, 1215):
        for u in range(1, 200, 2):
            delta = u * u - 4 * (1 << t)
            assert delta % 19 != 0, (t, u, delta)
            expected = 1 + legendre(delta, 19)
            actual = invariant_line_count(t, u, 19)
            assert actual == expected, (t, u, 19, actual, expected)


def check_supersingular_constant():
    for p in (3, 5, 19):
        assert legendre(-7, p) == -1, p
        # The trace-zero Frobenius matrix on E0[p] squares to [-2].
        M = ((0, -2), (1, 0))
        M2 = tuple(tuple(sum(M[i][k] * M[k][j] for k in range(2)) % p
                         for j in range(2)) for i in range(2))
        expected = ((-2 % p, 0), (0, -2 % p))
        assert M2 == expected, (p, M2, expected)
        for y in range(p):
            v = (1, y)
            image = (M2[0][0] * v[0] + M2[0][1] * v[1],
                     M2[1][0] * v[0] + M2[1][1] * v[1])
            assert (image[0] * v[1] - image[1] * v[0]) % p == 0
        v = (0, 1)
        image = (M2[0][0] * v[0] + M2[0][1] * v[1],
                 M2[1][0] * v[0] + M2[1][1] * v[1])
        assert (image[0] * v[1] - image[1] * v[0]) % p == 0


def main():
    check_local_isogeny_dictionary()
    check_supersingular_constant()
    checked = 0
    for n in range(7, 100_008, 8):
        factors = factorization(n)
        odd_base_product = 1
        for p, e in factors:
            if e & 1:
                odd_base_product *= p
        assert odd_base_product % 8 == 7, (n, factors, odd_base_product % 8)
        fast, literal = closed_low_support(n), literal_low_support(n)
        assert fast == literal, (n, fast, literal)
        checked += 1

    # Check each local Euler factor against its literal square-divisor sum.
    for p in (3, 5, 7, 11, 13, 17, 19, 23, 29, 31):
        for e in range(1, 9 if p <= 11 else 5):
            n = p ** e
            for z in range(5):
                direct = sum(z ** omega(n // (v * v))
                             for v in range(1, isqrt(n) + 1)
                             if n % (v * v) == 0)
                assert direct == f_z(n, z), (p, e, z, direct, f_z(n, z))

    for n in range(3, 20, 2):
        for z in range(5):
            check_convolution(n, z)

    print(f"PASS: {checked} N=7 mod 8 cases; closed omega<=3 coefficients, local Euler factors, and even-u convolution agree with literal enumeration.")


if __name__ == "__main__":
    main()
