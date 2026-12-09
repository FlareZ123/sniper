"""Executable parity-forest construction for the square-factor theorem."""
from itertools import product
import random


def construct(lengths, matching):
    n = sum(lengths)
    cycles = []
    k = 0
    for length in lengths:
        cycles.append(list(range(k, k + length)))
        k += length
    comp = {v: i for i, cycle in enumerate(cycles) for v in cycle}
    q = len(cycles)
    parent = list(range(q))
    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i
    tree = [[] for _ in cycles]
    for e, (u, v) in enumerate(matching):
        a, b = comp[u], comp[v]
        ra, rb = root(a), root(b)
        if ra != rb:
            parent[ra] = rb
            tree[a].append((b, e))
            tree[b].append((a, e))
    marked_edges = set()
    seen = set()
    def parity(i):
        seen.add(i)
        p = lengths[i] % 2
        for j, e in tree[i]:
            if j not in seen and parity(j):
                marked_edges.add(e)
                p ^= 1
        return p
    for i in range(q):
        if i not in seen:
            assert parity(i) == 0
    marks = {v for e in marked_edges for v in matching[e]}
    rel = {}
    for cycle in cycles:
        pos = [i for i, v in enumerate(cycle) if v in marks]
        assert (len(cycle) - len(pos)) % 2 == 0
        for j, i in enumerate(pos):
            rel[cycle[i]] = (i - pos[0] - j) % 2
    forest = [[] for _ in cycles]
    for e in marked_edges:
        u, v = matching[e]
        a, b = comp[u], comp[v]
        difference = 1 ^ rel[u] ^ rel[v]
        forest[a].append((b, difference))
        forest[b].append((a, difference))
    base = {}
    def color(i, x):
        base[i] = x
        for j, d in forest[i]:
            if j not in base:
                color(j, x ^ d)
            else:
                assert base[j] == x ^ d
    for i in range(q):
        if i not in base:
            color(i, 0)
    types = {v: rel[v] ^ base[comp[v]] for v in marks}
    selected = set()
    edges = []
    for cycle in cycles:
        m = len(cycle)
        for i, v in enumerate(cycle):
            edges.append((2*v+1, 2*cycle[(i+1) % m]))
        start = next((i for i, v in enumerate(cycle) if v in marks), 0)
        first = types.get(cycle[start], 0)
        incoming = first
        for j in range(m):
            v = cycle[(start+j) % m]
            if v in marks:
                outgoing = types[v]
                assert incoming == outgoing
                if outgoing:
                    selected.add(2*v)
                selected.add(2*v+1)
            else:
                outgoing = 1-incoming
                selected.add(2*v + outgoing)
            incoming = outgoing
        assert incoming == first
    for u, v in matching:
        edges.extend((2*u+i, 2*v+j) for i, j in product(range(2), repeat=2))
    adj = [set() for _ in range(2*n)]
    for u, v in edges:
        if u == v or v in adj[u]:
            return None
        adj[u].add(v)
        adj[v].add(u)
    assert all(len(a) == 3 for a in adj)
    assert len(selected) == n + len(marked_edges)
    for v, a in enumerate(adj):
        deg = len(a & selected)
        assert deg == 2 if v in selected else deg >= 1
    return adj, selected


def matchings(vertices):
    if not vertices:
        yield []
        return
    u = vertices[0]
    for i in range(1, len(vertices)):
        v = vertices[i]
        for tail in matchings(vertices[1:i]+vertices[i+1:]):
            yield [(u,v)] + tail


def partitions(n, least=1):
    if n == 0:
        yield []
        return
    for i in range(least, n+1):
        for tail in partitions(n-i, i):
            yield [i]+tail


def main():
    good = skipped = 0
    for n in (2,4,6,8):
        for lengths in partitions(n):
            for matching in matchings(list(range(n))):
                if construct(lengths, matching) is None:
                    skipped += 1
                else:
                    good += 1
    print('exhaustive simple instances:', good, 'invalid:', skipped)
    rng = random.Random(25)
    good = skipped = 0
    for _ in range(5000):
        n = 2*rng.randint(2, 60)
        lengths = []
        k = n
        while k:
            i = rng.randint(1,min(11,k))
            lengths.append(i)
            k -= i
        p = list(range(n))
        rng.shuffle(p)
        matching = list(zip(p[::2],p[1::2]))
        if construct(lengths, matching) is None:
            skipped += 1
        else:
            good += 1
    print('random simple instances:', good, 'invalid:', skipped)


if __name__ == '__main__':
    main()
