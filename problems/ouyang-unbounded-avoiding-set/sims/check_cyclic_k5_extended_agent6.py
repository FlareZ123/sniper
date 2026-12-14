#!/usr/bin/env python3
"""Independent exact census for the k=5 weighted/cube cyclic frontier."""
from itertools import combinations
from math import comb, gcd


def phi(n):
    return sum(gcd(a, n) == 1 for a in range(1, n + 1))


def canonical(s, q, units):
    return min(
        sum(1 << (((x - origin) * d) % q) for x in s)
        for origin in s for d in units
    )


def cube_relation(s, q):
    # A12: no five distinct labels with 2*a+b=c+d+e.
    for a in s:
        rest = [x for x in s if x != a]
        for b in rest:
            cde_sum = sum(x for x in rest if x != b)
            if (2 * a + b - cde_sum) % q == 0:
                return True
    return False


def census(q):
    units = [d for d in range(1, q) if gcd(d, q) == 1]
    raw_sidon = raw_weighted = raw_cube = 0
    weighted_orbits = set()
    cube_orbits = set()
    for tail in combinations(range(1, q), 4):
        s = (0,) + tail
        differences = {(x - y) % q for x in s for y in s if x != y}
        if len(differences) != 20:
            continue
        raw_sidon += 1
        weighted = {(2 * x + y) % q for x in s for y in s if x != y}
        if len(weighted) != 20:
            continue
        raw_weighted += 1
        rep = canonical(s, q, units)
        weighted_orbits.add(rep)
        if not cube_relation(s, q):
            raw_cube += 1
            cube_orbits.add(rep)
    return raw_sidon, raw_weighted, len(weighted_orbits), raw_cube, len(cube_orbits), cube_orbits


def necklaces_of_weight(n, w):
    # Burnside: (1/n) sum_{d | gcd(n,w)} phi(d) * C(n/d,w/d).
    g = gcd(n, w)
    return sum(phi(d) * comb(n // d, w // d)
               for d in range(1, g + 1) if g % d == 0) // n


if __name__ == "__main__":
    for q in range(21, 40):
        raw, weighted, weighted_orbits, cube, cube_orbits, reps = census(q)
        print(f"Q={q}: raw_Sidon={raw}, weighted_raw={weighted}, "
              f"weighted_orbits={weighted_orbits}, cube_raw={cube}, "
              f"cube_orbits={cube_orbits}")
        if cube_orbits:
            for rep in sorted(reps):
                print("  surviving S:", [i for i in range(q) if rep >> i & 1])
    counts = [necklaces_of_weight(33, w) for w in range(5, 19)]
    print("Q=33 necklace counts by weight 5..18:", counts)
    print("Q=33 total necklaces:", sum(counts))
