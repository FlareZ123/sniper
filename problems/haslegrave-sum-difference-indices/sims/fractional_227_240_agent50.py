#!/usr/bin/env python3
"""Exact fractional certificate for the 227/240 height-three grid construction.

Checks the prescribed allocation table only, at m=8,16,24 by default.
No LP, matching search, candidate search, or census is performed.
Every calculation is rational or integer; standard library only.
"""
import argparse
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
import json
from pathlib import Path

BETA = F(29, 146)
GAMMA = F(39, 146)


def encode_fraction(x):
    return str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


def check(m):
    assert m >= 8 and m % 8 == 0
    k = (227 * m + 239) // 240
    x = 2 * k - 7 * m // 4
    z = 5 * m // 2 - 2 * k
    sizes = dict(P=m // 2, Q=m // 2, X=x, Y=x, Z=z)
    assert all(v >= 0 and v % 2 == 0 for v in sizes.values())
    assert sum(sizes.values()) == 2 * k
    groups, category = {}, {}
    next_axis = 1
    for name, size in sizes.items():
        ds = []
        for axis in range(next_axis, next_axis + size // 2):
            ds.extend((axis, -axis))
        next_axis += size // 2
        groups[name] = tuple(ds)
        for d in ds:
            category[d] = name
    assert next_axis == k + 1
    directions = tuple(d for g in groups.values() for d in g)
    roots = groups["P"] + groups["Q"]
    zero = (0,) * k

    def vector(ds):
        v = [0] * k
        for d in ds:
            v[abs(d) - 1] += 1 if d > 0 else -1
        return tuple(v)

    def norm(v):
        return sum(abs(t) for t in v)

    def adjacent(u, v):
        return sum(abs(a - b) for a, b in zip(u, v)) == 1

    units = {d: vector((d,)) for d in directions}
    root_points = {units[d] for d in roots}
    assert len(root_points) == m and all(adjacent(zero, v) for v in root_points)

    # Euler-circuit orientations provide exactly half the internal pair degree.
    internal_parent = {}
    orientation_counts = {}
    for name in ("P", "Q"):
        ds = groups[name]
        adj = {a: {b for b in ds if b != a and b != -a} for a in ds}
        edge_count = sum(map(len, adj.values())) // 2
        stack, tour = [ds[0]], []
        while stack:
            a = stack[-1]
            if adj[a]:
                b = min(adj[a])
                adj[a].remove(b)
                adj[b].remove(a)
                stack.append(b)
            else:
                tour.append(stack.pop())
        tour.reverse()
        assert len(tour) == edge_count + 1 and tour[0] == tour[-1]
        indegrees = Counter()
        for a, b in zip(tour, tour[1:]):
            key = tuple(sorted((a, b)))
            assert key not in internal_parent
            internal_parent[key] = b
            indegrees[b] += 1
        assert all(indegrees[a] == m // 4 - 1 for a in ds)
        orientation_counts[name] = dict(min=min(indegrees.values()), max=max(indegrees.values()))

    selected_pair_types = {"PP", "QQ", "PY", "PZ", "QX", "QZ"}
    seconds = {}

    def add_second(ds, kind, parent):
        v = vector(ds)
        assert norm(v) == 2 and v not in seconds
        assert parent in roots and adjacent(units[parent], v)
        seconds[v] = dict(kind=kind, parent=parent, directions=tuple(ds))

    for a in roots:
        add_second((a, a), "double", a)
    for a, b in combinations(directions, 2):
        if abs(a) == abs(b):
            continue
        kind = "".join(sorted((category[a], category[b])))
        if kind not in selected_pair_types:
            continue
        if kind in ("PP", "QQ"):
            parent = internal_parent[tuple(sorted((a, b)))]
        else:
            parent = a if a in roots else b
        add_second((a, b), kind, parent)
    assert len(seconds) == m * m
    child_counts = Counter(info["parent"] for info in seconds.values())
    assert all(child_counts[a] == m for a in roots)

    # Construct the actual norm-three host directly from lattice unit neighbors.
    neighbors = {}
    free_units = set()
    for s in seconds:
        for unit in units.values():
            v = tuple(a + b for a, b in zip(s, unit))
            if norm(v) == 3:
                neighbors.setdefault(v, set()).add(s)
            elif norm(v) == 1 and v not in root_points:
                free_units.add(v)
    # Norm-one outside-root points are deliberately unused by this certificate.
    loads = {s: F(0) for s in seconds}
    total_column_weight = F(0)
    column_types = Counter()
    allocated_edges = 0

    def pair(a, b):
        return vector((a, b))

    def allocate(v, weights, column_type):
        nonlocal total_column_weight, allocated_edges
        assert v in neighbors
        assert weights and all(value > 0 for value in weights.values())
        assert sum(weights.values(), F(0)) == 1
        assert set(weights).issubset(neighbors[v])
        for s, value in weights.items():
            assert adjacent(s, v)
            loads[s] += value
            allocated_edges += 1
        total_column_weight += 1
        column_types[column_type] += 1

    for v in neighbors:
        terms = [(axis + 1 if value > 0 else -(axis + 1), abs(value))
                 for axis, value in enumerate(v) if value]
        if len(terms) == 3:
            ds = [d for d, multiplicity in terms]
            assert all(multiplicity == 1 for _, multiplicity in terms)
            assert len({abs(d) for d in ds}) == 3
            typ = "".join(sorted(category[d] for d in ds))
            available = {pair(a, b) for a, b in combinations(ds, 2)
                         if pair(a, b) in seconds}
            assert available == neighbors[v]
            if typ in ("PPY", "QQX", "PPZ", "QQZ"):
                repeated_group = "P" if typ.startswith("PP") else "Q"
                same = [d for d in ds if category[d] == repeated_group]
                internal = pair(*same)
                alpha = F(1, 2) if typ in ("PPY", "QQX") else BETA
                weights = {s: (alpha if s == internal else (1 - alpha) / 2)
                           for s in available}
            elif typ in ("PYZ", "QXZ"):
                preferred = "PY" if typ == "PYZ" else "QX"
                weights = {s: (GAMMA if seconds[s]["kind"] == preferred else 1 - GAMMA)
                           for s in available}
            else:
                weights = {s: F(1, len(available)) for s in available}
            allocate(v, weights, "distinct:" + typ)
        elif len(terms) == 2:
            repeated = next(d for d, multiplicity in terms if multiplicity == 2)
            single = next(d for d, multiplicity in terms if multiplicity == 1)
            assert abs(repeated) != abs(single)
            rg, sg = category[repeated], category[single]
            pnt = pair(repeated, single)
            dbl = pair(repeated, repeated)
            if rg in ("P", "Q"):
                assert dbl in seconds
                if sg == rg:
                    weights = {pnt: F(2, 3), dbl: F(1, 3)}
                elif sg == ("Y" if rg == "P" else "X"):
                    weights = {pnt: F(1, 2), dbl: F(1, 2)}
                elif sg == "Z":
                    weights = {pnt: 1 - BETA, dbl: BETA}
                else:
                    assert pnt not in seconds
                    weights = {dbl: F(1)}
            else:
                assert dbl not in seconds and pnt in seconds
                weights = {pnt: F(1)}
            assert set(weights) == neighbors[v]
            allocate(v, weights, f"repeated:{rg}{rg}{sg}")
        else:
            assert len(terms) == 1 and terms[0][1] == 3
            a = terms[0][0]
            assert a in roots
            weights = {pair(a, a): F(1)}
            assert set(weights) == neighbors[v]
            allocate(v, weights, "triple:" + category[a])

    assert total_column_weight == len(neighbors)
    assert sum(loads.values(), F(0)) == len(neighbors)
    C = F(k) - F(227 * m, 240)
    expected = {
        "PP": F(m) + F(190, 73) * C,
        "QQ": F(m) + F(190, 73) * C,
        "PY": F(m) + F(180, 73) * C,
        "PZ": F(m) + F(180, 73) * C,
        "QX": F(m) + F(180, 73) * C,
        "QZ": F(m) + F(180, 73) * C,
        "double": F(m) + F(1, 3) + F(190, 73) * C,
    }
    mismatches = [{"kind": seconds[s]["kind"], "position": list(s),
                   "actual": encode_fraction(loads[s]),
                   "expected": encode_fraction(expected[seconds[s]["kind"]])}
                  for s in seconds if loads[s] != expected[seconds[s]["kind"]]]
    assert not mismatches, mismatches[:8]
    assert all(load >= m for load in loads.values())
    by_kind = {}
    for kind in sorted(set(info["kind"] for info in seconds.values())):
        values = [loads[s] for s in seconds if seconds[s]["kind"] == kind]
        assert len(set(values)) == 1
        by_kind[kind] = {"seconds": len(values),
                         "load": encode_fraction(values[0]),
                         "margin": encode_fraction(values[0] - m)}
    return {
        "m": m, "dimension": k, "C": encode_fraction(C),
        "signed_group_sizes": sizes,
        "root_vertices": len(root_points),
        "second_vertices": len(seconds),
        "second_children_per_root": m,
        "internal_indegrees": orientation_counts,
        "norm_three_columns": len(neighbors),
        "unused_norm_one_columns": len(free_units),
        "allocated_lattice_edges": allocated_edges,
        "all_column_weights": "1",
        "total_fractional_load": encode_fraction(sum(loads.values(), F(0))),
        "required_total_load": m ** 3,
        "minimum_load": encode_fraction(min(loads.values())),
        "individual_loads_match_formula": True,
        "all_individual_loads_at_least_m": True,
        "loads_by_orbit": by_kind,
        "column_types": dict(sorted(column_types.items())),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--m", nargs="+", type=int, default=[8, 16, 24])
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = {
        "status": "PASS",
        "arithmetic": "exact integer and fractions.Fraction",
        "beta": encode_fraction(BETA), "gamma": encode_fraction(GAMMA),
        "scope": "prescribed fractional table on actual lattice columns; no search",
        "cases": [check(m) for m in args.m],
    }
    text = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.write_text(text)
    print(text, end="")


if __name__ == "__main__":
    main()

