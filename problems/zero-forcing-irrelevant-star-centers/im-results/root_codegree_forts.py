#!/usr/bin/env python3
"""Exact small-host replay for root-codegree fort templates.

The production algorithm calls a rooted topological-minor oracle (Grohe et al.,
2010, Theorem 3.1).  This independent, deliberately exponential oracle is for
small-instance regression only.  No external packages required.
"""
from itertools import combinations, permutations
from collections import Counter
import random


def subsets(items):
    items = tuple(items)
    for mask in range(1 << len(items)):
        yield frozenset(x for i, x in enumerate(items) if mask >> i & 1)


def edge(x, y):
    return (min(x, y), max(x, y))


def forest(vertices, edges):
    parent = {v: v for v in vertices}
    def find(v):
        while parent[v] != v:
            parent[v] = parent[parent[v]]
            v = parent[v]
        return v
    for x, y in edges:
        a, b = find(x), find(y)
        if a == b:
            return False
        parent[a] = b
    return True


def cut(E, A):
    return frozenset((x, y) for x, y in E if (x in A) != (y in A))


def hull(edges, terminals):
    """Prune all nonterminal leaves, returning the maximal terminal forest."""
    E = set(edges)
    while True:
        d = Counter(v for e in E for v in e)
        dead = {v for v, dv in d.items() if dv == 1 and v not in terminals}
        if not dead:
            return frozenset(E)
        E = {e for e in E if not (set(e) & dead)}


def retains_port(E, A, F, skeleton, port):
    """All forced edges F remain literal edges in the abstract skeleton."""
    for C in subsets(A):
        if not C:
            continue
        D = cut(E, C)
        if D <= F and D <= hull(skeleton - {port}, C):
            return False
    return True


def tiny_rooted_model(host_vertices, host_edges, fixed, pattern_vertices, pattern_edges):
    """Brute-force rooted topological-minor model; not the production oracle.

    Roots carry their actual host vertex names.  Remove unused roots from the
    host: they cannot occur as interior path vertices.  Other pattern vertices
    (with names >= n in the caller) are anonymous branch vertices.
    """
    fixed = set(fixed)
    endpoints = {v for e in pattern_edges for v in e}
    if not pattern_edges:
        return True
    live_roots = fixed & endpoints
    blocked_roots = fixed - live_roots
    anon = sorted(set(pattern_vertices) - fixed)
    assert set(anon) <= endpoints
    free = sorted(set(host_vertices) - fixed)
    if len(anon) > len(free):
        return False
    nbr = {v: set() for v in host_vertices if v not in blocked_roots}
    for x, y in host_edges:
        if x in nbr and y in nbr:
            nbr[x].add(y); nbr[y].add(x)
    for locations in permutations(free, len(anon)):
        image = {v: v for v in live_roots}
        image.update(zip(anon, locations))
        branches = set(image.values())
        pairs = [(image[x], image[y]) for x, y in sorted(pattern_edges)]
        if any(len(nbr[image[v]]) < sum(v in e for e in pattern_edges)
               for v in endpoints):
            continue
        def route(i, used):
            if i == len(pairs):
                return True
            a, b = pairs[i]
            # DFS enumerates simple a-b paths with no branch interior.
            def paths(v, inside):
                if b in nbr[v] and route(i + 1, used | inside):
                    return True
                for w in nbr[v] - branches - used - inside:
                    if paths(w, inside | {w}):
                        return True
                return False
            return paths(a, set())
        if route(0, set()):
            return True
    return False


