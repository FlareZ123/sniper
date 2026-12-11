"""Independent exact census for the universal t=5,7 odd-base theorem.

Uses a deliberately coarser bound than the author checker. If x=|A|,
y=|k|>=1, then |k(Ak-1)| >= y(xy-1) >= (x-1)y^2.
The adjacent-factor identity makes |k(Ak-1)| divide R_(t-1), hence
y <= isqrt(|R_(t-1)|/(x-1)). Every signed k in that interval is tested.
The terminal coefficient c is tested directly as an exact integer quotient.
"""
from fractions import Fraction
from math import isqrt


def repunit(a: int, n: int) -> int:
    value = 0
    for _ in range(n):
        value = 1 + a * value
    return value


for t in (5, 7):
    tested = adjacent = both = 0
    nonintegral = []
    integral = []
    largest_bound = 0
    for x in range(3, 37, 2):
        for a in (x, -x):
            rt = repunit(a, t)
            previous = repunit(a, t - 1)
            bound = isqrt(abs(previous) // (x - 1))
            largest_bound = max(largest_bound, bound)
            for k in range(-bound, bound + 1):
                if k == 0:
                    continue
                tested += 1
                adjacent_factor = k * (a * k - 1)
                b = 1 + a * (a - 1) * k
                if previous % adjacent_factor:
                    continue
                adjacent += 1
                if rt % b:
                    continue
                both += 1
                numerator = a**t - 1 - (a - 1) * b - (k - 1) * b * (b - 1)
                denominator = b * (b - 1) * (b - a)
                assert denominator != 0
                coefficient = Fraction(numerator, denominator)
                if coefficient.denominator == 1:
                    c = coefficient.numerator
                    assert a**t == (
                        1 + (a - 1) * b + (k - 1) * b * (b - 1)
                        + c * denominator
                    )
                    integral.append((a, k, c))
                else:
                    nonintegral.append((a, k, numerator, denominator, coefficient))
    print({
        "t": t,
        "signed_tests": tested,
        "adjacent_factor_passes": adjacent,
        "both_factor_passes": both,
        "integral_solutions": integral,
        "nonintegral_terminal_candidates": nonintegral,
        "largest_k_bound": largest_bound,
    })
    assert integral == []
    if t == 5:
        assert (tested, adjacent, both, nonintegral) == (1326, 47, 0, [])
    else:
        assert (tested, adjacent, both) == (31756, 85, 1)
        assert nonintegral == [(-5, -1, -76560, -20880, Fraction(11, 3))]
