#!/usr/bin/env python3
"""Exact exceptional k=4,m=4,t=1 base, no external packages."""
from itertools import combinations_with_replacement, product


def main():
    k, m = 4, 4
    w = ((1,) * m + (2, 3, 4), (1,) * m + (3, 4, 2))
    allocations = [u + h for u in combinations_with_replacement(range(k), m)
                   for h in product(range(k), repeat=3)]
    parent = {}

    def root(x):
        parent.setdefault(x, x)
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def content(a, weights):
        return tuple(sum(wi for j, wi in zip(a, weights) if j == i)
                     for i in range(k))

    for a in allocations:
        l, r = (0, content(a, w[0])), (1, content(a, w[1]))
        parent[root(l)] = root(r)
    contents = [x for x in product(range(m + 10), repeat=k) if sum(x) == m + 9]
    for x in contents:
        assert (0, x) in parent and (1, x) in parent, ('not visible', x)
        assert root((0, x)) == root((1, x)), ('not aligned', x)
    print(f'PASS: {len(allocations)} allocations, {len(parent)} two-shore vertices, '
          f'{len(contents)} contents, {len({root(x) for x in parent})} components')


if __name__ == '__main__':
    main()
