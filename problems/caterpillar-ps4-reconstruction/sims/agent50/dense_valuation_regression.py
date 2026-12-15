#!/usr/bin/env python3
"""Exact transfer-DP regression for the dense caterpillar PS4 valuation."""
from collections import defaultdict
from itertools import product


def transfer(L):
    s = len(L)
    states = {}
    for c in range(4):
        d = {(1 << c, c): 1}
        for _ in range(L[0]):
            nxt = defaultdict(int)
            for (mask, weight), count in d.items():
                for y in range(4):
                    if y != c:
                        nxt[(mask | (1 << y), weight + y)] += count
            d = nxt
        for (mask, weight), count in d.items():
            states[(c, mask, weight)] = count
    for i in range(1, s):
        nxt_states = defaultdict(int)
        for (last, mask, weight), count in states.items():
            for c in range(4):
                if c == last:
                    continue
                d = {(mask | (1 << c), weight + c): count}
                for _ in range(L[i]):
                    nxt = defaultdict(int)
                    for (m, w), n in d.items():
                        for y in range(4):
                            if y != c:
                                nxt[(m | (1 << y), w + y)] += n
                    d = nxt
                for (m, w), n in d.items():
                    nxt_states[(c, m, w)] += n
        states = nxt_states
    terms = [(w, n) for (_, mask, w), n in states.items() if mask == 15]
    degree = min(w for w, _ in terms)
    return degree, sum(n for w, n in terms if w == degree)


def cover_formula(L):
    s = len(L)
    m = s // 2
    covers = []
    for bits in product((0, 1), repeat=s):
        if sum(bits) != m:
            continue
        if all(bits[i] or bits[i + 1] for i in range(s - 1)):
            covers.append([i for i, bit in enumerate(bits) if bit])
    coefficient = 0
    for cover in covers:
        for p in cover:
            rest = [i for i in cover if i != p]
            for values in product((0, 2), repeat=len(rest)):
                assignment = dict(zip(rest, values))
                if any(assignment[i] == 0 and L[i] != 2 for i in rest):
                    continue
                if 2 not in values:
                    continue
                if any(i + 1 in assignment and assignment[i] == assignment[i + 1]
                       for i in rest):
                    continue
                coefficient += 1
    return s + m + 1, coefficient


def cases():
    for s in range(4, 7):
        # Exhaust all binary L_i=2/3 patterns; these are all equality-relevant.
        yield from product((2, 3), repeat=s)
    # Include larger leaf counts and nonuniform vectors.
    for s in range(7, 10):
        for seed in range(24):
            yield tuple(2 + ((7 * i + 5 * seed + i * seed) % 7)
                        for i in range(s))


def main():
    count = 0
    for L in cases():
        actual = transfer(L)
        predicted = cover_formula(L)
        assert actual == predicted, (L, actual, predicted)
        count += 1
    print(f"PASS: {count} exact transfer-DP / minimum-cover comparisons")


if __name__ == "__main__":
    main()
