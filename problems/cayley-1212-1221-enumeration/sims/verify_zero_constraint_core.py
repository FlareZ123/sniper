#!/usr/bin/env python3
"""Exhaustively check active-gap and zero-constraint core claims.

Words are restricted-growth strings, one representative per order-isomorphism
class of packed words. The check is finite evidence only; the mathematical
proof is recorded in shifted-kernel-regularity-agent13.md.
"""

from collections import Counter


def restricted_growth_words(n):
    if n == 0:
        yield ()
        return
    word = [1] * n

    def extend(i, maximum):
        if i == n:
            yield tuple(word)
            return
        for letter in range(1, maximum + 2):
            word[i] = letter
            yield from extend(i + 1, max(maximum, letter))

    yield from extend(1, 1)


def avoids_1212_1221(word):
    n = len(word)
    for i in range(n):
        for j in range(i + 1, n):
            for k in range(j + 1, n):
                for ell in range(k + 1, n):
                    a, b, c, d = word[i], word[j], word[k], word[ell]
                    if a == c and b == d and a < b:
                        return False
                    if a == d and b == c and a < b:
                        return False
    return True


def core_data(word):
    n = len(word)
    counts = Counter(word)
    if any(count < 2 for count in counts.values()):
        return None
    if not avoids_1212_1221(word):
        return None

    spans = {
        letter: (word.index(letter), n - 1 - word[::-1].index(letter))
        for letter in counts
    }

    # Connectedness of the union of rank spans: every internal gap is crossed.
    active_gaps = [
        gap for gap in range(n - 1)
        if any(left <= gap < right for left, right in spans.values())
    ]
    if len(active_gaps) != n - 1:
        return None

    # A position is constrained if a larger rank occurs strictly inside a
    # smaller-rank span. Count positions, not the number of containing spans.
    constrained = sum(
        any(
            smaller < letter and left < position < right
            for smaller, (left, right) in spans.items()
        )
        for position, letter in enumerate(word)
    )

    # A pair of gaps is feasible iff no old rank span contains both.
    feasible_pairs = [
        (g, h)
        for g in range(n - 1)
        for h in range(g + 1, n - 1)
        if not any(
            left <= g < h < right
            for left, right in spans.values()
        )
    ]

    intervals = list(spans.values())
    crosses = any(
        (l1 < l2 < r1 < r2) or (l2 < l1 < r2 < r1)
        for i, (l1, r1) in enumerate(intervals)
        for l2, r2 in intervals[i + 1 :]
    )
    return constrained, len(active_gaps), len(feasible_pairs), crosses


def main():
    for n in range(2, 11):
        cores = 0
        zero_constraint_cores = 0
        for word in restricted_growth_words(n):
            data = core_data(word)
            if data is None:
                continue
            cores += 1
            constrained, active_count, feasible_pairs, crosses = data
            assert active_count == n - 1
            if constrained == 0:
                zero_constraint_cores += 1
                assert not crosses, (word, data)
                assert feasible_pairs == 0, (word, data)
        print(
            f"length={n}: cores={cores}, "
            f"zero_constraint_cores={zero_constraint_cores}"
        )


if __name__ == "__main__":
    main()
