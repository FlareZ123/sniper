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

        print(
            "PASS: strict exceptional-density ordering at "
            f"{len(roots)} levels; {next_level_checks} next-level ratio checks; "
            f"refined asymptotic at {len(asymptotic_levels)} scales; "
            f"max scaled remainder {max_scaled_error}"
        )


if __name__ == "__main__":
    main()
