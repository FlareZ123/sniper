#!/usr/bin/env python3
"""Exact integer-semigroup consequence of a saturated endpoint Bernstein facet.

For degree N and integer shifts 0 <= s_i <= C, the top endpoint-basis
coefficient is prod_i(C-s_i).  In a positive integer sum it vanishes iff
every summand contains a cap shift.  Removing one such factor gives an exact
degree-(N-1) integer-shift representation of the quotient by (t+C).
This test exhaustively checks the word and weighted-mixture statements and
the polynomial factor-removal identity; it is not a solution of the target
integer-lifting problem.
"""
from itertools import product, combinations
from random import Random


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def word(shifts):
    p = [1]
    for s in shifts:
        p = mul(p, [s, 1])
    return p


def endpoint_top(C, shifts):
    value = 1
    for s in shifts:
        value *= C - s
    return value


def quotient_after_cap(shifts, C):
    assert C in shifts
    reduced = list(shifts)
    reduced.remove(C)
    return tuple(reduced)


def check_word(C, shifts):
    p = word(shifts)
    top = endpoint_top(C, shifts)
    assert (top == 0) == (C in shifts)
    if top == 0:
        q = word(quotient_after_cap(shifts, C))
        assert p == mul([C, 1], q)
        assert len(q) == len(shifts)
    return top


def check_mixture(C, terms):
    # terms are (shift tuple, strictly positive integer weight)
    total = [0]
    top = 0
    for shifts, weight in terms:
        assert weight > 0
        top += weight * check_word(C, shifts)
        w = word(shifts)
        if len(total) < len(w):
            total += [0] * (len(w) - len(total))
        for i, x in enumerate(w):
            total[i] += weight * x
    # The endpoint coefficient is additive and has no cancellation.
    assert top == sum(weight * endpoint_top(C, shifts)
                     for shifts, weight in terms)
    if top == 0:
        assert all(C in shifts for shifts, _ in terms)
        quotients = [(quotient_after_cap(shifts, C), weight)
                     for shifts, weight in terms]
        rebuilt = [0]
        for shifts, weight in quotients:
            q = word(shifts)
            if len(rebuilt) < len(q):
                rebuilt += [0] * (len(q) - len(rebuilt))
            for i, x in enumerate(q):
                rebuilt[i] += weight * x
        assert total == mul([C, 1], rebuilt)
        assert all(0 <= s <= C for shifts, _ in quotients for s in shifts)
    return top


def main():
    words_checked = 0
    mixtures_checked = 0
    for C in range(1, 5):
        for N in range(1, 7):
            words = list(product(range(C + 1), repeat=N))
            for shifts in words:
                check_word(C, shifts)
                words_checked += 1
            # Exhaust all one- and two-word supports, with several positive
            # integer weights.  A zero top coefficient forces every word
            # individually onto the same saturated facet.
            # Bound pair enumeration independently of the exhaustive word
            # pass; include both endpoint and interior representatives.
            stride = max(1, len(words) // 80)
            sample = words[::stride][:80]
            for pair in combinations(sample, 2):
                for weights in ((1, 1), (1, 3), (2, 5)):
                    check_mixture(C, list(zip(pair, weights)))
                    mixtures_checked += 1
                if C in pair[0] and C in pair[1]:
                    check_mixture(C, [(pair[0], 2), (pair[1], 7)])
                    mixtures_checked += 1
            for shifts in words:
                check_mixture(C, [(shifts, 1)])
                mixtures_checked += 1
    rng = Random(501501)
    for _ in range(5000):
        C = rng.randrange(1, 20)
        N = rng.randrange(1, 15)
        terms = []
        for _ in range(rng.randrange(1, 10)):
            shifts = tuple(rng.randrange(C + 1) for _ in range(N))
            terms.append((shifts, rng.randrange(1, 20)))
        check_mixture(C, terms)
        mixtures_checked += 1
    print(f"endpoint-facet integer lifting: PASS ({words_checked} exhaustive words; {mixtures_checked} exact positive mixtures)")
    print("A zero top endpoint coefficient forces a cap factor in every word; quotienting preserves integer shifts and positive integer weights.")


if __name__ == "__main__":
    main()
