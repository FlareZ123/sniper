"""Finite diagnostic for the prime-field carry transform in Agent 69's proof.

For each listed prime, all residues r,X and all Y outside {+/-1} are checked.
For m=p^3 and s<=100, the exact integer carry expression W_Y is evaluated.
This is a finite sanity check, not a proof of the all-prime theorem.
"""
from math import comb


def carries(p, r, x, y):
    inv2 = pow(2, -1, p)
    a = [0, 0, 0]
    for tau in range(1, p):
        i0 = ((r - tau + x - tau * y) * inv2) % p
        j0 = ((r - tau - x + tau * y) * inv2) % p
        numerator = tau + i0 + j0 - r
        assert numerator % p == 0
        d = numerator // p
        assert 0 <= d <= 2
        a[d] += 1
    return tuple(a)


def check_prime(p):
    m = p**3
    max_s = min(100, (m - 1) // 2)
    b = [comb(m - 3, h) if 0 <= h <= m - 3 else 0
         for h in range(max_s + 1)]

    def value(s, a):
        def B(h):
            return b[h] if 0 <= h < len(b) else 0
        return B(s) * a[0] - B(s - 1) * a[1] + B(s - 2) * a[2]

    ys = [y for y in range(p) if y not in (1, p - 1)]
    tested = 0
    for r in range(p):
        for x in range(p):
            rows = [carries(p, r, x, y) for y in ys]
            for s in range(1, max_s + 1):
                tested += 1
                if all(value(s, row) == 0 for row in rows):
                    raise AssertionError((p, r, x, s, rows))
    return m, max_s, tested


if __name__ == "__main__":
    for prime in (3, 5, 7, 11, 13, 17):
        m, max_s, tested = check_prime(prime)
        print(f"p={prime}, m={m}, s<= {max_s}, systems={tested}, no all-zero system")
