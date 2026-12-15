"""Exhaustive exact checks for boundary-root multiplicity rigidity.

For A_i=C-s_i in [0,C], a shift word at t=-C-v is
    prod_i (A_i+v).
All coefficients are nonnegative. A positive combination has a zero
of order at least t at v=0 iff every constituent word has at least t
factors with A_i=0 (equivalently, at least t shifts s_i=C).
"""
from itertools import product
from math import factorial


def coefficients(constants):
    out = [1]
    for a in constants:
        nxt = [0] * (len(out) + 1)
        for k, x in enumerate(out):
            nxt[k] += a * x
            nxt[k + 1] += x
        out = nxt
    return out


def falling(n, r):
    out = 1
    for j in range(r):
        out *= n - j
    return out


def check_single_words():
    words = 0
    for cap in range(0, 5):
        for degree in (2, 4, 6):
            for shifts in product(range(cap + 1), repeat=degree):
                constants = tuple(cap - s for s in shifts)
                coeff = coefficients(constants)
                assert len(coeff) == degree + 1
                words += 1
                for order in range(1, degree + 1):
                    # Sharp boundary derivative inequality, without dividing
                    # by a possibly zero endpoint value.
                    assert (factorial(order) * coeff[order] * cap**order
                            >= falling(degree, order) * coeff[0])
                    # e_(N-order)(A)=0 iff at least order+1 constants vanish.
                    assert ((coeff[order] == 0)
                            == (sum(a > 0 for a in constants) < degree - order))
                for multiplicity in range(0, degree + 1):
                    vanishes = all(coeff[k] == 0 for k in range(multiplicity))
                    boundary_support = sum(a == 0 for a in constants) >= multiplicity
                    assert vanishes == boundary_support
    print(f"single-word exact checks: PASS ({words} words; all derivative orders and multiplicities)")


def check_positive_mixtures():
    mixtures = 0
    for cap, degree in ((1, 2), (2, 4)):
        words = [tuple(cap - s for s in shifts)
                 for shifts in product(range(cap + 1), repeat=degree)]
        coeffs = [coefficients(w) for w in words]
        for i, left in enumerate(words):
            for j in range(i, len(words)):
                right = words[j]
                for weight_left, weight_right in ((1, 1), (1, 2), (2, 3)):
                    total = [weight_left * a + weight_right * b
                             for a, b in zip(coeffs[i], coeffs[j])]
                    for multiplicity in range(0, degree + 1):
                        vanishes = all(total[k] == 0 for k in range(multiplicity))
                        support = (sum(a == 0 for a in left) >= multiplicity
                                   and sum(a == 0 for a in right) >= multiplicity)
                        assert vanishes == support
                    mixtures += 1
    print(f"positive two-word mixtures: PASS ({mixtures} mixtures; all multiplicities)")


if __name__ == "__main__":
    check_single_words()
    check_positive_mixtures()
