#!/usr/bin/env python3
"""Exhaustive independent structural diagnostic for Section 5 of minimum order.
Enumerate all max-degree-two simple graphs H via disjoint paths and cycles;
all exceptional-label assignments; exact admissible extra-anchor choices.
No external dependencies. This checks the restricted structural cases, not
all n<=17 graphs directly. The preceding analytic reduction is required.
"""
from itertools import combinations
import json
from even_count_agent24 import neighbors, parity_count


def component_partitions(n, lo=(1, 0)):
    if n == 0:
        yield ()
        return
    for s in range(lo[0], n + 1):
        for cyclic in range(2 if s >= 3 else 1):
            spec = (s, cyclic)
            if spec < lo:
                continue
            for tail in component_partitions(n - s, spec):
                yield (spec,) + tail


def outside_graphs(n):
    for spec in component_partitions(n):
        edges = []
        start = 0
        for s, cyclic in spec:
            edges += [(start + i, start + i + 1) for i in range(s - 1)]
            if cyclic:
                edges.append((start, start + s - 1))
            start += s
        adj = [set() for _ in range(n)]
        for u, v in edges:
            adj[u].add(v)
            adj[v].add(u)
        yield adj, edges


def perfect(m, a, k):
    stats = dict(H=0, assignments=0, admissible=0, connected=0, min_even=100)
    n = m + a
    for adj, edges in outside_graphs(n):
        stats['H'] += 1
        for Z0 in combinations(range(n), a):
            Z = set(Z0)
            W = set(range(n)) - Z
            # Both same-side graphs are matchings, and crossing edges a matching.
            if any(len(adj[v] & Z) > 1 or len(adj[v] & W) > 1 for v in range(n)):
                continue
            for r in Z0:
                stats['assignments'] += 1
                w = sorted(W)
                base = edges + [(w[i], n+i) for i in range(m)]
                base += list(combinations(range(n, n+k), 2))
                # Any extra Q vertex is isolated from W, or attached to just one W.
                extras = [None] if k == m else [None] + w
                for extra in extras:
                    stats['admissible'] += 1
                    ee = base + ([] if extra is None else [(extra, n+k-1)])
                    e = parity_count(neighbors(n+k, ee), r)
                    if e is None:
                        continue
                    stats['connected'] += 1
                    stats['min_even'] = min(stats['min_even'], e)
                    assert e >= 7, (adj, Z, r, extra, e)
    return stats


def nearperfect():
    # H has 7 private W, b, and two Z. Q has 7 anchors. Enumerate all
    # H (max degree 2), ordered root/other-Z/b, and nonempty T satisfying
    # the exact local restriction in the proof. Q labels are symmetric.
    stats = dict(H=0, assignments=0, allowed_assignments=0, admissible=0,
                 connected=0, min_even=100)
    n = 10
    for adj, edges in outside_graphs(n):
        stats['H'] += 1
        for r in range(n):
            for z in range(n):
                if z == r:
                    continue
                for b in range(n):
                    if b in (r, z):
                        continue
                    stats['assignments'] += 1
                    W = set(range(n)) - {r, z, b}
                    allowed = set(W)
                    for v in range(n):
                        if len(adj[v]) == 2 and b not in adj[v]:
                            allowed &= adj[v] & W
                    if not allowed:
                        continue
                    stats['allowed_assignments'] += 1
                    w = sorted(W)
                    anchor = {u: n+i for i,u in enumerate(w)}
                    base = edges + [(u,anchor[u]) for u in w]
                    base += list(combinations(range(n,n+7), 2))
                    for j in range(1,len(allowed)+1):
                        for T in combinations(sorted(allowed), j):
                            stats['admissible'] += 1
                            e = parity_count(neighbors(n+7, base+[(b,anchor[u]) for u in T]),r)
                            if e is None:
                                continue
                            stats['connected'] += 1
                            stats['min_even'] = min(stats['min_even'], e)
                            assert e >= 7, (adj,r,z,b,T,e)
    return stats


if __name__ == '__main__':
    print(json.dumps({'perfect_7_7_a2': perfect(7,2,7),
                      'perfect_8_7_a2': perfect(7,2,8),
                      'perfect_7_7_a3': perfect(7,3,7),
                      'nearperfect_7_8_a2': nearperfect(),
                      'status':'PASS'},sort_keys=True))
