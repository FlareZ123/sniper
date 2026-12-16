"""Exact abstract contact models attaining floor(marked_cost / 2) + 4.

This verifies necessary terminal/contact data, not a C6-saturated graph.
Only Python's standard library is needed.  Run from any working directory:
    python half_cost_extremizers.py --max-cost 20 --example-cost 4
The parametric proof is in half_cost_extremizers.md.
"""

from __future__ import annotations

import argparse
import json
from itertools import combinations, product
from pathlib import Path


def build(marked_cost: int) -> dict:
    """Produce the model for any prescribed positive integer marked cost."""
    if marked_cost < 1:
        raise ValueError("The family is stated for marked_cost >= 1")
    k, uncharged = divmod(marked_cost, 2)
    g = ["r", "a"] + [x for i in range(1, k + 1) for x in (f"p{i}", f"q{i}")]
    marked_edges = [["r", "a"]]
    marked_edges += [["r", f"p{i}"] for i in range(1, k + 1)]
    marked_edges += [["a", f"q{i}"] for i in range(1, k + 1)]
    groups = [
        {"name": "g", "marks": g, "charged": [x for x in g if not (uncharged and x == "a")]},
        {"name": "h", "marks": ["t"], "charged": []},
        {"name": "l", "marks": ["u"], "charged": []},
    ]
    pieces = [
        {"name": "R", "colors": dict.fromkeys(g, 0) | {"t": 1}, "even": [["r"], ["t"]]},
        {"name": "X", "colors": dict.fromkeys(g, 0) | {"t": 0, "u": 1}, "even": [["r", "t"], ["u"]]},
        {"name": "Y", "colors": dict.fromkeys(g, 0), "even": [["a"]]},
    ]
    for i in range(1, k + 1):
        colors = {"r": 0, "a": 1}
        for j in range(1, k + 1):
            colors[f"p{j}"] = int(j < i)
            colors[f"q{j}"] = 1 - int(j < i)
        pieces.append({"name": f"D{i}", "colors": colors, "even": [[f"p{i}"], [f"q{i}"]]})
    return {
        "scope": "Abstract necessary-contact model; no actual C6 graph is asserted",
        "parameter_k": k,
        "prescribed_marked_cost": marked_cost,
        "groups": groups,
        "marked_edges": marked_edges,
        "pieces": pieces,
    }


