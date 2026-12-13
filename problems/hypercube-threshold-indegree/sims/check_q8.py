#!/usr/bin/env python3
"""Exact certificate for the finite steps of the Q8, k=7 obstruction.
Python 3.10+; standard library only. No SAT/MILP, randomness or floating point.
See ../results/counterexample-q8.md for the mathematical reductions.
"""
from itertools import combinations

def harper_boundary(dimension, last):
    order = sorted(range(1 << dimension), key=lambda x: (x.bit_count(), -x))
    neighborhood = set()
    result = []
    for m, x in enumerate(order[:last], 1):
        neighborhood.add(x)
        neighborhood.update(x ^ (1 << i) for i in range(dimension))
        result.append(len(neighborhood) - m)
    return result

def blocks(d):
    even = [x for x in range(1 << d) if x.bit_count() % 2 == 0]
    odd = [x for x in range(1 << d) if x.bit_count() % 2 == 1]
    position = {x: j for j, x in enumerate(odd)}
    ball = {x: sum(1 << position[x ^ (1 << i)] for i in range(d)) for x in even}
    singles = tuple((ball[x], (x,)) for x in even)
    pairs = tuple((ball[x] | ball[y], (x, y)) for x, y in combinations(even, 2)
                  if (x ^ y).bit_count() == 2)
    assert len(odd) == len(even) == 1 << (d - 1)
    assert len(pairs) == len(even) * d * (d - 1) // 4
    assert all(mask.bit_count() == d for mask, _ in singles)
    assert all(mask.bit_count() == 2 * d - 2 for mask, _ in pairs)
    return odd, singles, pairs

def search(d, num_pairs, num_singles):
    """Decide disjoint packing, fixing pair (0,3) by cube symmetry."""
    odd, singles, pairs = blocks(d)
    assert num_pairs >= 1
    full = (1 << len(odd)) - 1
    fixed = next(block for block in pairs if block[1] == (0, 3))
    free = full ^ fixed[0]
    slack = len(odd) - num_pairs * (2 * d - 2) - num_singles * d
    assert slack >= 0
    options = tuple(block for block in pairs + singles if not block[0] & fixed[0])
    nodes = 0

    def dfs(free, rp, rs, slack, options):
        nonlocal nodes
        nodes += 1
        assert free.bit_count() == rp * (2*d-2) + rs*d + slack
        if rp == 0 and rs == 0:
            return ()
        options = tuple((mask, centers) for mask, centers in options
                        if (rp > 0 if len(centers) == 2 else rs > 0)
                        and mask & free == mask)
        if sum(len(centers) == 2 for _, centers in options) < rp:
            return None
        if sum(len(centers) == 1 for _, centers in options) < rs:
            return None
        cover = 0
        for mask, _ in options:
            cover |= mask
        uncovered = free & ~cover
        n = uncovered.bit_count()
        if n > slack:
            return None
        free ^= uncovered
        slack -= n
        best = None
        bits = free
        while bits:
            bit = bits & -bits
            bits ^= bit
            candidates = tuple(block for block in options if block[0] & bit)
            if best is None or len(candidates) < len(best[1]):
                best = (bit, candidates)
            if len(candidates) == 1:
                break
        assert best is not None
        bit, candidates = best
        for mask, centers in candidates:
            rest = dfs(free ^ mask, rp - (len(centers) == 2),
                       rs - (len(centers) == 1), slack, options)
            if rest is not None:
                return (centers,) + rest
        if slack:
            return dfs(free ^ bit, rp, rs, slack - 1, options)
        return None

    result = dfs(free, num_pairs - 1, num_singles, slack, options)
    return (None if result is None else (fixed[1],) + result), nodes

def main():
    boundary = harper_boundary(7, 55)
    assert min(boundary[4:]) == 21
    assert all(b > 20 for b in boundary[4:])
    print('Harper boundary, m=1..55:', boundary)
    print('minimum boundary for 5 <= m <= 55:', min(boundary[4:]))
    cases = [(p, 18 - 2*p) for p in range(10) if 14*p+8*(18-2*p) <= 128]
    assert cases == [(8, 2), (9, 0)]
    for p, s in cases:
        result, nodes = search(8, p, s)
        print(f'pairs={p}, singles={s}: packing={result}; nodes={nodes}')
        assert result is None
    print('All exact finite checks PASS.')

if __name__ == '__main__':
    main()
