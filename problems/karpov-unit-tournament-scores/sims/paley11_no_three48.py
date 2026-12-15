#!/usr/bin/env python3
"""Exhaustive exact test that an 8-vertex Paley(11) subtournament is not 3-inducible."""
from itertools import permutations

P = 11
VERTICES = (0, 1, 2, 3, 4, 5, 6, 8)
SQUARES = {x * x % P for x in range(1, P)}


def arc(x: int, y: int) -> bool:
    return x != y and (y - x) % P in SQUARES


def classify_first_order(order: tuple[int, ...]) -> str:
    pos = {x: i for i, x in enumerate(order)}
    D = {(x, y) for x in VERTICES for y in VERTICES
         if x != y and pos[x] > pos[y] and arc(x, y)}
    for x, y in D:
        for a, b in D:
            if y == a and (x, b) not in D:
                return "nontransitive-backward-relation"
    for L2 in permutations(VERTICES):
        rank = {x: i for i, x in enumerate(L2)}
        if any(rank[x] >= rank[y] for x, y in D):
            continue
        def L3(x: int, y: int) -> bool:
            if (x, y) in D:
                return True
            if (y, x) in D:
                return False
            return rank[x] > rank[y]
        if all(not (L3(x, y) and L3(y, z)) or L3(x, z)
               for x in VERTICES for y in VERTICES for z in VERTICES):
            return "has-three-ballot-realizer"
    return "backward-poset-has-dimension-at-least-three"


def main() -> None:
    counts = {
        "nontransitive-backward-relation": 0,
        "backward-poset-has-dimension-at-least-three": 0,
        "has-three-ballot-realizer": 0,
    }
    for order in permutations(VERTICES):
        counts[classify_first_order(order)] += 1
    assert counts == {
        "nontransitive-backward-relation": 40304,
        "backward-poset-has-dimension-at-least-three": 16,
        "has-three-ballot-realizer": 0,
    }, counts
    print("PASS: all 8! first ballots exhausted:", counts)


if __name__ == "__main__":
    main()
