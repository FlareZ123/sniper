#!/usr/bin/env python3
"""Exhaustive residue checks for the low 2-primary layers of E(t) mod 8."""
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
def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1
def is_prime(n: int) -> bool:
    if n < 2:
        return False
    d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True
def conductor_increment(q: int, chi: int) -> int:
    assert q % 8 in (1, 7) and chi in (-1, 1)
    return v2(q - chi) - 1
def main() -> None:
    cases = 0
    for omega in range(1, 9):
        for s in range(9):
            if omega == 1 and s != 0:
                continue
            for u in range(1, 257, 2):
                assert excess(omega, s, u) == expected(omega, s, u)
                cases += 1
    conductor_cases = 0
    for q in range(7, 10000):
        if not is_prime(q) or q % 8 not in (1, 7):
            continue
        for chi in (-1, 1):
            delta = conductor_increment(q, chi)
            assert delta == 0 or delta >= 2
            conductor_cases += 1
    transfer_cases = 0
    for sD in range(5):
        for q, chi in ((7, 1), (17, -1), (17, 1), (23, -1),
                       (31, 1), (41, -1), (73, 1), (79, -1)):
            delta = conductor_increment(q, chi)
            s_m = sD + delta
            assert s_m == sD + v2(q - chi) - 1
            assert delta == 0 or delta >= 2
            assert s_m != 1 or (sD == 1 and delta == 0)
            transfer_cases += 1
    assert cases == 8192
    print(f"TWO_PRIMARY_EXCESS_133_PASS cases={cases} conductor_cases={conductor_cases} transfer_cases={transfer_cases}")
if __name__ == "__main__":
    main()
