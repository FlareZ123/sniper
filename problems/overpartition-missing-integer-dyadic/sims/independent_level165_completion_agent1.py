#!/usr/bin/env python3
"""Independent regression for exact parities, level-33 boundaries, and 11/5 window."""
import importlib.util
from itertools import product
from math import isqrt
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "independent_level165_boundaries_agent1.py"
spec = importlib.util.spec_from_file_location("level165_boundary", SOURCE)
boundary = importlib.util.module_from_spec(spec)
spec.loader.exec_module(boundary)


def check_127_exact_parities():
    for t in range(3, 256, 2):
        assert boundary.exact_order_parity(t) == boundary.predicted_exact_parity(t), t


def u33(t):
    values = boundary.sector_cumulative(t)
    return tuple((values[i] + values[i + 2]) % 8 for i in (0, 1, 4, 5))


def d33(t, use3, use11):
    out = [0] * 4
    for i in range(1 + int(use3)):
        for j in range(1 + int(use11)):
            values = u33(t // (3**i * 11**j))
            for k, (x, y) in enumerate(product((1, -1), repeat=2)):
                out[k] = (out[k] + (-x)**i * (-y)**j * values[k]) % 8
    return tuple(out)


def check_level33_regressions():
    for t in range(3, 256, 2):
        assert tuple(v % 2 for v in u33(t)) == (0, 1, 1, 1), t

    for b in range(3, 13):
        assert d33(3**b, True, False) == (
            (6, 2, 0, 0) if b % 2 else (2, 6, 0, 0)
        )
        c = b - 1
        assert d33(11**c, False, True) == (
            (6, 0, 2, 0) if c % 2 else (2, 0, 6, 0)
        )

    for b, c in product(range(2, 12), repeat=2):
        assert d33(3**b * 11**c, True, True) == (4, 0, 0, 0)


def is_prime(n):
    if n < 2:
        return False
    return all(n % d for d in range(2, isqrt(n) + 1))


def check_prime_witnesses():
    witnesses = ((167, 3, 7), (271, 89, 1))
    for D, u, v in witnesses:
        assert is_prime(D)
        assert u*u + D*v*v == 2**13
        assert D % 8 == 7
        sector = tuple(1 if pow((-D) % p, (p - 1) // 2, p) == 1 else -1 for p in (3, 11))
        assert sector == ((1, 1) if D == 167 else (-1, 1))
    # h_D divides 11 by the norm rows. It is not 1: a t=1 row would
    # require u^2 + D*v^2 = 8, impossible for D>7. Thus h_D=11.
    assert all(D > 7 for D, _, _ in witnesses)


def check_pure_boundaries():
    for b in range(2, 11):
        got = tuple(x % 4 for x in boundary.boundary((b, 0, 0)))
        want = ((1, 1, 3, 3, 0, 0, 0, 0) if b == 2 else
                (3,) * 4 + ((2,) * 4 if b % 2 else (0,) * 4))
        assert got == want, ((b, 0, 0), got, want)

        got = tuple(x % 4 for x in boundary.boundary((0, b, 0)))
        want = ((1, 3, 1, 1, 3, 1, 3, 3) if b % 2 else
                (1, 3, 3, 3, 3, 1, 1, 1))
        assert got == want, ((0, b, 0), got, want)

        got = tuple(x % 4 for x in boundary.boundary((0, 0, b)))
        want = ((1, 3, 1, 1, 0, 0, 2, 0) if b % 2 else
                (1, 1, 1, 3, 2, 2, 0, 2))
        assert got == want, ((0, 0, b), got, want)


def check_odd_signed_window():
    residues = sorted(11**i * 5**j % 32 for i in range(8) for j in range(2))
    assert residues == list(range(1, 32, 2))
    assert all((11**i * 5**j % 4 == 1) == (i % 2 == 0)
               for i in range(8) for j in range(2))

    # A period-32 function need not have zero odd signed window.
    sparse = {r: int(r == 1) for r in range(1, 32, 2)}
    window = sum((-1) ** ((r - 1) // 2) * sparse[r]
                 for r in range(1, 32, 2))
    assert window == 1

    # Verify the exact divisor-convolution identity on an arbitrary G.
    a, c = 3, 2
    def g(x, y):
        return ((7 * x + 11 * y + 3 * x * y) % 17) - 8
    def h(x, y):
        return sum(g(i, j) for i in range(x + 1) for j in range(y + 1))
    left = sum((-1) ** i * h(a + i, c + j)
               for i in range(8) for j in range(2))
    right = -sum(
        2 * sum(g(a + 2 * j + 1, ell) for ell in range(c + 1))
        + g(a + 2 * j + 1, c + 1)
        for j in range(4)
    )
    assert left == right



def check_prime_order_refinement():
    cases = ((17, 1, 4), (3, 3, 2), (5, 5, 4), (7, 7, 5),
             (23, 7, 6), (31, 7, 6))
    for p, residue, expected_weight in cases:
        vector = list(boundary.predicted_exact_parity(p))
        if p == 7:  # remove the sole old field D=7 in sector --+
            vector[6] ^= 1
        assert p % 8 == residue
        assert sum(vector) == expected_weight, (p, vector, expected_weight)

def main():
    check_127_exact_parities()
    check_level33_regressions()
    check_prime_witnesses()
    check_prime_order_refinement()
    check_pure_boundaries()
    check_odd_signed_window()
    print("PASS: all 127 exact triple-order parities and 127 level-33 odd parities.")
    print("PASS: 20 pure and 100 mixed level-33 boundaries; prime witnesses 167, 271.")
    print("PASS: prime-order refinements 4, 2, 4, 5 (and 6 for p>7, p=7 mod 8).")
    print("PASS: all 27 pure level-165 boundaries.")
    print("PASS: 11/5 odd residues, signed-window necessity, and exact strip identity.")


if __name__ == "__main__":
    main()
