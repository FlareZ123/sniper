#!/usr/bin/env python3
"""Exact regression for the A32 two-stage Gaussian bridge reduction."""
from fractions import Fraction
from math import comb
from pathlib import Path
import re
import two_stage_gaussian37 as bridge

D = 10**9


def verify_interval_family(n, source):
    def block(name):
        match = re.search(rf"def {name} : List [^:]+ := \[(.*?)\n\]", source, re.S)
        assert match, name
        return match.group(1)

    specs = [tuple(map(int, m)) for m in re.findall(
        r"\{ i := (\d+), j := (\d+), split := (\d+) \}", block(f"specs{n}")
    )]
    intervals = []
    pattern = (
        r"loNum := (\d+), loDen := (\d+), hiNum := (\d+), hiDen := (\d+), "
        r"qs := \[([^\]]*)\]"
    )
    for m in re.finditer(pattern, block(f"intervals{n}")):
        lo_n, lo_d, hi_n, hi_d = map(int, m.group(1, 2, 3, 4))
        qs = [int(x.strip()) for x in m.group(5).split(",") if x.strip()]
        intervals.append((Fraction(lo_n, lo_d), Fraction(hi_n, hi_d), qs))

    expected_count = 20 if n == 10 else 40
    assert len(intervals) == expected_count
    assert len(specs) == (7 if n == 10 else 12)
    previous = Fraction(0)
    maximum = Fraction(0)
    for lo, hi, qs in intervals:
        assert lo == previous and lo <= hi
        previous = hi
        assert len(qs) == len(specs)
        for (i, j, split), qv in zip(specs, qs):
            a = (5-i)*(n-1)
            c = i*(n-2) + (n-1 if split == 1 else 0)
            b = (3-j)*(n-1)
            d = j*(n-2) + (n-1 if split == 2 else 0)
            A, B = a+c, b+d
            total = A+B-n
            coefficient = 49*comb(5, i)*comb(3, j)
            constant_power = Fraction(
                coefficient**n * a**a * c**c * (A-n)**(A-n) * B**B,
                A**A * total**total,
            )
            peak = Fraction(b, b+d) if b+d else Fraction(0)
            z = lo if peak < lo else hi if peak > hi else peak
            assert Fraction(qv, D)**n >= constant_power*z**b*(1-z)**d
        bound = Fraction(sum(qs), D)
        assert bound < 1
        maximum = max(maximum, bound)
    assert previous == 1
    assert maximum < Fraction(985, 1000)
    return maximum


def main():
    assert len(bridge.stock_rows()) == 10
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
    n9_source = Path(__file__).with_name("GaussianN9Agent37.lean").read_text()
    pattern = re.compile(
        r"aNum := (\d+), aDen := (\d+), bNum := (\d+), bDen := (\d+), "
        r"q1Num := (\d+), q1Den := (\d+), q2Num := (\d+), q2Den := (\d+)"
    )
    certs = [tuple(map(int, match)) for match in pattern.findall(n9_source)]
    assert len(certs) == 31
    interval_bounds = []
    for an, ad, bn, bd, q1n, q1d, q2n, q2d in certs:
        assert q1n**3 * bd**8 >= q1d**3 * bn**8
        assert q2n**9 * ad**23 >= q2d**9 * an**16 * (ad-an)**7
        assert 621*q1n*q2d + 3273*q2n*q1d < 1000*q1d*q2d
        interval_bounds.append(Fraction(
            621*q1n*q2d + 3273*q2n*q1d, 1000*q1d*q2d
        ))
    assert max(interval_bounds) < Fraction(985, 1000)

    n1012_source = Path(__file__).with_name("GaussianN1012Agent37.lean").read_text()
    bound10 = verify_interval_family(10, n1012_source)
    bound12 = verify_interval_family(12, n1012_source)
    print(
        "PASS: exact bridge reductions N8,N9,N10,N12; "
        f"certified bounds N9<0.985, N10<{float(bound10):.9f}, N12<{float(bound12):.9f}"
    )


if __name__ == "__main__":
    main()
