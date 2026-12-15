"""Independent exact rank-five cube closure (standard-library Python 3).

The 5x5 binary determinant bound 6 makes mod-7 full-rank testing exact.
"""
from itertools import combinations_with_replacement, permutations
from math import gcd

V = [tuple((v >> j) & 1 for j in range(5)) for v in range(1, 32)]
FULL = (1 << 31) - 1


def acceptance(a, q):
    return sum(1 << i for i, v in enumerate(V)
               if sum(x*y for x, y in zip(a, v)) in (0, q))


def spans(m):
    """Some 5-row minor is nonzero modulo 7 iff nonzero over R."""
    basis = {}
    for i, v in enumerate(V):
        if not (m >> i) & 1:
            continue
        v = list(v)
        for j in range(5):
            x = v[j] % 7
            if not x:
                continue
            if j not in basis:
                basis[j] = [(y * pow(x, -1, 7)) % 7 for y in v]
                break
            v = [(u - x*w) % 7 for u, w in zip(v, basis[j])]
        if len(basis) == 5:
            return True
    return False


def main():
    canonical = []
    for a in combinations_with_replacement(range(-6, 7), 5):
        if not any(a):
            continue
        for q in range(1, 7):
            if gcd(q, *a) != 1:
                continue
            m = acceptance(a, q)
            if m.bit_count() >= 12 and spans(m):
                canonical.append((a, q))
    forms = {(p, q): acceptance(p, q) for a, q in canonical
             for p in set(permutations(a))}
    masks = set(forms.values())
    print('canonical, forms, masks:', len(canonical), len(forms), len(masks))
    assert (len(canonical), len(forms), len(masks)) == (40, 1160, 1111)
    closure = {FULL}
    frontier = closure.copy()
    layers = []
    while frontier:
        frontier = {a & b for a in frontier for b in masks
                    if (a & b).bit_count() >= 12} - closure
        layers.append(len(frontier))
        closure.update(frontier)
    print('new closure layers:', layers, 'total:', len(closure))
    assert layers == [1110, 11085, 59125, 84810, 0]
    best = max(sum(m & b == m for b in forms.values())
               for m in closure if spans(m))
    print('maximum distinct nonzero forms on >=12 spanning cube points:', best)
    assert best == 11


if __name__ == '__main__':
    main()
