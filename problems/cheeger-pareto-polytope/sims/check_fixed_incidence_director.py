#!/usr/bin/env python3
"""Exact corroboration of the sharp h<=1 Cheeger equality construction.

Standard library only.  The default cases are every 1<=s<=6 and 1<=m<=2s,
plus four larger nondivisor examples.  The checker builds the literal simple
graph, checks all four tight sets, and minimizes the boundary over EVERY
whole-root-bundle selection by exact dynamic programming.  It also checks
every atom-path selection's integer-scaled discrepancy bound by a separate
path DP.  Arbitrary vertex cuts and the universal lower bound are proved in
the accompanying manuscript; this finite replay is not a substitute.
"""

import argparse
import itertools
import json
import math
from collections import deque
from pathlib import Path


PAIRS = tuple(itertools.combinations(range(4), 2))


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def convolve(left, right):
    """Min-plus convolution; None means an unattainable selected order."""
    out = [None] * (len(left) + len(right) - 1)
    finite_right = [(j, value) for j, value in enumerate(right)
                    if value is not None]
    for i, a in enumerate(left):
        if a is None:
            continue
        for j, b in finite_right:
            value = a + b
            if out[i+j] is None or value < out[i+j]:
                out[i+j] = value
    return out


def atom_orders(s, m):
    g = math.gcd(m, 2*s)
    ell, total = m//g, 2*s//g
    orders = [(j*total)//ell - ((j-1)*total)//ell
              for j in range(1, ell+1)]
    require(all(q >= 1 for q in orders), "empty star atom")
    require(sum(orders) == total, "wrong Q-component order")
    prefix = 0
    for j in range(ell+1):
        if j:
            prefix += orders[j-1]
        error = ell*prefix - j*total
        require(-ell < error <= 0, "prefix rounding bound")
        if j in (0, ell):
            require(error == 0, "nonzero endpoint prefix error")
    return g, ell, total, orders


def discrepancy_check(orders, total, ell):
    """Every selection, grouped by (last bit,count,order), exact integers."""
    states = {(None, 0, 0): 0}
    for q in orders:
        next_states = {}
        for (previous, count, weight), crossings in states.items():
            for bit in (0, 1):
                key = (bit, count+bit, weight+bit*q)
                value = crossings + int(previous is not None and previous != bit)
                if key not in next_states or value < next_states[key]:
                    next_states[key] = value
        states = next_states
    for (last, count, weight), crossings in states.items():
        error = abs(ell*weight-total*count)
        # |F_j| <= (ell-1)/ell gives this stronger finite bound.
        require(error <= (ell-1)*crossings, "path discrepancy inequality")
        # h=ell/total <=1: internal path crossings pay h*|Delta|.
        require(error <= total*crossings, "scaled h-discrepancy inequality")
    return len(states)


def component_cut_table(orders, selected_anchors):
    """A root path with the same three outside anchors at every root.

    A root with bit x has intercell boundary
        selected_anchors + x*(3-2*selected_anchors).
    The only dependence on the previous root is the path-edge xor.
    """
    states = {(None, 0): 0}
    d = selected_anchors
    for q in orders:
        next_states = {}
        for (previous, weight), cost in states.items():
            for bit in (0, 1):
                key = (bit, weight+bit*q)
                value = (cost+d+bit*(3-2*d)
                         + int(previous is not None and previous != bit))
                if key not in next_states or value < next_states[key]:
                    next_states[key] = value
        states = next_states
    out = [None] * (sum(orders)+1)
    for (last, weight), cost in states.items():
        if out[weight] is None or cost < out[weight]:
            out[weight] = cost
    return out


