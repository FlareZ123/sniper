#!/usr/bin/env python3
"""Literal finite weak-reconstruction certificate; standard library only.

For every minor coordinate permutation, impose equality of its two literal
cs evaluations, on all words, and check identity or reversal on every state.
No bound on the output alphabet is assumed by the component argument.
"""
from itertools import product, permutations
from collections import Counter


def state(word):
    full = word + (word[-1],)
    counts = tuple(sorted(Counter(full).items()))
    singles = tuple(x for x in full if full.count(x) == 1)
    return counts, singles


def check(k, n):
    assert 2 <= k < n and n <= 6
    m = n - 1
    words = list(product(range(k), repeat=m))
    states = sorted({state(w) for w in words})
    index = {x: j for j, x in enumerate(states)}
    ids = {w: index[state(w)] for w in words}
    rev = [index[(c, s[::-1])] for c, s in states]
    S = len(states)
    permcount = misaligned = swapbad = weakbad = 0
    for p in permutations(range(m)):
        permcount += 1
        parent = list(range(2 * S))
        def root(i):
            while parent[i] != i:
                parent[i] = parent[parent[i]]
                i = parent[i]
            return i
        for w in words:
            a = ids[w]
            b = S + ids[tuple(w[i] for i in p)]
            parent[root(a)] = root(b)
        same = all(root(i) == root(S + i) for i in range(S))
        reverse = all(root(rev[i]) == root(S + i) for i in range(S))
        weakbad += not (same or reverse)
        if p[-1] != m - 1:
            misaligned += 1
            def swapped(w):
                v = list(w)
                v[p[-1]], v[-1] = v[-1], v[p[-1]]
                return tuple(v)
            swapbad += not all(root(ids[w]) == root(ids[swapped(w)]) for w in words)
    result = (S, len(words), permcount, misaligned, weakbad, swapbad)
    print(k, n, result, flush=True)
    return result


if __name__ == '__main__':
    assert check(2, 4) == (5, 8, 6, 4, 0, 0)
    assert check(3, 5) == (24, 81, 24, 18, 0, 0)
    assert check(4, 6) == (122, 1024, 120, 96, 0, 4)
    print('PASS: all literal constraint graphs')
