#!/usr/bin/env python3
"""Construct the logarithmic reservoir cycles on abstract hub layers.
Each layer has disjoint nonempty puncture blocks; adjacent layers share t.
The tree edges stand for actual single-hub-label changes in the theorem.
Standard library only. Diagnostics check all states and all cycle edges.
"""
from itertools import product
from random import Random
from collections import defaultdict


def mask(S):
    return sum(1 << i for i in S)


def gray(S, z=0):
    S = list(S)
    return [z ^ mask(S[j] for j in range(len(S)) if (i ^ (i >> 1)) >> j & 1)
            for i in range(1 << len(S))]


def snake(paths):
    p = [0]
    for q in paths:
        p = [x | y for i, y in enumerate(q) for x in (p if i % 2 == 0 else p[::-1])]
    return p


def edges(C):
    return list(zip(C, C[1:] + C[:1]))


def add_cycle(adj, C):
    assert len(C) >= 4 and len(C) == len(set(C))
    for u, v in edges(C):
        adj[u].add(v)
        adj[v].add(u)


def splice(adj, a, b, c, d):
    assert b in adj[a] and d in adj[c]
    for u, v in ((a, b), (c, d)):
        adj[u].remove(v)
        adj[v].remove(u)
    for u, v in ((a, c), (b, d)):
        adj[u].add(v)
        adj[v].add(u)


def read_cycle(adj):
    assert all(len(N) == 2 for N in adj.values())
    start = next(iter(adj))
    p, prev, cur = [], None, start
    while True:
        p.append(cur)
        nxt = next(v for v in adj[cur] if v != prev)
        if nxt == start:
            break
        prev, cur = cur, nxt
        assert len(p) < len(adj)
    assert len(p) == len(adj) and len(set(p)) == len(p)
    return p


def local_cycle(n, blocks, t, M, requests):
    used = set().union(*blocks)
    F = set(range(n)) - used
    P = sorted(M & F)
    R = sorted(F - set(P))
    assert len(R) >= 2
    pm, rm = mask(P), mask(R)
    z = t & rm
    # Each request specifies a distinct marker fibre and a residual edge at z.
    req = {((t ^ u) & pm): q for u, q in requests}
    assert len(req) == len(requests)
    assert all(q in R for q in req.values())
    r = R[0]
    base = gray(R, z)
    if len(R) == 2:
        bridges = [(a, b) for a, b in edges(base) if z not in (a, b)][:2]
    else:
        bridges = [(a, b) for a, b in edges(base)
                   if a ^ b == 1 << r and z not in (a, b)][:2]
    assert len(bridges) == 2
    adj = defaultdict(set)
    mp = gray(P)
    for p in mp:
        q = req.get(p, r)
        if q == r or len(R) == 2:
            C = base
        else:
            C = gray([r, q] + [j for j in R if j not in (r, q)], z ^ (1 << r))
        add_cycle(adj, [p | x for x in C])
    for i, (p, p2) in enumerate(zip(mp, mp[1:])):
        a, b = bridges[i % 2]
        splice(adj, p | a, p | b, p2 | a, p2 | b)
    C = read_cycle(adj)
    wanted = {frozenset(((t ^ u) & mask(F), (t ^ u ^ (1 << q)) & mask(F)))
              for u, q in requests}
    assert wanted <= {frozenset(e) for e in edges(C)}
    sp = [e for e in edges(C) if frozenset(e) not in wanted][:2]
    assert len(sp) == 2
    pp = snake([gray(sorted(B))[1:] for B in blocks])
    adj = defaultdict(set)
    for x in pp:
        add_cycle(adj, [x | y for y in C])
    for i, (x, y) in enumerate(zip(pp, pp[1:])):
        a, b = sp[i % 2]
        splice(adj, x | a, x | b, y | a, y | b)
    C = read_cycle(adj)
    assert all(t ^ u ^ (1 << q) in adj[t ^ u] for u, q in requests)
    return C


def stitch(n, layers, parents, t, M, Q):
    F = [set(range(n)) - set().union(*B) for B in layers]
    requests = [[] for _ in layers]
    joins = []
    for v, a in enumerate(parents, 1):
        common = F[a] & F[v]
        forbidden = {u for u, _ in requests[a]}
        u = next(u for u in gray(sorted(M & common)) if u not in forbidden)
        q = min(Q & common)
        requests[a].append((u, q))
        requests[v].append((u, q))
        joins.append((a, v, t ^ u, t ^ u ^ (1 << q)))
    adj = defaultdict(set)
    for a, B in enumerate(layers):
        assert all(t & mask(b) for b in B)
        add_cycle(adj, [(a, x) for x in local_cycle(n, B, t, M, requests[a])])
    for a, v, x, y in joins:
        splice(adj, (a, x), (a, y), (v, x), (v, y))
    C = read_cycle(adj)
    expected = {(a, x) for a, B in enumerate(layers) for x in range(1 << n)
                if all(x & mask(b) for b in B)}
    assert set(C) == expected
    allowed = {frozenset((a, v)) for v, a in enumerate(parents, 1)}
    assert all((a == b and (x ^ y).bit_count() == 1) or
               (x == y and frozenset((a, b)) in allowed)
               for (a, x), (b, y) in edges(C))
    return len(C)