def template_decisions(n, E, u, stats):
    """All one-port decisions via the finite template reduction."""
    V = set(range(n)); E = frozenset(E)
    ports = sorted(e for e in E if u in e)
    neighbors = {next(x for x in e if x != u) for e in ports}
    nonneighbors = V - {u} - neighbors
    out = set()
    for port in ports:
        v = next(x for x in port if x != u)
        for A in subsets(nonneighbors | {v}):
            a = len(A)
            if not a:
                continue
            D = cut(E, A)
            if D & (set(ports) - {port}):
                continue
            for I in subsets(e for e in E if set(e) <= A):
                F = D | I | {port}
                # Root is a leaf; all other leaves lie in A.
                if sum(sum(x in A for x in e) for e in F) > 2*a-1:
                    continue
                if not forest(V, F):
                    continue
                T = A | {u} | {x for e in F for x in e}
                assert len(T) <= 3*a+1
                Hedges = frozenset(e for e in E if not (set(e) & (A | {u})))
                for b in range(min(a-1, n-len(T)) + 1):
                    anon = set(range(n, n+b))
                    QV = set(T) | anon
                    choices = tuple(combinations(sorted(QV-A-{u}), 2))
                    for k in range(min(len(choices), len(QV)-1-len(F))+1):
                        for J in combinations(choices, k):
                            Q = F | frozenset(J)
                            if not forest(QV, Q):
                                continue
                            d = Counter(x for e in Q for x in e)
                            if d[u] != 1 or any(d[x] == 1 for x in QV-A-{u}):
                                continue
                            if any(d[x] < 3 for x in anon):
                                continue
                            stats['templates'] += 1
                            if not retains_port(E, A, F, Q, port):
                                continue
                            stats['admissible_templates'] += 1
                            if tiny_rooted_model(V, Hedges, T, QV, frozenset(J)):
                                stats['realized_templates'] += 1
                                out.add(port)
                                break
                        if port in out: break
                    if port in out: break
                if port in out: break
            if port in out: break
    return out


def literal_decisions(n, E, u, stats):
    """Direct enumeration of forts in the actual vertex-deleted subdivision."""
    E = sorted(E)
    N = n+len(E)
    adj = [0]*N
    ports = {}
    for i, (x, y) in enumerate(E, n):
        if x != u:
            adj[i] |= 1 << x; adj[x] |= 1 << i
        if y != u:
            adj[i] |= 1 << y; adj[y] |= 1 << i
        if u in (x, y):
            ports[i] = (x, y)
    active = ((1 << N)-1) ^ (1 << u)
    portmask = sum(1 << i for i in ports)
    rest = active ^ portmask
    zero = []
    def fort(M):
        if not M:
            return False
        X = active ^ M
        while X:
            bit = X & -X; X ^= bit
            if (adj[bit.bit_length()-1] & M).bit_count() == 1:
                return False
        return True
    s = rest
    while s:
        if fort(s): zero.append(s)
        s = (s-1) & rest
    out = set()
    for i, e in ports.items():
        s = rest
        while True:
            f = s | (1 << i)
            if fort(f) and not any(g & f == g for g in zero):
                out.add(e); break
            if s == 0: break
            s = (s-1) & rest
    stats['port_comparisons'] += len(ports)
    return out


def connected(n, E):
    if n == 1: return True
    s = {0}
    while True:
        t = s | {y for x,y in E if x in s} | {x for x,y in E if y in s}
        if t == s: return len(s) == n
        s = t


def main():
    stats = Counter()
    rng = random.Random(20261202)
    graphs = []
    for n in range(1,6):
        for E in subsets(combinations(range(n),2)):
            if connected(n,E): graphs.append((n,E))
    for n in (6,7):
        for _ in range(60):
            # Connected sparse or moderately dense graphs, using a random tree.
            E = {edge(i,rng.randrange(i)) for i in range(1,n)}
            for e in combinations(range(n),2):
                if rng.random() < .25 and len(E) < 11: E.add(e)
            graphs.append((n,frozenset(E)))
    for n,E in graphs:
        stats['graphs'] += 1
        for u in range(n):
            got = template_decisions(n,E,u,stats)
            want = literal_decisions(n,E,u,stats)
            assert got == want, (n,E,u,got,want)
            stats['root_comparisons'] += 1
            stats['positive_ports'] += len(got)
    print('PASS', ' '.join(f'{k}={v}' for k,v in sorted(stats.items())))

if __name__ == '__main__':
    main()