def root_cut_check(s, m, g, orders):
    """Exact DP over all 2^(6m+5) selections, with no root enumeration."""
    class_tables = {}
    for d in range(4):
        component = component_cut_table(orders, d)
        table = [0]
        for _ in range(g):
            table = convolve(table, component)
        require(len(table) == 2*s+1, "Q-cell DP order")
        class_tables[d] = table

    checked = 0
    hub_checked = 0
    min_nonempty_margin = None
    min_hub_margin = None
    n = 30*s
    for anchor_mask in range(32):
        p = [(anchor_mask >> i) & 1 for i in range(4)]
        z = (anchor_mask >> 4) & 1
        fixed_weight = 4*s*sum(p)+2*s*z
        table = [0]
        for i, j in PAIRS:
            table = convolve(table, class_tables[p[i]+p[j]+z])
        require(len(table) == 12*s+1, "six-cell DP order")
        for q_weight, cut in enumerate(table):
            if cut is None:
                continue
            weight = fixed_weight+q_weight
            require(0 <= weight <= n, "root selection order outside graph")
            margin = 2*s*cut-m*min(weight, n-weight)
            require(margin >= 0,
                    f"expansion fails: s={s},m={m},anchors={anchor_mask},"
                    f"weight={weight},cut={cut},margin={margin}")
            checked += 1
            if 0 < weight < n:
                min_nonempty_margin = (margin if min_nonempty_margin is None
                                       else min(min_nonempty_margin, margin))
            if z and weight <= 15*s:
                hub_margin = cut-6*m
                require(hub_margin >= 0,
                        f"hub feasibility fails: s={s},m={m},"
                        f"anchors={anchor_mask},weight={weight},cut={cut}")
                hub_checked += 1
                min_hub_margin = (hub_margin if min_hub_margin is None
                                  else min(min_hub_margin, hub_margin))
    return {
        "anchor_masks": 32,
        "root_bundles": 6*m+5,
        "root_selections_covered": 1 << (6*m+5),
        "attainable_anchor_order_pairs": checked,
        "hub_anchor_order_pairs": hub_checked,
        "minimum_nonempty_scaled_expansion_margin": min_nonempty_margin,
        "minimum_hub_margin": min_hub_margin,
    }


def literal_graph_check(s, m, g, orders):
    edges = set()
    cells = {}
    bundles = []
    vertex_count = 0

    def add_edge(a, b):
        require(a != b, "loop")
        edge = tuple(sorted((a, b)))
        require(edge not in edges, "parallel/repeated edge")
        edges.add(edge)

    def star(order, cell):
        nonlocal vertex_count
        require(order >= 1, "empty star")
        vertices = list(range(vertex_count, vertex_count+order))
        vertex_count += order
        root = vertices[0]
        for vertex in vertices[1:]:
            add_edge(root, vertex)
        cells.setdefault(cell, set()).update(vertices)
        bundles.append((root, set(vertices)))
        return root

    p_roots = [star(4*s, ("P", i)) for i in range(4)]
    hub = star(2*s, ("H",))
    for i, j in PAIRS:
        for _ in range(g):
            roots = [star(q, ("Q", i, j)) for q in orders]
            for left, right in zip(roots, roots[1:]):
                add_edge(left, right)
            for root in roots:
                add_edge(root, p_roots[i])
                add_edge(root, p_roots[j])
                add_edge(root, hub)

    n = 30*s
    expected_edges = n+18*m-6*g-5
    require(vertex_count == n, "literal vertex count")
    require(len(edges) == expected_edges, "literal edge count")
    require(len(bundles) == 6*m+5, "literal bundle count")
    owner = {}
    root_set = {root for root, vertices in bundles}
    for bid, (root, vertices) in enumerate(bundles):
        for vertex in vertices:
            require(vertex not in owner, "overlapping bundles")
            owner[vertex] = bid
    require(len(owner) == n, "bundles do not cover graph")
    for a, b in edges:
        if owner[a] != owner[b]:
            require(a in root_set and b in root_set, "nonroot external incidence")
        else:
            root = bundles[owner[a]][0]
            require(a == root or b == root, "nonstar internal bundle edge")

    adjacency = [[] for _ in range(n)]
    for a, b in edges:
        adjacency[a].append(b)
        adjacency[b].append(a)
    reached = {0}
    queue = deque([0])
    while queue:
        for other in adjacency[queue.popleft()]:
            if other not in reached:
                reached.add(other)
                queue.append(other)
    require(len(reached) == n, "literal graph disconnected")

    def boundary(vertices):
        return sum((a in vertices) != (b in vertices) for a, b in edges)

    all_tight = set()
    tight_data = []
    for i in range(4):
        selected = cells[("P", i)] | cells[("H",)]
        for j in range(4):
            if i != j:
                selected = selected | cells[("Q", min(i, j), max(i, j))]
        require(len(selected) == 12*s, "literal tight-set size")
        cut = boundary(selected)
        require(cut == 6*m, "literal tight-set boundary")
        require(hub in selected, "tight set misses mass support")
        all_tight.update(selected)
        tight_data.append({"size": len(selected), "boundary": cut, "mass": 6*m})
    require(len(all_tight) == n, "tight sets do not cover all vertices")

    # Check the literal cell incidence counts, independently of the builder.
    cell_of = {}
    for cell, vertices in cells.items():
        for vertex in vertices:
            cell_of[vertex] = cell
    incidence = {}
    for a, b in edges:
        first, second = cell_of[a], cell_of[b]
        if first != second:
            key = frozenset((first, second))
            incidence[key] = incidence.get(key, 0)+1
    expected = {}
    for i, j in PAIRS:
        for adjacent in (("P", i), ("P", j), ("H",)):
            expected[frozenset((("Q", i, j), adjacent))] = m
    require(incidence == expected, "wrong literal intercell incidence pattern")

    return {"vertices": n, "edges": len(edges), "simple": True,
            "connected": True, "tight_sets": tight_data}


