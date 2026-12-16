#!/usr/bin/env python3
"""Exhaustive small-family test of the branch-separable marked-wedge extraction.

The experiment is finite evidence only. It enumerates odd cycle lengths 3,5,7,
all non-p attachment vertices on the outer cycle, and bridge lengths 1,2.
Every shortest path is checked to be unique before its bearing tree is used.
"""
import itertools
from collections import defaultdict, Counter

import networkx as nx


def add_path(graph, u, v, length, tag):
    if length == 1:
        graph.add_edge(u, v)
        return
    prev = u
    for i in range(length - 1):
        node = (tag, i)
        graph.add_node(node)
        graph.add_edge(prev, node)
        prev = node
    graph.add_edge(prev, v)


def build_wedge(m, n, ell, q, bridge_inner, bridge_satellite):
    p = ("o", 0)
    outer = [("o", i) for i in range(m)]
    inner = [("i", i) for i in range(n)]
    satellite = [("s", i) for i in range(ell)]

    g1 = nx.Graph()
    g1.add_nodes_from(outer + inner)
    for i in range(m):
        g1.add_edge(outer[i], outer[(i + 1) % m])
    for i in range(n):
        g1.add_edge(inner[i], inner[(i + 1) % n])
    add_path(g1, outer[q], inner[0], bridge_inner,
             ("inner-bridge", m, n, ell, q, bridge_inner, bridge_satellite))

    g2 = nx.Graph()
    g2.add_node(p)
    g2.add_nodes_from(satellite)
    for i in range(ell):
        g2.add_edge(satellite[i], satellite[(i + 1) % ell])
    add_path(g2, p, satellite[0], bridge_satellite,
             ("satellite-bridge", m, n, ell, q, bridge_inner, bridge_satellite))

    return nx.compose(g1, g2), p, g1, g2


def bearing_tree(graph, root):
    tree = nx.Graph()
    tree.add_nodes_from(graph.nodes)
    for v in graph.nodes:
        if v == root:
            continue
        paths = list(nx.all_shortest_paths(graph, root, v))
        if len(paths) != 1:
            raise AssertionError(f"non-unique geodesic: {root} -> {v}")
        tree.add_edge(paths[0][-2], v)
    return tree


def canon(tree, v, parent, marked=None):
    children = [canon(tree, w, v, marked)
                for w in tree.neighbors(v) if w != parent]
    children.sort()
    mark = "P" if v == marked else ""
    return "(" + mark + "".join(children) + ")"


def p_card(graph, root, p):
    tree = bearing_tree(graph, root)
    if root == p:
        branches = sorted(canon(tree, x, p) for x in tree.neighbors(p))
        return {"root": True, "degree": len(branches), "branches": branches}
    path = nx.shortest_path(tree, p, root)
    marked_child = path[1]
    marked = canon(tree, marked_child, p, root)
    unmarked = sorted(canon(tree, x, p) for x in tree.neighbors(p)
                      if x != marked_child)
    return {"root": False, "degree": tree.degree(p),
            "marked": marked, "unmarked": unmarked}


def local_deck(graph, p):
    return {r: p_card(graph, r, p) for r in graph.nodes}


def erase_one(xs, x):
    ys = list(xs)
    ys.remove(x)
    return sorted(ys)


def erase_two(xs, x, y):
    return erase_one(erase_one(xs, x), y)


