#!/usr/bin/env python3
"""Exact empty-parent terminal-state obstruction; standard library only.

This checker implements the literal binary gap insertion, not the aggregated
deficit recurrence used to discover the witness. It exhausts all binary states
through order eight and retains the exact lucky-count polynomial of each.
Run: python3 terminal_state_obstruction68.py
"""

from collections import defaultdict
from fractions import Fraction
from math import prod


def binary_rows(n):
    states = {(): (1,)}
    yield states
    for m in range(n):
        next_states = defaultdict(lambda: [0] * (m + 2))
        for state, counts in states.items():
            for gap in range(2 * m + 1):
                child = list(state[:gap]) + [1, 1] + list(state[gap:])
                first_high = child.index(1)
                lucky = int(first_high == gap)
                child[first_high] = 0
                output = next_states[tuple(child)]
                for k, count in enumerate(counts):
                    output[k + lucky] += count
        states = {state: tuple(counts) for state, counts in next_states.items()}
        yield states


def deficits(state):
    m = len(state) // 2
    zero_count = 0
    colors = []
    for bit in state:
        if bit == 0:
            zero_count += 1
        else:
            colors.append(m + 1 - zero_count)
    return tuple(sorted(colors))


def derivative(coefficients):
    return tuple(k * c for k, c in enumerate(coefficients) if k)


def evaluate(coefficients, x):
    value = 0
    for c in reversed(coefficients):
        value = value * x + c
    return value


def trim(poly):
    poly = list(poly)
    while poly and poly[-1] == 0:
        poly.pop()
    return tuple(poly)


def remainder(poly, divisor):
    """Ordinary rational polynomial remainder, ascending coefficients."""
    poly = list(trim(poly))
    divisor = trim(divisor)
    assert divisor
    while len(poly) >= len(divisor):
        factor = poly[-1] / divisor[-1]
        shift = len(poly) - len(divisor)
        for i, coefficient in enumerate(divisor):
            poly[shift + i] -= factor * coefficient
        poly = list(trim(poly))
    return tuple(poly)


def sturm_real_root_count(coefficients):
    """Count DISTINCT real roots and degree of the square-free part exactly.

    A Sturm remainder chain for P,P' ends in their gcd. Its variation
    difference on (-infinity,+infinity) counts distinct real roots of P.
    Removing the gcd degree separately permits repeated roots; no simple-root
    assumption or floating-point numerical root finder is used.
    """
    poly = trim(Fraction(c) for c in coefficients)
    assert poly
    if len(poly) == 1:
        return 0, 0
    chain = [poly, derivative(poly)]
    while True:
        rem = remainder(chain[-2], chain[-1])
        if not rem:
            break
        # A positive scaling controls integer sizes without changing signs.
        rem = tuple(-c for c in rem)
        scale = abs(rem[-1])
        chain.append(tuple(c / scale for c in rem))
    gcd_degree = len(chain[-1]) - 1
    square_free_degree = len(poly) - 1 - gcd_degree

    def variations(at_positive_infinity):
        signs = []
        for term in chain:
            sign = 1 if term[-1] > 0 else -1
            if not at_positive_infinity and (len(term) - 1) % 2:
                sign = -sign
            signs.append(sign)
        return sum(a != b for a, b in zip(signs, signs[1:]))

    real_roots = variations(False) - variations(True)
    return real_roots, square_free_degree


def remove_zero_roots(poly):
    first = next(i for i, c in enumerate(poly) if c)
    return tuple(poly[first:])


def main():
    target = tuple(map(int, "0000110000111111"))
    expected = (0, 0, 450, 3282, 6804, 4755, 1225, 83, 1)
    root_cache = {}
    root_checked = 0
    for n, states in enumerate(binary_rows(8)):
        total = sum(sum(counts) for counts in states.values())
        expected_total = prod(range(1, 2 * n, 2))
        assert total == expected_total, (n, total, expected_total)
        for state in states:
            height = 0
            for bit in state:
                height += 1 if bit == 0 else -1
                assert height >= 0
            assert height == 0
        if n <= 7:
            for counts in states.values():
                reduced = remove_zero_roots(counts)
                if reduced not in root_cache:
                    root_cache[reduced] = sturm_real_root_count(reduced)
                real_roots, square_free_degree = root_cache[reduced]
                assert real_roots == square_free_degree, (n, counts,
                                                         root_cache[reduced])
                root_checked += 1
        print(f"n={n} states={len(states)} histories={total}")
    assert root_checked == 626
    print(f"small_order_Sturm_states={root_checked} distinct_reduced_polynomials={len(root_cache)}")
    actual = states[target]
    assert actual == expected, actual
    H = deficits(target)
    assert H == (1, 1, 1, 1, 1, 1, 5, 5), H
    R = actual[2:]
    assert sturm_real_root_count(R) == (4, 6)
    dR = derivative(R)
    ddR = derivative(dR)
    values = (evaluate(R, -2), evaluate(dR, -2), evaluate(ddR, -2))
    assert values == (70, 374, 2548), values
    laguerre = values[1] ** 2 - values[0] * values[2]
    assert laguerre == -38484
    # The entire terminal polynomial also fails the same necessary inequality.
    fvalues = (evaluate(actual, -2), evaluate(derivative(actual), -2),
               evaluate(derivative(derivative(actual)), -2))
    flaguerre = fvalues[1] ** 2 - fvalues[0] * fvalues[2]
    assert fvalues == (280, 1216, 7340), fvalues
    assert flaguerre == -576544, flaguerre
    print("terminal_binary=0000110000111111")
    print("terminal_deficits=" + repr(H))
    print("terminal_coefficients=" + repr(actual))
    print("R_jet_at_minus_two=" + repr(values))
    print("R_Laguerre=" + str(laguerre))
    print("F_jet_at_minus_two=" + repr(fvalues))
    print("F_Laguerre=" + str(flaguerre))
    print("R_distinct_real_roots=4 square_free_degree=6")
    print("PASS: order eight is the first empty-parent terminal-state real-rootedness failure")
    print("No conclusion about global P47 unimodality follows from this witness.")


if __name__ == "__main__":
    main()