def check_case(s, m):
    require(s >= 1 and 1 <= m <= 2*s, "require s>=1 and 1<=m<=2s")
    g, ell, total, orders = atom_orders(s, m)
    return {
        "s": s, "m": m, "gcd": g, "h": f"{m}/{2*s}",
        "components_per_Q": g, "atoms_per_component": ell,
        "atom_orders": orders,
        "discrepancy_states_checked": discrepancy_check(orders, total, ell),
        "literal_graph": literal_graph_check(s, m, g, orders),
        "root_cut_dp": root_cut_check(s, m, g, orders),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", action="append", metavar="S,M",
                        help="check this pair instead of the default family; repeatable")
    parser.add_argument("--json-output", type=Path,
                        help="write the complete exact replay report here")
    args = parser.parse_args()
    cases = ([tuple(map(int, item.split(","))) for item in args.case]
             if args.case else
             [(s, m) for s in range(1, 7) for m in range(1, 2*s+1)]
             + [(7, 9), (10, 13), (13, 17), (25, 37)])
    require(all(len(case) == 2 for case in cases), "each --case must be S,M")
    reports = [check_case(s, m) for s, m in cases]
    summary = {
        "status": "PASS",
        "cases": len(reports),
        "anchor_masks": sum(r["root_cut_dp"]["anchor_masks"] for r in reports),
        "attainable_anchor_order_pairs": sum(
            r["root_cut_dp"]["attainable_anchor_order_pairs"] for r in reports),
        "hub_anchor_order_pairs": sum(
            r["root_cut_dp"]["hub_anchor_order_pairs"] for r in reports),
        "discrepancy_states_checked": sum(r["discrepancy_states_checked"] for r in reports),
        "literal_tight_sets": 4*len(reports),
        "largest_literal_graph_order": max(r["literal_graph"]["vertices"] for r in reports),
        "largest_root_bundle_count": max(r["root_cut_dp"]["root_bundles"] for r in reports),
        "scope": "finite literal graphs and every root-bundle selection; "
                 "arbitrary vertex cuts and general theorem proved analytically",
    }
    if args.json_output:
        args.json_output.write_text(json.dumps({"summary": summary, "cases": reports},
                                               indent=2)+"\n")
    print(json.dumps(summary, sort_keys=True))


if __name__ == "__main__":
    main()
