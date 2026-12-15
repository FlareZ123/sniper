#!/usr/bin/env python3
"""Exact replay and exhaustive search of Agent 4's Davenport binary profiles."""

from itertools import combinations

SHAPES = ((4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14))
PROFILES = [
((4,5,6,8),(4,8),5,6,(7,11,12,13,14)),
((4,5,6,8),(4,8),6,5,(7,11,12,13,14)),
((4,5,6,8),(5,8),4,6,(7,10,12,13,14)),
((4,5,6,8),(5,8),6,4,(7,10,12,13,14)),
((4,5,6,8),(6,8),4,5,(7,9,12,13,14)),
((4,5,6,8),(6,8),5,4,(7,9,12,13,14)),
((4,5,8,10),(4,8),10,5,(7,11,12,13,14)),
((4,5,8,10),(4,8),5,10,(7,11,12,13,14)),
((4,5,8,10),(4,10),8,5,(7,9,12,14,15)),
((4,5,8,10),(4,10),5,8,(7,9,12,14,15)),
((4,5,8,10),(5,8),10,4,(6,11,12,13,15)),
((4,5,8,10),(5,8),4,10,(6,11,12,13,15)),
((4,5,8,10),(5,10),8,4,(6,9,13,14,15)),
((4,5,8,10),(5,10),4,8,(6,9,13,14,15)),
((4,5,8,12),(4,8),12,5,(5,9,12,14,15)),
((4,5,8,12),(4,8),5,12,(5,9,12,14,15)),
((4,5,8,12),(4,12),8,5,(5,8,10,11,13)),
((4,5,8,12),(4,12),5,8,(5,8,10,11,13)),
((4,5,8,12),(8,12),4,5,(4,5,6,11,15)),
((4,5,8,12),(8,12),5,4,(4,5,6,11,15)),
((4,5,8,14),(4,8),5,14,(7,11,12,13,14)),
((4,5,8,14),(4,8),14,5,(7,11,12,13,14)),
((4,5,8,14),(4,14),8,5,(7,8,10,11,13)),
((4,5,8,14),(4,14),5,8,(7,8,10,11,13)),
((4,5,8,14),(5,8),4,14,(7,10,12,13,14)),
((4,5,8,14),(5,8),14,4,(7,10,12,13,14)),
((4,5,8,14),(5,14),8,4,(7,8,10,11,12)),
((4,5,8,14),(5,14),4,8,(7,8,10,11,12)),
((4,5,8,14),(8,14),4,5,(4,5,6,9,15)),
((4,5,8,14),(8,14),5,4,(4,5,6,9,15)),
]


def hit(word: int, typ: int) -> bool:
    return ((word & typ).bit_count() & 1) == 1


def check_profile(shape, common, singleton, five, plus):
    if len(common) != 2 or singleton == five:
        return False
    if set(common) | {singleton, five} != set(shape):
        return False
    if len(set(plus)) != 5 or not set(plus).isdisjoint(common):
        return False
    delta = {g: (-1 if g in common else 1 if g in plus else 0)
             for g in range(4, 16)}
    if sum(delta.values()) != 3:
        return False
    zero_words = []
    for word in range(16):
        hit_types = tuple(g for g in range(4, 16) if hit(word, g))
        gap = sum(1 - 2 * delta[g] for g in hit_types)
        if gap < 0:
            return False
        if gap == 0:
            if any(hit(word, g) for g in common):
                return False
            if hit(word, singleton) and hit(word, five):
                return False
            zero_words.append(word)
    return len(zero_words) == 3


def exhaustive_search():
    certificates = set()
    covered = set()
    for shape in SHAPES:
        for common in combinations(shape, 2):
            for singleton in set(shape) - set(common):
                five = next(g for g in shape if g not in common and g != singleton)
                other_types = [g for g in range(4, 16) if g not in common]
                for plus in combinations(other_types, 5):
                    if check_profile(shape, common, singleton, five, plus):
                        certificates.add((shape, common, singleton, five, plus))
                        covered.add((shape, common, singleton, five))
    return certificates, covered


def main():
    table_placements = set()
    for index, (shape, common, singleton, five, plus) in enumerate(PROFILES):
        assert check_profile(shape, common, singleton, five, plus), index
        table_placements.add((shape, common, singleton, five))
    assert len(table_placements) == 30

    certificates, covered = exhaustive_search()
    assert len(certificates) == 42, len(certificates)
    assert len(covered) == 30, len(covered)
    assert covered == table_placements
    total_candidates = 48 * 252
    assert total_candidates == 12096
    print("PASS: 30 selected profiles; all 480 selected-profile character gaps.")
    print("PASS: exhaustive search of 12,096 profiles finds 42 certificates")
    print("      covering exactly 30 of 48 ordered placements.")
    print("PASS: remaining 18 placements admit no certificate in this restricted")
    print("      delta family (common=-1, five other types=+1, others=0).")


if __name__ == "__main__":
    main()
