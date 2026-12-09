#!/usr/bin/env python3
"""Finite support-partition proof for n=2*p*q, 3 <= p < q odd primes.

Masks: 1=p, 2=q, 4=2; bitwise OR means product. The order 2 alone
is inactive but must be assigned to an actual diagonal or the remainder.
No bound on p or q is imposed. All arithmetic is exact.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

ACTIVE = (1, 2, 3, 5, 6, 7)
ACTUAL = tuple(range(1, 8))


def partitions(k):
    seen = set()
    for assignment in product(range(k + 1), repeat=len(ACTIVE)):
        blocks = tuple(sorted(tuple(a for a, j in zip(ACTIVE, assignment)
                                    if j == i) for i in range(1, k + 1)))
        if all(blocks) and blocks not in seen:
            seen.add(blocks)
            yield blocks


def connected(block):
    reached = {block[0]}
    while True:
        new = {a for a in block if any(a & b for b in reached)}
        if new == reached:
            return len(reached) == len(block)
        reached = new


def possible(a, b):
    mandatory = a ^ b
    optional = (a & b) & 3  # parity coordinate cancels exactly
    return {mandatory | t for t in range(4) if not t & ~optional}


def degree(block):
    # degree divided by (p-1)(q-1): c[0]x+c[1]y+c[2]
    return tuple(sum((a & 3) == v for a in block) for v in (1, 2, 3))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def feasible(strict):
    # x=1/(q-1), y=1/(p-1), 0<x<y, x<=1/4, y<=1/2.
    box = [(1, 0, 0), (0, 1, 0), (-1, 0, F(1, 4)),
           (0, -1, F(1, 2)), (-1, 1, 0)]
    inequalities = box + strict
    vertices = []
    for a, b in combinations(inequalities, 2):
        det = a[0]*b[1] - a[1]*b[0]
        if det == 0:
            continue
        v = (F(a[1]*b[2] - a[2]*b[1], det),
             F(a[2]*b[0] - a[0]*b[2], det), F(1))
        if all(dot(z, v) >= 0 for z in inequalities):
            vertices.append(v)
    # Average one witness vertex for each strict inequality, if they exist.
    return bool(vertices) and all(any(dot(z, v) > 0 for v in vertices)
                                  for z in box[:2] + box[-1:] + strict)


def spectral(blocks):
    if not all(map(connected, blocks)):
        return False
    for j, b in enumerate(blocks):
        if len(b) == 1 and b[0] in (1, 2):
            v = b[0]
            for i, c in enumerate(blocks):
                if i != j and any(not a & v and (a | v) not in c for a in c):
                    return False
    degrees = list(map(degree, blocks))
    strict = []
    for j, b in enumerate(blocks):
        missed = []
        for i, c in enumerate(blocks):
            if i == j:
                continue
            u = set().union(*(possible(a, d) for a in b for d in c))
            if not u.intersection(b + c):
                return False
            if not u.intersection(c):
                missed.append(i)
        strict.append(tuple(degrees[j][h] - sum(degrees[i][h] for i in missed)
                            for h in range(3)))
    return feasible(strict)


def actual_assignments(blocks):
    unused = sorted(set(ACTUAL) - set(sum(blocks, ())))
    for owners in product(range(len(blocks) + 1), repeat=len(unused)):
        actual = [list(b) for b in blocks] + [[]]
        for a, i in zip(unused, owners):
            actual[i].append(a)
        yield tuple(tuple(sorted(b)) for b in actual)


def paired(actual, v):
    return {a: i for i, b in enumerate(actual) for a in ACTUAL
            if not a & v and a in b and (a | v) in b}


def parity(blocks, actual):
    components = []
    doubled = paired(actual, 4)
    for i, b in enumerate(blocks):
        protected = (i not in doubled.values()
                     or len({a & 4 for a in b}) == 1)
        for par in (0, 4):
            c = {a & 3 for a in b if a & 4 == par}
            if not c:
                continue
            if protected and c == {1, 2}:
                return False
            components.append((i, par, protected, c))
    for i, par, P, c in components:
        for j, other, Q, d in components:
            if (i, par) == (j, other) or not (P or Q):
                continue
            if c == {1} and 2 in d and 3 not in d:
                return False
            if c == {2} and 1 in d and 3 not in d:
                return False
    return True


def folding(blocks, actual):
    for v in (1, 2, 4):
        doubled = paired(actual, v)
        if not doubled:
            return 'no-pair-' + str(v)
        if set(doubled) == {4} and any(all(not a & v for a in b) for b in blocks):
            return 'only-order-2-' + str(v)
        if v == 4 and len(doubled) == 1 and 3 not in doubled:
            w = next(iter(doubled))
            other, owner = w ^ 3, doubled[w]
            if any(any((other | par) in b and (3 | par) not in b for par in (0, 4))
                   for i, b in enumerate(blocks) if i != owner):
                return 'binary-single-axis'
    return None


def main():
    surviving = {k: sorted(b for b in partitions(k) if spectral(b))
                 for k in range(3, 7)}
    print('Spectral surviving support partitions:', {k: len(v) for k, v in surviving.items()})
    assert all(not surviving[k] for k in (4, 5, 6))
    counts = Counter()
    for b in surviving[3]:
        for actual in actual_assignments(b):
            counts['actual'] += 1
            if not parity(b, actual):
                counts['parity'] += 1
                continue
            reason = folding(b, actual)
            counts[reason or 'unresolved'] += 1
    print('Actual diagonal assignment eliminations:', dict(sorted(counts.items())))
    assert counts['actual'] == 456
    assert counts['unresolved'] == 0
    assert sum(v for k, v in counts.items() if k != 'actual') == counts['actual']
    print('PASS: no three or more independent flips for any distinct odd primes.')


if __name__ == '__main__':
    main()
