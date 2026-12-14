#!/usr/bin/env python3
"""Exact small quotient check for five matching labels in C9 x C9.

This checks only the central ternary-slice obstruction, not occupancy.
The normalized basis is 0, e1, e2. Any five projected distinct points in
F3^2 contain an affine basis, whose lifts are an affine basis over Z/9.
No external libraries or arithmetic oracles are used.
"""
from itertools import combinations, product
from collections import Counter

G = tuple(product(range(9), repeat=2))
BASIS = ((0, 0), (1, 0), (0, 1))
BASE_IMAGES = {tuple(c % 3 for c in x) for x in BASIS}
CENTRAL = tuple(v for v in product(range(3), repeat=5) if sum(v) == 5)
assert len(CENTRAL) == 51

def projection(x):
    return tuple(c % 3 for c in x)

def value(v, labels):
    return tuple(sum(a * x[j] for a, x in zip(v, labels)) % 9 for j in range(2))

def collision(labels):
    previous = {}
    for coeff in CENTRAL:
        x = value(coeff, labels)
        if x in previous:
            return previous[x], coeff, x
        previous[x] = coeff
    return None

def check():
    candidates = tuple(x for x in G if projection(x) not in BASE_IMAGES)
    assert len(candidates) == 54
    cases = collisions = 0
    relation_support = Counter()
    projected_pairs = Counter()
    witnesses = []
    for x, y in combinations(candidates, 2):
        if projection(x) == projection(y):
            continue
        cases += 1
        labels = BASIS + (x, y)
        found = collision(labels)
        assert found is not None, ('unexpected central-injective set', labels)
        first, second, common = found
        assert first != second
        assert sum(first) == sum(second) == 5
        assert all(0 <= c <= 2 for c in first + second)
        assert value(first, labels) == value(second, labels) == common
        collisions += 1
        relation_support[sum(a != b for a,b in zip(first,second))] += 1
        projected_pairs[tuple(sorted((projection(x), projection(y))))] += 1
        witnesses.append((x, y, first, second, common))
    assert cases == 15 * 9 * 9 == 1215
    assert collisions == cases
    assert len(projected_pairs) == 15 and set(projected_pairs.values()) == {81}
    print('normalized pairs:', cases)
    print('exact ternary collisions:', collisions)
    print('projected pairs:', len(projected_pairs), 'lifts each:', 81)
    print('collision support histogram:', dict(sorted(relation_support.items())))
    return witnesses

if __name__ == '__main__':
    check()
