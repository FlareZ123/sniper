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


def main():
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
