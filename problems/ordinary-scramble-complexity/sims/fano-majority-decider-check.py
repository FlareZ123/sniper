#!/usr/bin/env python3
"""Exact finite corroboration of the Fano majority-decider obstruction.

No numerical optimization or third-party packages. The unbounded-m proof is
in the accompanying manuscript. The full simple graph is built for m=2;
patterns are checked on its original-vertex graph (private path helpers can
only subdivide existing within-block connections or become isolated leaves).
"""
from itertools import combinations, product

P = tuple(range(1, 8))
LINES = tuple(sorted({tuple(sorted((p, q, p ^ q)))
                      for p, q in combinations(P, 2)}))
M = 2
K = 14 * M
T = 12 * M + 1
assert len(LINES) == 7
assert all(sum(p in l for l in LINES) == 3 for p in P)
assert all(sum(p in l and q in l for l in LINES) == 1
           for p, q in combinations(P, 2))
assert all(len(set(a) & set(b)) == 1 for a, b in combinations(LINES, 2))

# Any five majority lines include four lines avoiding the intersection
# of the two omitted lines. Each point belongs to at most two of those four.
for chosen in combinations(LINES, 5):
    omitted = [l for l in LINES if l not in chosen]
    p, = set(omitted[0]) & set(omitted[1])
    four = [l for l in chosen if p not in l]
    assert len(four) == 4
    assert all(sum(x in l for l in four) <= 2 for x in P)

centers = {p: ('c', p) for p in P}
ports = {(p, q, j): ('v', p, q, j) for p in P for q in P if p != q
         for j in range(M)}
block = {v: p for p, v in centers.items()}
block.update({v: p for (p, q, j), v in ports.items()})
base = {v: set() for v in block}

def add(g, a, b):
    assert a != b
    g.setdefault(a, set()).add(b)
    g.setdefault(b, set()).add(a)

def group(p, l):
    return {ports[p, q, j] for q in l if q != p for j in range(M)}

for l in LINES:
    for p in l:
        for a, b in combinations(group(p, l), 2):
            add(base, a, b)
for p, q in combinations(P, 2):
    for j in range(M):
        add(base, ports[p, q, j], ports[q, p, j])
for (p, q, j), v in ports.items():
    add(base, centers[p], v)

full = {v: set(neigh) for v, neigh in base.items()}
for (p, q, j), v in ports.items():
    for s in range(K - 1):
        u = ('h', p, q, j, s)
        block[u] = p
        add(full, centers[p], u)
        add(full, u, v)
    helpers = {('h', p, q, j, s) for s in range(K-1)}
    assert v in full[centers[p]]
    assert all(full[u] == {centers[p], v} for u in helpers)

edges = [(a, b) for a, neigh in full.items() for b in neigh if a < b]
cut_checks = 0
for r in range(1, 7):
    for side in combinations(P, r):
        side = set(side)
        assert sum((block[a] in side) != (block[b] in side)
                   for a, b in edges) == M*r*(7-r) < T
        cut_checks += 1

def components(g, deleted=(), restrict=None):
    left = (set(g) if restrict is None else set(restrict)) - set(deleted)
    while left:
        root = left.pop()
        comp = {root}
        todo = [root]
        while todo:
            v = todo.pop()
            new = g[v] & left
            left -= new
            comp |= new
            todo.extend(new)
        yield comp

# Each line's egg family has hitting number exactly 2m. Exhaust the local
# deletion sets of size < 2m; this is corroboration, not the general proof.
local_checks = 0
for l in LINES:
    S = set().union(*(group(p, l) for p in l))
    for r in range(2*M):
        for H in combinations(sorted(S), r):
            cc = list(components(base, H, S))
            assert len(cc) == 1 and {block[v] for v in cc[0]} == set(l)
            local_checks += 1
    H = group(l[0], l)
    assert all({block[v] for v in C} != set(l)
               for C in components(base, H, S))

# A strict-majority point: deleting its originals leaves only isolated
# helpers in that point-block. Everything else avoids that block.
for p in P:
    H = {centers[p]} | {v for (x, _, _), v in ports.items() if x == p}
    assert len(H) <= 12*M
    for C in components(full, H):
        if any(block[v] == p for v in C):
            assert len(C) == 1 and next(iter(C))[0] == 'h'

# Check all combinatorial majority-line sets of size <=4 and every choice
# of a light pair in each. No numerical weights needed: each residual
# component lies in a prescribed light group. Also check the cases in
# which all three pairs of a sole majority line are majority.
patterns = 0

def check_pattern(major, choices):
    H = set(centers.values())
    allowed = []
    for l in LINES:
        if l not in major:
            allowed.append(set(l))
            continue
        idx = major.index(l)
        isolate = choices[idx]
        if isolate is None:
            parts = [{p} for p in l]
        else:
            parts = [{isolate}, set(l)-{isolate}]
        allowed.extend(parts)
        part = {p: i for i, S in enumerate(parts) for p in S}
        for p, q in combinations(l, 2):
            if part[p] != part[q]:
                H.update(ports[p, q, j] for j in range(M))
    assert len(H) <= 12*M
    for C in components(base, H):
        support = {block[v] for v in C}
        assert any(support <= S for S in allowed)

for r in range(5):
    for major in combinations(LINES, r):
        for choices in product(*major):
            check_pattern(major, choices)
            patterns += 1
for l in LINES:
    check_pattern((l,), (None,))
    patterns += 1

# Tree decomposition: central bag of centers, seven attached line bags,
# and one leaf bag for each private helper. Check edge coverage.
root = set(centers.values())
linebags = {l: root | set().union(*(group(p, l) for p in l)) for l in LINES}
assert max(map(len, linebags.values())) - 1 == 7 + 6*M - 1 < T
for a, b in edges:
    if a[0] == 'h' or b[0] == 'h':
        helper = a if a[0] == 'h' else b
        _, p, q, j, _ = helper
        leaf = {helper, centers[p], ports[p,q,j]}
        assert a in leaf and b in leaf
        assert any(leaf-{helper} <= B for B in linebags.values())
    else:
        assert any({a,b} <= B for B in linebags.values())

print(f'Fano q=2, m={M}, order >= {K}, majority order <= {12*M}')
print(f'Full simple graph: {len(full)} vertices, {len(edges)} edges; tw <= {7+6*M-1}')
print(f'Exact checks: {cut_checks} oriented block cuts, {local_checks} local deletion sets, {patterns} light-group patterns, 7 heavy-point cases')
print('PASS')
