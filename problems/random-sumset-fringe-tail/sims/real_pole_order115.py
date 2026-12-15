"""Independent high-precision reproduction of real-pole cross-level claims.

This is numerical corroboration, not a proof of the all-level inequalities.
It solves the unique scalar crossing independently in Decimal arithmetic,
checks strict ordering and the next-level ratio, and probes the refined
asymptotic with a scale-free remainder diagnostic.
"""
from decimal import Decimal as D, localcontext


def log_ratio(beta: D, s: int):
    """Return log(A_s/B_s) in a stable form; s is an even integer."""
    b = beta * beta
    g = (D(1) - b ** (s + 1)) / (D(1) - b)
    log_x = g.ln() / D(s)
    x = log_x.exp()
    a = D(s - 1) / 2
    log_a = (
        -D(s) * beta.ln()
        + (D(1) - beta ** s).ln()
        + (x - D(1)).ln()
        + a * log_x
    )
    B = (D(1) - b) * (a * log_x).exp() + D(1) + beta
    return log_a - B.ln()


def exceptional_beta(k: int, precision: int = 90) -> D:
    """Bisect the unique zero of log(A_k/B_k), decreasing in beta."""
    with localcontext() as ctx:
        ctx.prec = precision
        lo = D("0.01")
        hi = D(1) - D(10) ** (-(precision // 2))
        assert log_ratio(lo, k) > 0
        assert log_ratio(hi, k) < 0
        for _ in range(precision * 4):
            mid = (lo + hi) / 2
            if log_ratio(mid, k) > 0:
                lo = mid
            else:
                hi = mid
        beta = (lo + hi) / 2
        assert abs(log_ratio(beta, k)) < D(10) ** (-(precision // 3))
        return +beta


def prime_divisors(n: int):
    out = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            out.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        out.append(n)
    return out


def lucas(A: int, B: int, n: int) -> int:
    """U_0=0, U_1=1, U_(j+2)=(B+2A)U_(j+1)-A^2 U_j."""
    P = B + 2 * A
    u0, u1 = 0, 1
    for _ in range(n):
        u0, u1 = u1, P * u1 - A * A * u0
    return u0


def path_scaled(A: int, B: int, n: int) -> int:
    """V_0=1, V_1=A+B, V_j=B V_(j-1)+AB V_(j-2)."""
    if n == 0:
        return 1
    v0, v1 = 1, A + B
    for _ in range(2, n + 1):
        v0, v1 = v1, B * v1 + A * B * v0
    return v1


def check_lucas_prime_support():
    """Finite exact checks of the prime-support lemma's arithmetic identities."""
    cases = 0
    for A in range(1, 13):
        for B in range(1, 13):
            import math
            if math.gcd(A, B) != 1:
                continue
            primes_B = prime_divisors(B)
            for n in range(5, 42, 2):
                U_n = lucas(A, B, n)
                divisors = [d for d in range(1, n + 1) if n % d == 0]
                for d in divisors:
                    assert U_n % lucas(A, B, d) == 0
                large_prime = next((r for r in prime_divisors(n) if r >= 5), None)
                if large_prime is not None:
                    r = large_prime
                    U_r = lucas(A, B, r)
                    assert U_n % U_r == 0
                    assert U_r > r * A ** (r - 1)
                    if r in primes_B:
                        assert U_r % r == 0 and U_r % (r * r) != 0
                    for ell in primes_B:
                        if ell != r:
                            assert U_r % ell != 0
                else:
                    assert n >= 9 and n % 9 == 0
                    U3, U9 = lucas(A, B, 3), lucas(A, B, 9)
                    assert U9 % U3 == 0
                    W = U9 // U3
                    assert W > 3 * A ** 6
                    for ell in primes_B:
                        if ell != 3:
                            assert W % ell != 0
                    if 3 in primes_B:
                        assert W % 3 == 0 and W % 9 != 0
                cases += 1

            for k in range(4, 22, 2):
                assert path_scaled(A, B, 2 * k) == B ** k * lucas(A, B, k + 1)
    return cases


def main():
    with localcontext() as ctx:
        ctx.prec = 90
        levels = [4, 6, 8, 10, 12, 16, 20, 30, 50, 80, 100, 200, 500, 1000]
        roots = [(k, exceptional_beta(k)) for k in levels]
        for (k0, b0), (k1, b1) in zip(roots, roots[1:]):
            assert k1 > k0 and b1 > b0, (k0, b0, k1, b1)

        next_level_checks = 0
        for k, beta in roots:
            # At beta_k, the real-s extension A_s/B_s is increasing for s >= k.
            # Check its first even successor directly.
            assert log_ratio(beta, k + 2) > 0, (k, beta)
            next_level_checks += 1

        asymptotic_levels = [100, 200, 500, 1000, 10000, 1000000, 100000000]
        max_scaled_error = D(0)
        for k in asymptotic_levels:
            beta = exceptional_beta(k)
            kd = D(k)
            L = -kd * (beta * beta).ln()
            t = kd.ln()
            ell = t.ln()
            c = D(4).ln()
            approximation = t - ell + c + (ell + c) / t
            scaled = abs(L - approximation) * t * t / (ell * ell)
            # Finite sample check for the claimed O((loglog k)^2/log^2 k) remainder.
            assert scaled < D(100), (k, scaled)
            max_scaled_error = max(max_scaled_error, scaled)

            q = (D(1) - beta) ** 2 / (D(1) - beta + beta * beta)
            relative = abs(D(4) * kd * kd * q / (L * L) - D(1))
            assert relative < D(2) * t / kd, (k, relative)

        lucas_cases = check_lucas_prime_support()

        print(
            "PASS: strict exceptional-density ordering at "
            f"{len(roots)} levels; {next_level_checks} next-level ratio checks; "
            f"refined asymptotic at {len(asymptotic_levels)} scales; "
            f"max scaled remainder {max_scaled_error}; "
            f"Lucas/path prime-support checks {lucas_cases}"
        )


if __name__ == "__main__":
    main()