def check_extraction(graph, p, g1, g2):
    global_cards = local_deck(graph, p)
    cards1 = local_deck(g1, p)
    cards2 = local_deck(g2, p)
    root_branches = global_cards[p]["branches"]

    # At least the two antipodes cause p-degree drop. Extra drop cards can
    # occur when a nested attachment is rooted at an antipodal vertex.
    drops = [r for r, card in global_cards.items()
             if r != p and card["degree"] == 2]
    if len(drops) < 2:
        return False, "too-few-drop-cards", None
    satellite_candidates = []
    for r in drops:
        card = global_cards[r]
        if len(card["unmarked"]) != 1:
            return False, "wrong-drop-card-shape", None
        satellite_candidates.append(card["unmarked"][0])
    if len(set(satellite_candidates)) != 1:
        return False, "drop-cards-disagree", None

    c = satellite_candidates[0]
    arms = erase_one(root_branches, c)
    if len(arms) != 2:
        return False, "root-card-split-failed", None
    a, b = arms
    separated = c not in (a, b)

    if erase_one(root_branches, c) != cards1[p]["branches"]:
        return False, "inner-root-card-mismatch", separated
    if erase_two(root_branches, a, b) != cards2[p]["branches"]:
        return False, "satellite-root-card-mismatch", separated

    for r in graph.nodes:
        if r == p:
            continue
        card = global_cards[r]
        if r in g1:
            if c not in card["unmarked"]:
                return False, "inner-card-not-signaled", separated
            local = {"root": False, "degree": card["degree"] - 1,
                     "marked": card["marked"],
                     "unmarked": erase_one(card["unmarked"], c)}
            if local != cards1[r]:
                return False, "inner-card-extraction-mismatch", separated
        elif r in g2:
            if c in card["unmarked"]:
                return False, "satellite-card-falsely-signaled", separated
            local = {"root": False, "degree": card["degree"] - 2,
                     "marked": card["marked"],
                     "unmarked": erase_two(card["unmarked"], a, b)}
            if local != cards2[r]:
                return False, "satellite-card-extraction-mismatch", separated
        else:
            return False, "vertex-not-in-either-component", separated
    return True, "ok", separated


def deck_code(graph, p):
    return tuple(sorted(canon(bearing_tree(graph, r), r, None, p)
                        for r in graph.nodes))


def rooted_isomorphic(g1, p1, g2, p2):
    h1, h2 = g1.copy(), g2.copy()
    nx.set_node_attributes(h1, False, "is_root")
    nx.set_node_attributes(h2, False, "is_root")
    h1.nodes[p1]["is_root"] = True
    h2.nodes[p2]["is_root"] = True
    matcher = nx.algorithms.isomorphism.GraphMatcher(
        h1, h2, node_match=lambda x, y: x["is_root"] == y["is_root"])
    return matcher.is_isomorphic()


def main():
    lengths = (3, 5, 7)
    bridge_lengths = (1, 2)
    records = []
    separated_failures = []
    checks = Counter()

    for m, n, ell in itertools.product(lengths, repeat=3):
        for q in range(1, m):
            for b1, b2 in itertools.product(bridge_lengths, repeat=2):
                graph, p, g1, g2 = build_wedge(m, n, ell, q, b1, b2)
                if max(dict(graph.degree()).values()) > 3:
                    continue
                ok, reason, separated = check_extraction(graph, p, g1, g2)
                checks[(reason, separated)] += 1
                if separated and not ok:
                    separated_failures.append((m, n, ell, q, b1, b2, reason))
                records.append((graph, p, (m, n, ell, q, b1, b2),
                                separated, deck_code(graph, p)))

    by_deck = defaultdict(list)
    for record in records:
        by_deck[record[-1]].append(record)
    collisions = []
    for group in by_deck.values():
        representatives = []
        for record in group:
            if not any(rooted_isomorphic(record[0], record[1], other[0], other[1])
                       for other in representatives):
                representatives.append(record)
        if len(representatives) > 1:
            collisions.append(representatives)

    assert len(records) == 432, len(records)
    assert not separated_failures, separated_failures[:10]
    assert not collisions, [[record[2] for record in group]
                            for group in collisions[:5]]

    print("parameterized graphs:", len(records))
    print("distinct marked-deck classes:", len(by_deck))
    print("nonisomorphic marked-deck collisions:", len(collisions))
    print("extraction checks:", dict(checks))
    print("branch-collision examples:",
          sum(not record[3] for record in records))


if __name__ == "__main__":
    main()
