#!/usr/bin/env python3
"""Exact independent replay of Agent 4's 30 nonzero-singleton profiles."""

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


def main() -> None:
    seen = set()
    for index, (shape, common, singleton, five, plus) in enumerate(PROFILES):
        assert len(common) == 2 and singleton != five
        assert set(common).isdisjoint((singleton, five))
        assert set(common) | {singleton, five} == set(shape)
        assert len(set(plus)) == 5 and set(plus).isdisjoint(common)
        delta = {g: (-1 if g in common else 1 if g in plus else 0)
                 for g in range(4, 16)}
        assert sum(delta.values()) == 3
        gaps = []
        zero_words = []
        for word in range(16):
            hit_types = tuple(g for g in range(4, 16) if hit(word, g))
            gap = sum(1 - 2 * delta[g] for g in hit_types)
            assert gap >= 0, (index, word, gap)
            gaps.append(gap)
            if gap == 0:
                assert not any(hit(word, g) for g in common), (index, word)
                assert not (hit(word, singleton) and hit(word, five)), (index, word)
                zero_words.append(word)
        assert len(zero_words) == 3, (index, zero_words)
        seen.add((shape, common, singleton, five))
    assert len(seen) == 30
    print("PASS: 30 distinct ordered placements; 480 exact character gaps.")
    print("PASS: every gap is nonnegative; every zero-gap word avoids common fibers")
    print("      and never hits both exceptional fibers.")


if __name__ == "__main__":
    main()
