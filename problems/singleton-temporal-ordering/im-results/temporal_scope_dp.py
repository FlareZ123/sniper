"""Independent exact regression for expanded-scope permutation DP."""
from itertools import combinations, permutations
from collections import deque
from random import Random


def scopes(n, edges, directed, k):
    out = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        out[u].append((i, v))
        if not directed:
            out[v].append((i, u))
    C = []
    for s in range(n):
        seen, frontier = {s}, {s}
        for _ in range(k - 1):
            frontier = {v for u in frontier for _, v in out[u]} - seen
            seen |= frontier
        C.append(frozenset(i for u in seen for i, _ in out[u]))
    return out, C


def reach(s, order, edges, directed, scope=None):
    R = {s}
    for i in order:
        if scope is not None and i not in scope:
            continue
        u, v = edges[i]
        if u in R:
            R.add(v)
        elif not directed and v in R:
            R.add(u)
    return R


def optimum(n, edges, directed):
    return min(max(len(reach(s, p, edges, directed)) for s in range(n))
               for p in permutations(range(len(edges))))


def decomp(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    bags, parent = [], []
    for v in range(n):
        nb = {u for u in adj[v] if u > v}
        bags.append(nb | {v})
        parent.append(min(nb, default=n))
        for u in nb:
            adj[u] |= nb - {u}
    bags.append(set())
    return bags, parent


def solve(n, edges, directed, k):
    if n == 0:
        return ()
    out, C = scopes(n, edges, directed, k)
    if any(len(ns) >= k for ns in out):
        return None
    bags, parent = decomp(n, edges)
    X = [frozenset().union(*(C[s] for s in bag)) for bag in bags]
    children = [[] for _ in bags]
    for v, p in enumerate(parent):
        children[p].append(v)
    sep = [X[v] & X[p] for v, p in enumerate(parent)] + [frozenset()]
    for e in range(len(edges)):
        nodes = {v for v in range(n + 1) if e in X[v]}
        assert nodes
        assert sum(1 for v in nodes if v < n and parent[v] in nodes) == len(nodes)-1
    table = [{} for _ in bags]
    for v in range(n + 1):
        for order in permutations(sorted(X[v])):
            if v < n and len(reach(v, order, edges, directed, C[v])) > k:
                continue
            if not all(tuple(e for e in order if e in sep[c]) in table[c]
                       for c in children[v]):
                continue
            key = tuple(e for e in order if e in sep[v])
            table[v].setdefault(key, order)
    if () not in table[n]:
        return None
    picked = [None] * (n + 1)
    picked[n] = table[n][()]
    for v in range(n - 1, -1, -1):
        key = tuple(e for e in picked[parent[v]] if e in sep[v])
        picked[v] = table[v][key]
    adj = [set() for _ in edges]
    indeg = [0] * len(edges)
    for order in picked:
        for e, f in zip(order, order[1:]):
            if f not in adj[e]:
                adj[e].add(f)
                indeg[f] += 1
    todo = deque(i for i, d in enumerate(indeg) if d == 0)
    witness = []
    while todo:
        e = todo.popleft()
        witness.append(e)
        for f in adj[e]:
            indeg[f] -= 1
            if indeg[f] == 0:
                todo.append(f)
    assert len(witness) == len(edges)
    assert max(len(reach(s, witness, edges, directed)) for s in range(n)) <= k
    return tuple(witness)


def main():
    cases = decisions = 0
    for directed, nmax in [(False, 4), (True, 3)]:
        for n in range(1, nmax + 1):
            possible = list(permutations(range(n), 2) if directed
                            else combinations(range(n), 2))
            for mask in range(1 << len(possible)):
                edges = [e for i, e in enumerate(possible) if mask >> i & 1]
                opt = optimum(n, edges, directed)
                for k in range(1, n + 1):
                    assert (solve(n, edges, directed, k) is not None) == (opt <= k)
                    decisions += 1
                cases += 1
    print('exhaustive graphs', cases, 'threshold decisions', decisions)
    rng = Random(934015)
    for trial in range(100):
        directed = trial % 2 == 0
        n = 5
        possible = list(permutations(range(n), 2) if directed
                        else combinations(range(n), 2))
        edges = rng.sample(possible, rng.randrange(0, 8))
        opt = optimum(n, edges, directed)
        for k in range(1, n + 1):
            assert (solve(n, edges, directed, k) is not None) == (opt <= k)
    print('random 100 graphs, 500 threshold decisions')
    n = 101
    edges = [(i, n-1) for i in range(n-3)] + [(n-1, n-3), (n-1, n-2)]
    assert solve(n, edges, True, 2) is None
    assert solve(n, edges, True, 3) is not None
    print('high-indegree directed tree: exact optimum 3')


if __name__ == '__main__':
    main()
