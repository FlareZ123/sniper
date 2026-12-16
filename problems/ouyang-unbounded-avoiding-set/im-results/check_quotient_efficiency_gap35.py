#!/usr/bin/env python3
"""Literal checks for the exact sub-two quotient spectrum and its cyclic families."""
import json


def matching(n, A, D, S):
    edges = {s: [] for s in S}
    left, right = {}, {}
    for a in A:
        for s in S:
            d = (a - s) % n
            if d in D:
                assert a not in left and d not in right
                left[a] = s
                right[d] = s
                edges[s].append((a, d))
    delta = len(A) + len(D) - n
    assert delta > 0
    assert all(len(e) >= delta for e in edges.values())
    return delta, edges


def order_ten_directions():
    passing = []
    for u in range(1, 10):
        for v in range(1, 10):
            if u == v:
                continue
            P = {(a * u + b * v) % 10 for a in (-1, 0, 1)
                 for b in (-1, 0, 1)}
            if len(P) != 9:
                continue
            assert P == set(range(10)) - {5}
            assert u % 2 == v % 2 == 1
            assert {u, (-u) % 10, v, (-v) % 10} == {1, 3, 7, 9}
            units = [w for w in (1, 3, 7, 9)
                     if {0, w * u % 10, w * v % 10} == {0, 1, 3}]
            assert units
            passing.append([u, v, units[0]])
    assert (2 * 7 + 2 * 8) % 10 == 0
    return passing


def refine(n, A, D, S, h):
    delta, edges = matching(n, A, D, S)
    assert len(edges[h]) == delta
    fibersA = {a: {0, 1, 2} for a in A}
    fibersD = {d: {0, 1, 2} for d in D}
    for a, d in edges[h]:
        assert (a - d - h) % n == 0
        carry = (a - d - h) // n
        assert fibersA[a] == fibersD[d] == {0, 1, 2}
        fibersA[a] = {0, 2}
        fibersD[d] = {(y + carry) % 3 for y in (0, 1)}
    AA = {u + n * j for u in A for j in fibersA[u]}
    DD = {v + n * j for v in D for j in fibersD[v]}
    SS = sorted((set(S) - {h}) | {h, h + n})
    delta2, edges2 = matching(3 * n, AA, DD, SS)
    assert delta2 == delta and len(edges2[h]) == len(edges2[h + n]) == delta
    assert {x % n for x in AA} == A
    assert {x % n for x in DD} == D
    assert {x % n for x in SS} == set(S)
    return 3 * n, AA, DD, SS, h + n


def main():
    directions = order_ten_directions()
    n = 11
    A = {1, 2, 4, 6, 9, 10}
    D = {0, 2, 4, 5, 7, 8}
    S, h = [0, 1, 3], 3
    rows = []
    for k in range(3, 8):
        delta, edges = matching(n, A, D, S)
        assert len(S) == k and delta == 1
        assert n * n == 121 * 9 ** (k - 3)
        rows.append({"targets": k, "order": n, "surplus": delta,
                     "ratio": n * n,
                     "representations": {s: len(e) for s, e in edges.items()},
                     "minimal_anchor": h})
        if k != 7:
            n, A, D, S, h = refine(n, A, D, S, h)
    U = {1, 2, 5, 9, 10, 11, 13, 14, 15}
    n, A, D, S, h = 16, U, {(-u) % 16 for u in U}, [1, 2, 5], 1
    third = []
    for k in range(3, 8):
        delta, edges = matching(n, A, D, S)
        assert len(S) == k and delta == 2
        assert n*n == 2 * 128 * 9 ** (k-3)
        third.append({"targets":k, "order":n, "surplus":delta,
                      "ratio":n*n//delta,
                      "representations":{s:len(e) for s,e in edges.items()},
                      "minimal_anchor":h})
        if k != 7:
            n, A, D, S, h = refine(n, A, D, S, h)
    n, A, D, S, h = 4, {0, 1}, {1, 2, 3}, [0, 1], 0
    fourth = []
    for k in range(2, 8):
        delta, edges = matching(n, A, D, S)
        assert len(S) == k and delta == 1
        assert n*n == 16 * 9 ** (k-2)
        fourth.append({"targets":k, "order":n, "surplus":delta,
                       "ratio":n*n,
                       "representations":{s:len(e) for s,e in edges.items()},
                       "minimal_anchor":h})
        if k != 7:
            n, A, D, S, h = refine(n, A, D, S, h)
    c17A = {0, 2, 5, 6, 8, 9, 13, 14, 15, 16}
    c17D = {0, 1, 3, 4, 7, 9, 10, 11}
    c17delta, c17edges = matching(17, c17A, c17D, [0, 1, 3])
    assert c17delta == 1
    assert 121*121 > 2*81*81
    print(json.dumps({"status": "PASS", "order_ten_direction_pairs": directions,
                      "sharp_second_ratio_families": rows,
                      "sharp_third_ratio_families":third,
                      "sharp_fourth_ratio_families":fourth,
                      "c17_lower_witness":{
                          "A":sorted(c17A), "D":sorted(c17D),
                          "targets":[0,1,3], "surplus":c17delta,
                          "complete_edges":c17edges}}, indent=2))


if __name__ == "__main__":
    main()
