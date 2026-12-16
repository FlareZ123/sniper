#!/usr/bin/env python3
"""Exact finite checks for rooted_quota_forest.md; Python standard library only.

Checks the graphic/partition criterion against independent subset enumeration,
then produces literal distinct-label pairings for every compatible coloring and
every constrained base on K4 with one unconstrained root. Additional odd-wheel
and simple-cactus fixtures exercise the new nonbipartite theorem. No finite
computation is offered as a proof of the unbounded graph theorem.
"""
import hashlib
import itertools
import json
from collections import deque


class DSU:
    def __init__(self, n):
        self.p = list(range(n))

    def find(self, a):
        while a != self.p[a]:
            a = self.p[a]
        return a

    def join(self, a, b):
        a, b = self.find(a), self.find(b)
        if a == b:
            return False
        self.p[a] = b
        return True


def forest_bases(n, edges, roots):
    """Exhaustive graph-only bases, independent of color capacities."""
    roots = set(roots)
    assert roots
    root = min(roots)
    need = n - len(roots)
    out = []
    for subset in itertools.combinations(range(len(edges)), need):
        d = DSU(n)
        for r in roots:
            d.join(root, r)
        if not all(d.join(*edges[e]) for e in subset):
            continue
        assert all(d.find(v) == d.find(root) for v in range(n))
        out.append(subset)
    return out


def rooted_partitions(n, roots):
    """All partitions after root contraction, by restricted growth strings."""
    roots = set(roots)
    vertices = [v for v in range(n) if v not in roots]

    def rec(labels, top):
        if len(labels) == len(vertices):
            groups = [0] * n
            for v, a in zip(vertices, labels):
                groups[v] = a
            yield groups, top
            return
        for a in range(top + 2):
            yield from rec(labels + [a], max(top, a))

    yield from rec([], 0)


def crossing_counts(edges, colors, groups):
    return tuple(sum(colors[e] == i and groups[u] != groups[v]
                     for e, (u, v) in enumerate(edges)) for i in range(3))


def criterion(edges, colors, quotas, partitions):
    for groups, q in partitions:
        cross = crossing_counts(edges, colors, groups)
        if sum(min(x, e) for x, e in zip(quotas, cross)) < q:
            return False
    return True


def color_counts(colors):
    return tuple(colors.count(i) for i in range(3))


