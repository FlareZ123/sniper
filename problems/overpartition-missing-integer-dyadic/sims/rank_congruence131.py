#!/usr/bin/env python3
"""Exact rank-congruence diagnostics for primitive 3/5 Lucas factors."""


def lucas_u(n: int) -> int:
    a, b = 0, 1
    for _ in range(n):
        a, b = b, b - 2 * a
    return a


def primitive_factor(n: int) -> int:
    """Absolute Mobius quotient for D=7, h_D=1, n=3^u*5^v."""
    assert n > 1 and n % 15 == 0
    numerator = lucas_u(n) * lucas_u(n // 15)
    denominator = lucas_u(n // 3) * lucas_u(n // 5)
    assert numerator % denominator == 0
    return abs(numerator // denominator)


def factorint(n: int) -> dict[int, int]:
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def legendre(a: int, p: int) -> int:
    x = pow(a % p, (p - 1) // 2, p)
    assert x in (1, p - 1)
    return 1 if x == 1 else -1


def divisors(n: int) -> list[int]:
    return [d for d in range(1, n + 1) if n % d == 0]


def verify_example(n: int, expected: dict[int, int], expected_omega_parity: int) -> None:
    p = primitive_factor(n)
    fac = factorint(p)
    assert fac == expected, (n, p, fac)
    assert sum(fac.values()) % 2 == expected_omega_parity
    for q, e in fac.items():
        chi = legendre(-7, q)  # chi_q = (-D/q), not (D/q)
        assert lucas_u(n) % q == 0
        for d in divisors(n):
            if d < n:
                assert lucas_u(d) % q != 0, (n, q, d)
        assert (q - chi) % (2 * n) == 0, (n, q, chi)
    jacobi_minus_d = 1
    for q, e in fac.items():
        jacobi_minus_d *= legendre(-7, q) ** e
    assert p % (2 * n) == jacobi_minus_d % (2 * n)
    print(f"n={n} P_7(n)={p} factorization={fac} OmegaParity={expected_omega_parity} residue={p % (2*n)} Jacobi(-7/P)={jacobi_minus_d}")


def main() -> None:
    verify_example(15, {89: 1}, 1)
    verify_example(75, {151: 1, 1049: 1}, 0)
    assert 89 % 30 == 29
    assert 158399 % 150 == 149
    print("RANK_CONGRUENCE_131_PASS examples=2 prime_rank_checks=3")


if __name__ == "__main__":
    main()