def test():
    rng = Random(240212)
    cases = states = max_degree = 0
    for h, d, trials in [(1, 1, 20), (1, 2, 20), (1, 3, 20), (1, 5, 20),
                         (1, 9, 12), (1, 20, 6), (2, 2, 5), (2, 5, 3)]:
        m = (d - 1).bit_length() + 2 * h
        M, Q = set(range(m)), set(range(m, m + 2*h + 1))
        for trial in range(trials):
            # Star-shaped DFS incidence exercises the full degree bound.
            # Alternating trials add two non-reservoir constrained bits.
            n = len(M | Q) + 2 * (trial % 2)
            t = rng.randrange(1 << n)
            layers = []
            for a in range(d + 1):
                b = rng.sample(sorted(M | Q), rng.randrange(h+1))
                b += list(range(len(M | Q), n))
                rng.shuffle(b)
                blocks = []
                while b:
                    j = rng.randrange(1, len(b)+1)
                    block, b = set(b[:j]), b[j:]
                    if not t & mask(block):
                        t |= 1 << min(block)
                    blocks.append(block)
                layers.append(blocks)
            states += stitch(n, layers, [0]*d, t, M, Q)
            cases += 1
            max_degree = max(max_degree, d)
    # Non-star tree exercises splices at layers with an existing parent request.
    for _ in range(15):
        n, M, Q = 8, set(range(5)), set(range(5, 8))
        parents = [0, 0, 0, 1, 1, 2, 2, 3, 3, 4]
        layers = [[{rng.randrange(n)}] if rng.randrange(2) else [] for _ in range(len(parents)+1)]
        states += stitch(n, layers, parents, (1 << n)-1, M, Q)
        cases += 1
    print(dict(cases=cases, states=states, max_degree=max_degree, status='PASS'))


def test_actual_hubs():
    rng = Random(54124)
    cases = states = tuples = 0
    for k in range(2, 6):
        d = k + 1
        m = (d - 1).bit_length() + 2
        n = m + 3
        M, Q = set(range(m)), set(range(m, n))
        for trial in range(3):
            # The direct cycle ensures all hubs are mutually reachable.
            # Every leaf is targeted and returns internally to hub zero.
            labels = [{(a + 1) % k} for a in range(k)]
            for i in range(n):
                labels[rng.randrange(k)].add(k + i)
            if trial % 2:
                labels[rng.randrange(k)].add(-1)
            labels = [sorted(L) for L in labels]
            B = {}
            for a in product(*labels):
                # Extract the cycles of the all-zero functional digraph.
                parent = list(a) + [0]*n
                done, blocks, empty = set(), [], False
                for start in range(k+n):
                    path, pos, v = [], {}, start
                    while v != -1 and v not in done and v not in pos:
                        pos[v] = len(path)
                        path.append(v)
                        v = parent[v]
                    if v in pos:
                        block = {w-k for w in path[pos[v]:] if w >= k}
                        if not block:
                            empty = True
                        else:
                            blocks.append(block)
                    done.update(path)
                # Literal parent-chain verification, without the block model.
                for x in range(1 << n):
                    p = list(a) + [-1 if x >> i & 1 else 0 for i in range(n)]
                    valid = True
                    for start in range(k+n):
                        seen, v = set(), start
                        while v != -1 and v not in seen:
                            seen.add(v)
                            v = p[v]
                        if v != -1:
                            valid = False
                            break
                    assert valid == (not empty and all(x & mask(b) for b in blocks))
                if not empty:
                    B[a] = blocks
            # Genuine DFS on single-hub-coordinate flips, not an arbitrary tree.
            order, parents, seen = [], [], set()
            def dfs(a, parent=None):
                i = len(order)
                order.append(a)
                seen.add(a)
                if parent is not None:
                    parents.append(parent)
                for c in range(k):
                    for v in labels[c]:
                        b = a[:c] + (v,) + a[c+1:]
                        if b in B and b not in seen:
                            dfs(b, i)
            dfs(next(iter(B)))
            assert len(order) == len(B)
            deg = [0]*len(order)
            for i, j in enumerate(parents, 1):
                deg[i] += 1
                deg[j] += 1
            assert max(deg) <= d
            states += stitch(n, [B[a] for a in order], parents, (1 << n)-1, M, Q)
            tuples += len(B)
            cases += 1
    print(dict(actual_sccs=cases, layers=tuples, states=states, status='PASS'))


if __name__ == '__main__':
    test()
    test_actual_hubs()
