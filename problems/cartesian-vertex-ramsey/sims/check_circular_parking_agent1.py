#!/usr/bin/env python3
"""Exact orbit-pattern check of C_m^m circular parking coloring.

For any simple 6-cycle in C_m^m, at most three coordinate axes occur:
each used axis must be used at least twice (one step cannot close mod m).
It cannot use just one axis because m is odd. Enumerate on exactly 2 or 3
axes through the origin, translate all active coordinates, and add each
possible histogram of the fixed m-d coordinates. Symmetry of the coloring
makes this exhaustive, including m=3 winding cycles.
"""
import argparse
import itertools as it


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in compositions(n - a, k - 1):
            yield (a,) + b


def parking_color(a):
    # Independent simulation of clockwise linear probing; exactly m cars.
    m = len(a)
    occupied = set()
    displacement = 0
    for i, count in enumerate(a):
        for _ in range(count):
            j = i
            while j in occupied:
                j = (j + 1) % m
                displacement += 1
            occupied.add(j)
    assert len(occupied) == m
    return displacement % 2


def flow_color(a):
    h = []
    s = 0
    for v in a:
        s += v - 1
        h.append(s)
    assert s == 0
    return (sum(h) - len(a) * min(h)) % 2


def rooted_cycles(m, d):
    z = (0,) * d
    cycles = set()

    def dfs(v, hist, axes):
        if len(hist) == 6:
            dist = sum(min((a - b) % m, (b - a) % m)
                       for a, b in zip(v, z))
            if len(axes) == d and dist == 1:
                cycles.add(tuple(sorted(hist)))
            return
        for i in range(d):
            for s in (-1, 1):
                u = v[:i] + ((v[i] + s) % m,) + v[i + 1:]
                if u not in hist:
                    dfs(u, hist + (u,), axes | {i})

    dfs(z, (z,), set())
    return cycles


def orbit_patterns(m, d):
    patterns = set()
    for cy in rooted_cycles(m, d):
        for x in it.product(range(m), repeat=d):
            vertices = []
            for v in cy:
                count = [0] * m
                for a, b in zip(x, v):
                    count[(a + b) % m] += 1
                vertices.append(tuple(count))
            patterns.add(tuple(sorted(set(vertices))))
    return patterns


def check(m):
    # Every histogram is an orbit of coordinate permutations.
    colors = {}
    for a in compositions(m, m):
        c = parking_color(a)
        assert c == flow_color(a), (m, a)
        colors[a] = c
    ntests = 0
    for d in (2, 3):
        patterns = orbit_patterns(m, d)
        for fixed in compositions(m - d, m):
            for pat in patterns:
                cs = {colors[tuple(x + y for x, y in zip(fixed, b))]
                      for b in pat}
                assert len(cs) == 2, (m, fixed, pat, cs)
                ntests += 1
    print(f"PASS m={m}, dimension={m}, histograms={len(colors)}, "
          f"cycle-pattern/context cases={ntests}", flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("m", nargs="*", type=int, default=[3, 5, 7, 9])
    args = p.parse_args()
    for m in args.m:
        assert m >= 3 and m % 2 == 1
        check(m)
