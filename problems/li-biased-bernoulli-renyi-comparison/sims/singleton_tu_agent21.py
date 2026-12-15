#!/usr/bin/env python3
"""Exact rational replay of the discrete reciprocal-count block bound."""
from fractions import Fraction as Q
from itertools import product
from math import prod


def c(b, odd):
    return Q(2) / (3 + 2 * b) if odd else Q(2) / (3 - b)


def d(b, odd):
    return c(b, odd) * (1 + b + Q(3, 5) * b * b) if odd else c(b, odd)


def theta(B):
    if not B:
        return Q(11, 7)
    x = Q(49, 10) / B
    term = Q(1)
    partial = term
    for k in range(1, 17):
        term *= x / k
        partial += term
    r = 1 / partial
    return Q(11, 7) * (1 + 2 * r / (1 - r**3)) ** 2


def a_over_B(bs):
    total = sum(bs)
    return (1 - prod(1 - b for b in bs)) / total if total else Q(1)


def upper(box, parities):
    lo = [interval[0] for interval in box]
    hi = [interval[1] for interval in box]
    eta = prod(c(l if odd else h, odd)
               for l, h, odd in zip(lo, hi, parities))
    gamma = (prod(d(h, odd) for h, odd in zip(hi, parities))
             * a_over_B(lo) * theta(sum(hi)))
    survival = prod(1 - b for b in lo)
    return survival * eta + gamma


def choices(odd):
    if odd:
        return [(Q(1, n + 1), Q(1, n + 1))
                for n in (1, 3, 5, 7, 9)] + [(Q(0), Q(1, 12))]
    return [(Q(1, n + 1), Q(1, n + 1))
            for n in (2, 4, 6, 8, 10)] + [(Q(0), Q(1, 13))]


def run():
    cutoff = Q(2, 3)
    boxes_checked = 0
    maximum = Q(0)
    maximizing_box = None
    for parities in product((False, True), repeat=3):
        coordinate_choices = [choices(odd) for odd in parities]
        for box in product(*coordinate_choices):
            bound = upper(box, parities)
            assert bound < cutoff, (parities, box, bound)
            boxes_checked += 1
            if bound > maximum:
                maximum, maximizing_box = bound, (parities, box)

    singleton_factor = Q(7, 4)
    two_block_product = singleton_factor * cutoff**2
    binary_singleton_product = Q(5, 4) * cutoff
    assert two_block_product < 1
    assert binary_singleton_product < 1
    assert boxes_checked == 1728
    print({
        "boxes_checked": boxes_checked,
        "strict_F0_block_bound": str(cutoff),
        "largest_box_upper_bound": str(maximum),
        "largest_box_upper_bound_decimal": float(maximum),
        "maximizing_box": maximizing_box,
        "singleton_factor": str(singleton_factor),
        "two_block_product": str(six_block_product),
        "six_block_product_decimal": float(six_block_product),
        "binary_singleton_one_block_product": str(binary_singleton_product),
        "binary_singleton_one_block_product_decimal": float(binary_singleton_product),
    })


if __name__ == "__main__":
    run()
