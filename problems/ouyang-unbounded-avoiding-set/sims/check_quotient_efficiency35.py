#!/usr/bin/env python3
"""Literal witness/quotient checks for Agent35's analytic efficiency theorem.

No finite run is asserted to prove the general theorem or optimality of the
kernel maxima. Those are the analytic arguments in the accompanying note.
"""
import json


def matching(n, A, D, S):
    assert len(S) == len(set(S))
    left = {a: 0 for a in A}
    right = {d: 0 for d in D}
    counts = {s: 0 for s in S}
    for a in A:
        for s in S:
            d = (a - s) % n
            if d in D:
                left[a] += 1
                right[d] += 1
                counts[s] += 1
    assert max(left.values(), default=0) <= 1
    assert max(right.values(), default=0) <= 1
    delta = len(A) + len(D) - n
    assert delta > 0
    assert min(counts.values()) >= delta
    return delta, counts


def ternary(m):
    n = 3 ** m
    A, D = {0}, {0}
    for x in range(1, n):
        y = x
        while y % 3 == 0:
            y //= 3
        (A if y % 3 == 2 else D).add(x)
    S = [0] + [3 ** j for j in range(m)]
    return n, A, D, S


def loss(n, A, D, S, q, h, sigma):
    """Use a cyclic quotient modulo q; n/q is the kernel order."""
    assert n % q == 0
    Q = n // q
    delta, _ = matching(n, A, D, S)
    A0 = {a % q for a in A}
    D0 = {d % q for d in D}
    S0 = sorted({s % q for s in S})
    delta0, r = matching(q, A0, D0, S0)
    split = [t for t in S0 if sum(s % q == t for s in S) > 1]
    assert split == [h]
    edges = [(u, (u - h) % q) for u in sorted(A0)
             if (u - h) % q in D0]
    usedA = {u for u, _ in edges}
    usedD = {v for _, v in edges}
    fa = {u: sum(a % q == u for a in A) for u in A0}
    fd = {v: sum(d % q == v for d in D) for v in D0}
    de = [Q + sigma - fa[u] - fd[v] for u, v in edges]
    assert all(x >= 0 for x in de)
    outside = sum(Q - fa[u] for u in A0 - usedA)
    outside += sum(Q - fd[v] for v in D0 - usedD)
    lhs = delta0 * sigma - delta
    rhs = (r[h] - delta0) * (Q - sigma) + sum(de) + outside
    assert lhs == rhs
    return {"order": n, "quotient_order": q, "kernel_order": Q,
            "surplus": delta, "quotient_surplus": delta0,
            "refined_edges": r[h], "kernel_surplus": sigma,
            "pair_defects": de, "outside_loss": outside,
            "identity_both_sides": lhs}


def main():
    rows = []
    for m in range(7):
        n, A, D, S = ternary(m)
        delta, counts = matching(n, A, D, S)
        assert delta == 1
        assert n * n == 9 ** m
        row = {"targets": len(S), "order": n, "surplus": delta,
               "representations": counts, "ratio": n * n}
        if m:
            row["one_increment"] = loss(n, A, D, S, n // 3, 0, 1)
        if m >= 2:
            row["two_increment"] = loss(n, A, D, S, n // 9, 0, 1)
        rows.append(row)

    # A28's order16 outer witness and a two-target C3 inner refinement.
    U = {1, 2, 5, 9, 10, 11, 13, 14, 15}
    B = set()
    for u in U:
        fiber = {0, 1} if u == 2 else ({0, 2} if u == 15 else {0, 1, 2})
        B.update(u + 16 * v for v in fiber)
    D = {(-b) % 48 for b in B}
    S = [1, 2, 5, 33]
    full = loss(48, B, D, S, 16, 1, 1)
    assert full["surplus"] == 2 and full["identity_both_sides"] == 0
    # Delete one point from an unrefined full fiber. Its quotient support
    # survives, but the fibers are now nonuniform and the loss is strict.
    A = B - {1}
    strict = loss(48, A, D, S, 16, 1, 1)
    assert strict["surplus"] == 1
    assert strict["outside_loss"] == strict["identity_both_sides"] == 1

    print(json.dumps({"status": "PASS", "equality_families": rows,
                      "uniform_refinement": full,
                      "nonuniform_strict_loss": strict}, indent=2))


if __name__ == "__main__":
    main()
