#!/usr/bin/env python3
"""Exhaustive integer audit of the equality case in the W5 tetrahedron bound.

Enumerates all nonnegative six-edge/four-face excess vectors with A+B+C=8,
C>=A, all four face inequalities, the local (5,2) concentration rule when
a zero-triple face has pair excess 2, and center gluing C>=A+m when m>=2
minimal hexagon faces occur.

The checker verifies scalar profiles and their forced incidence patterns.
Geometric cross-face exclusions are proved separately in the manuscript.
"""
from collections import Counter
from itertools import combinations

PAIRS = tuple(combinations(range(4), 2))
FACES = tuple(combinations(range(4), 3))
FACE_EDGES = tuple(
    tuple(j for j, edge in enumerate(PAIRS) if set(edge) <= set(face))
    for face in FACES
)


def compositions(total: int, slots: int):
    if slots == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in compositions(total - first, slots - 1):
            yield (first, *tail)


def enumerate_equality_profiles():
    survivors = []
    tested = 0
    for A in range(5):  # C>=A and A+B+C=8 imply A<=4.
        for x in compositions(A, 6):
            face_x = tuple(sum(x[j] for j in js) for js in FACE_EDGES)
            for B in range(9 - A):
                C = 8 - A - B
                if C < A or A + B < 4:
                    continue
                for y in compositions(B, 4):
                    tested += 1
                    if any(face_x[i] + 2 * y[i] < 2 for i in range(4)):
                        continue
                    # If y=0 and x(T)=2, Lemma 1 forces concentration on
                    # one pair (sum of three nonnegative integers is 2).
                    if any(
                        y[i] == 0
                        and face_x[i] == 2
                        and not any(x[j] == 2 for j in FACE_EDGES[i])
                        for i in range(4)
                    ):
                        continue
                    minimal = tuple(
                        i for i in range(4) if face_x[i] == 0 and y[i] <= 2
                    )
                    if len(minimal) >= 2 and C < A + len(minimal):
                        continue
                    survivors.append((A, B, C, x, y, face_x, minimal))

    profiles = Counter((row[0], row[1], row[2]) for row in survivors)
    expected = {
        (0, 4, 4): 1,
        (1, 4, 3): 6,
        (1, 6, 1): 12,
        (2, 2, 4): 6,
        (2, 4, 2): 27,
        (3, 2, 3): 30,
        (4, 0, 4): 3,
    }
    assert dict(profiles) == expected, (dict(profiles), expected)
    assert len(survivors) == 85
    assert all(2 * A + 3 * B + 4 * C == 24 + C - A
               for A, B, C, *_ in survivors)

    # In (2,2,4), the four face inequalities are equalities. Exactly one
    # pair has x_E=2; its two containing faces have y=0, while the two
    # opposite faces are minimal (3,3) hexagon faces.
    p224 = [r for r in survivors if r[:3] == (2, 2, 4)]
    assert len(p224) == 6
    for A, B, C, x, y, face_x, minimal in p224:
        doubled = [j for j, value in enumerate(x) if value]
        assert len(doubled) == 1 and x[doubled[0]] == 2
        pair = set(PAIRS[doubled[0]])
        zero_faces = [i for i, face in enumerate(FACES) if pair <= set(face)]
        assert len(zero_faces) == 2
        assert all(y[i] == 0 and face_x[i] == 2 for i in zero_faces)
        assert all(y[i] == 1 and face_x[i] == 0 for i in range(4) if i not in zero_faces)
        assert set(minimal) == set(i for i in range(4) if i not in zero_faces)

    # In (4,0,4), every face has x(T)=2 and y=0. Concentration forces
    # exactly two opposite doubled pairs (three labelled matchings).
    p404 = [r for r in survivors if r[:3] == (4, 0, 4)]
    assert len(p404) == 3
    for A, B, C, x, y, face_x, minimal in p404:
        doubled = [PAIRS[j] for j, value in enumerate(x) if value]
        assert len(doubled) == 2 and all(x[PAIRS.index(e)] == 2 for e in doubled)
        assert all(set(doubled[0]).isdisjoint(set(doubled[1])) for _ in [0])
        assert all(value == 0 for value in y) and all(value == 2 for value in face_x)
        assert not minimal

    # The m>=2 center-gluing bound is saturated in every such survivor.
    for A, B, C, x, y, face_x, minimal in survivors:
        if len(minimal) >= 2:
            assert C == A + len(minimal), (A, B, C, x, y, minimal)

    print(f"tested {tested} bounded compositions")
    print(f"surviving labelled excess assignments: {len(survivors)}")
    for profile in sorted(profiles):
        rows = [r for r in survivors if r[:3] == profile]
        min_counts = Counter(len(r[6]) for r in rows)
        print(f"{profile}: {len(rows)} assignments; minimal-face counts {dict(sorted(min_counts.items()))}")
    print("geometric cross-face alignment excludes profiles (2,2,4) and (4,0,4)")
    print("PASS: exact equality-profile enumeration")


if __name__ == "__main__":
    enumerate_equality_profiles()
