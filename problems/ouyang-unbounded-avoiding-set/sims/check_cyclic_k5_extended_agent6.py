#!/usr/bin/env python3
"""Independent exact census for the k=5 weighted cyclic frontier."""
from itertools import combinations
from math import comb, gcd


def phi(n):
    return sum(gcd(a, n) == 1 for a in range(1, n + 1))


def canonical(s, q, units):
    return min(
        sum(1 << (((x - origin) * d) % q) for x in s)
        for origin in s for d in units
    )


def census(q):
    units = [d for d in range(1, q) if gcd(d, q) == 1]
    raw_sidon = raw_weighted = 0
    weighted_orbits = set()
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
        weighted_orbits.add(canonical(s, q, units))
    return raw_sidon, raw_weighted, weighted_orbits


def necklaces_of_weight(n, w):
    # Burnside: (1/n) sum_{d | gcd(n,w)} phi(d) * C(n/d,w/d).
    g = gcd(n, w)
    return sum(phi(d) * comb(n // d, w // d)
               for d in range(1, g + 1) if g % d == 0) // n


if __name__ == "__main__":
    for q in range(21, 35):
        raw, weighted, orbits = census(q)
        print(f"Q={q}: raw_Sidon={raw}, weighted_raw={weighted}, "
              f"weighted_affine_orbits={len(orbits)}")
    counts = [necklaces_of_weight(33, w) for w in range(5, 19)]
    print("Q=33 necklace counts by weight 5..18:", counts)
    print("Q=33 total necklaces:", sum(counts))
