#!/usr/bin/env python3
"""Independent exact replay of the six path-cut seeds and the F3^9 lift.

This checker deliberately reconstructs the target graph from labels and tests
the full Gram matrix, rather than trusting the author's support-table counts.
It checks five lift stages per seed; the all-order step is the manuscript's
algebraic induction, not an extrapolation from these finite stages.
"""
import json
from itertools import combinations
from pathlib import Path

CERT = Path("problems/finite-induced-saturation-flip/im-results/path_cut_all_residues_certificate_agent7.json")


def dot(x, y):
    assert len(x) == len(y)
    return sum(a * b for a, b in zip(x, y)) % 3


def line_key(x):
    first = next((a for a in x if a), None)
    assert first is not None
    scale = first  # inverse of 1 or 2 in F_3
    return tuple((scale * a) % 3 for a in x)


def target_edge(i, j, r, kind, pair):
    if i < 2 * r <= j:
        u, w = i + 1, j - 2 * r
        present = (w >= u) if u % 2 else (w < u)
        if kind == "delete" and (u, w) == pair:
            assert present
            return False
        return present
    if i < j < 2 * r and kind == "add":
        return (i + 1, j + 1) == pair
    return False


def verify_configuration(r, left, right, connector, pair, kind):
    d = 3 * r
    assert len(left) == 2 * r and len(right) == 2 * r + 1
    vertices = left + right
    assert all(len(x) == d and all(a in (0, 1, 2) for a in x) for x in vertices)
    assert all(dot(x, x) == 1 for x in vertices)
    assert len({line_key(x) for x in vertices}) == len(vertices)
    assert dot(connector, connector) == 0
    assert all(dot(connector, w) != 0 for w in right)
    assert all((dot(connector, u) != 0) == (i % 2 == 1)
               for i, u in enumerate(left, start=1))
    for i, j in combinations(range(len(vertices)), 2):
        actual = dot(vertices[i], vertices[j]) != 0
        expected = target_edge(i, j, r, kind, pair)
        assert actual == expected, (r, kind, pair, i, j, actual, expected)


def check_lift_block(cert):
    n_rows = [[int(c) for c in row] for row in cert["N"]]
    z_rows = [[int(c) for c in row] for row in cert["Z"]]
    g = [int(c) for c in cert["G"]]
    assert len(n_rows) == len(z_rows) == 6 and len(g) == 9
    b = [row[0] for row in n_rows]
    p_rows = [row[1:] for row in n_rows]
    assert b == [0, 1, 0, 1, 0, 1]
    assert all(len(p) == 6 and len(z) == 3 for p, z in zip(p_rows, z_rows))
    for a, p in enumerate(p_rows, start=1):
        assert sum(p) % 3 == (-b[a - 1]) % 3
        support = {j for j, value in enumerate(p, start=1) if value}
        wanted = {j for j in range(1, 7) if (j >= a if a % 2 else j < a)}
        assert support == wanted
    for i in range(6):
        for j in range(6):
            gram = (dot(p_rows[i], p_rows[j]) + dot(z_rows[i], z_rows[j])) % 3
            assert gram == int(i == j)
    s, h = g[:6], g[6:]
    assert all(s) and len(h) == 3
    assert sum(s) % 3 == 0
    assert dot(g, g) == 0
    assert [((dot(p, s) + dot(z, h)) % 3) for p, z in zip(p_rows, z_rows)] == [1, 0, 1, 0, 1, 0]
    return b, p_rows, z_rows, g


def lift(left, right, connector, b, p_rows, z_rows, g):
    old_dimension = len(connector)
    new_left = [u + [dot(u, connector)] * 6 + [0] * 3 for u in left]
    for bit, p, z in zip(b, p_rows, z_rows):
        new_left.append([bit * x % 3 for x in connector] + p + z)
    new_right = [w + [0] * 9 for w in right]
    for j in range(6):
        new_right.append([0] * old_dimension + [int(k == j) for k in range(6)] + [0] * 3)
    new_connector = connector + g
    return new_left, new_right, new_connector


def main():
    cert = json.loads(CERT.read_text())
    assert cert["field"] == "F_3" and cert["standard_dot_product"] is True
    b, p_rows, z_rows, g = check_lift_block(cert)
    expected = {(r, kind) for r in (4, 5, 6) for kind in ("add", "delete")}
    assert {(s["r"], s["kind"]) for s in cert["seeds"]} == expected
    configurations = 0
    pairs = 0
    for seed in cert["seeds"]:
        r = seed["r"]
        left = [[int(c) for c in row] for row in seed["rows"]]
        right = [[int(i == j) for j in range(3 * r)] for i in range(2 * r + 1)]
        connector = [int(c) for c in seed["connector"]]
        pair = tuple(seed["pair"])
        kind = seed["kind"]
        for stage in range(5):
            verify_configuration(r + 3 * stage, left, right, connector, pair, kind)
            configurations += 1
            pairs += (4 * (r + 3 * stage) + 1) * (4 * (r + 3 * stage)) // 2
            if stage != 4:
                left, right, connector = lift(left, right, connector, b, p_rows, z_rows, g)
    assert configurations == 30
    print(f"PASS: six literal seed families; {configurations} configurations; {pairs} full Gram-pair checks")
    print("PASS: F3^9 block identities, exact target supports, projective injectivity, and connector preservation")


if __name__ == "__main__":
    main()
