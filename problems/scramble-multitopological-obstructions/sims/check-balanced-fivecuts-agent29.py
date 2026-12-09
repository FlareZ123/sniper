#!/usr/bin/env python3
"""Finite diagnostics for the balanced-five-cut lattice and two-group flow lemma.
These are regression checks, not a proof of finiteness or a search for minimal obstructions.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random
import networkx as nx

SEED = 29122027


def cap(edges, mask):
    return sum(((mask >> u) ^ (mask >> v)) & 1 for u, v in edges)


def capacities(n, edges):
    adj = [Counter() for _ in range(n)]
    for u, v in edges:
        adj[u][v] += 1
        adj[v][u] += 1
    deg = [sum(a.values()) for a in adj]
    d = [0] * (1 << n)
    for m in range(1, 1 << n):
        bit = m & -m
        v = bit.bit_length() - 1
        r = m ^ bit
        d[m] = d[r] + deg[v] - 2 * sum(c for u, c in adj[v].items() if r >> u & 1)
    return d


def block_network(rng, k, doubles):
    """Five serial DAG paths; each whole block meets at least three labels.
    A doubled block is internally bridgeless, with >=2 labels traversing its link.
    """
    labels = [[0] for _ in range(5)]
    blocks = []
    nextv = 1
    for i in range(k):
        if i in doubles:
            u, v = nextv, nextv + 1
            nextv += 2
            blocks.append((1 << u) | (1 << v))
            chosen = rng.sample(range(5), 2)
            for j in chosen:
                labels[j].extend([u, v])
            others = [j for j in range(5) if j not in chosen]
            for j in others:
                side = rng.randrange(4)
                if side in (1, 3): labels[j].append(u)
                if side in (2, 3): labels[j].append(v)
            if all(not (u in labels[j] or v in labels[j]) for j in others):
                labels[others[0]].append(u)
        else:
            u = nextv
            nextv += 1
            blocks.append(1 << u)
            for j in rng.sample(range(5), rng.randint(3, 5)):
                labels[j].append(u)
    for p in labels:
        p.append(nextv)
    edges = [e for p in labels for e in zip(p, p[1:])]
    return nextv + 1, edges, blocks


def type_of(mask, blocks, full):
    I = sum(1 << i for i, b in enumerate(blocks) if mask & b == b)
    J = sum(1 << i for i, b in enumerate(blocks) if (full ^ mask) & b == b)
    return I, J


def check_lattice(rng, trials=160):
    stats = Counter()
    for _ in range(trials):
        k = rng.randint(7, 9)
        doubles = set(rng.sample(range(k), rng.randint(1, 3)))
        n, edges, blocks = block_network(rng, k, doubles)
        full = (1 << n) - 1
        allb = (1 << k) - 1
        ds = capacities(n, edges)
        five = [m for m, d in enumerate(ds) if d == 5]
        balanced = []
        groups = defaultdict(list)
        for m, d in enumerate(ds):
            if d > 5:
                continue
            I, J = type_of(m, blocks, full)
            if d < 5:
                assert not (I and J), (n, edges, blocks, m, d)
                stats['cheap_cuts'] += 1
            else:
                assert (allb ^ (I | J)).bit_count() <= 2
                if I.bit_count() >= 3 and J.bit_count() >= 3:
                    balanced.append((m, I, J))
                    # Canonical orientation: lowest assigned block in I.
                    if (I | J) & -(I | J) & I:
                        groups[I, J].append(m)
        crit = {idx for idx, (u, v) in enumerate(edges)
                if any(((m >> u) ^ (m >> v)) & 1 for m, _, _ in balanced)}
        stats['graphs'] += 1
        stats['balanced_cuts'] += len(balanced)
        stats['balanced_edges'] += len(crit)
        for (I, J), exact in groups.items():
            bi = sum(b for j, b in enumerate(blocks) if I >> j & 1)
            bj = sum(b for j, b in enumerate(blocks) if J >> j & 1)
            family = [m for m in five if m & bi == bi and not (m & bj)]
            L, R = full, 0
            for m in family:
                L &= m
                R |= m
            assert ds[L] == ds[R] == 5
            assert L & bi == bi and not R & bj
            W = R ^ L
            stats['lattices'] += 1
            stats['flex_vertices'] += W.bit_count()
            for C, IC, JC in balanced:
                if not (I & IC and J & JC):
                    assert I & JC and J & IC
                    C ^= full
                    IC, JC = JC, IC
                    stats['complemented_diagonals'] += 1
                assert I & IC and J & JC
                assert ds[L & C] == ds[L | C] == 5
                X = (L | C) & R
                assert ds[(L | C) | R] == ds[X] == 5
                assert X & bi == bi and not X & bj
                assert X & W == C & W
                stats['clamp_checks'] += 1
                if (allb ^ (IC | JC)):
                    stats['split_block_clamps'] += 1
            for idx in crit:
                u, v = edges[idx]
                if not (W >> u & 1 or W >> v & 1):
                    continue
                assert any(((m >> u) ^ (m >> v)) & 1 for m in family)
                stats['edge_cover_checks'] += 1
            # A maxflow between one complete block on each side must saturate
            # each lattice cut. Count the occurrences in their union instead
            # of relying on a particular path decomposition.
            used = {idx for idx, (u, v) in enumerate(edges)
                    if any(((m >> u) ^ (m >> v)) & 1 for m in family)}
            assert all(idx in used for idx in crit
                       if (W >> edges[idx][0] & 1 or W >> edges[idx][1] & 1))
        stats['split_balanced_cuts'] += sum(bool(allb ^ (I | J)) for _, I, J in balanced)
    return stats


def mincut_sets(n, edges, A, B):
    """Contract only in flow computation, not an asserted minor operation."""
    A, B = set(A), set(B)
    def rep(v):
        return -1 if v in A else -2 if v in B else v
    g = nx.DiGraph()
    g.add_nodes_from({rep(v) for v in range(n)})
    for u, v in edges:
        u, v = rep(u), rep(v)
        if u == v:
            continue
        for x, y in ((u, v), (v, u)):
            if g.has_edge(x, y):
                g[x][y]['capacity'] += 1
            else:
                g.add_edge(x, y, capacity=1)
    return int(nx.minimum_cut_value(g, -1, -2, capacity='capacity'))


def check_group_flow(rng, trials=500):
    stats = Counter()
    for _ in range(trials):
        a, b = rng.randint(1, 4), rng.randint(1, 4)
        A, B = list(range(a)), list(range(a, a+b))
        # Double tree edges are a particularly sparse bridgeless group.
        inside = [(u, v) for group in (A, B)
                  for u, v in zip(group, group[1:]) for _ in range(2)]
        paths = [[rng.choice(A)] for _ in range(5)]
        triple = rng.sample(range(5), 3)
        x, y, z = triple
        nextv = a + b
        eggs = []
        for i in range(5):
            if rng.randrange(2):
                v = nextv
                nextv += 1
                E = [v]
                for j in range(5):
                    if j in triple or rng.randrange(2): paths[j].append(v)
            else:
                u, v = nextv, nextv+1
                nextv += 2
                E = [u, v]
                paths[x].extend([u, v])
                paths[y].append(u)
                paths[z].append(v)
                for j in range(5):
                    if j in triple: continue
                    for w in (u, v):
                        if rng.randrange(2): paths[j].append(w)
            eggs.append(E)
            for j in range(5):
                if rng.randrange(4) == 0:
                    paths[j].append(nextv)
                    nextv += 1
        for p in paths:
            p.append(rng.choice(B))
        edge_paths = [list(zip(p, p[1:])) for p in paths]
        # Delete precisely the first occurrence of one common label.
        edge_paths[x] = edge_paths[x][1:]
        edges = inside + [e for pp in edge_paths for e in pp]
        for E, F in combinations(eggs, 2):
            assert mincut_sets(nextv, edges, E, F) >= 5
            stats['egg_pair_flows'] += 1
        stats['group_instances'] += 1
        stats['nonsingleton_groups'] += (a > 1) + (b > 1)
        stats['edge_eggs'] += sum(len(E) == 2 for E in eggs)
    return stats


if __name__ == '__main__':
    rng = random.Random(SEED)
    stats = check_lattice(rng)
    stats.update(check_group_flow(rng))
    print('PASS seed=' + str(SEED), ' '.join(f'{k}={v}' for k, v in sorted(stats.items())))
