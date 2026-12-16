#!/usr/bin/env python3
"""Exhaustive no-free-edge pure triangle complexes with at most nine facets.

The recursion's completeness up to relabeling is proved in the companion
a4-nine-incidence-cap-agent24.md, section 1. No third-party dependencies.
"""
from collections import Counter
from itertools import combinations, permutations


def enumerate_closed(maxf=9):
    visited, found = set(), set()

    def rec(T):
        key = tuple(sorted(T))
        if key in visited:
            return
        visited.add(key)
        used = set().union(*map(set, T))
        n = len(used)
        assert used == set(range(n))
        E = Counter(e for t in T for e in combinations(t, 2))
        bad = next((e for e, c in sorted(E.items()) if c == 1), None)
        if bad is None:
            found.add(key)
        if len(T) == maxf:
            return
        if bad is not None:
            a, b = bad
            choices = (tuple(sorted((a, b, c))) for c in range(n + 1)
                       if c not in (a, b))
        else:
            choices = (t for t in combinations(range(n + 3), 3)
                       if [v for v in t if v >= n]
                       == list(range(n, n + sum(v >= n for v in t))))
        for t in choices:
            if t not in T and max(t) < maxf:
                rec(T | {t})

    rec({(0, 1, 2)})
    return found, len(visited)


def canon(T):
    n = max(max(t) for t in T) + 1
    return min(tuple(sorted(tuple(sorted(p[v] for v in t)) for t in T))
               for p in permutations(range(n)))


def parse(words):
    return tuple(tuple(map(int, w)) for w in words.split())


# Each representative is independently explicit. The canonical tuple of each
# matches one output of the exhaustive enumeration.
representatives = {
    "tetrahedron": "012 013 023 123",
    "bipyramid": "012 013 023 124 134 234",
    "triple_triangle": "012 013 014 023 024 123 124",
    "triple_quadrilateral": "012 013 014 023 024 123 134 234",
    "two_spheres_edge": "012 013 014 015 023 045 123 145",
    "stacked_sphere": "012 013 023 124 134 235 245 345",
    "octahedron": "012 013 024 034 125 135 245 345",
    "two_spheres_vertex": "012 013 023 045 046 056 123 456",
    "two_spheres_disjoint": "012 013 023 123 456 457 467 567",
    "triple_triangle_stellar_disk": "012 013 014 023 024 123 125 145 245",
    "exceptional_K5_minus_triangle": "012 013 014 023 024 034 123 124 134",
    "triple_triangle_three_cones": "012 013 014 025 035 045 125 135 145",
}


def main():
    found, visits = enumerate_closed()
    assert visits == 8467
    assert Counter(map(len, found)) == {4: 1, 6: 3, 7: 5, 8: 34, 9: 66}
    got = Counter(canon(T) for T in found)
    expected = {canon(parse(words)): name for name, words in representatives.items()}
    assert len(expected) == 12
    assert got.keys() == expected.keys(), (got.keys() - expected.keys(), expected.keys() - got.keys())
    print("PASS", visits, "partial sets;", len(found), "closed sets;", len(got), "isomorphism types")
    for T, name in sorted(expected.items(), key=lambda item: (len(item[0]), item[1])):
        n = max(max(t) for t in T) + 1
        edge_degrees = Counter(Counter(e for t in T for e in combinations(t, 2)).values())
        print(name, "f=", len(T), "v=", n, "edge degrees=", dict(sorted(edge_degrees.items())),
              "generated sets=", got[T])


if __name__ == "__main__":
    main()
