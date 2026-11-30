#!/usr/bin/env python3
"""Exhaustively classify TF pairs with union support 2, 3, or 4 on four vertices."""
from collections import Counter, defaultdict
from itertools import combinations, permutations


def support(p):
    return {i for i, image in enumerate(p) if i != image}


def graph_neighborhoods(n, edge_mask, edges):
    adj = [set() for _ in range(n)]
    for bit, (u, v) in enumerate(edges):
        if edge_mask & (1 << bit):
            adj[u].add(v)
            adj[v].add(u)
    return adj


def is_tf_pair(n, edge_mask, edges, alpha, beta):
    edge_set = {edge for bit, edge in enumerate(edges) if edge_mask & (1 << bit)}
    for u in range(n):
        for v in range(n):
            lhs = u != v and tuple(sorted((u, v))) in edge_set
            x, y = alpha[u], beta[v]
            rhs = x != y and tuple(sorted((x, y))) in edge_set
            if lhs != rhs:
                return False
    return True


def orbit_sizes(support_set, alpha, beta):
    unseen = set(support_set)
    sizes = []
    while unseen:
        start = min(unseen)
        orbit = {start}
        todo = [start]
        while todo:
            x = todo.pop()
            for p in (alpha, beta):
                y = p[x]
                if y not in orbit:
                    orbit.add(y)
                    todo.append(y)
        unseen -= orbit
        sizes.append(len(orbit))
    return tuple(sorted(sizes))


def is_transposition_on_support(p, support_set):
    return len(support(p)) == 2 and support(p) <= support_set


def is_perfect_matching(n, edge_mask, edges):
    adj = graph_neighborhoods(n, edge_mask, edges)
    return all(len(neighbors) == 1 for neighbors in adj)


def main():
    n = 4
    edges = list(combinations(range(n), 2))
    perms = list(permutations(range(n)))
    counts = defaultdict(lambda: {"tf": 0, "reduced": []})

    for alpha in perms:
        for beta in perms:
            if alpha == beta:
                continue
            moved = support(alpha) | support(beta)
            s = len(moved)
            if s not in (2, 3, 4):
                continue
            for edge_mask in range(1 << len(edges)):
                if not is_tf_pair(n, edge_mask, edges, alpha, beta):
                    continue
                counts[s]["tf"] += 1
                adj = graph_neighborhoods(n, edge_mask, edges)
                if len({frozenset(x) for x in adj}) == n:
                    counts[s]["reduced"].append(
                        (alpha, beta, edge_mask, orbit_sizes(moved, alpha, beta))
                    )

    for s in (2, 3, 4):
        print(
            f"support={s}: non-diagonal TF records={counts[s]['tf']}, "
            f"reduced records={len(counts[s]['reduced'])}"
        )

    assert len(counts[2]["reduced"]) == 0
    assert len(counts[3]["reduced"]) == 0

    records4 = counts[4]["reduced"]
    orbit_counts = Counter(record[3] for record in records4)
    print(f"support=4 reduced orbit-partition counts={dict(sorted(orbit_counts.items()))}")
    assert orbit_counts == Counter({(2, 2): 12, (4,): 36})

    two_orbit_records = [r for r in records4 if r[3] == (2, 2)]
    for alpha, beta, edge_mask, orbit in two_orbit_records:
        moved = support(alpha) | support(beta)
        assert is_transposition_on_support(alpha, moved)
        assert is_transposition_on_support(beta, moved)
        assert support(alpha).isdisjoint(support(beta))
        assert is_perfect_matching(4, edge_mask, edges)

    print("PASS: no reduced non-diagonal TF pair has support 2 or 3;")
    print("      support 4 with orbit partition 2+2 consists of disjoint transpositions and a perfect-matching internal graph.")


if __name__ == "__main__":
    main()
