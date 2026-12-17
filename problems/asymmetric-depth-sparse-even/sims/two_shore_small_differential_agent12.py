#!/usr/bin/env python3
"""Differential test of the two-shore partial-isomorphism recursion."""
import itertools
import random


def bits(mask):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def two_shore_has_partial(adjacency, rank):
    n = len(adjacency)
    for a in range(n - 1):
        for b in range(a + 1, n):
            cells = []
            for v in range(a):
                if ((adjacency[a] >> v) & 1) == ((adjacency[b] >> v) & 1):
                    cells.append((1 << v, 1 << v))
            upper = ((1 << n) - 1) & ~((1 << a) - 1)
            left, right = upper & ~(1 << a), upper & ~(1 << b)
            cells.extend(((left & adjacency[a], right & adjacency[b]),
                          (left & ~adjacency[a], right & ~adjacency[b])))
            cells = [(x, y) for x, y in cells if x and y]

            def search(state, need):
                if need == 0:
                    return True
                capacity = sum(min(x.bit_count(), y.bit_count()) for x, y in state)
                if capacity < need:
                    return False
                if sum((x & y).bit_count() for x, y in state) >= need:
                    return True
                best = max(
                    range(len(state)),
                    key=lambda i: (max(state[i][0].bit_count(), state[i][1].bit_count()),
                                   min(state[i][0].bit_count(), state[i][1].bit_count())),
                )
                x, y = state[best]
                choose_left = x.bit_count() <= y.bit_count()
                pivot_side, other_side = (x, y) if choose_left else (y, x)
                pivot = (pivot_side & -pivot_side).bit_length() - 1
                for target in bits(other_side):
                    source, image = ((pivot, target) if choose_left
                                     else (target, pivot))
                    child = []
                    for left_cell, right_cell in state:
                        left_cell &= ~(1 << source)
                        right_cell &= ~(1 << image)
                        same = (left_cell & adjacency[source], right_cell & adjacency[image])
                        different = (left_cell & ~adjacency[source],
                                     right_cell & ~adjacency[image])
                        if same[0] and same[1]:
                            child.append(same)
                        if different[0] and different[1]:
                            child.append(different)
                    if search(child, need - 1):
                        return True
                if capacity > need:
                    child = []
                    for i, (left_cell, right_cell) in enumerate(state):
                        if i == best:
                            if choose_left:
                                left_cell &= ~(1 << pivot)
                            else:
                                right_cell &= ~(1 << pivot)
                        if left_cell and right_cell:
                            child.append((left_cell, right_cell))
                    if search(child, need):
                        return True
                return False

            if search(cells, rank - 1):
                return True
    return False


def brute_force_has_partial(adjacency, rank):
    n = len(adjacency)
    for domain in itertools.combinations(range(n), rank):
        for image_set in itertools.combinations(range(n), rank):
            for image in itertools.permutations(image_set):
                if not any(domain[i] != image[i] for i in range(rank)):
                    continue
                valid = True
                for i in range(rank):
                    for j in range(i):
                        if ((adjacency[domain[i]] >> domain[j]) & 1) != (
                            (adjacency[image[i]] >> image[j]) & 1
                        ):
                            valid = False
                            break
                    if not valid:
                        break
                if valid:
                    return True
    return False


def random_graph(n, rng):
    adjacency = [0] * n
    for i in range(n):
        for j in range(i + 1, n):
            if rng.randrange(2):
                adjacency[i] |= 1 << j
                adjacency[j] |= 1 << i
    return adjacency


def main():
    rng = random.Random(20261216)
    checks = 0
    for n, repetitions in ((2, 8), (3, 12), (4, 20), (5, 30),
                           (6, 30), (7, 30), (8, 12)):
        for _ in range(repetitions):
            adjacency = random_graph(n, rng)
            for rank in range(2, n + 1):
                actual = two_shore_has_partial(adjacency, rank)
                expected = brute_force_has_partial(adjacency, rank)
                if actual != expected:
                    raise AssertionError((n, rank, adjacency, actual, expected))
                checks += 1
    print(f"PASS: {checks} graph/rank decisions; seed=20261216")


if __name__ == "__main__":
    main()
