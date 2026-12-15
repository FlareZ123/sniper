"""Corrected independent graph witness for Agent71's 9|13 low-cut audit.

The graph-only check is standalone; the optional profile check imports the
exact Agent109 modules at dcd5c6890da655660e0c3984af6f4dd100e1c547.
It does not rerun or claim the full order-22 certificate.
"""
from argparse import ArgumentParser
from itertools import combinations

A = tuple(range(9))
B = tuple(range(9, 22))
V = A + B


def construct():
    edges = set(combinations(range(1, 9), 2))
    edges.update((0, v) for v in range(1, 7))
    missing = {tuple(sorted((9 + i, 9 + (i + step) % 13)))
               for i in range(13) for step in (1, 2)}
    missing.add((9, 15))
    assert len(missing) == 27
    edges.update(set(combinations(B, 2)) - missing)
    edges.update(((7, 9), (8, 15)))
    return edges


def lean_edge(u, v):
    """Independent transcription of Cap22WitnessOrganizer.edge."""
    if u == v:
        return False
    if u < 9 and v < 9:
        return ((u != 0 and v != 0) or (u == 0 and v <= 6)
                or (v == 0 and u <= 6))
    if u >= 9 and v >= 9:
        return (abs(u - v) not in (1, 2, 11, 12)
                and (min(u, v), max(u, v)) != (9, 15))
    return (min(u, v), max(u, v)) in ((7, 9), (8, 15))


def minimum_internal_cut(shore, edges):
    local = {v: i for i, v in enumerate(shore)}
    pairs = [(local[u], local[v]) for u, v in edges
             if u in local and v in local]
    return min(sum(bool(mask & (1 << u)) != bool(mask & (1 << v))
                   for u, v in pairs)
               for mask in range(1, (1 << len(shore)) - 1))


def check_graph():
    edges = construct()
    assert len(edges) == 87
    assert all(lean_edge(u, v) == (tuple(sorted((u, v))) in edges)
               for u in V for v in V)
    assert [sum(v in e for e in edges) for v in V] == [6] + [8] * 21
    cross = {e for e in edges if e[0] in A and e[1] in B}
    assert cross == {(7, 9), (8, 15)}
    # Any cut splitting a shore has at least that shore's internal minimum
    # cut, hence >2. The only other nontrivial cuts are A|B and B|A.
    a_cut = minimum_internal_cut(A, edges)
    b_cut = minimum_internal_cut(B, edges)
    assert a_cut == 6 and b_cut == 7
    # This proves the graph is connected and its unique unordered minimum
    # cut is 9|13, without enumerating all 2^22 global vertex subsets.
    print(f"PASS: 87 edges; genuine degrees (6,8^21); shore minima {a_cut},{b_cut}; unique 9|13 minimum cut 2")
    return edges


def check_profiles(edges):
    from cap22_profiles109 import profiles
    from cut2_analytic109 import pair, cap_target

    def cross_degree(v):
        shore = A if v in A else B
        return sum(v in e and not all(w in shore for w in e) for e in edges)

    rooted = sorted(A[1:], key=lambda v: (-cross_degree(v), -(tuple(sorted((0, v))) in edges)))
    free = sorted(B, key=lambda v: -cross_degree(v))
    bs_a = tuple(cross_degree(v) for v in rooted)
    flags = tuple(int((0, v) in edges) for v in rooted)
    bs_b = tuple(cross_degree(v) for v in free)
    pa = [x for x in profiles(9, 6, 2, 9) if x.b0 == 0 and x.bs == bs_a and x.flags == flags]
    pb = [x for x in profiles(13, 0, 2, 9) if x.bs == bs_b and x.flags == (0,) * 13]
    assert len(pa) == len(pb) == 1, (len(pa), len(pb), bs_a, flags, bs_b)
    bound = pair(pa[0], pb[0])
    target = cap_target(22, 6)
    assert bound is not None and bound < target, (bound, target)
    print("PASS: exact 9|13 profile is included; strict rational margin", target - bound)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--graph-only", action="store_true")
    args = parser.parse_args()
    edges = check_graph()
    if not args.graph_only:
        check_profiles(edges)
