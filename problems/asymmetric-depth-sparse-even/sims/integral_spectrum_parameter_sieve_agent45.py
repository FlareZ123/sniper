#!/usr/bin/env python3
"""Exact arithmetic sieve for integral-spectrum SRG equality parameters.

Lists feasible parameter sets only; it does NOT certify graph existence.
"""
from math import isqrt


def divisors(n: int) -> list[int]:
    out = set()
    for d in range(1, isqrt(n) + 1):
        if n % d == 0:
            out.add(d)
            out.add(n // d)
    return sorted(out)


def parameter_rows(s: int) -> list[dict[str, int | bool]]:
    if s < 2:
        raise ValueError("s must be at least 2")
    a = s * (s - 1)
    modulus = 2 * s - 1
    rows = []
    for mu in divisors(a * a):
        q, rem = divmod(a * a, mu)
        assert rem == 0
        if (mu - q) % modulus:
            continue
        n = mu + 2 * a + q + 1
        k = mu + a
        lam = mu - 1
        m_pos = a + ((s - 1) * mu + s * q) // modulus
        m_neg = a + (s * mu + (s - 1) * q) // modulus
        assert ((s - 1) * mu + s * q) % modulus == 0
        assert (s * mu + (s - 1) * q) % modulus == 0
        assert m_pos + m_neg == n - 1
        assert mu * q == a * a
        complement = (n, n - k - 1, n - 2 * k + mu - 2, n - 2 * k + lam)
        assert complement == (n, a + q, q - 1, q)
        rows.append({
            "mu": mu, "q": q, "n": n, "k": k, "lambda": lam,
            "m_s_minus_1": m_pos, "m_minus_s": m_neg,
            "conference": mu == q,
            "moore_or_complement": mu == 1 or q == 1,
        })
    return rows


def main() -> None:
    for s in range(2, 101):
        rows = parameter_rows(s)
        for row in rows:
            assert row["n"] <= (s * (s - 1) + 1) ** 2 + 1
            assert row["n"] >= 4 * s * (s - 1) + 1
        if s <= 10:
            print(f"s={s}: " + "; ".join(
                f"mu={r['mu']}, q={r['q']}, n={r['n']}, k={r['k']}" for r in rows
            ))
    print("PASS: exact divisor, multiplicity, complement, and order checks for s=2..100")
    print("Parameter feasibility only; no graph-existence certificate.")


if __name__ == "__main__":
    main()
