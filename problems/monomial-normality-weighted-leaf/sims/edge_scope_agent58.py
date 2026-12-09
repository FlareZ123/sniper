#!/usr/bin/env python3
"""Exact diagnostics for A58 fixed edge-scope classification.

Standard library only. Tests block classification, quotient rounding,
simultaneous palette gluing and direct ordinary-power membership.
Not a replacement for the unbounded graph proof.
"""
from itertools import combinations
from random import Random


def adjacency(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    return adj


def blocks(n, edges):
    adj = adjacency(n, edges)
    time = 0
    disc = [-1] * n
    low = [-1] * n
    stack, out = [], []

    def dfs(v, parent):
        nonlocal time
        disc[v] = low[v] = time
        time += 1
        for u in sorted(adj[v]):
            if disc[u] < 0:
                stack.append((v, u))
                dfs(u, v)
                low[v] = min(low[v], low[u])
                if low[u] >= disc[v]:
                    block = set()
                    while True:
                        e = stack.pop()
                        block.add(tuple(sorted(e)))
                        if e == (v, u):
                            break
                    out.append(block)
            elif u != parent and disc[u] < disc[v]:
                stack.append((v, u))
                low[v] = min(low[v], disc[u])

    for v in range(n):
        if disc[v] < 0:
            dfs(v, -1)
    assert not stack
    return out


def describe(n, es):
    adj = adjacency(n, es)
    vs = sorted(set().union(*map(set, es)))
    colors = {vs[0]: 0}
    todo = [vs[0]]
    bip = True
    while todo:
        v = todo.pop()
        for u in adj[v]:
            if u not in colors:
                colors[u] = 1 - colors[v]
                todo.append(u)
            elif colors[u] == colors[v]:
                bip = False
    if bip:
        return vs, adj, "bip", colors
    if all(len(adj[v]) == len(vs) - 1 for v in vs):
        return vs, adj, "clique", None
    for a, b in combinations(vs, 2):
        ps = [p for p in vs if p not in (a, b)]
        if (len(ps) >= 2 and b in adj[a] and
                all(adj[p] == {a, b} for p in ps)):
            return vs, adj, "book", (a, b)
    return vs, adj, "bad", None


def long_odd(n, es):
    adj = adjacency(n, es)

    def visit(path):
        start, v = path[0], path[-1]
        if len(path) >= 5 and len(path) % 2 and start in adj[v]:
            return True
        return any(visit(path + [u]) for u in adj[v]
                   if u > start and u not in path)

    return any(visit([v]) for v in range(n))


def caps(bs, z, k):
    if any(not 0 <= t <= k for t in z):
        return False
    for vs, adj, kind, data in bs:
        if kind == "bip":
            if any(z[u] + z[v] > k for v in vs for u in adj[v]):
                return False
        elif kind == "clique":
            if sum(z[v] for v in vs) > k:
                return False
        elif kind == "book":
            a, b = data
            if z[a] + z[b] + max(z[p] for p in vs if p not in data) > k:
                return False
        else:
            raise ValueError("not a supported block")
    return True


def lower(block, v, j, z, weights):
    vs, adj, kind, data = block
    selected = [u for u in adj[v] if weights[v, u] >= j]
    if kind == "bip":
        return max((z[u] for u in selected), default=0)
    if kind == "clique" or v not in data:
        return sum(z[u] for u in selected)
    other = data[1] if v == data[0] else data[0]
    return (z[other] if other in selected else 0) + max(
        (z[u] for u in selected if u != other), default=0)


def costs(n, bs, z, weights):
    out = []
    for v in range(n):
        incident = [B for B in bs if v in B[0]]
        R = max((r for (w, _), r in weights.items() if w == v), default=1)
        out.append(sum(max((lower(B, v, j, z, weights) for B in incident),
                           default=0) for j in range(2, R + 1)))
    return out


def canonical(block, z, k):
    vs, adj, kind, data = block
    out = {}
    if kind == "bip":
        for v in vs:
            out[v] = (set(range(z[v])) if data[v] == 0 else
                      set(range(k-z[v], k)))
    elif kind == "clique":
        offset = 0
        for v in vs:
            out[v] = set(range(offset, offset+z[v]))
            offset += z[v]
    else:
        a, b = data
        out[a] = set(range(z[a]))
        out[b] = set(range(z[a], z[a]+z[b]))
        for p in vs:
            if p not in data:
                out[p] = set(range(z[a]+z[b], z[a]+z[b]+z[p]))
    return out


def order_at(block, v, sets, k, weights):
    # Neighbor threshold unions are prefixes of this complement order.
    return sorted(set(range(k)) - sets[v],
                  key=lambda p: (-max((weights[v, u] for u in block[1][v]
                                      if p in sets[u]), default=0), p))


def make_palettes(n, bs, z, k, weights):
    assert caps(bs, z, k)
    sets, orders = {}, {}
    pending = list(bs)
    while pending:
        idx = next((i for i, B in enumerate(pending)
                    if any(v in sets for v in B[0])), 0)
        B = pending.pop(idx)
        local = canonical(B, z, k)
        shared = [v for v in B[0] if v in sets]
        assert len(shared) <= 1  # block-cut forest
        if shared:
            v = shared[0]
            source = sorted(local[v]) + order_at(B, v, local, k, weights)
            target = sorted(sets[v]) + orders[v]
            relabel = dict(zip(source, target))
            local = {u: {relabel[p] for p in P} for u, P in local.items()}
            assert local[v] == sets[v]
        for u in B[0]:
            if u not in sets:
                sets[u] = local[u]
                orders[u] = order_at(B, u, local, k, weights)
        for v in B[0]:
            for j in range(2, max((weights[v, u] for u in B[1][v]), default=1)+1):
                U = set().union(*(local[u] for u in B[1][v] if weights[v, u] >= j))
                assert U == set(orders[v][:lower(B, v, j, z, weights)])
    for v in range(n):
        sets.setdefault(v, set(range(z[v])))
    return sets


def build(n, bs, z, k, weights):
    sets = make_palettes(n, bs, z, k, weights)
    rows = []
    for i in range(k):
        row = tuple(0 if i in sets[v] else
                    max([1] + [r for (w, u), r in weights.items()
                               if w == v and i in sets[u]]) for v in range(n))
        assert valid(row, weights)
        rows.append(row)
    totals = [sum(row[v] for row in rows) for v in range(n)]
    assert totals == [k-zv+c for zv, c in zip(z, costs(n, bs, z, weights))]
    return totals


def valid(row, weights):
    return all(row[v] >= r or row[u] >= weights[u, v] or
               (row[v] > 0 and row[u] > 0) for (v, u), r in weights.items())


def least(n, bs, k, budget, weights):
    z = [0]*n
    while True:
        if not caps(bs, z, k):
            return None
        nxt = [max(zv, k-a+c) for zv, a, c in
               zip(z, budget, costs(n, bs, z, weights))]
        if nxt == z:
            return z
        z = nxt


def antichain(rows):
    out = []
    for a in sorted(set(rows), key=lambda x: (sum(x), x)):
        if not any(all(u <= v for u, v in zip(b, a)) for b in out):
            out.append(a)
    return out


def powers(n, es, weights, k):
    rows = [(0,)*n]
    for u, v in es:
        choices = []
        for g in rows:
            a, b, c = list(g), list(g), list(g)
            a[u] = max(a[u], weights[u, v])
            b[v] = max(b[v], weights[v, u])
            c[u], c[v] = max(c[u], 1), max(c[v], 1)
            choices += [tuple(a), tuple(b), tuple(c)]
        rows = antichain(choices)
    gs = rows
    for _ in range(k-1):
        rows = antichain(tuple(a+b for a, b in zip(x, y)) for x in rows for y in gs)
    return rows


def random_weights(es, rng):
    weights = {}
    for u, v in es:
        r, s = rng.randint(1, 4), rng.randint(1, 4)
        weights[u, v], weights[v, u] = r, s
    return weights


def main():
    rng = Random(5807)
    graphs, valid_graphs, roots, decisions, holes = 0, 0, 0, 0, 0
    for n in range(1, 6):
        all_es = list(combinations(range(n), 2))
        for mask in range(1 << len(all_es)):
            es = [e for i, e in enumerate(all_es) if mask >> i & 1]
            bs = [describe(n, b) for b in blocks(n, es)]
            good = all(B[2] != "bad" and not (B[2] == "clique" and len(B[0]) > 4) for B in bs)
            assert good == (not long_odd(n, es))
            graphs += 1
            if good:
                valid_graphs += 1
    # General random graph plus deliberately multi-block instances.
    for trial in range(1500):
        n = rng.randrange(1, 10)
        es = [e for e in combinations(range(n), 2) if rng.random() < 0.26]
        if trial % 5 == 0:
            # One book with an attached triangle and a bridge.
            n = 8
            es = [(0, 1)] + [(c, p) for c in (0, 1) for p in (2, 3, 4)]
            es += [(4, 5), (5, 6), (4, 6), (6, 7)]
        if trial % 11 == 0:
            n = rng.randrange(4, 8)
            es = list(combinations(range(n), 2))
        bs = [describe(n, b) for b in blocks(n, es)]
        if any(B[2] == "bad" for B in bs):
            continue
        weights = random_weights(es, rng)
        q, k = rng.randint(2, 5), rng.randint(1, 4)
        rows = []
        for _ in range(q*k):
            row = [0]*n
            for u, v in es:
                choice = rng.randrange(3)
                if choice == 2:
                    row[u], row[v] = max(row[u], 1), max(row[v], 1)
                else:
                    if choice:
                        u, v = v, u
                    row[u] = max(row[u], weights[u, v])
            assert valid(row, weights)
            rows.append(row)
        Z = [sum(row[v] == 0 for row in rows) for v in range(n)]
        a = [(sum(row[v] for row in rows)+q-1)//q for v in range(n)]
        assert caps(bs, Z, q*k)
        assert all(q*k+c <= q*av+zv for c,av,zv in zip(costs(n, bs, Z, weights),a,Z))
        z = [v//q for v in Z]
        totals = build(n, bs, z, k, weights)
        assert all(x <= y for x,y in zip(totals,a))
        roots += 1
        if n <= 6 and len(es) <= 8 and k <= 3:
            P = powers(n, es, weights, k)
            for _ in range(20):
                a = [rng.randrange(0, 4*k+1) for _ in range(n)]
                actual = any(all(x <= y for x,y in zip(p,a)) for p in P)
                z = least(n,bs,k,a,weights)
                assert actual == (z is not None)
                if z is not None:
                    assert all(x <= y for x,y in zip(build(n,bs,z,k,weights),a))
                decisions += 1
    for n in range(5, 32, 2):
        for a,b in combinations(range(n),2):
            if (b-a) % n in (1,n-1):
                continue
            d = [2 if v in (a,b) else 1 for v in range(n)]
            budget = [3 if v in (a,b) else 1 for v in range(n)]
            weights = {(u,v):d[u] for u in range(n) for v in ((u-1)%n,(u+1)%n)}
            rows = []
            for w in (a,b):
                for c in (0,1):
                    row = [0 if i != w and (i+(i<w))%2 == c else d[i] for i in range(n)]
                    assert valid(row,weights)
                    rows.append(row)
            assert [sum(row[v] for row in rows) for v in range(n)] == [2*x for x in budget]
            assert sum(b//w for b,w in zip(budget,d)) == n < 2*((n+1)//2)
            holes += 1
    print(f"PASS graphs={graphs} supported={valid_graphs} root_witnesses={roots} "
          f"ordinary_power_decisions={decisions} odd_cycle_holes={holes}")


if __name__ == "__main__":
    main()
