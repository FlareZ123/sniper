#!/usr/bin/env python3
"""Exhaustive finite regression for the decorated-tag swap criterion.

We enumerate every tag assignment and every pair of abstract sibling/leaf
relations and isolated-vertex set on one and two vertices.  The relations are
arbitrary predicates; the Lean theorem is correspondingly representation-free.
"""
from itertools import product

NONE, S, T = 0, 1, 2

def swap(tag):
    return (NONE, T, S)[tag[0]], tag[1]

def is_s(tag):
    return tag[0] == S

def is_t(tag):
    return tag[0] == T

def forbidden_singleton(tag):
    return tag[1] == 1 and tag[0] in (S, T)

def valid(tags, sib, leaf, isolated, n):
    for v in range(n):
        if v in isolated and not forbidden_singleton(tags[v]):
            return False
    for u in range(n):
        for v in range(n):
            if (u, v) in sib and u != v:
                if not (is_t(tags[u]) or is_t(tags[v])):
                    return False
            if (u, v) in leaf and tags[u] == (NONE, 0):
                if not is_s(tags[v]):
                    return False
    return True

def swap_closed(tags, sib, leaf, n):
    for u in range(n):
        for v in range(n):
            if (u, v) in sib and u != v:
                if not (is_s(tags[u]) or is_s(tags[v])):
                    return False
            if (u, v) in leaf and tags[u] == (NONE, 0):
                return False
    return True

def check(n):
    pairs = [(u, v) for u in range(n) for v in range(n)]
    tag_values = [(kind, size) for kind in (NONE, S, T)
                  for size in (0, 1, 2)]
    checked = 0
    for tags in product(tag_values, repeat=n):
        swapped = tuple(swap(t) for t in tags)
        for sib_mask in range(1 << len(pairs)):
            sib = {pairs[i] for i in range(len(pairs))
                   if sib_mask >> i & 1}
            for leaf_mask in range(1 << len(pairs)):
                leaf = {pairs[i] for i in range(len(pairs))
                        if leaf_mask >> i & 1}
                for iso_mask in range(1 << n):
                    isolated = {i for i in range(n) if iso_mask >> i & 1}
                    lhs = valid(tags, sib, leaf, isolated, n) and valid(
                        swapped, sib, leaf, isolated, n)
                    rhs = valid(tags, sib, leaf, isolated, n) and swap_closed(
                        tags, sib, leaf, n)
                    assert lhs == rhs, (n, tags, sib, leaf, isolated, lhs, rhs)
                    checked += 1
    return checked

if __name__ == "__main__":
    total = sum(check(n) for n in (1, 2))
    print(f"PASS: {total} exhaustive abstract decorated instances")
