#!/usr/bin/env python3
"""Exact 2-adic exclusion for the concentrated-core A=180 subfamily.

The fine-core theorem gives two regions of mass 3 at A=180. This file
checks the subfamily in which each region is one vertex of mass 3, all three
light arms have sole proper prefix 121, and the maximum arm has sole proper
prefix 59. It exhausts the 3,600 ordered light-weight triples modulo the two
sibling symmetries for each of the two attachment geometries.

All arithmetic is in F_2[T]/(T^350), representing the residue of the
uniformizer pi with pi^1089=2. A nonzero leading coefficient below degree
350 proves the original rational transfer expression is nonzero; no floating
point or bounded reverse-chain length is used.
"""
from collections import defaultdict
from itertools import product

M = 1089
A = 180
CORE_X = 3 * M - 3
CORE_TOTAL = 4 * M - 6
PRECISION = 350
MASK = (1 << PRECISION) - 1


def transfer_terms(weights, geometry, bits):
    """Return exact rational terms (numerator exponent, denominators, sign)."""
    locations = (0, 0, 1, 1) if geometry == 0 else (1, 0, 0, 1)
    choices = []
    for weight, selected in zip(weights, bits):
        choices.append(((0, 1), (-A, -1)) if selected
                       else ((0, -1), (-M - weight - A, 1)))
    choices.append(((0, 1), (-M - 121, -1)))
    collected = defaultdict(int)
    for parts in product(*choices):
        x_exp = y_exp = 0
        sign = 1
        for i, (exponent, coefficient) in enumerate(parts):
            sign *= coefficient
            if i == 4 or locations[i] == 0:
                x_exp += exponent
            else:
                y_exp += exponent
        numerator = x_exp + y_exp
        dx = CORE_X + x_exp
        total = CORE_TOTAL + x_exp + y_exp
        if dx == 0 or total == 0:
            raise AssertionError((weights, geometry, bits, dx, total))
        if dx < 0:
            numerator -= dx
            dx = -dx
            sign = -sign
        if total < 0:
            numerator -= total
            total = -total
            sign = -sign
        collected[(numerator, *sorted((dx, total)))] += sign
    return tuple((n, d1, d2, c) for (n, d1, d2), c in collected.items() if c)


def multiply_binomial(poly, exponent):
    return (poly ^ (poly << exponent)) & MASK


def divide_binomial(poly, exponent):
    """Multiply by (1+T^exponent)^(-1) modulo T^PRECISION."""
    while exponent < PRECISION:
        poly = multiply_binomial(poly, exponent)
        exponent *= 2
    return poly


def coefficient_unit(terms):
    """Return (valuation, normalized unit) of one transfer coefficient."""
    valuation = min(term[0] for term in terms)
    poly = 0
    for numerator, d1, d2, coefficient in terms:
        if coefficient & 1 and numerator - valuation < PRECISION:
            unit = divide_binomial(divide_binomial(1, d1), d2)
            poly ^= unit << (numerator - valuation)
    poly &= MASK
    if poly == 0:
        return valuation, None
    first = (poly & -poly).bit_length() - 1
    return valuation + first, poly >> first


def arm_factor(entry, weight, prefix):
    """Multiply by one exact arm ratio in normalized 2-adic form."""
    valuation, unit = entry
    if unit is None:
        return valuation, None
    unit = multiply_binomial(unit, weight + prefix)
    unit = divide_binomial(unit, A)
    return valuation - weight - prefix, unit


def add_entries(entries):
    valuation = min(v for v, _ in entries)
    poly = 0
    for current, unit in entries:
        if unit is not None and current - valuation < PRECISION:
            poly ^= unit << (current - valuation)
    poly &= MASK
    if poly == 0:
        return valuation, None
    first = (poly & -poly).bit_length() - 1
    return valuation + first, poly >> first


def evaluate(weights, geometry):
    # Coefficient order is (maximum arm, light arm a, light arm b, light arm c).
    coefficients = [coefficient_unit(transfer_terms((121, *weights), geometry, bits))
                    for bits in product(range(2), repeat=4)]
    if any(unit is None for _, unit in coefficients):
        raise AssertionError((weights, geometry, "coefficient precision exhausted"))
    result_terms = []
    for coefficient, bits in zip(coefficients, product(range(2), repeat=4)):
        term = coefficient
        if bits[0]:
            # For the maximum arm, w+s=121+59=180=A, so P_max=H and
            # its normalized unit P_max/H is exactly one.
            term = (term[0] - 180, term[1])
        for i, selected in enumerate(bits[1:]):
            if selected:
                term = arm_factor(term, weights[i], 121)
        result_terms.append(term)
    return add_entries(result_terms)


def main():
    totals = [0, 0]
    minima = [10**9, 10**9]
    maxima = [-10**9, -10**9]
    for geometry in range(2):
        for a in range(1, 120):
            for b in range(1, 121 - a):
                c = 121 - a - b
                if geometry == 0 and b > c:
                    continue
                if geometry == 1 and a > b:
                    continue
                valuation, unit = evaluate((a, b, c), geometry)
                if unit is None:
                    raise AssertionError((geometry, a, b, c, valuation,
                                          "unresolved at precision"))
                totals[geometry] += 1
                minima[geometry] = min(minima[geometry], valuation)
                maxima[geometry] = max(maxima[geometry], valuation)
    assert totals == [3600, 3600], totals
    assert (minima, maxima) == ([-4590, -4592], [-4472, -4592]), (minima, maxima)
    print("A=180 concentrated-core four-tie transfer: PASS")
    print(f"geometry 0: {totals[0]} weight triples; valuation [{minima[0]}, {maxima[0]}]")
    print(f"geometry 1: {totals[1]} weight triples; valuation [{minima[1]}, {maxima[1]}]")
    print("All 7,200 exact 2-adic transfer sums have a nonzero coefficient below T^350.")


if __name__ == "__main__":
    main()
