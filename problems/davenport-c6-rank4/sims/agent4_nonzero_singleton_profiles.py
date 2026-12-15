#!/usr/bin/env python3
"""Exact independent replay of Agent 4's three nonzero-singleton profiles."""

PROFILES = (
    ((4, 8), 12, (5, 9, 12, 14, 15)),
    ((4, 12), 8, (5, 8, 10, 11, 13)),
    ((8, 12), 4, (4, 6, 7, 9, 13)),
)
EXPECTED_ZERO = (
    (0, ()),
    (1, (5, 7, 9, 11, 13, 15)),
    (3, (5, 6, 9, 10, 13, 14)),
)


def hit(word: int, typ: int) -> bool:
    return ((word & typ).bit_count() & 1) == 1


def main() -> None:
    for index, (common, singleton, plus) in enumerate(PROFILES):
        assert len(common) == 2 and singleton not in common
        assert set(common).isdisjoint(plus)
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
                assert not any(hit(word, g) for g in common + (singleton,))
                if word:
                    assert hit(word, 5)
                zero_words.append((word, hit_types))
        assert tuple(zero_words) == EXPECTED_ZERO, (index, zero_words)
        print(f"profile {index}: PASS; common={common}, singleton={singleton}, "
              f"five-fiber=5, gaps={gaps}")
    print("PASS: all three profiles, all 16 binary characters, exact zero-gap support.")


if __name__ == "__main__":
    main()
