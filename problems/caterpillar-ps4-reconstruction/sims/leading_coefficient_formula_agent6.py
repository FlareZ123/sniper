#!/usr/bin/env python3
"""Independent exact transfer-DP check of the dense-caterpillar leading coefficient formula."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
import random

@lru_cache(maxsize=None)
def leaf_options(number_of_leaves, spine_colour):
    states = {(0, 0): 1}
    for _ in range(number_of_leaves):
        nxt = defaultdict(int)
        for (mask, weight), multiplicity in states.items():
            for colour in range(4):
                if colour != spine_colour:
                    nxt[(mask | (1 << colour), weight + colour)] += multiplicity
        states = nxt
    return tuple((mask, weight, count) for (mask, weight), count in states.items())

def transfer_valuation_and_leading_coefficient(leaf_vector):
    states = {}
    for index, leaves in enumerate(leaf_vector):
        nxt = defaultdict(int)
        for spine_colour in range(4):
            options = leaf_options(leaves, spine_colour)
            if index == 0:
                previous = ((None, 0, 0, 1),)
            else:
                previous = tuple(
                    (last, mask, weight, count)
                    for (last, mask, weight), count in states.items()
                    if last != spine_colour
                )
            for _, old_mask, old_weight, old_count in previous:
                for leaf_mask, leaf_weight, leaf_count in options:
                    key = (spine_colour, old_mask | leaf_mask | (1 << spine_colour),
                           old_weight + spine_colour + leaf_weight)
                    nxt[key] += old_count * leaf_count
        states = nxt
    surjective = [(weight, count) for (_, mask, weight), count in states.items() if mask == 15]
    degree = min(weight for weight, _ in surjective)
    coefficient = sum(count for weight, count in surjective if weight == degree)
    return degree, coefficient

def minimum_vertex_cover_leading_coefficient(leaf_vector):
    s = len(leaf_vector)
    m = s // 2
    total = 0
    for positions in combinations(range(s), m):
        cover = set(positions)
        if any(i not in cover and i + 1 not in cover for i in range(s - 1)):
            continue
        for threes in cover:
            remaining = sorted(cover - {threes})
            for colours in product((0, 2), repeat=len(remaining)):
                assignment = dict(zip(remaining, colours))
                if any(colour == 0 and leaf_vector[i] != 2
                       for i, colour in assignment.items()):
                    continue
                if any(i + 1 in assignment and assignment[i] == assignment[i + 1]
                       for i in remaining):
                    continue
                if 2 not in assignment.values():
                    continue
                total += 1
    return total

def check(vector):
    degree, coefficient = transfer_valuation_and_leading_coefficient(vector)
    expected_degree = len(vector) + len(vector) // 2 + 1
    formula = minimum_vertex_cover_leading_coefficient(vector)
    if degree != expected_degree or coefficient != formula:
        raise AssertionError((vector, degree, coefficient, expected_degree, formula))
    return coefficient

def main():
    random.seed(20261215)
    tested = 0
    distinct = {}
    for s in range(6, 10):
        values = set()
        for vector in product((2, 3), repeat=s):
            values.add(check(vector))
            tested += 1
        distinct[s] = len(values)
    expected_all_two = {6: 34, 7: 9, 8: 122, 9: 28}
    expected_all_at_least_three = {6: 10, 7: 3, 8: 14, 9: 4}
    for s in range(6, 10):
        assert check((2,) * s) == expected_all_two[s]
        assert check((3,) * s) == expected_all_at_least_three[s]
    for s in range(6, 10):
        for _ in range(25):
            vector = tuple(random.randint(2, 6) for _ in range(s))
            check(vector)
            tested += 1
    print(f"PASS: {tested} exact transfer-DP/formula comparisons")
    print("binary leaf vectors by spine length: " + ", ".join(
        f"s={s}: {distinct[s]} distinct leading coefficients of {2**s} vectors"
        for s in distinct
    ))

if __name__ == "__main__":
    main()
