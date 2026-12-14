#!/usr/bin/env python3
"""Exhaustive d=2 search for zero-sum triples in bounded sections of Z^2/3Z^2.

A section chooses one integer lift for each residue in F_3^2. The script
enumerates all sections whose coordinate lifts lie in [-2, 2], and maximizes
the number of ordered triples (x,y,z) with x+y+z=0 in Z^2.

This is a finite exploratory check only; it does not prove a bound for
arbitrary sections or dimensions.
"""
from itertools import product

RESIDUES = list(product(range(3), repeat=2))
INDEX = {x: i for i, x in enumerate(RESIDUES)}
TRIPLES = []
for x in RESIDUES:
    for y in RESIDUES:
        z = ((-x[0] - y[0]) % 3, (-x[1] - y[1]) % 3)
        TRIPLES.append((INDEX[x], INDEX[y], INDEX[z]))


def coordinate_sections(coord):
    choices = []
    for residue in RESIDUES:
        r = residue[coord]
        if r == 0:
            choices.append((0,))
        elif r == 1:
            choices.append((1, -2))
        else:
            choices.append((-1, 2))

    sections = []
    for values in product(*choices):
        mask = 0
        for k, (i, j, ell) in enumerate(TRIPLES):
            if values[i] + values[j] + values[ell] == 0:
                mask |= 1 << k
        sections.append((mask, values))
    return sections


def main():
    first = coordinate_sections(0)
    second = coordinate_sections(1)
    best = (-1, None, None)
    for mask_x, values_x in first:
        for mask_y, values_y in second:
            count = (mask_x & mask_y).bit_count()
            if count > best[0]:
                best = (count, values_x, values_y)

    print(f"sections per coordinate: {len(first)}")
    print(f"ordered zero-sum triples: {best[0]}")
    print(f"product-cube benchmark: {7**2}")
    print(f"maximizing x-coordinate lifts: {best[1]}")
    print(f"maximizing y-coordinate lifts: {best[2]}")


if __name__ == "__main__":
    main()
