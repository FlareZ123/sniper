#!/usr/bin/env python3
"""Reproduce the repeated-label obstruction to the monotone pair certificate."""
from collections import Counter

B = (
    frozenset({0, 1, 2}),
    frozenset({21, 4, 5}),
    frozenset({6, 7, 22}),
    frozenset({22, 10, 11}),
    frozenset({12, 13, 14}),
    frozenset({15, 21, 17}),
    frozenset({18, 19, 20}),
)
C = (
    frozenset({6, 22, 12}),
    frozenset({0, 15, 18}),
    frozenset({4, 22, 7}),
    frozenset({2, 5, 21}),
    frozenset({1, 11, 21}),
    frozenset({20, 13, 14}),
    frozenset({17, 10, 19}),
)
# A linear 3-uniform packing, hence the circuit-hyperplanes of a rank-3
# sparse-paving matroid on the 19 labels used here.
H = frozenset(
    frozenset(t) for t in (
        (0, 7, 22), (0, 10, 11), (0, 12, 13),
        (1, 2, 21), (19, 20, 21),
        (0, 4, 15), (0, 5, 18), (4, 17, 21), (15, 18, 21),
    )
)
TARGET = (C[0], C[1])


def is_basis(row):
    return len(row) == 3 and row not in H


def multiset(rows):
    return Counter(x for row in rows for x in row)


def monotone_pair_path_exists():
    """Only insert target elements into rows 0/1; never remove a correct one."""
    seen = set()

    def search(state, depth):
        if state[0] == TARGET[0] and state[1] == TARGET[1]:
            return True
        if depth == 6:
            return False
        key = (state, depth)
        if key in seen:
            return False
        seen.add(key)

        for i in (0, 1):
            other = 1 - i
            for y in TARGET[i] - state[i]:
                for j, donor in enumerate(state):
                    if j == i or y not in donor:
                        continue
                    # Do not take a copy already correctly placed in the
                    # other distinguished row.
                    if j == other and y in TARGET[other]:
                        continue
                    for x in state[i] - TARGET[i]:
                        if x in donor:
                            continue
                        new_i = (state[i] - {x}) | {y}
                        new_j = (donor - {y}) | {x}
                        if not is_basis(new_i) or not is_basis(new_j):
                            continue
                        nxt = list(state)
                        nxt[i], nxt[j] = frozenset(new_i), frozenset(new_j)
                        if search(tuple(nxt), depth + 1):
                            return True
        return False

    return search(B, 0), len(seen)


def _verify_path(moves, expected_progress):
    state = list(B)
    progress = []
    for i, j, x, y in moves:
        assert x in state[i] and y in state[j]
        assert x not in state[j] and y not in state[i]
        new_i = (state[i] - {x}) | {y}
        new_j = (state[j] - {y}) | {x}
        assert is_basis(new_i) and is_basis(new_j)
        state[i], state[j] = frozenset(new_i), frozenset(new_j)
        progress.append(len(state[0] & TARGET[0]) + len(state[1] & TARGET[1]))
    assert state[0] == TARGET[0] and state[1] == TARGET[1]
    assert progress == expected_progress
    return moves, progress


def verify_staging_path():
    # Apply the one-collision staging move first, then four ordinary insertions,
    # and finish by exchanging the two cross-target elements.
    moves = (
        (1, 2, 21, 6),
        (1, 5, 5, 15),
        (1, 6, 4, 18),
        (0, 3, 1, 22),
        (0, 4, 2, 12),
        (0, 1, 0, 6),
    )
    return _verify_path(moves, [0, 1, 2, 3, 4, 6])


def verify_alternative_path():
    moves = (
        (0, 4, 2, 12),
        (0, 3, 1, 22),
        (1, 5, 5, 15),
        (1, 2, 21, 6),
        (1, 6, 4, 18),
        (0, 1, 0, 6),
    )
    return _verify_path(moves, [1, 2, 3, 3, 4, 6])


def main():
    assert all(len(a & b) <= 1 for a in H for b in H if a != b)
    assert all(is_basis(row) for row in B + C)
    assert multiset(B) == multiset(C)
    counts = Counter(x for row in B for x in row)
    assert max(counts.values()) == 2
    assert {x for x, n in counts.items() if n == 2} == {21, 22}
    assert not (B[0] & C[0]) and not (B[1] & C[1])

    # The six bad-token insertions: five are circuit-hyperplanes and one
    # collapses because B[5] already contains the bad token 21.
    forced = (
        frozenset({0, 7, 22}),
        frozenset({0, 10, 11}),
        frozenset({0, 12, 13}),
        frozenset({1, 2, 21}),
        frozenset({21, 17}),  # duplicate element: not a 3-element basis
        frozenset({19, 20, 21}),
    )
    assert all(f in H for f in forced if len(f) == 3)
    assert len(forced[4]) == 2

    exists, states = monotone_pair_path_exists()
    assert not exists
    moves, progress = verify_staging_path()
    alt_moves, alt_progress = verify_alternative_path()
    print("verified rank-3 sparse-paving repeated-label example")
    print("circuit-hyperplanes:", sorted(tuple(sorted(h)) for h in H))
    print("duplicated labels:", sorted(x for x, n in counts.items() if n == 2))
    print("monotone path:", exists, "states explored:", states)
    print("staging-first path:", moves)
    print("staging-first progress:", progress)
    print("alternative path:", alt_moves)
    print("alternative progress:", alt_progress)


if __name__ == "__main__":
    main()
