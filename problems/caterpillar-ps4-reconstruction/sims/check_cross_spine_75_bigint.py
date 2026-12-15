#!/usr/bin/env python3
"""Independent exact regression for the order-75 leading-term collision.

Uses palette inclusion-exclusion, not a used-colour-mask transfer. Python
integers also bound every unsigned intermediate in the original truncated
mask transfer, including the two large examples outside its n <= 22 census.
"""
from itertools import product

K = 20
A = (8, 1, 4, 2, 7, 1, 8, 6, 4, 1, 7, 8, 5)
B = (8, 8, 5, 3, 6, 3, 5, 6, 8, 6, 6)


def mul(a, b):
    out = [0] * (K + 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b[: K + 1 - i]):
                if y:
                    out[i + j] += x * y
    return out


def palette_transfer(leaves, palette):
    """Proper colourings from the given palette, with no surjectivity test."""
    previous = {None: [1] + [0] * K}
    maximum = 1
    for count in leaves:
        current = {}
        for c in palette:
            weight = [int(i == c) for i in range(K + 1)]
            leaf = [int(i in palette and i != c) for i in range(K + 1)]
            for _ in range(count):
                weight = mul(weight, leaf)
            prefix = [sum(v[d] for last, v in previous.items() if last != c)
                      for d in range(K + 1)]
            current[c] = mul(prefix, weight)
        previous = current
        totals = [sum(v[d] for v in previous.values()) for d in range(K + 1)]
        maximum = max(maximum, *totals)
    return [sum(v[d] for v in previous.values()) for d in range(K + 1)], maximum


def surjective(leaves):
    out = [0] * (K + 1)
    full_max = None
    for mask in range(16):
        palette = tuple(c for c in range(4) if mask & (1 << c))
        values, maximum = palette_transfer(leaves, palette)
        sign = (-1) ** (4 - len(palette))
        out = [x + sign * y for x, y in zip(out, values)]
        if mask == 15:
            full_max = maximum
    assert all(v >= 0 for v in out)
    assert full_max is not None
    return out, full_max


def direct(leaves):
    s = len(leaves)
    n = s + sum(leaves)
    assert n <= 9
    edges = [(i, i + 1) for i in range(s - 1)]
    v = s
    for i, count in enumerate(leaves):
        edges.extend((i, j) for j in range(v, v + count))
        v += count
    out = [0] * (K + 1)
    for colours in product(range(4), repeat=n):
        d = sum(colours)
        if d <= K and len(set(colours)) == 4 and all(colours[i] != colours[j] for i, j in edges):
            out[d] += 1
    return out


def main():
    for leaves in ((1, 1, 1), (2, 1, 1), (1, 2, 1, 1)):
        assert surjective(leaves)[0] == direct(leaves), leaves
    assert len(A) + sum(A) == len(B) + sum(B) == 75
    a, ma = surjective(A)
    b, mb = surjective(B)
    assert a[:17] == b[:17] == [0] * 17
    assert a[17:20] == [5, 178, 3630]
    assert b[17:20] == [5, 178, 3648]
    # In the original DP, every state and each nonnegative transition term
    # is a subset of the full-palette proper-colouring count for that degree
    # at that prefix. Leaf tables separately count <= 3**22 assignments.
    assert max(ma, mb, 3**22) < 2**64
    print('A nonzero coefficients:', list(enumerate(a[17:], 17)))
    print('B nonzero coefficients:', list(enumerate(b[17:], 17)))
    print('Maximum full-palette prefix-degree counts:', ma, mb)
    print('PASS: independent inclusion-exclusion, three direct oracles, and uint64 safety')


if __name__ == '__main__':
    main()
