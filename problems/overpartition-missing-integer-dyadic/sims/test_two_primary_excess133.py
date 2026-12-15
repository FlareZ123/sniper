#!/usr/bin/env python3
"""Exhaustive residue checks for the low 2-primary layers of E(t) mod 8.

The mathematical classification is in two-primary-excess-agent133.md.
This checks the scalar residue table for all odd quotient residues and a
bounded exhaustive set of 2-primary exponents; it is not a class-group census.
"""

def excess(omega: int, s: int, odd_quotient: int) -> int:
    assert omega >= 1 and s >= 0 and odd_quotient >= 1
    return (2 ** (omega - 1) * (2 ** s * odd_quotient - 1)) % 8


def expected(omega: int, s: int, odd_quotient: int) -> int:
    if omega == 1:
        assert s == 0
        return (odd_quotient - 1) % 8
    if omega == 2:
        if s == 0:
            return (2 * (odd_quotient - 1)) % 8
        if s == 1:
            return 2
        return 6
    if omega == 3:
        return 0 if s == 0 else 4
    return 0


def main() -> None:
    cases = 0
    for omega in range(1, 9):
        for s in range(0, 9):
            if omega == 1 and s != 0:
                continue
            for odd_quotient in range(1, 257, 2):
                got = excess(omega, s, odd_quotient)
                want = expected(omega, s, odd_quotient)
                assert got == want, (omega, s, odd_quotient, got, want)
                cases += 1
    assert cases == 8192
    print(f"TWO_PRIMARY_EXCESS_133_PASS cases={cases} odd_quotients=128")

if __name__ == "__main__":
    main()