def analyze(model: dict, include_witnesses: bool = True) -> dict:
    """Check every assumption and compute incidence/rank/cost without formulas."""
    groups, pieces = model["groups"], model["pieces"]
    group_of = {x: g["name"] for g in groups for x in g["marks"]}
    assert len(group_of) == sum(len(g["marks"]) for g in groups)
    assert len({g["name"] for g in groups}) == len(groups)
    assert len({p["name"] for p in pieces}) == len(pieces)
    edges = {frozenset(e) for e in model["marked_edges"]}
    assert len(edges) == len(model["marked_edges"])
    for e in edges:
        assert len(e) == 2, "marked loops are forbidden"
        a, b = tuple(e)
        assert group_of[a] == group_of[b]

    group_costs, group_ranks = {}, {}
    for g in groups:
        marks, charged = set(g["marks"]), set(g["charged"])
        assert charged <= marks
        es = [e for e in edges if e <= marks]
        seen = {next(iter(marks))}
        while True:
            expanded = seen | {x for e in es if e & seen for x in e}
            if expanded == seen:
                break
            seen = expanded
        assert seen == marks, "each marked group must be connected"
        q = 2 * len(es) - len(charged)
        assert q >= 0
        group_costs[g["name"]] = q
        group_ranks[g["name"]] = len(es) - len(marks) + 1

    incidence = set()
    for p in pieces:
        assert len(p["even"]) in (1, 2)
        assert set(p["colors"]) <= set(group_of)
        assert set(p["colors"].values()) <= {0, 1}
        for x, color in p["colors"].items():
            incidence.add((p["name"], group_of[x], color))
        for parity, even_list in enumerate(p["even"]):
            even = set(even_list)
            assert even and len(even) == len(even_list)
            assert all(p["colors"][x] == parity for x in even)
            assert len({group_of[x] for x in even}) == len(even), "singleton surplus must be zero"

    def odd(p: dict, parity: int) -> set[str]:
        return {x for x, color in p["colors"].items() if color != parity}

    contact_witnesses = []
    for p, q in combinations(pieces, 2):
        for a, b in product(range(len(p["even"])), range(len(q["even"]))):
            ep, eq = set(p["even"][a]), set(q["even"][b])
            shared_p, shared_q = ep & odd(q, b), eq & odd(p, a)
            marked = sorted((x, y) for x in ep for y in eq if frozenset((x, y)) in edges)
            assert shared_p or shared_q or marked, ("missing cross-piece contact", p["name"], a, q["name"], b)
            if shared_p:
                witness = {"kind": "shared", "even_side": p["name"], "mark": min(shared_p)}
            elif shared_q:
                witness = {"kind": "shared", "even_side": q["name"], "mark": min(shared_q)}
            else:
                witness = {"kind": "marked_edge", "endpoints": list(marked[0])}
            contact_witnesses.append({"pair": [[p["name"], a], [q["name"], b]], "witness": witness})

    # Cycle rank of the actual reduced bipartite multigraph.  Distinct local
    # parities remain distinct edges between the same two graph vertices.
    vertices = {("piece", p["name"]) for p in pieces} | {("group", g["name"]) for g in groups}
    parent = {v: v for v in vertices}

    def root(v):
        while parent[v] != v:
            parent[v] = parent[parent[v]]
            v = parent[v]
        return v

    for p, g, _ in incidence:
        rp, rg = root(("piece", p)), root(("group", g))
        parent[rp] = rg
    components = len({root(v) for v in vertices})
    assert components == 1
    beta = len(incidence) - len(vertices) + components
    z_groups = []
    for g in groups:
        if group_costs[g["name"]] != 0 or len(g["marks"]) != 2:
            continue
        a, b = g["marks"]
        assert frozenset((a, b)) in edges
        if not any(a in p["colors"] and b in p["colors"] and p["colors"][a] != p["colors"][b] for p in pieces):
            z_groups.append(g["name"])
    marked_cost = sum(group_costs.values())
    marked_rank = sum(group_ranks.values())
    representatives = sum(len(p["even"]) for p in pieces)
    k = model["parameter_k"]
    assert marked_cost == model["prescribed_marked_cost"]
    assert marked_rank == 0 and not z_groups
    assert representatives == 5 + 2 * k
    assert len(incidence) == 6 + 2 * k
    assert beta == 1 + k
    assert representatives - beta - marked_rank - len(z_groups) == marked_cost // 2 + 4
    result = {
        "marked_cost": marked_cost,
        "k": k,
        "pieces": len(pieces),
        "representatives_U": representatives,
        "incidence_edges": len(incidence),
        "beta": beta,
        "marked_rank": marked_rank,
        "Z": len(z_groups),
        "contacts_checked": len(contact_witnesses),
        "U_minus_beta_rank_Z": representatives - beta - marked_rank - len(z_groups),
        "half_cost_additive_constant": representatives - beta - marked_rank - len(z_groups) - marked_cost // 2,
        "group_costs": group_costs,
    }
    if include_witnesses:
        result["incidence"] = sorted(incidence)
        result["contact_witnesses"] = contact_witnesses
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-cost", type=int, default=20)
    parser.add_argument("--example-cost", type=int, default=4)
    parser.add_argument("--table-output", type=Path)
    parser.add_argument("--example-output", type=Path)
    args = parser.parse_args()
    table = [analyze(build(e), False) for e in range(1, args.max_cost + 1)]
    example = build(args.example_cost)
    example["certificate"] = analyze(example)
    if args.table_output:
        args.table_output.write_text(json.dumps({"scope": example["scope"], "results": table}, indent=2) + "\n")
    if args.example_output:
        args.example_output.write_text(json.dumps(example, indent=2) + "\n")
    print(json.dumps({"checked_cost_range": [1, args.max_cost], "all_constants": sorted({r["half_cost_additive_constant"] for r in table}), "example": {k: v for k, v in example["certificate"].items() if k not in ("incidence", "contact_witnesses")}}, indent=2))


if __name__ == "__main__":
    main()
