#!/usr/bin/env python3
"""Finite regression for mixed-order Cayley-cover witnesses."""
from itertools import product


def add3(x, y):
    return tuple((a + b) % 3 for a, b in zip(x, y))


def base_edges(x, y):
    return sum((b - a) % 3 != 0 for a, b in zip(x, y)) == 1


def base_witness(r):
    if r == 1:
        return {(0,)}, {(1,), (2,)}
    A0, W = base_witness(r - 1)
    A = {x for x in product(range(3), repeat=r) if sum(x) % 3 == 0}
    B = {x + (0,) for x in W}
    B |= {x + (t,) for x in A0 for t in (1, 2)}
    return A, B


def verify_base(r):
    A, B = base_witness(r)
    assert len(A) == 3 ** (r - 1)
    assert len(B) == len(A) + 1 and A.isdisjoint(B)
    assert all(sum(base_edges(x, y) for y in B) <= 1 for x in B)
    assert all(not base_edges(x, y) for x in A for y in A)
    return B


def group_neighbors(vertex, r):
    a, x = vertex
    out = set()
    for i in range(r):
        v = list(a)
        if i < r - 1:
            v[i] ^= 1
        e = [0] * r
        e[i] = 1
        out.add((tuple(v), add3(x, tuple(e))))
        out.add((tuple(v), add3(x, tuple((-z) % 3 for z in e))))
    return out


def verify_mixed_group(r):
    B = verify_base(r)
    two = list(product(range(2), repeat=r - 1))
    three = list(product(range(3), repeat=r))
    vertices = [(a, x) for a in two for x in three]
    selected = {(a, x) for a in two for x in B}
    assert len(vertices) == 2 ** (r - 1) * 3 ** r
    assert len(selected) == 2 ** (r - 1) * (3 ** (r - 1) + 1)
    assert len(selected) > len(vertices) // 3
    for v in selected:
        assert sum(w in selected for w in group_neighbors(v, r)) <= 1
    for a in two:
        for x in three:
            assert ((a, x) in selected) == (x in B)
            if x in B:
                base_degree = sum(base_edges(x, y) for y in B)
                lift_degree = sum(w in selected for w in group_neighbors((a, x), r))
                assert lift_degree == base_degree


def main():
    for r in range(1, 6):
        verify_base(r)
    for r in range(2, 6):
        verify_mixed_group(r)
    print("PASS: mixed-order Cayley covers, r=2..5")


if __name__ == "__main__":
    main()
