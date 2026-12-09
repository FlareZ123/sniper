"""Independent finite diagnostics for Agent43's bipartite-classification audit.

No author code or certificates are imported. These checks support, and do not
replace, the analytic reconstruction of the unbounded theorem.
"""

from itertools import combinations
import json


def graph(n, edges):
    a = [0] * n
    for u, v in edges:
        assert u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def bipartite_connected(a):
    color = {0: 0}
    todo = [0]
    for u in todo:
        for v in range(len(a)):
            if a[u] >> v & 1:
                if v not in color:
                    color[v] = 1 - color[u]
                    todo.append(v)
                elif color[v] == color[u]:
                    return False
    return len(color) == len(a)


def edge(a, u, v):
    a[u] |= 1 << v
    a[v] |= 1 << u


def append_graph(a, b):
    off = len(a)
    a.extend(row << off for row in b)
    return off


def covered_masks(a):
    """Subset dynamic programming only computes closed-neighbourhood unions."""
    cov = [0] * (1 << len(a))
    for s in range(1, len(cov)):
        bit = s & -s
        v = bit.bit_length() - 1
        cov[s] = cov[s ^ bit] | a[v] | bit
    return cov


def polynomial(a, marks=()):
    required = ((1 << len(a)) - 1) ^ sum(1 << v for v in marks)
    out = [0] * (len(a) + 1)
    for s, cov in enumerate(covered_masks(a)):
        if cov & required == required:
            out[s.bit_count()] += 1
    return trim(out)


def rooted(a, root):
    out = [0, 0, 0]
    required = ((1 << len(a)) - 1) ^ (1 << root)
    for s, cov in enumerate(covered_masks(a)):
        if cov & required != required:
            continue
        state = 0 if s >> root & 1 else (1 if cov >> root & 1 else 2)
        out[state] += -1 if s.bit_count() % 2 else 1
    return tuple(out)


def trim(p):
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add(p, q):
    n = max(len(p), len(q))
    return trim([(p[i] if i < len(p) else 0) +
                 (q[i] if i < len(q) else 0) for i in range(n)])


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, u in enumerate(p):
        for j, v in enumerate(q):
            out[i + j] += u * v
    return trim(out)


def power(p, k):
    out = [1]
    for _ in range(k):
        out = mul(out, p)
    return out


def value(p, x):
    out = 0
    for c in reversed(p):
        out = out * x + c
    return out


def pair_graph(n, extra):
    a = [0] * n
    for u, v in combinations(range(n), 2):
        w = len(a)
        a.append(0)
        edge(a, u, w)
        edge(a, v, w)
    for excluded, count in enumerate(extra):
        for _ in range(count):
            w = len(a)
            a.append(0)
            for u in range(n):
                if u != excluded:
                    edge(a, u, w)
    return a


def increments(a, nmarks):
    full = (1 << len(a)) - 1
    marks = (1 << nmarks) - 1
    increments = [[0] * (len(a) + 1) for _ in range(nmarks)]
    d = [0] * (len(a) + 1)
    for s, cov in enumerate(covered_masks(a)):
        missing = full ^ cov
        if missing & ~marks:
            continue
        if missing == 0:
            d[s.bit_count()] += 1
        else:
            assert missing.bit_count() == 1
            increments[missing.bit_length() - 1][s.bit_count()] += 1
    return trim(d), list(map(trim, increments))


def host(branches, leaves):
    a = [0] * (leaves + 1)
    for v in range(1, leaves + 1):
        edge(a, 0, v)
    offsets = []
    for b, marks in branches:
        off = append_graph(a, b)
        offsets.append(off)
        for mark in marks:
            edge(a, 0, off + mark)
    return a, offsets


