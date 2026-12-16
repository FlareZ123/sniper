"""Exact-Q rank census for the 134 canonical B=4 component systems."""
from collections import Counter
from fractions import Fraction

import cover_four39 as cover

SUPPORTS = (
    (1, 4),
    (1, 2, 4),
    (1, 3, 4),
    (1, 2, 3, 4),
)


def rational_rank(rows):
    a = [[Fraction(x) for x in row] for row in rows]
    pivot_row = 0
    for col in range(4):
        pivot = next(
            (i for i in range(pivot_row, len(a)) if a[i][col]),
            None,
        )
        if pivot is None:
            continue
        a[pivot_row], a[pivot] = a[pivot], a[pivot_row]
        scale = a[pivot_row][col]
        a[pivot_row] = [x / scale for x in a[pivot_row]]
        for i in range(len(a)):
            if i != pivot_row and a[i][col]:
                scale = a[i][col]
                a[i] = [
                    x - scale * y for x, y in zip(a[i], a[pivot_row])
                ]
        pivot_row += 1
    return pivot_row


def cycle_vector(cycle):
    out = [0, 0, 0, 0]
    for weight in cycle:
        out[weight - 1] += 1
    return tuple(out)


def census():
    rows = []
    index = 0
    for support in SUPPORTS:
        for system, unit_cycles, nonunit_cycles in cover.systems(support):
            equations = []
            for left, right in system:
                row = [0, 0, 0, 0]
                for weight in left:
                    row[weight - 1] += 1
                for weight in right:
                    row[weight - 1] -= 1
                if any(row):
                    equations.append(row)
            rank = rational_rank(equations)
            rows.append(
                {
                    "index": index,
                    "support": support,
                    "system": system,
                    "rank": rank,
                    "unit_cycles": len(unit_cycles),
                    "nonunit_cycles": len(nonunit_cycles),
                    "unit_vectors": [cycle_vector(cycle) for cycle in unit_cycles],
                    "nonunit_vectors": [cycle_vector(cycle) for cycle in nonunit_cycles],
                }
            )
            index += 1
    return rows


def main():
    rows = census()
    counts = Counter(row["rank"] for row in rows)
    expected = Counter({1: 86, 2: 45, 3: 3})
    assert len(rows) == 134, len(rows)
    assert counts == expected, counts
    hard = [row for row in rows if row["rank"] >= 2]
    assert len(hard) == 48
    assert all(row["unit_cycles"] <= 2 for row in hard)
    assert all(row["nonunit_cycles"] <= 1 for row in hard)
    rank3 = [row for row in rows if row["rank"] == 3]
    assert len(rank3) == 3
    for row in rank3:
        assert row["support"] == (1, 2, 3, 4)
        assert len(row["system"]) == 4
        assert all(len(left) == len(right) == 1 for left, right in row["system"])
        assert row["unit_cycles"] == 1 and row["nonunit_cycles"] == 0
        assert row["unit_vectors"] == [(1, 1, 1, 1)]
        assert row["nonunit_vectors"] == []
    print("134 systems; exact Q-rank census:", dict(sorted(counts.items())))
    print("48 multiple-margin systems; all have <=2 unit and <=1 nonunit cycle.")
    print("The 3 rank-3 systems are singleton-block 4-cycles with stock ray (1,1,1,1).")
    for row in hard:
        print(
            row["index"],
            "rank=" + str(row["rank"]),
            "support=" + str(row["support"]),
            "unit=" + str(row["unit_cycles"]),
            "nonunit=" + str(row["nonunit_cycles"]),
            "unit-vectors=" + str(row["unit_vectors"]),
            "nonunit-vectors=" + str(row["nonunit_vectors"]),
            "system=" + str(row["system"]),
        )


if __name__ == "__main__":
    main()
