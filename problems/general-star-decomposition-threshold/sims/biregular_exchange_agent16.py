#!/usr/bin/env python3
"""Exact regression for the balanced local-exchange lemma.

A selected edge contributes to the right endpoint's prescribed degree two.
The fixture is a simple (4,5)-biregular bipartite graph.  It checks the
balanced equality case of the local exchange theorem and its 2-factor repair.
"""
# Left labels: A0..A2 have selected degree 2; B0..B2 degree 1;
# C degree 3; D degree 4; Z0,Z1 degree 0.
LEFT = [f"A{i}" for i in range(3)] + [f"B{i}" for i in range(3)] + ["C", "D", "Z0", "Z1"]
RIGHT = [f"T{i}" for i in range(3)] + [f"O{i}" for i in range(5)]

EDGES = set()
# T-A is a 6-cycle; T-B is K_{3,3}.
for t, pair in {"T0": ("A0", "A1"), "T1": ("A1", "A2"), "T2": ("A2", "A0")}.items():
    for u in pair:
        EDGES.add((u, t))
    for u in ("B0", "B1", "B2"):
        EDGES.add((u, t))

# Two selected and three unselected incidences at each outside right vertex.
selected_outside = {
    "O0": ("D", "C"), "O1": ("D", "C"), "O2": ("D", "B0"),
    "O3": ("D", "B1"), "O4": ("C", "B2"),
}
unselected_outside = {
    "O0": ("Z0", "A0", "A1"), "O1": ("Z0", "Z1", "A1"),
    "O2": ("Z0", "Z1", "C"), "O3": ("Z0", "Z1", "A2"),
    "O4": ("Z1", "A0", "A2"),
}
for r, us in selected_outside.items():
    EDGES.update((u, r) for u in us)
for r, us in unselected_outside.items():
    EDGES.update((u, r) for u in us)

SELECTED = set()
for t, pair in {"T0": ("A0", "A1"), "T1": ("A1", "A2"), "T2": ("A2", "A0")}.items():
    SELECTED.update((u, t) for u in pair)
for r, us in selected_outside.items():
    SELECTED.update((u, r) for u in us)


def left_neighbors(u):
    return {r for v, r in EDGES if v == u}


def right_neighbors(r):
    return {u for u, v in EDGES if v == r}


def left_degree(u, selection):
    return sum((u, r) in selection for r in left_neighbors(u))


def right_degree(r, selection):
    return sum((u, r) in selection for u in right_neighbors(r))


def verify_biregular(selection):
    assert len(LEFT) == 10 and len(RIGHT) == 8 and len(EDGES) == 40
    assert all(len(left_neighbors(u)) == 4 for u in LEFT)
    assert all(len(right_neighbors(r)) == 5 for r in RIGHT)
    assert all(right_degree(r, selection) == 2 for r in RIGHT)


def local_optimum_sets(selection):
    degree = {u: left_degree(u, selection) for u in LEFT}
    A = {u for u in LEFT if degree[u] == 2}
    B = {u for u in LEFT if degree[u] == 1}
    T = {
        r for r in RIGHT
        if any((u, r) in selection and u in A for u in right_neighbors(r))
    }
    # No improving one-edge exchange: all unselected neighbors of T have
    # selected degree one.  This is the exact local-optimality hypothesis.
    for r in T:
        assert sum((u, r) not in selection for u in right_neighbors(r)) == 3
        assert all(u in B for u in right_neighbors(r) if (u, r) not in selection)
    return A, T, B


def perfect_matching_3regular(T, B):
    """Augmenting-path matching in the 3-regular bipartite core."""
    adjacency = {r: sorted(u for u in B if (u, r) in EDGES) for r in T}
    assert all(len(adjacency[r]) == 3 for r in T)
    assert all(sum((u, r) in EDGES for r in T) == 3 for u in B)
    matched_left = {}

    def augment(r, seen):
        for u in adjacency[r]:
            if u in seen:
                continue
            seen.add(u)
            if u not in matched_left or augment(matched_left[u], seen):
                matched_left[u] = r
                return True
        return False

    for r in sorted(T):
        assert augment(r, set())
    assert len(matched_left) == len(T) == len(B)
    return {(u, r) for u, r in matched_left.items()}


def repair_balanced_case(selection):
    A, T, B = local_optimum_sets(selection)
    assert len(A) == len(T) == len(B) > 0
    assert all(sum((u, r) in selection and u in A for u in right_neighbors(r)) == 2 for r in T)
    assert all(sum((u, r) not in selection and u in B for u in right_neighbors(r)) == 3 for r in T)
    matching = perfect_matching_3regular(T, B)
    repaired = set(selection)
    for r in T:
        for u in right_neighbors(r):
            if u in A:
                repaired.remove((u, r))
            elif u in B:
                if (u, r) in matching:
                    repaired.discard((u, r))
                else:
                    repaired.add((u, r))
    assert all(left_degree(u, repaired) == 0 for u in A)
    assert all(left_degree(u, repaired) == 3 for u in B)
    assert all(right_degree(r, repaired) == 2 for r in RIGHT)
    assert all(left_degree(u, repaired) in (0, 1, 3, 4) for u in LEFT)
    return repaired, matching


def main():
    verify_biregular(SELECTED)
    assert sorted(left_degree(u, SELECTED) for u in LEFT) == [0, 0, 1, 1, 1, 2, 2, 2, 3, 4]
    A, T, B = local_optimum_sets(SELECTED)
    assert (len(A), len(T), len(B)) == (3, 3, 3)
    repaired, matching = repair_balanced_case(SELECTED)
    assert len(matching) == 3
    assert sorted(left_degree(u, repaired) for u in LEFT) == [0, 0, 0, 0, 0, 3, 3, 3, 3, 4]
    print("PASS: 10x8 simple (4,5)-biregular fixture; 40 incidences")
    print("PASS: local optimum has |A|=|T|=|B|=3 and a 3-regular T-B core")
    print("PASS: complement of a perfect matching repairs all three degree-2 vertices")
    print("PASS: repaired left profile is {0^5, 3^4, 4}; every right degree is 2")


if __name__ == "__main__":
    main()
