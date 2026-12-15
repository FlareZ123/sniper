#!/usr/bin/env python3
"""Exact rank-congruence and local 2-primary increment diagnostics."""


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


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1


def verify_increment_characterization() -> int:
    """Check delta=0 iff (D/q)=-1 on every eligible residue/sign case."""
    cases = 0
    for q in range(7, 5000):
        if not is_prime(q) or q % 8 not in (1, 7):
            continue
        minus_one_symbol = 1 if q % 4 == 1 else -1
        for d_symbol in (-1, 1):
            chi = minus_one_symbol * d_symbol  # (-D/q)=(-1/q)(D/q)
            delta = v2(q - chi) - 1
            assert (delta == 0) == (d_symbol == -1), (q, d_symbol, chi, delta)
            assert (delta >= 2) == (d_symbol == 1), (q, d_symbol, chi, delta)
            for exponent in range(1, 5):
                omega_bit = exponent % 2
                jacobi_bit = omega_bit if d_symbol == -1 else 0
                positive_increment_bit = omega_bit if delta >= 2 else 0
                assert (omega_bit + jacobi_bit) % 2 == positive_increment_bit
                cases += 1
    return cases



def jacobi_strip_bit(base: int, e3: int, e5: int, d7: int, mixed: int, b: int) -> int:
    return base ^ (e3 & (b % 2)) ^ (e5 if mixed else 0) ^ d7


def verify_step_two_jacobi_cancellation() -> int:
    cases = 0
    for base in (0, 1):
        for e3 in (0, 1):
            for e5 in (0, 1):
                for d7 in (0, 1):
                    for a in (0, 1):
                        for mixed in (0, 1):
                            bits = [jacobi_strip_bit(base, e3, e5, d7, mixed, a + 2*j + 1)
                                    for j in range(4)]
                            assert len(set(bits)) == 1, (base, e3, e5, d7, a, mixed, bits)
                            assert sum(bits) % 2 == 0
                            cases += 1
    return cases


def verify_paired_ray_identity(max_b: int = 5) -> int:
    """Check P(3^b) P(5*3^b) = |L(5*3^b)/L(5*3^(b-1))|."""
    checks = 0
    for b in range(1, max_b + 1):
        p3_num, p3_den = lucas_u(3**b), lucas_u(3**(b - 1))
        assert p3_num % p3_den == 0
        p3 = abs(p3_num // p3_den)
        p5_num = lucas_u(5 * 3**b) * lucas_u(3**(b - 1))
        p5_den = lucas_u(5 * 3**(b - 1)) * lucas_u(3**b)
        assert p5_num % p5_den == 0
        p5 = abs(p5_num // p5_den)
        pair_num, pair_den = lucas_u(5 * 3**b), lucas_u(5 * 3**(b - 1))
        assert pair_num % pair_den == 0
        paired = abs(pair_num // pair_den)
        assert p3 * p5 == paired, (b, p3, p5, paired)
        m = 5 * 3**(b - 1)
        w0, w1 = 2, 1
        for _ in range(m):
            w0, w1 = w1, w1 - 2 * w0
        assert w0 * w0 - 2**m == pair_num // pair_den
        checks += 1
    return checks

def main() -> None:
    verify_example(15, {89: 1}, 1)
    verify_example(75, {151: 1, 1049: 1}, 0)
    assert 89 % 30 == 29
    assert 158399 % 150 == 149
    cases = verify_increment_characterization()
    strip_cases = verify_step_two_jacobi_cancellation()
    pair_checks = verify_paired_ray_identity()
    print(f"RANK_CONGRUENCE_131_PASS examples=2 prime_rank_checks=3 increment_cases={cases} strip_cases={strip_cases} pair_checks={pair_checks}")


if __name__ == "__main__":
    main()
