#!/usr/bin/env python3
"""Finite checks for the exact conductor-order lifting criterion.

For selected fundamental D, find the least odd t0 with a primitive norm
representation 2^(t0+2)=x^2+D*y^2. The recurrence for alpha^n then predicts
the order after conductor f. Compare against direct norm searches for every
smaller exponent. This is finite evidence, not a proof of the ideal-theoretic
ring-class exact sequence.
"""
from math import gcd, isqrt


def fundamental_generator(D: int, max_t: int = 15) -> tuple[int, int, int]:
    for t in range(1, max_t + 1, 2):
        N = 1 << (t + 2)
        for y in range(1, isqrt((N - 1) // D) + 1, 2):
            x2 = N - D * y * y
            x = isqrt(x2)
            if x * x == x2 and x % 2 == 1 and gcd(x, y) == 1:
                return t, x, y
    raise ValueError(f"no odd-order generator found for D={D}")


def recurrence(x: int, y: int, t0: int, n: int) -> tuple[list[int], list[int]]:
    q = 1 << t0
    xs = [2, x]
    ys = [0, y]
    for _ in range(1, n):
        xs.append(x * xs[-1] - q * xs[-2])
        ys.append(x * ys[-1] - q * ys[-2])
    return xs, ys


def has_norm(m: int, n: int) -> tuple[int, int] | None:
    N = 1 << (n + 2)
    vmax = isqrt((N - 1) // m)
    for v in range(1, vmax + 1, 2):
        u2 = N - m * v * v
        if u2 <= 0:
            continue
        u = isqrt(u2)
        if u * u == u2 and u % 2 == 1 and gcd(u, v) == 1:
            return u, v
    return None


def main() -> None:
    cases = 0
    for D in (7, 23, 31, 47, 71, 79, 103, 127):
        t0, x, y = fundamental_generator(D)
        xs, ys = recurrence(x, y, t0, 100)
        for f in (1, 7, 23, 31, 49, 71):
            k = next((j for j in range(1, 100) if ys[j] % f == 0), None)
            if k is None:
                continue
            t = t0 * k
            m = D * f * f
            if has_norm(m, t) is None:
                raise AssertionError(("target norm missing", D, f, t0, k, t))
            for n in range(1, t):
                if has_norm(m, n) is not None:
                    raise AssertionError(("earlier norm exists", D, f, t0, k, n))
            if xs[k] * xs[k] + m * (ys[k] // f) ** 2 != 1 << (t + 2):
                raise AssertionError(("recurrence norm mismatch", D, f, t0, k))
            cases += 1
    print(f"CONDUCTOR_ORDER_LIFT_PASS cases={cases}")


if __name__ == "__main__":
    main()
