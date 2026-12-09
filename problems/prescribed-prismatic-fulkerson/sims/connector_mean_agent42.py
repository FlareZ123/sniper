#!/usr/bin/env python3
"""Exact small-k diagnostics for the prism connector-mean corollary."""
from math import factorial


def perfect_matchings(n):
    def rec(mask, pairs):
        if mask == 0:
            yield tuple(pairs)
            return
        u = (mask & -mask).bit_length() - 1
        rest = mask & ~(1 << u)
        choices = rest
        while choices:
            bit = choices & -choices
            v = bit.bit_length() - 1
            yield from rec(rest & ~bit, pairs + [(u, v)])
            choices &= choices - 1
    yield from rec((1 << n) - 1, [])


def connected_union(a, b, n):
    parent = list(range(n))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for matching in (a, b):
        for u, v in matching:
            ru, rv = find(u), find(v)
            if ru != rv:
                parent[ru] = rv
    root = find(0)
    return all(find(v) == root for v in range(n))


def run(k):
    n = 2 * k
    p = tuple((2 * i, 2 * i + 1) for i in range(k))
    d = tuple((2 * i + 1, (2 * i + 2) % n) for i in range(k))
    d_edges = {frozenset(e) for e in d}
    compatible = joint = intersection_sum = 0
    for q in perfect_matchings(n):
        if connected_union(p, q, n):
            compatible += 1
            intersection_sum += len({frozenset(e) for e in q} & d_edges)
            joint += connected_union(d, q, n)
    expected_h = 2 ** (k - 1) * factorial(k - 1)
    assert compatible == expected_h, (k, compatible, expected_h)
    assert 2 * (k - 1) * intersection_sum == compatible * k
    return compatible, joint, intersection_sum


if __name__ == "__main__":
    print("k  h_k  joint_connectors  sum|Q∩D|  E|Q∩D|")
    for k in range(2, 8):
        h, joint, total_overlap = run(k)
        print(f"{k:1d}  {h:5d}  {joint:15d}  {total_overlap:9d}  {total_overlap/h:.12f}")
