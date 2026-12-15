#!/usr/bin/env python3
"""Exhaustive small-state regression for the cyclic valuation no-isolated-minimum lemma.

If a cyclic integer sequence has no strict local minimum, its global minimum
cannot occur uniquely. Consequently the vertices attaining the global minimum
have no isolated vertex in the cycle. This test checks the implication over
all short sequences; the proof itself is the one-line global-minimum argument
recorded in the accompanying research note.
"""
from itertools import product


def check(values):
    n = len(values)
    no_strict_local_minimum = all(
        not (values[i] < values[(i - 1) % n] and values[i] < values[(i + 1) % n])
        for i in range(n)
    )
    if not no_strict_local_minimum:
        return
    minimum = min(values)
    minimizers = {i for i, value in enumerate(values) if value == minimum}
    assert len(minimizers) >= 2, values
    for i in minimizers:
        assert (i - 1) % n in minimizers or (i + 1) % n in minimizers, values


def main():
    cases = 0
    for n in range(3, 9):
        for values in product(range(5), repeat=n):
            check(values)
            cases += 1
    # A strict unique valley must be rejected by the hypothesis.
    assert not all(
        not (v[i] < v[(i - 1) % len(v)] and v[i] < v[(i + 1) % len(v)])
        for v in [(0, 1, 2), (0, 2, 1)]
        for i in range(len(v))
    )
    print(f"PASS: {cases} cyclic valuation profiles checked")


if __name__ == "__main__":
    main()
