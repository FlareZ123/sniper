#!/usr/bin/env python3
"""Small-instance oracle for the general slot-mask/b-matching DP (p <= 3).

Standard library only. It imports the literal criterion and graph helpers from
check_p2_slots37.py. Identity colors and exhaustive connected-block enumeration
are used, so this validates small instances, not the large perfect-hash bound.
"""
import random
from check_p2_slots37 import critical, components, brute_exists


def maxflow_feasible(B, W, Dp, adj, cap, slot_counts):
    xs, vs = sorted(B & W), list(Dp)
    target = sum(slot_counts.values())
    if target == 0:
        return True
    if cap == 0:
        return False
    N = 2 + len(xs) + len(vs)
    src, sink = N - 2, N - 1
    graph = [[] for _ in range(N)]

    def add(u, v, capacity):
        graph[u].append([v, capacity, len(graph[v])])
        graph[v].append([u, 0, len(graph[u]) - 1])

    xi = {x: i for i, x in enumerate(xs)}
    vi = {v: len(xs) + i for i, v in enumerate(vs)}
    for x in xs:
        add(src, xi[x], cap)
        for v in vs:
            if (adj[x] >> v) & 1:
                add(xi[x], vi[v], 1)
    for v in vs:
        add(vi[v], sink, slot_counts.get(v, 0))

    flow = 0
    while flow < target:
        parent = [None] * N
        parent[src] = (-1, -1)
        queue = [src]
        for u in queue:
            for ei, edge in enumerate(graph[u]):
                v, residual, _ = edge
                if residual > 0 and parent[v] is None:
                    parent[v] = (u, ei)
                    queue.append(v)
                    if v == sink:
                        break
            if parent[sink] is not None:
                break
        if parent[sink] is None:
            break
        amount, v = 10**9, sink
        while v != src:
            u, ei = parent[v]
            amount = min(amount, graph[u][ei][1])
            v = u
        v = sink
        while v != src:
            u, ei = parent[v]
            edge = graph[u][ei]
            edge[1] -= amount
            graph[v][edge[2]][1] += amount
            v = u
        flow += amount
    return flow == target


def general_slot_dp(adj, f, k):
    n = len(adj)
    F = {v for v in range(n) if f[v] > k}
    ell = k - len(F)
    if ell < 0:
        return False
    if ell == 0:
        return critical(adj, f, k, F)
    p = max((f[v] for v in range(n) if v not in F), default=0)
    a = min(len(F), p)
    g = [adj[v].bit_count() + 1 - f[v] for v in range(n)]
    L = {v for v in range(n) if v not in F and g[v] <= k - 1}
    D = {v for v in range(n) if v not in F
         and sum((adj[v] >> u) & 1 for u in F) < f[v]}
    if len(D) > ell * p:
        return False
    W, Dlist, Flist = L - D, sorted(D), sorted(F)
    for zmask in range(1 << len(Dlist)):
        Z = {Dlist[i] for i in range(len(Dlist)) if zmask >> i & 1}
        if len(Z) > ell:
            continue
        B0, s = F | Z, ell - len(Z)
        Dp = [v for v in D - Z
              if sum((adj[v] >> u) & 1 for u in B0) < f[v]]
        c = {v: f[v] - sum((adj[v] >> u) & 1 for u in B0) for v in Dp}
        cap = max(0, a - 1)
        C = sum(c.values())
        if any(c[v] > s for v in Dp) or C > s * cap:
            continue
        slots = [(v, j) for v in Dp for j in range(c[v])]
        full_slots = (1 << len(slots)) - 1
        caps = tuple(max(0, g[v] - sum((adj[v] >> u) & 1 for u in B0))
                     for v in Flist)
        if any(x > s for x in caps):
            continue

        U, blocks = sorted(Z | W), []
        for mask in range(1, 1 << len(U)):
            if mask.bit_count() > ell:
                continue
            B = {U[i] for i in range(len(U)) if mask >> i & 1}
            if len(components(adj, B)) != 1:
                continue
            if any(sum((adj[x] >> u) & 1 for u in F | B) < g[x] for x in B):
                continue
            if any(sum((adj[y] >> v) & 1 for v in Dp) > cap for y in B & W):
                continue

            possible = []
            for slotmask in range(1 << len(slots)):
                counts, offset = {}, 0
                for v in Dp:
                    counts[v] = sum((slotmask >> (offset + j)) & 1
                                    for j in range(c[v]))
                    offset += c[v]
                if maxflow_feasible(B, W, Dp, adj, cap, counts):
                    possible.append(slotmask)

            fcontrib = tuple(sum((adj[v] >> u) & 1 for u in B & W) for v in Flist)
            bmask = sum(1 << v for v in B)
            zbits = sum(1 << i for i, v in enumerate(Dlist) if v in B)
            blocks.append((bmask, zbits, fcontrib, possible))

        states = {(0, 0, tuple(0 for _ in Flist), 0)}
        for bmask, zbits, fcontrib, masks in blocks:
            for used, uz, oldfc, oldslots in list(states):
                if used & bmask or (used | bmask).bit_count() > ell:
                    continue
                newfc = tuple(min(caps[i], oldfc[i] + fcontrib[i])
                              for i in range(len(Flist)))
                for sm in masks:
                    states.add((used | bmask, uz | zbits, newfc, oldslots | sm))
        full_z = sum(1 << i for i, v in enumerate(Dlist) if v in Z)
        if any(uz == full_z and fc == caps and sm == full_slots
               for _, uz, fc, sm in states):
            return True
    return False


def main():
    rng = random.Random(370315)
    trials = 1800
    feasible = checked = 0
    for _ in range(trials):
        n = rng.randint(2, 8)
        adj = [0] * n
        for i in range(n):
            for j in range(i + 1, n):
                if rng.random() < 0.35:
                    adj[i] |= 1 << j
                    adj[j] |= 1 << i
        k = rng.randint(1, n - 1)
        f = []
        for v in range(n):
            d = adj[v].bit_count()
            choices = list(range(1, min(3, d + 1) + 1))
            if d + 1 > k:
                choices += [x for x in range(k + 1, d + 2) if x not in choices]
            f.append(rng.choice(choices))
        if any(f[v] > 3 and f[v] <= k for v in range(n)):
            continue
        brute, dp = brute_exists(adj, f, k), general_slot_dp(adj, f, k)
        assert brute == dp, (adj, f, k, brute, dp)
        checked += 1
        feasible += brute
    print({"seed": 370315, "random_p_le_3_instances": checked,
           "instances_with_solution": feasible, "status": "PASS"})


if __name__ == "__main__":
    main()
