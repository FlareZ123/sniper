"""Finite diagnostics for the tree-partition finite-interface theorem (A92)."""
from random import Random
from itertools import product


def solve(bags, parent, adj, weight):
    n = len(bags)
    child = [[] for _ in bags]
    for i in range(1, n):
        child[parent[i]].append(i)
    options = []
    for bag in bags:
        opts = []
        for mask in range(1 << len(bag)):
            s = frozenset(v for j, v in enumerate(bag) if mask >> j & 1)
            if all(w not in adj[v] for v in s for w in s):
                opts.append(s)
        options.append(opts)
    def allowed(x, p):
        return frozenset(v for v in bags[x] if all(v not in adj[w] for w in p))
    values, witness = [{} for _ in bags], [{} for _ in bags]
    for x in range(n-1, -1, -1):
        full = frozenset(bags[x])
        restrictions = {full} if x == 0 else {allowed(x, p) for p in options[parent[x]]}
        scores = {s: sum(weight[v] for v in s) - sum(
            values[y][frozenset(bags[y])] - values[y][allowed(y, s)]
            for y in child[x]) for s in options[x]}
        for a in restrictions:
            s = max((s for s in options[x] if s <= a), key=lambda s: scores[s])
            values[x][a] = scores[s]
            witness[x][a] = s
    chosen = []
    for x in range(n):
        a = frozenset(bags[x]) if x == 0 else allowed(x, chosen[parent[x]])
        chosen.append(witness[x][a])
    selected = frozenset().union(*chosen)
    assert all(w not in adj[v] for v in selected for w in selected)
    score = sum(weight[v] for v in selected)
    best = -1
    feasible = 0
    for opts in product(*options):
        if any(any(v in adj[w] for v in opts[x] for w in opts[parent[x]]) for x in range(1, n)):
            continue
        feasible += 1
        best = max(best, sum(weight[v] for s in opts for v in s))
    assert score == best, (score, best, bags, parent)
    return feasible


def main():
    rng = Random(9220261207)
    total = 0
    for case in range(600):
        n = rng.randint(1, 6)
        parent = [-1] + [rng.randrange(i) for i in range(1, n)]
        bags, pos = [], 0
        for _ in range(n):
            size = rng.randint(1, 3)
            bags.append(list(range(pos, pos+size)))
            pos += size
        adj = [set() for _ in range(pos)]
        owner = {v: x for x, b in enumerate(bags) for v in b}
        p = rng.random()
        for v in range(pos):
            for w in range(v):
                x, y = owner[v], owner[w]
                if (x == y or parent[x] == y or parent[y] == x) and rng.random() < p:
                    adj[v].add(w)
                    adj[w].add(v)
        weight = [1] * pos if case < 300 else [rng.randint(0, 5) for _ in range(pos)]
        total += solve(bags, parent, adj, weight)
    print(f'PASS: 600 exact finite tree partitions; {total:,} feasible configurations; 300 cardinality and 300 integer-weight objectives.')


if __name__ == '__main__':
    main()
