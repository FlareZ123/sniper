#!/usr/bin/env python3
"""Exact small-instance checks for the cycle-sibling bearing-deck families.

The manuscript gives the all-order proof. This script checks, for small odd
cycle lengths, connectedness, maximum degree, geodeticity (unique BFS parent
from every root), equality of rooted bearing-tree decks, and the predicted
isomorphism-orbit counts under the dihedral/reflection actions.
"""
from collections import deque
from itertools import combinations, product


def add_edge(adj, u, v):
    adj[u].add(v)
    adj[v].add(u)


def build_unmarked(L, bits):
    """Cycle C_L with a 3-vertex claw/triangle module at every cycle site."""
    assert L >= 5 and L % 2 == 1 and len(bits) == L
    adj = [set() for _ in range(4 * L)]
    for i in range(L):
        r, a, b, c = 4 * i, 4 * i + 1, 4 * i + 2, 4 * i + 3
        add_edge(adj, r, 4 * ((i + 1) % L))
        add_edge(adj, r, a)
        add_edge(adj, a, b)
        add_edge(adj, a, c)
        if bits[i]:
            add_edge(adj, b, c)
    return adj


def build_marked(L, orientation, tail):
    """One unique path marker at site 0; one triangle in each pair {i,L-i}."""
    assert L >= 5 and L % 2 == 1
    h = (L - 1) // 2
    assert len(orientation) == h and tail >= 0
    bits = [0] * L
    for d, bit in enumerate(orientation, 1):
        bits[d] = bit
        bits[L - d] = 1 - bit
    adj = [set() for _ in range(4 * L + tail)]
    for i in range(L):
        r, a, b, c = 4 * i, 4 * i + 1, 4 * i + 2, 4 * i + 3
        add_edge(adj, r, 4 * ((i + 1) % L))
        add_edge(adj, r, a)
        if i == 0:
            # Marker path r_0-a_0-b_0-c_0-... of length 3+tail.
            add_edge(adj, a, b)
            add_edge(adj, b, c)
        else:
            add_edge(adj, a, b)
            add_edge(adj, a, c)
            if bits[i]:
                add_edge(adj, b, c)
    previous = 3
    for j in range(tail):
        nxt = 4 * L + j
        add_edge(adj, previous, nxt)
        previous = nxt
    return adj


def rooted_bearing_tree_code(adj, root):
    """Canonical rooted-tree code; reject if root has a nonunique geodesic."""
    n = len(adj)
    distance = [-1] * n
    children = [[] for _ in range(n)]
    queue = deque([root])
    distance[root] = 0
    while queue:
        u = queue.popleft()
        for v in adj[u]:
            if distance[v] < 0:
                distance[v] = distance[u] + 1
                children[u].append(v)
                queue.append(v)
            elif distance[v] == distance[u] + 1:
                raise AssertionError((root, u, v, "multiple shortest-path parents"))
    if any(d < 0 for d in distance):
        raise AssertionError("graph is disconnected")

    def encode(v):
        return tuple(sorted(encode(w) for w in children[v]))

    return encode(root)


def bearing_deck(adj):
    return tuple(sorted(rooted_bearing_tree_code(adj, v) for v in range(len(adj))))


def check_graph(adj):
    if max(map(len, adj)) > 3:
        raise AssertionError("maximum degree exceeds 3")
    # Calling the rooted code from every root checks connectedness and
    # uniqueness of all shortest paths, i.e. geodeticity.
    return bearing_deck(adj)


def dihedral_canonical(word):
    L = len(word)
    return min(
        tuple(word[(sign * i + shift) % L] for i in range(L))
        for sign in (1, -1)
        for shift in range(L)
    )


def check_unmarked(L):
    k = L // 2
    decks = set()
    bracelets = set()
    for ones in combinations(range(L), k):
        chosen = set(ones)
        bits = tuple(int(i in chosen) for i in range(L))
        decks.add(check_graph(build_unmarked(L, bits)))
        bracelets.add(dihedral_canonical(bits))
    if len(decks) != 1:
        raise AssertionError(f"unmarked L={L}: got {len(decks)} decks")
    return len(list(combinations(range(L), k))), len(bracelets)


def check_marked(L, tail):
    h = (L - 1) // 2
    decks = set()
    reflection_orbits = set()
    for orientation in product((0, 1), repeat=h):
        decks.add(check_graph(build_marked(L, orientation, tail)))
        reflected = tuple(1 - bit for bit in orientation)
        reflection_orbits.add(min(orientation, reflected))
    expected = 2 ** (h - 1)
    if len(decks) != 1 or len(reflection_orbits) != expected:
        raise AssertionError(
            f"marked L={L}, tail={tail}: decks={len(decks)}, "
            f"orbits={len(reflection_orbits)}, expected={expected}"
        )
    return 2 ** h, len(reflection_orbits)


def main():
    for L in (5, 7, 9, 11, 13):
        colorings, bracelets = check_unmarked(L)
        print(f"unmarked L={L}: weight={L//2}, colorings={colorings}, "
              f"same_deck=YES, dihedral_isomorphism_classes={bracelets}")
        for tail in range(8):
            patterns, classes = check_marked(L, tail)
            print(f"marked L={L}, tail={tail}: patterns={patterns}, "
                  f"same_deck=YES, reflection_isomorphism_classes={classes}")


if __name__ == "__main__":
    main()
