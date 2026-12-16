#!/usr/bin/env python3
"""Independent Python cross-check for the k=5 cyclic score search.

The full C++ sweep covers Q=21,...,28. This separate implementation rechecks
every X-mask for Q=21 and Q=23 and independently reconstructs the affine
Sidon-orbit counts for all eight moduli.
"""
from itertools import combinations
from math import gcd


def canonical(s, q):
    units = [d for d in range(1, q) if gcd(d, q) == 1]
    return min(
        sum(1 << (((x - origin) * d) % q) for x in s)
        for origin in s for d in units
    )


def rotate(x, shift, q, full):
    shift %= q
    if shift == 0:
        return x & full
    return ((x << shift) | (x >> (q - shift))) & full


def sidon_classes(q):
    classes = set()
    raw = 0
    for tail in combinations(range(1, q), 4):
        s = (0,) + tail
        differences = {(x - y) % q for x in s for y in s if x != y}
        if len(differences) != 20:
            continue
        raw += 1
        classes.add(canonical(s, q))
    return raw, classes


def exact_score(x, labels, q, full):
    neighborhoods = [rotate(x, s, q, full) for s in labels]
    union = 0
    for neighborhood in neighborhoods:
        union |= neighborhood
    private_endpoints = 0
    for i, s in enumerate(labels):
        other = 0
        for j, neighborhood in enumerate(neighborhoods):
            if i != j:
                other |= neighborhood
        singleton = neighborhoods[i] & ~other & full
        private_endpoints |= rotate(singleton, -s, q, full)
    return x.bit_count() + q - union.bit_count() + private_endpoints.bit_count()


def verify_full(q):
    full = (1 << q) - 1
    raw, classes = sidon_classes(q)
    masks = 0
    maximum = 0
    for representative in classes:
        labels = [i for i in range(q) if representative >> i & 1]
        for x in range(1, full + 1, 2):
            size = x.bit_count()
            if not (5 <= size <= 5 * q // 9):
                continue
            masks += 1
            maximum = max(maximum, exact_score(x, labels, q, full))
    print(f"Q={q}: raw_S={raw}, affine_orbits={len(classes)}, "
          f"X_masks={masks}, maximum_score={maximum}")


if __name__ == "__main__":
    for q in range(21, 29):
        raw, classes = sidon_classes(q)
        print(f"orbit census Q={q}: raw_S={raw}, affine_orbits={len(classes)}")
    verify_full(21)
    verify_full(23)
