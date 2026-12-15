#!/usr/bin/env python3
"""Exact verifier for a frozen 9-set in a U5-free transitive substitution."""
from itertools import combinations, permutations

# Child tournament H on vertices 0,...,5.
H_ARCS = {
    (0, 2), (1, 0), (1, 2), (2, 3), (2, 4),
    (3, 0), (3, 1), (4, 0), (4, 1), (4, 3),
    (5, 0), (5, 1), (5, 2), (5, 3), (5, 4),
}


def make_out(n, arcs):
    out = [0] * n
    for u, v in arcs:
        out[u] |= 1 << v
    return out


def arc(out, u, v):
    return bool((out[u] >> v) & 1)


def transitive(out, vertices):
    for a, b, c in combinations(vertices, 3):
        if (arc(out, a, b) and arc(out, b, c) and arc(out, c, a)) or (
            arc(out, a, c) and arc(out, c, b) and arc(out, b, a)
        ):
            return False
    return True


def u5_out():
    # U5 is obtained from the regular cyclic T5 by reversing 0 -> 1.
    arcs = {(i, j) for i in range(5) for j in range(5)
            if i != j and (j - i) % 5 in (1, 2)}
    arcs.remove((0, 1))
    arcs.add((1, 0))
    return make_out(5, arcs)


def is_u5_induced(out, vertices):
    target = u5_out()
    verts = tuple(vertices)
    for p in permutations(range(5)):
        if all(arc(out, verts[p[i]], verts[p[j]]) == arc(target, i, j)
               for i in range(5) for j in range(5) if i != j):
            return True
    return False


def legal_slides(out, state):
    state = frozenset(state)
    result = []
    for u in state:
        for v in range(len(out)):
            if v not in state and arc(out, u, v):
                nxt = frozenset((state - {u}) | {v})
                if transitive(out, nxt):
                    result.append((u, v, nxt))
    return result


def main():
    h_out = make_out(6, H_ARCS)
    assert len(H_ARCS) == 15
    assert all(arc(h_out, u, v) != arc(h_out, v, u)
               for u in range(6) for v in range(u + 1, 6))

    h5 = [s for s in combinations(range(6), 5) if transitive(h_out, s)]
    assert h5 == [(0, 1, 3, 4, 5)]
    assert all(not is_u5_induced(h_out, s) for s in combinations(range(6), 5))

    bad4 = frozenset((2, 3, 4, 5))
    assert transitive(h_out, bad4)
    assert not any(transitive(h_out, bad4 | {v})
                   for v in set(range(6)) - bad4)
    assert legal_slides(h_out, bad4) == []

    # Parent P is the transitive sum J -> A -> B, with J a singleton
    # and A,B independent copies of H.
    def p_arc(u, v):
        if u == 0:
            return v != 0
        if v == 0:
            return False
        block_u = 0 if 1 <= u <= 6 else 1
        block_v = 0 if 1 <= v <= 6 else 1
        if block_u != block_v:
            return block_u < block_v
        lu = u - 1 if block_u == 0 else u - 7
        lv = v - 1 if block_v == 0 else v - 7
        return arc(h_out, lu, lv)

    p_arcs = {(u, v) for u in range(13) for v in range(13)
              if u != v and p_arc(u, v)}
    p_out = make_out(13, p_arcs)
    assert len(p_arcs) == 78

    # U5 is prime, so any 5-set meeting multiple substitution blocks has
    # a nontrivial homogeneous block intersection. Also run the direct
    # 1287-subset isomorphism oracle.
    assert all(not is_u5_induced(p_out, s) for s in combinations(range(13), 5))

    frozen = frozenset((0, 3, 4, 5, 6, 9, 10, 11, 12))
    alternate = frozenset((1, 2, 4, 5, 6, 9, 10, 11, 12))
    assert len(frozen) == len(alternate) == 9 and frozen != alternate
    assert transitive(p_out, frozen) and transitive(p_out, alternate)
    assert legal_slides(p_out, frozen) == []

    rank9 = [frozenset(s) for s in combinations(range(13), 9)
             if transitive(p_out, s)]
    assert len(rank9) == 95
    assert frozen in rank9 and alternate in rank9
    alpha = max(r for r in range(14)
                if any(transitive(p_out, s)
                       for s in combinations(range(13), r)))
    assert alpha == 11

    print("PASS: child H is U5-free, alpha(H)=5, and bad4={2,3,4,5} is slide-frozen/nonextendible")
    print("PASS: parent J -> H -> H is U5-free, alpha(P)=11")
    print("PASS: exactly 95 transitive 9-sets; frozen rank-9 state has outdegree 0")
    print("PASS: distinct transitive 9-set exists; R_9(P) is not strongly connected")


if __name__ == "__main__":
    main()