def quota_data(colors, pool):
    c = color_counts(colors)
    r = tuple(sum(a % 3 == i for a in pool) for i in range(3))
    assert max(r) - min(r) <= 1
    assert len(pool) == 2 * len(colors)
    if (sum(colors) - sum(pool)) % 3:
        return None
    X = min(r[(2 * i) % 3] + c[i] for i in range(3))
    nums = tuple(2 * c[i] + X - r[(2 * i) % 3] for i in range(3))
    assert all(a % 3 == 0 for a in nums)
    x = tuple(a // 3 for a in nums)
    assert sum(x) == X
    assert all(0 <= x[i] <= c[i] for i in range(3))
    assert all(3 * x[i] >= 2 * c[i] - 1 for i in range(3))
    assert any(3 * x[i] >= 2 * c[i] for i in range(3))
    return c, r, x


def choose_basis(bases, colors, quotas):
    for basis in bases:
        bc = tuple(sum(colors[e] == i for e in basis) for i in range(3))
        if all(a <= b for a, b in zip(bc, quotas)):
            return basis
    return None


def three_cut(n, edges, roots):
    S = [v for v in range(n) if v not in set(roots)]
    for mask in range(1, 1 << len(S)):
        U = {v for j, v in enumerate(S) if mask >> j & 1}
        cut = sum((u in U) != (v in U) for u, v in edges)
        if cut < 3:
            return False
    return True


def literal_pairing(n, edges, roots, colors, pool, quotas, basis, z):
    """Construct signs bottom-up, then biject physical labels to residue slots."""
    roots = set(roots)
    basis = set(basis)
    mixed = set(basis)
    for i, cap in enumerate(quotas):
        needed = cap - sum(colors[e] == i for e in mixed)
        for e, color in enumerate(colors):
            if needed and color == i and e not in mixed:
                mixed.add(e)
                needed -= 1
        assert needed == 0
    signs = {e: 1 for e in mixed - basis}
    values = list(z)
    for e, (u, v) in enumerate(edges):
        values[u] += 2 * colors[e]
        values[v] += 2 * colors[e]
        if e in signs:
            values[u] += signs[e]
            values[v] -= signs[e]
    adj = [[] for _ in range(n)]
    for e in basis:
        u, v = edges[e]
        adj[u].append((v, e))
        adj[v].append((u, e))
    parent = {r: None for r in roots}
    todo = deque(sorted(roots))
    order = []
    while todo:
        u = todo.popleft()
        for v, e in adj[u]:
            if v not in parent:
                parent[v] = (u, e)
                todo.append(v)
                order.append(v)
    assert len(parent) == n
    for v in reversed(order):
        _, e = parent[v]
        u0, v0 = edges[e]
        for sign in (-1, 1):
            contribution = sign if v == u0 else -sign
            if (values[v] + contribution) % 3:
                signs[e] = sign
                values[u0] += sign
                values[v0] -= sign
                break
        else:
            raise AssertionError('Both parent signs forbidden')
    assert all(values[v] % 3 for v in range(n) if v not in roots)
    available = [[a for a in pool if a % 3 == j] for j in range(3)]
    physical = []
    for e, (u, v) in enumerate(edges):
        sign = signs.get(e, 0)
        a = (2 * colors[e] + sign) % 3
        b = (2 * colors[e] - sign) % 3
        physical.append((available[a].pop(), available[b].pop()))
    assert all(not a for a in available)
    assert sorted(a for pair in physical for a in pair) == sorted(pool)
    sums = list(z)
    for e, ((u, v), (a, b)) in enumerate(zip(edges, physical)):
        assert (a + b) % 3 == colors[e]
        sums[u] += a
        sums[v] += b
    assert all(sums[v] % 3 for v in range(n) if v not in roots)
    return physical


def main():
    digest = hashlib.sha256()
    n = 4
    edges = list(itertools.combinations(range(n), 2))
    roots = [0]
    S = [1, 2, 3]
    bases = forest_bases(n, edges, roots)
    partitions = list(rooted_partitions(n, roots))
    assert len(bases) == 16 and len(partitions) == 15
    assert three_cut(n, edges, roots)
    pool = list(range(1, 2 * len(edges) + 1))
    criteria = compatible = assignments = 0
    for colors in itertools.product(range(3), repeat=len(edges)):
        counts = color_counts(colors)
        for caps in itertools.product(*(range(c + 1) for c in counts)):
            found = choose_basis(bases, colors, caps) is not None
            assert found == criterion(edges, colors, caps, partitions)
            criteria += 1
        data = quota_data(colors, pool)
        if data is None:
            continue
        compatible += 1
        _, _, quotas = data
        basis = choose_basis(bases, colors, quotas)
        assert basis is not None
        for base in itertools.product(range(3), repeat=len(S)):
            z = [0] + list(base)
            physical = literal_pairing(n, edges, roots, colors, pool, quotas, basis, z)
            digest.update(json.dumps([colors, base, physical], separators=(',', ':')).encode())
            assignments += 1

    extras = []
    for rim in (5, 7):
        n = rim + 1
        edges = [(i, 1 + i % rim) for i in range(1, rim + 1)]
        edges += [(0, i) for i in range(1, rim + 1)]
        extras.append((f'odd-wheel-{rim}', n, edges, [0]))
    extras.append(('two-odd-cycles', 6,
                   [(1, 2), (2, 3), (3, 1), (3, 4), (4, 5), (5, 3),
                    (0, 1), (0, 2), (0, 4), (0, 5)], [0]))
    extra_assignments = 0
    fixture_reports = []
    for name, n, edges, roots in extras:
        assert three_cut(n, edges, roots)
        bases = forest_bases(n, edges, roots)
        pool = list(range(1, 2 * len(edges) + 1))
        for mode in range(6):
            colors = [(e * (1 + mode % 2) + e // (mode + 1) + mode) % 3
                      for e in range(len(edges))]
            colors[-1] = (sum(pool) - sum(colors[:-1])) % 3
            _, _, quotas = quota_data(colors, pool)
            basis = choose_basis(bases, colors, quotas)
            assert basis is not None
            for base in itertools.product(range(3), repeat=n - len(roots)):
                physical = literal_pairing(n, edges, roots, colors, pool, quotas, basis, [0] + list(base))
                digest.update(json.dumps([name, mode, base, physical], separators=(',', ':')).encode())
                extra_assignments += 1
        fixture_reports.append(dict(name=name, vertices=n, edges=len(edges), rooted_forests=len(bases)))

    # Sharp counterexample to replacing cut>=3 by cut>=2 in the FOREST route.
    sharp_edges = []
    block_reps = [0]
    groups = [0]
    for i in range(5):
        block = list(range(1 + 4 * i, 5 + 4 * i))
        block_reps.append(block[0])
        sharp_edges += list(itertools.combinations(block, 2))
        groups += [i + 1] * 4
    sharp_edges += list(zip(block_reps, block_reps[1:] + block_reps[:1]))
    sharp_colors = [1] * 30 + [0] * 6
    pool = list(range(1, 73))
    c, r, x = quota_data(sharp_colors, pool)
    assert c == (6, 30, 0) and r == (24, 24, 24) and x == (4, 20, 0)
    cross = crossing_counts(sharp_edges, sharp_colors, groups)
    assert cross == (6, 0, 0)
    assert sum(min(a, b) for a, b in zip(x, cross)) == 4 < 5
    assert all(sum(v in e for e in sharp_edges) >= 3 for v in range(1, 21))
    # Connected and no bridge implies every proper nonempty vertex cut has >=2 edges.
    for deleted in range(len(sharp_edges)):
        d = DSU(21)
        for j, (u, v) in enumerate(sharp_edges):
            if j != deleted:
                d.join(u, v)
        assert len({d.find(v) for v in range(21)}) == 1

    report = dict(
        status='PASS',
        scope='finite literal checks; unbounded theorem uses matroid intersection',
        k4_all_color_capacity_cases=criteria,
        k4_compatible_target_colorings=compatible,
        k4_all_base_literal_assignments=assignments,
        additional_all_base_literal_assignments=extra_assignments,
        fixtures=fixture_reports,
        cut_two_forest_obstruction=dict(vertices=21, edges=36, counts=c, residues=r,
                                       quotas=x, partition_nonroot_parts=5, crossing_capacity=4),
        deterministic_assignment_sha256=digest.hexdigest())
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
