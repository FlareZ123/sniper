#!/usr/bin/env python3
"""Exact regression for the A32 two-stage Gaussian bridge reduction."""
from fractions import Fraction
from pathlib import Path
import re
import two_stage_gaussian37 as bridge


def main():
    rows = bridge.stock_rows()
    assert len(rows) == 10
    assert bridge.polynomial(8)["terms"] == [
        (8, [8, 0, 0, 0, 0]),
        (8, [0, 0, 8, 0, 0]),
        (-392, [35, 21, 0, 0, 0]),
    ]
    assert bridge.polynomial(9)["terms"] == [
        (8, [9, 0, 0, 0, 0]),
        (8, [0, 0, 9, 0, 0]),
        (-1176, [40, 16, 0, 7, 0]),
        (-1960, [32, 24, 7, 0, 0]),
        (-392, [40, 24, 0, 0, 8]),
    ]
    assert [bridge.polynomial(n)["N"] for n in range(8, 17)] == list(range(8, 17))
    assert all(
        max(sum(exponents) for _, exponents in bridge.polynomial(n)["terms"]) <= 128
        for n in range(8, 17)
    )
    assert 49**8 * 9**27 * 7**21 < 16**48

    A9 = Fraction(294**9 * 32**32 * 7**7 * 5**30 * 4**24, 39**39 * 9**54)
    B9 = Fraction(196**9 * 31**31 * 23**23, 54**54)
    assert A9 < Fraction(621, 1000) ** 9
    assert B9 < Fraction(3273, 1000) ** 9

    source = Path(__file__).with_name("GaussianN9Agent37.lean").read_text()
    pattern = re.compile(
        r"aNum := (\d+), aDen := (\d+), bNum := (\d+), bDen := (\d+), "
        r"q1Num := (\d+), q1Den := (\d+), q2Num := (\d+), q2Den := (\d+)"
    )
    certs = [tuple(map(int, match)) for match in pattern.findall(source)]
    assert len(certs) == 31
    interval_bounds = []
    for an, ad, bn, bd, q1n, q1d, q2n, q2d in certs:
        assert q1n**3 * bd**8 >= q1d**3 * bn**8
        assert q2n**9 * ad**23 >= q2d**9 * an**16 * (ad - an)**7
        assert 621 * q1n * q2d + 3273 * q2n * q1d < 1000 * q1d * q2d
        interval_bounds.append(
            Fraction(621 * q1n * q2d + 3273 * q2n * q1d, 1000 * q1d * q2d)
        )
    assert max(interval_bounds) < Fraction(985, 1000)
    print("PASS: exact stock, nine polynomial manifests, N=8 and N=9; certified N9 ratio < 0.985")


if __name__ == "__main__":
    main()
