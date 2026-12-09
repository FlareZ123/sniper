"""Exact schedule and finite capture diagnostics for adaptive block retirement."""
from collections import defaultdict
from itertools import combinations
import random
import networkx as nx
from block_capacity_agent13 import Build, base, check_base, check_amplification


def plan(b, c, tau, requests):
    T = b * c
    S = c * c - c + 1
    assert b >= c + 1 and b >= 3
    assert len(requests) <= c and len(set(requests)) == len(requests)
    assert all(tau < j <= tau + T and j > S for j in requests)
    slots = {}
    left = [c] * b
    # Vertex 0 is the designated reservoir (the terminal exit in a child).
    for i, j in enumerate(range(tau + 1, min(tau + T, S) + 1)):
        v = 1 + i % (b - 1)
        slots[j] = v
        left[v] -= 1
    for j in requests:
        assert j not in slots
        slots[j] = 0
        left[0] -= 1
    assert min(left) >= 0
    remaining = iter(v for v in range(b) for _ in range(left[v]))
    for j in range(tau + 1, tau + T + 1):
        if j not in slots:
            slots[j] = next(remaining)
    assert next(remaining, None) is None
    times = [[j for j in range(tau + 1, tau + T + 1) if slots[j] == v]
             for v in range(b)]
    assert all(len(js) == c for js in times)
    for js in times:
        assert all(j >= c * (i + 1) - (c - 1) for i, j in enumerate(js))
    # Each selection at j creates a terminal child at j. Assign the child's
    # incoming requests before any of those children are constructed.
    calls = {}
    horizon = max(0, S - tau)
    for js in times:
        done = 0
        for j in js:
            end = min(horizon, done + c, j - tau)
            assert end >= done
            calls[j] = tuple(tau + T + s for s in range(done + 1, end + 1))
            assert all(j < k <= j + T for k in calls[j])
            done = end
        assert done == horizon
    return slots, calls