def main():
    x, y = [0, 1], [1, 1]
    counts = {}
    S = graph(5, [(0, 2), (0, 3), (0, 4), (1, 2), (1, 3)])
    R = graph(7, [(0, 3), (0, 4), (0, 5), (0, 6), (1, 3),
                  (1, 5), (1, 6), (2, 3), (2, 4)])
    M = graph(8, [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4),
                  (1, 5), (2, 3), (2, 6), (6, 7)])
    assert rooted(S, 4) == (-2, 1, 2)
    assert rooted(M, 7) == (2, 1, -2)
    assert rooted(R, 4) == (1, -2, -1)
    assert all(map(bipartite_connected, [S, R, M]))
    rooted_checks = 0
    for n in range(1, 6):
        pairs = list(combinations(range(n), 2))
        for bits in range(1 << len(pairs)):
            a = graph(n, [e for i, e in enumerate(pairs) if bits >> i & 1])
            if not bipartite_connected(a):
                continue
            for root in range(n):
                A, B, C = rooted(a, root)
                assert C == -A
                leaf = a + [0]
                edge(leaf, root, n)
                assert rooted(leaf, n) == (-B, A, B)
                # Direct identification of R's input 2 with the existing root.
                graft = a[:]
                mapping = {2: root}
                for j in range(len(R)):
                    if j != 2:
                        mapping[j] = len(graft)
                        graft.append(0)
                for u in range(len(R)):
                    for v in range(u + 1, len(R)):
                        if R[u] >> v & 1:
                            edge(graft, mapping[u], mapping[v])
                assert rooted(graft, mapping[4]) == (-A, 2 * A + B, A)
                for gadget, mark, Ap, Bp in [(S, 4, -2, 1), (M, 7, 2, 1)]:
                    joined = a[:]
                    off = append_graph(joined, gadget)
                    edge(joined, root, off + mark)
                    assert rooted(joined, root) == (
                        Bp * A, (Ap + Bp) * B - Ap * A, -Bp * A)
                rooted_checks += 1
    counts["rooted_inputs_all_connected_bipartite_graphs_n_le_5"] = rooted_checks

    # Exact polynomial versions of the two rooted-star formulas.
    for leaves in range(1, 7):
        a = graph(leaves + 1, [(0, v) for v in range(1, leaves + 1)])
        assert polynomial(a, [0]) == add(mul(x, power(y, leaves)), power(x, leaves))
    for k in range(1, 6):
        a = graph(k + 3, [(0, v) for v in range(1, k + 3)])
        expected = add(mul(x, power(y, k + 2)), mul(power(x, k + 1), y))
        assert polynomial(a, [1]) == expected
    counts["rooted_star_polynomial_identities"] = 11

    # N=3, e=(1,0,2), p=(0,1,1), q=(1,1,0).
    # Thus one E gadget occurs at mark 0 and one F gadget at mark 2.
    a = pair_graph(3, [1, 0, 2])
    E = graph(3, [(0, 1), (0, 2)])
    off = append_graph(a, E)
    edge(a, 0, off)
    F = graph(4, [(0, 1), (0, 2), (0, 3)])
    off = append_graph(a, F)
    edge(a, 2, off + 1)
    d, inc = increments(a, 3)
    base = mul(power(x, 2), y)
    BE, TE = power(x, 2), add(mul(x, power(y, 2)), power(x, 2))
    BF, TF = mul(x, power(y, 2)), add(mul(x, power(y, 3)), mul(power(x, 2), y))
    expected = [
        mul(mul(mul(base, y), BE), TF),
        mul(mul(base, TE), TF),
        mul(mul(mul(base, power(y, 2)), TE), BF),
    ]
    assert inc == expected
    for mask in range(8):
        ans = d
        for i in range(3):
            if mask >> i & 1:
                ans = add(ans, inc[i])
        assert polynomial(a, [i for i in range(3) if mask >> i & 1]) == ans
    counts["mixed_pair_guard_graph_order"] = len(a)
    counts["mixed_pair_guard_partial_polynomial_identities"] = 8

    # Independently reconstruct the author's explicit reversible seed at a=-4.
    a = pair_graph(4, [1, 0, 0, 0])
    d, inc = increments(a, 4)
    assert value(d, -4) == -206464
    assert [value(p, -4) for p in inc] == [-5184, 1728, 1728, 1728]
    ga, offsets = host([(a, [0, 2, 3])], 1)
    gb, _ = host([(a, [0, 1, 2, 3])], 1)
    da, ta = value(polynomial(ga), -4), value(polynomial(ga, [offsets[0]]), -4)
    db, tb = value(polynomial(gb), -4), value(polynomial(gb, [offsets[0] + i for i in [1, 2, 3]]), -4)
    assert (da, ta, db, tb) == (-1672448, -1651712, -1651712, -1672448)
    counts["reversible_minus_four_seed"] = [da, ta, db, tb]

    # Full and split-mark host identities as coefficientwise polynomial equalities.
    branches = [(graph(1, []), [0]),
                (graph(3, [(0, 1), (1, 2)]), [0]),
                (graph(4, [(0, 1), (1, 2), (2, 3), (3, 0)]), [0, 2])]
    ds = [polynomial(a) for a, _ in branches]
    ts = [polynomial(a, r) for a, r in branches]
    for leaves in range(1, 4):
        a, offsets = host(branches, leaves)
        all_t = [1]
        for p in ts:
            all_t = mul(all_t, p)
        selected_hub = mul(mul(x, power(y, leaves)), all_t)
        for mask in range(8):
            absent_hub = power(x, leaves)
            exempted = []
            for i, (_, marks) in enumerate(branches):
                absent_hub = mul(absent_hub, ts[i] if mask >> i & 1 else ds[i])
                if mask >> i & 1:
                    exempted.extend(offsets[i] + v for v in marks)
            assert polynomial(a, exempted) == add(selected_hub, absent_hub)
    counts["split_mark_host_polynomial_identities"] = 24

    # Independent finite diagnostic of the residue-field translation obstruction.
    subgroup_cases = 0
    for p in [3, 5, 7, 11, 13, 17, 19, 23]:
        groups = set()
        for g in range(1, p):
            H, v = set(), 1
            while v not in H:
                H.add(v)
                v = v * g % p
            groups.add(tuple(sorted(H)))
        for group in groups:
            H = set(group)
            if len(H) < 2:
                continue
            for t in range(2, p):
                if t in H:
                    continue
                transformed = {(u - t) * pow(1 - t, -1, p) % p for u in H}
                assert transformed != H
                subgroup_cases += 1
    counts["prime_field_affine_obstruction_cases"] = subgroup_cases
    counts["status"] = "PASS"
    print(json.dumps(counts, indent=2))


if __name__ == "__main__":
    main()
