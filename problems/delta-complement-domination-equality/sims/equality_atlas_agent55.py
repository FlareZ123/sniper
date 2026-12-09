#!/usr/bin/env python3
"""Exact diagnostic: all NetworkX atlas graphs of orders 3..7."""
from itertools import combinations
import networkx as nx

def numbers(G):
    n = len(G)
    masks = [sum(1 << j for j in G[i]) for i in range(n)]
    full = (1 << n) - 1
    roman, total = n, n + 1
    # A set S of 2 labels determines the cheapest remaining labels:
    # all vertices outside S and N(S) must be 1; others may be 0.
    for S in range(1 << n):
        union, z = 0, S
        while z:
            bit = z & -z
            z ^= bit
            union |= masks[bit.bit_length() - 1]
        if union == full:
            total = min(total, S.bit_count())
        roman = min(roman, 2*S.bit_count() + (full & ~(union | S)).bit_count())
    return roman, total

def test(G):
    n = len(G)
    classes = {}
    for v, d in G.degree():
        classes.setdefault(d, []).append(v)
    B = G.copy()
    cross = any(G.degree(u) != G.degree(v) for u, v in G.edges())
    for C in classes.values():
        for u, v in combinations(C, 2):
            if B.has_edge(u, v):
                B.remove_edge(u, v)
            else:
                B.add_edge(u, v)
    a, t = numbers(G)
    b, u = numbers(B)
    k = len(classes)
    s1 = sum(len(C) == 1 for C in classes.values())
    s2 = sum(len(C) == 2 for C in classes.values())
    def match_or_complement(C):
        H = G.subgraph(C)
        return len(C) % 2 == 0 and (
            all(H.degree(v) == 1 for v in C) or
            all(H.degree(v) == len(C)-2 for v in C))
    def roman_local(C):
        H = G.subgraph(C)
        return (len(C) <= 2 or match_or_complement(C) or
                (len(C) == 5 and nx.is_connected(H) and
                 all(H.degree(v) == 2 for v in C)))
    bound = n + 3*k - 2*s1 - s2
    assert a+b <= bound
    eqR = a+b == bound
    assert eqR == (not cross and all(map(roman_local, classes.values())))
    defined = t <= n and u <= n
    eqT = defined and t+u == n+2*k-s1
    if defined:
        assert t+u <= n+2*k-s1
        assert eqT == (not cross and all(
            len(C) >= 4 and match_or_complement(C) for C in classes.values()))
    return eqR, defined, eqT

def main():
    stats = {}
    for G in nx.graph_atlas_g():
        if len(G) < 3:
            continue
        G = nx.convert_node_labels_to_integers(G)
        row = stats.setdefault(len(G), [0, 0, 0, 0])
        row[0] += 1
        for i, x in enumerate(test(G), 1):
            row[i] += x
    assert stats == {3:[4,1,1,0],4:[11,3,6,2],5:[34,3,18,0],
                     6:[156,6,111,2],7:[1044,5,824,0]}
    print("order: [graphs, Roman equalities, total defined, total equalities]")
    print(stats)
    print("PASS", sum(row[0] for row in stats.values()), "graphs")
if __name__ == "__main__":
    main()
