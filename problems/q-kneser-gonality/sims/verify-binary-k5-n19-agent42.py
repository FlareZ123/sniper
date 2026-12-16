#!/usr/bin/env python3
"""Exact independent verifier for seven binary 5-spaces in dimension 19."""
from itertools import combinations, product

ROWS = tuple(int(s, 16) for s in """
294a5294a 69bd3aaf 3c34de9d5 55e1a6f4e
5aa9fa87c 72d54fd43 f96aa7ea 48628867
18a219c24 867090c5 40d0b58c0 42d630206
58c081a16 135df1c79 77c71e49a 1c7926bbe
""".split())


def rank(rows):
    pivots = {}
    for r in rows:
        while r:
            j = r.bit_length() - 1
            if j in pivots:
                r ^= pivots[j]
            else:
                pivots[j] = r
                break
    return len(pivots)


def main():
    d = len(ROWS)
    assert d == 16 and all(0 <= r < 1 << 35 for r in ROWS)
    assert rank(ROWS) == d
    cols = [sum(((r >> j) & 1) << i for i, r in enumerate(ROWS))
            for j in range(35)]
    block_checks = 0
    for blocks in combinations(range(7), 4):
        assert rank(cols[5*j+l] for j in blocks for l in range(5)) == d
        block_checks += 1
    counts = {}
    for p in product(range(3), repeat=7):
        sizes = tuple(sorted(p.count(i) for i in range(3)))
        if sizes[0] == 0 or sizes[-1] > 3:
            continue
        if list(dict.fromkeys(p)) != [0, 1, 2]:
            continue  # first-appearance order, one representative per partition
        equations = [v if p[j//5] == 0 else v << d if p[j//5] == 1
                     else v ^ (v << d) for j, v in enumerate(cols)]
        assert rank(equations) == 2*d, p
        counts[sizes] = counts.get(sizes, 0) + 1
    assert block_checks == 35
    assert counts == {(1, 3, 3): 70, (2, 2, 3): 105}
    print("rank 16; 35 four-block projections; 175 full colour systems: PASS")


if __name__ == "__main__":
    main()
