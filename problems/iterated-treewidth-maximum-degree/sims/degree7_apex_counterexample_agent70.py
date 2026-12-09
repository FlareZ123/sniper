#!/usr/bin/env python3
"""Independent memoized verifier for the 13-vertex apex obstruction."""

from functools import lru_cache

N = 13
APEX = 12
EDGES = (
    (0, 1), (0, 2), (0, 4), (0, 10), (0, 11),
    (1, 3), (1, 5), (1, 8), (1, 9), (1, 12),
    (2, 5), (2, 6), (2, 7), (2, 10),
    (3, 6), (3, 7), (3, 9), (3, 10),
    (4, 8), (4, 9), (4, 10), (4, 11),
    (5, 8), (5, 9), (5, 10), (5, 12),
    (6, 7), (6, 9), (6, 11), (6, 12),
    (7, 8), (7, 11), (7, 12),
    (8, 11), (8, 12),
    (10, 12),
)

ADJ = [0] * N
for u, v in EDGES:
    ADJ[u] |= 1 << v
    ADJ[v] |= 1 << u

ALL = (1 << N) - 1
CHOICE = {}


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def complete(universe):
    return all(
        ((universe & ~(1 << v)) & ~ADJ[v]) == 0
        for v in vertices(universe)
    )


def filled_bag(universe, remaining, v):
    """v plus remaining vertices reachable through eliminated vertices."""
    eliminated = universe & ~remaining
    reached = ADJ[v] & universe
    seen = 0
    todo = reached & eliminated

    while todo:
        bit = todo & -todo
        todo ^= bit
        x = bit.bit_length() - 1
        if seen & bit:
            continue
        seen |= bit
        reached |= ADJ[x] & universe
        todo |= (reached & eliminated) & ~seen

    return (reached & remaining) | (1 << v)


@lru_cache(maxsize=None)
def can(k, universe, remaining):
    """
    Exact elimination recurrence for rank <= k.

    k=0 iff the induced graph on universe is complete.
    For k>0, eliminate some v in remaining whose filled bag has
    rank <= k-1, then continue on the remaining vertices.
    """
    if k == 0:
        return complete(universe)
    if remaining == 0:
        return True

    for v in vertices(remaining):
        bag = filled_bag(universe, remaining, v)
        rest = remaining & ~(1 << v)
        if can(k - 1, bag, bag) and can(k, universe, rest):
            CHOICE[(k, universe, remaining)] = v
            return True

    return False


def main():
    base_degrees = [
        sum((ADJ[v] >> w) & 1 for w in range(N) if w != APEX)
        for v in range(N) if v != APEX
    ]
    apex_neighbours = list(vertices(ADJ[APEX]))
    apex_nonneighbours = [
        v for v in range(N) if v != APEX and not ((ADJ[APEX] >> v) & 1)
    ]
    degrees = [ADJ[v].bit_count() for v in range(N)]

    assert len(EDGES) == 36
    assert base_degrees == [5] * 12
    assert apex_neighbours == [1, 5, 6, 7, 8, 10]
    assert apex_nonneighbours == [0, 2, 3, 4, 9, 11]
    assert degrees == [5, 6, 5, 5, 5, 6, 6, 6, 6, 5, 6, 5, 6]

    rank_le_3 = can(3, ALL, ALL)
    stats3 = can.cache_info()
    rank_le_4 = can(4, ALL, ALL)
    stats4 = can.cache_info()

    print(f"vertices={N} edges={len(EDGES)} degrees={degrees}")
    print(f"apex_neighbours={apex_neighbours}")
    print(f"apex_nonneighbours={apex_nonneighbours}")
    print(f"rank_le_3={rank_le_3}")
    print(f"rank_le_4={rank_le_4}")
    print(f"cache_after_rank3={stats3}")
    print(f"cache_after_rank4={stats4}")

    assert rank_le_3 is False
    assert rank_le_4 is True

    print("rank-four outer elimination witness:")
    remaining = ALL
    while remaining:
        v = CHOICE[(4, ALL, remaining)]
        bag = filled_bag(ALL, remaining, v)
        assert can(3, bag, bag)
        print(f"  eliminate {v}; bag={list(vertices(bag))}; rank<=3")
        remaining &= ~(1 << v)


if __name__ == "__main__":
    main()
