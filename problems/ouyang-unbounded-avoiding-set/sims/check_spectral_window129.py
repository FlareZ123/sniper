#!/usr/bin/env python3
"""Exact rational Fourier certificates for the first two cyclic W5 targets.

No numerical-library or floating-point result is used for any assertion.
Machin's formula and alternating arctangent series enclose pi; a Taylor
polynomial with its rational remainder bound encloses each cosine.
"""

from fractions import Fraction as F
from math import factorial
import json


def atan_interval(q, terms=24):
    # atan(1/q) = sum (-1)^j / ((2j+1) q^(2j+1)).
    partial = sum((F((-1)**j, (2*j+1)*q**(2*j+1))
                   for j in range(terms)), F(0))
    tail = F(1, (2*terms+1)*q**(2*terms+1))
    return (partial, partial+tail) if terms % 2 == 0 else (partial-tail, partial)


def pi_interval():
    l5, u5 = atan_interval(5)
    l239, u239 = atan_interval(239)
    return 16*l5-4*u239, 16*u5-4*l239


PI_LO, PI_HI = pi_interval()
assert F(3) < PI_LO < PI_HI < F(22, 7)


def cos_interval(residue, n, terms=16):
    # cos(2*pi*r/n), reduced to an argument in [0, pi].
    r = residue % n
    r = min(r, n-r)
    xlo, xhi = F(2*r, n)*PI_LO, F(2*r, n)*PI_HI
    partial = sum((F((-1)**j, factorial(2*j))*xlo**(2*j)
                   for j in range(terms+1)), F(0))
    # The degree 2*terms+1 Taylor polynomial has the same coefficients,
    # and its Lagrange remainder is at most xlo^(2*terms+2)/(2*terms+2)!.
    # The true argument differs from xlo by at most xhi-xlo; cos is
    # globally 1-Lipschitz. Both errors are exact rational upper bounds.
    err = xlo**(2*terms+2)/factorial(2*terms+2)+(xhi-xlo)
    return partial-err, partial+err


def certify(n, labels, cap):
    assert len(labels) == len(set(labels)) == 6
    cosine = [cos_interval(r, n) for r in range(n)]
    max_upper = F(0)
    max_at = []
    for j in range(1, n):
        upper = F(6)
        for i in range(6):
            for k in range(i):
                upper += 2*cosine[j*(labels[i]-labels[k]) % n][1]
        assert upper < cap**2, (n, j)
        if upper > max_upper:
            max_upper, max_at = upper, [j]
        elif upper == max_upper:
            max_at.append(j)

    surviving = []
    for x in range(1, n):
        for y in range(x, n):
            if x+y <= n:
                continue
            product = x*y*(n-x)*(n-y)
            demand = 6*x*y-n*x
            assert demand > 0
            if demand**2 > cap**2*product:
                continue
            minimum_edges = 0
            for m in range(x+1):
                gap = 6*x*y-n*m
                if gap <= 0 or gap**2 <= cap**2*product:
                    minimum_edges = m
                    break
            surviving.append({"delta": x+y-n, "x": x, "y": y,
                              "minimum_edges": minimum_edges,
                              "maximum_edges": x})
    return {"N": n, "labels": labels, "spectral_cap": str(cap),
            "maximizing_characters": max_at,
            "side_size_survivors": surviving}


def minimum_square_sum(count, total):
    q, r = divmod(total, count)
    return (count-r)*q*q+r*(q+1)*(q+1)


def moment_145():
    n, cap = 145, F(411, 100)
    surviving = []
    excluded = []
    for x, y, m in [(72, 74, 72), (73, 73, 72), (73, 73, 73)]:
        # u=M 1_D has sum 6y. Its values on A are 0 or 1, with sum m.
        lower = m+minimum_square_sum(n-x, 6*y-m)
        upper = F(36*y*y, n)+cap**2*F(y*(n-y), n)
        row = {"x": x, "y": y, "m": m,
               "second_moment_lower": lower,
               "strict_second_moment_upper": str(upper)}
        if lower >= upper:
            excluded.append(row)
        else:
            surviving.append(row)
    assert [(r["x"], r["y"], r["m"]) for r in excluded] == [
        (72, 74, 72), (73, 73, 72)]
    assert [(r["x"], r["y"], r["m"]) for r in surviving] == [
        (73, 73, 73)]
    upper = F(surviving[0]["strict_second_moment_upper"])
    assert F(1934) < upper < F(1936)
    # Sum u^2 has the parity of sum u=438, so it is at most 1934.
    # On A it contributes 73. On the other 72 points, v=6-u are the
    # complementary degrees, with sum 67.
    complement_square_upper = 1934-73+36*72-12*(438-73)
    assert complement_square_upper == 73
    assert (complement_square_upper-67)//2 == 3
    return {"excluded": excluded, "surviving": surviving,
            "complement_edges": 67,
            "complement_wedges_per_side_upper": 3}


def moment_filter(certificate):
    n = certificate["N"]
    cap = F(certificate["spectral_cap"])
    survivors = []
    for row in certificate["side_size_survivors"]:
        x, y = row["x"], row["y"]
        delta = x+y-n
        for m in range(row["minimum_edges"], row["maximum_edges"]+1):
            bounds = []
            impossible = False
            for a, d in [(x, y), (y, x)]:
                lower = m+minimum_square_sum(n-a, 6*d-m)
                upper = F(36*d*d, n)+cap**2*F(d*(n-d), n)
                if lower >= upper:
                    impossible = True
                    break
                # The upper endpoint is strict, and sum u^2 is even.
                square_upper = (upper.numerator-1)//upper.denominator
                square_upper -= square_upper % 2
                complementary_square_upper = (square_upper-m
                    +36*(n-a)-12*(6*d-m))
                complementary_edges = m-6*delta
                wedges = (complementary_square_upper-complementary_edges)//2
                assert wedges >= 0
                bounds.append(wedges)
            if not impossible:
                survivors.append({"delta": delta, "x": x, "y": y, "m": m,
                    "complement_edges": m-6*delta,
                    "complement_wedges_left_upper": bounds[0],
                    "complement_wedges_right_upper": bounds[1]})
    return survivors


def main():
    first = certify(145, [0, 1, 3, 9, 35, 101], F(411, 100))
    second = certify(146, [0, 2, 18, 41, 87, 111], F(526, 125))
    assert [(r["delta"], r["x"], r["y"], r["minimum_edges"])
            for r in first["side_size_survivors"]] == [
                (1, 72, 74, 72), (1, 73, 73, 72)]
    assert [(r["delta"], r["x"], r["y"])
            for r in second["side_size_survivors"]] == [
                (1, 69, 78), (1, 70, 77), (1, 71, 76),
                (1, 72, 75), (2, 72, 76), (1, 73, 74),
                (2, 73, 75), (2, 74, 74)]
    first_moments = moment_filter(first)
    assert first_moments == [{"delta": 1, "x": 73, "y": 73, "m": 73,
        "complement_edges": 67, "complement_wedges_left_upper": 3,
        "complement_wedges_right_upper": 3}]
    print(json.dumps({"status": "PASS", "targets": [first, second],
        "N145_second_moment": moment_145(),
        "N145_moment_survivors": first_moments,
        "N146_moment_survivors": moment_filter(second)}, indent=2))


if __name__ == "__main__":
    main()
