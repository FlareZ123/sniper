#!/usr/bin/env python3
"""Exact checks of the filtered reflected-Gray NBB word. Stdlib only."""
from itertools import combinations
from functools import reduce
from operator import and_

def subset(x, y):
    return x & y == x


def gray_word(F, order=None):
    """Finite intersection-closed family of nonnegative integer bitmasks, 0 in F."""
    F = sorted(set(F))
    top = F[-1]
    atoms = [a for a in F[1:] if not any(subset(b, a) for b in F[1:] if b < a)]
    if order is not None:
        assert set(order) == set(atoms)
        atoms = list(order)
    m = len(atoms)
    J = {0: 0}

    def join(x, a):
        u = x | a
        if u not in J:
            J[u] = reduce(and_, (v for v in F if subset(u, v)), top)
        return J[u]

    def walk(k, x, parity, rev):
        # High-bit suffix already NBB. Prepending atom k is legal iff
        # atom k is the least atom below the new join.
        if k < 0:
            if x:
                yield x, (1 if parity else -1)
            return
        a = atoms[k]
        y = join(x, a)
        add = not any(subset(b, y) for b in atoms[:k])
        if rev:
            if add:
                yield from walk(k-1, y, parity ^ 1, False)
            yield from walk(k-1, x, parity, True)
        else:
            yield from walk(k-1, x, parity, False)
            if add:
                yield from walk(k-1, y, parity ^ 1, True)

    return walk(m-1, 0, 0, False)


def check(F, order=None, require_optimal=False):
    F = sorted(set(F))
    assert F[0] == 0
    U = {x: sum(1 << i for i, y in enumerate(F[1:]) if subset(x, y)) for x in F[1:]}
    target = (1 << (len(F)-1)) - 1
    mu = {0: 1}
    for x in F[1:]:
        mu[x] = -sum(c for y, c in mu.items() if subset(y, x))
    S = 0
    net = dict.fromkeys(F[1:], 0)
    n = 0
    for x, s in gray_word(F, order):
        assert S & U[x] == (0 if s == 1 else U[x]), (F, x, s, S)
        S ^= U[x]
        net[x] += s
        n += 1
    assert S == target
    assert all(net[x] == -mu[x] for x in net)
    opt = sum(abs(mu[x]) for x in net)
    assert n >= opt and (n-opt) % 2 == 0
    if require_optimal:
        assert n == opt
    return n, opt


def closure_families(m):
    top = (1 << m) - 1
    for bits in range(1 << (top-1)):
        F = [0, top] + [x for x in range(1, top) if bits >> (x-1) & 1]
        S = set(F)
        if all(x & y in S for x in F for y in F):
            yield F


def binary_subspaces(d):
    # Bit v marks the nonzero vector v in F_2^d; zero is implicit.
    F = {frozenset({0})}
    for v in range(1, 1 << d):
        F |= {S | frozenset(x ^ v for x in S) for S in F}
    return [sum(1 << (x-1) for x in S if x) for S in F]


def main():
    total = optimal = moves = 0
    for F in closure_families(4):
        n, opt = check(F)
        n2, opt2 = check(F, list(reversed([a for a in sorted(F)[1:] if not any(subset(b, a) for b in F if 0 < b < a)])))
        assert opt == opt2
        total += 1
        optimal += n == opt
        moves += n + n2
    print('all 4-bit closure families', total, 'natural-order optimal', optimal, 'two-order literal moves', moves)
    for d in range(1, 7):
        F = binary_subspaces(d)
        length, opt = check(F, require_optimal=True)
        product = 1
        for i in range(d):
            product *= 1 + (1 << i)
        assert length == product - 1
        print('binary subspaces', d, 'elements', len(F), 'exact optimal length', length)


if __name__ == '__main__':
    main()
