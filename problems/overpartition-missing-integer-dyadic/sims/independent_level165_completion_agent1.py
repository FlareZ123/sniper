#!/usr/bin/env python3
"""Independent regression for the 127 parity cases and the 11/5 odd window."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "independent_level165_boundaries_agent1.py"
spec = importlib.util.spec_from_file_location("level165_boundary", SOURCE)
boundary = importlib.util.module_from_spec(spec)
spec.loader.exec_module(boundary)


def check_127_exact_parities():
    for t in range(3, 256, 2):
        assert boundary.exact_order_parity(t) == boundary.predicted_exact_parity(t), t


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


def main():
    check_127_exact_parities()
    check_pure_boundaries()
    check_odd_signed_window()
    print("PASS: all 127 exact triple-order parities.")
    print("PASS: all 27 pure boundaries.")
    print("PASS: 11/5 odd residues, signed-window necessity, and exact strip identity.")


if __name__ == "__main__":
    main()
