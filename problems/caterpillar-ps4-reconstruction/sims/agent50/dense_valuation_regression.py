#!/usr/bin/env python3
"""Exact transfer-DP check of the weighted-cover valuation theorem."""
from collections import defaultdict
from itertools import product


def transfer(L):
    states = {}
    for first in range(4):
        d = {(1 << first, first): 1}
        for _ in range(L[0]):
            nxt = defaultdict(int)
            for (mask, weight), count in d.items():
                for leaf in range(4):
                    if leaf != first:
                        nxt[(mask | (1 << leaf), weight + leaf)] += count
            d = nxt
        for (mask, weight), count in d.items():
            states[(first, mask, weight)] = count
    for leaves in L[1:]:
        nxt_states = defaultdict(int)
        for (last, mask, weight), count in states.items():
            for spine in range(4):
                if spine == last:
                    continue
                d = {(mask | (1 << spine), weight + spine): count}
                for _ in range(leaves):
                    nxt = defaultdict(int)
                    for (m, w), n in d.items():
                        for leaf in range(4):
                            if leaf != spine:
                                nxt[(m | (1 << leaf), w + leaf)] += n
                    d = nxt
                for (m, w), n in d.items():
                    nxt_states[(spine, m, w)] += n
        states = nxt_states
    return min(w for (_, mask, w) in states if mask == 15)


def predicted(L):
    run = tau = 0
    for leaves in (*L, 1):
        if leaves >= 2:
            run += 1
        else:
            tau += run // 2
            run = 0
    return len(L) + max(3, tau + 1)


def cases():
    for s in range(4, 7):
        yield from product((1, 2, 3), repeat=s)
    for s in range(7, 10):
        for seed in range(60):
            yield tuple(1 + ((7 * i + 5 * seed + i * seed) % 3)
                        for i in range(s))


def main():
    count = 0
    for L in cases():
        actual, expected = transfer(L), predicted(L)
        assert actual == expected, (L, actual, expected)
        count += 1
    print(f"PASS: weighted-cover valuation matched exact transfer DP in {count} cases")


if __name__ == "__main__":
    main()