def check_schedules():
    count = 0
    rng = random.Random(4013)
    for c in range(1, 21):
        for b in range(max(3, c + 1), max(3, c + 1) + 4):
            T = b * c
            S = c * c - c + 1
            L = T + S
            for tau in sorted({0, 1, S // 2, S, S + 1, T, L - 1, L}):
                available = list(range(max(tau + 1, T + 1), min(tau + T, L) + 1))
                req = rng.sample(available, min(c, len(available)))
                slots, calls = plan(b, c, tau, req)
                for j, r in calls.items():
                    if r:
                        child, _ = plan(b, c, j, r)
                        assert all(child[k] == 0 for k in r)
                count += 1
    return count


def check_abstract(b, c):
    T = b * c
    L = T + c * c - c + 1
    # One representative base block; follow only children requested by a
    # retiring block. A requested child is assigned its complete own schedule;
    # all remaining service obligations are recursively checked on its children.
    pending = [(0, ())]
    seen = set()
    count = 0
    while pending:
        tau, req = pending.pop()
        if (tau, req) in seen:
            continue
        seen.add((tau, req))
        slots, calls = plan(b, c, tau, req)
        for j, r in calls.items():
            if j <= L and (r or j < L - T):
                pending.append((j, r))
        count += 1
    return count


def amplify_adaptive(b, delta, h, blocks, states, rank, round_no):
    """The actual complete-cell amplification with any dominating port set."""
    z = Build(nx.complete_graph(b))
    n = rank + 1
    c = delta - b
    cells, sockets, info = [], [], []
    newstates = []

    def block(requests=(), reservoir=0):
        p = z.block()
        # State order puts designated reservoir first. For terminal blocks,
        # this is vertex 1, not the root-entry vertex 0.
        order = (p[reservoir],) + tuple(v for i, v in enumerate(p) if i != reservoir)
        slots, calls = plan(b, c, round_no, requests)
        newstates.append((order, slots, calls))
        return p

    for _ in range(n):
        path = [block() for _ in range(n)]
        for i in range(n - 1):
            z.g.add_edge(path[i][1], path[i + 1][0])
        cells.append(set().union(*map(set, path)))
        sockets.append([p[2] for p in path])
    for i in range(n):
        for j in range(i + 1, n):
            z.g.add_edge(sockets[i][j], sockets[j][i + 1])
    for i in range(n):
        start = len(z.g)
        copied = z.copy(h, blocks)
        trans = {u: v for old, new in zip(blocks, copied) for u, v in zip(old, new)}
        core = set(trans.values())
        ports = []
        reqs = []
        for order, slots, calls in states:
            newstates.append((tuple(trans[v] for v in order), slots, calls))
            if round_no in slots:
                ports.append(trans[order[slots[round_no]]])
                reqs.append(calls[round_no])
        assert all(z.g.degree(v) < delta for v in ports)
        assert core <= set(ports) | {u for v in ports for u in z.g[v]}
        depth = (len(ports) - 1).bit_length()
        leaves = [format(j, f'0{depth}b') if depth else '' for j in range(len(ports))]
        leaf_requests = dict(zip(leaves, reqs))
        prefixes = sorted({w[:k] for w in leaves for k in range(depth + 1)},
                          key=lambda w: (len(w), w))
        tree = {w: block(leaf_requests[w], 1) if w in leaf_requests else block()
                for w in prefixes}
        z.g.add_edge(sockets[i][0], tree[''][0])
        for w in prefixes[1:]:
            z.g.add_edge(tree[w[:-1]][1 + int(w[-1])], tree[w][0])
        for w, v in zip(leaves, ports):
            z.g.add_edge(tree[w][1], v)
        body = set(range(start, len(z.g)))
        cells[i].update(body)
        info.append((core, ports, body))
    assert len(newstates) == len(z.blocks)
    assert nx.is_connected(z.g)
    assert max(dict(z.g.degree()).values()) <= delta
    return z.g, z.blocks, newstates, cells, info


def main():
    schedules = check_schedules()
    abstract = sum(check_abstract(b, c) for c in range(1, 11)
                   for b in range(max(3, c + 1), max(3, c + 1) + 2))
    # Test full retirement on a small synthetic clique genealogy, without
    # copying H exponentially. Each clique creates only its requested leaf
    # cliques and one connector clique; this directly tests all domination
    # conditions, including active/retired blocks. Use b=3,c=1 (T=3,L=4).
    b, c = 3, 1
    T = b * c
    L = T + c * c - c + 1
    g, blocks = base(nx.complete_graph(b))
    states = [(q, *plan(b, c, 0, ())) for q in blocks]
    retired = 0
    for j in range(1, L + 1):
        chosen = [(q[slots[j]], calls[j]) for q, slots, calls in states if j in slots]
        ports = {v for v, _ in chosen}
        assert set(g) <= ports | {u for v in ports for u in g[v]}
        retired += sum(j not in slots for _, slots, _ in states)
        for v, req in chosen:
            q = tuple(range(len(g), len(g) + b))
            g.add_nodes_from(q)
            g.add_edges_from(combinations(q, 2))
            g.add_edge(v, q[0])
            states.append((q, *plan(b, c, j, req)))
        assert max(dict(g.degree()).values()) <= b + c
    assert retired > 0
    # Finite actual amplifications, including exact outside capture.
    b, delta = 3, 5
    h, blocks = base(nx.complete_graph(b))
    states = [(q, *plan(b, delta-b, 0, ())) for q in blocks]
    check_base(h, 2)
    captures = damage = 0
    rng = random.Random(20261205)
    for j in (1, 2):
        rank = j + 1
        h, blocks, states, cells, info = amplify_adaptive(b, delta, h, blocks, states, rank, j)
        x, y = check_amplification(h, cells, info, rank, 2, rng)
        captures += x
        damage += y
    print('PASS:', schedules, 'schedule tests;', abstract, 'recursive schedule states;',
          retired, 'retired-block domination checks;', captures, 'captures;', damage, 'damage states')


if __name__ == '__main__':
    main()
