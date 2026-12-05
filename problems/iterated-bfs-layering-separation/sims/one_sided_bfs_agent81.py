#!/usr/bin/env python3
"""Exact diagnostics for one-sided recursive BFS separation. No third-party deps."""
from collections import deque
from functools import lru_cache
from itertools import combinations
from math import inf


class Graph:
    def __init__(self):
        self.adj = []
        self.color = []
        self.label = []
        self.hubs = set()

    def vertex(self, c, label):
        v = len(self.adj)
        self.adj.append(set())
        self.color.append(c)
        self.label.append(label)
        return v

    def edge(self, u, v):
        assert u != v and self.color[u] != self.color[v]
        assert abs(self.label[u] - self.label[v]) <= 1
        self.adj[u].add(v)
        self.adj[v].add(u)

    def __len__(self):
        return len(self.adj)


def sharp_path(d, extra=0, star9=False):
    """Labels relative to hub; extra inserts 4-edge oscillations."""
    assert d in (-3, -1, 1, 3) and extra >= 0
    sign = 1 if d > 0 else -1
    p = [0, 1, 2, 3, 2, 1] if abs(d) == 1 else [0, -1, 0, 1, 2, 3]
    if star9:
        p = [0, 1, 2, 3, 2, 1, 2, 3, 2, 1] if abs(d) == 1 else [0, -1, -2, -3, -2, -1, 0, 1, 2, 3]
    # Insert 4 steps at the internal odd-labeled vertex p[3];
    # is 3 or 1. Its existing neighboring odd label p[1] or p[5]
    # is at distance two. Inserting a return to p[3] preserves final arrival.
    a, b = p[3], p[5]
    middle = (a + b) // 2
    p = p[:4] + [middle, b, middle, a] * extra + p[4:]
    return [sign * x + 3 for x in p]


def peak_path(d, s):
    assert 1 <= d <= s and d % 2 == 1
    return [0] + [1, 0] * ((d - 1) // 2) + list(range(1, s + 1)) + list(range(s - 1, d - 1, -1))


def construct(k, s_values=None, sharp_extra=None, star9=False):
    assert k >= 1 and (s_values is None) != (sharp_extra is None)
    if s_values is not None:
        assert len(s_values) == k - 1 and all(s >= 2 for s in s_values)
        assert list(s_values) == sorted(s_values)
    g = Graph()

    def rec(j):
        if j == 1:
            h0 = 3 if sharp_extra is not None else 0
            a, b, c = [g.vertex(t, h0 + t) for t in (0, 1, 0)]
            g.edge(a, b); g.edge(b, c)
            return [a, b, c]
        hub_label = 3 if sharp_extra is not None else 0
        h = g.vertex(0, hub_label)
        g.hubs.add(h)
        vertices = [h]
        for _ in range(2):
            child = rec(j - 1)
            vertices += child
            for v in child:
                if g.color[v] != 1:
                    continue
                if sharp_extra is not None:
                    labels = sharp_path(g.label[v] - 3, sharp_extra, star9)
                    L = (9 if star9 else 5) + 4 * sharp_extra
                else:
                    s = s_values[j - 2]
                    labels = peak_path(g.label[v], s)
                    L = 2 * s - 1
                assert len(labels) == L + 1 and labels[0] == hub_label and labels[-1] == g.label[v]
                u = h
                for i, d in enumerate(labels[1:-1], 1):
                    w = g.vertex(i % 2, d)
                    vertices.append(w)
                    g.edge(u, w)
                    u = w
                g.edge(u, v)
        return vertices

    assert len(rec(k)) == len(g)
    return g


def components(g, vs):
    rem = set(vs)
    while rem:
        root = rem.pop()
        cc = [root]
        for v in cc:
            for w in g.adj[v] & rem:
                rem.remove(w)
                cc.append(w)
        yield set(cc)


def windows(g, m):
    for i in range(max(g.label) + 1):
        yield {v for v, d in enumerate(g.label) if i <= d < i + m}


def forest(g, vs):
    return all(sum(len(g.adj[v] & cc) for v in cc) == 2 * (len(cc) - 1) for cc in components(g, vs))


def arms_at_most_two(g, cc):
    # Each nontrivial component admits a single vertex deletion to a matching.
    return len(cc) <= 2 or any(all(len(g.adj[v] & (cc - {h})) <= 1 for v in cc - {h}) for h in cc)


def degenerate_two(g):
    degrees = list(map(len, g.adj))
    todo = deque(i for i, d in enumerate(degrees) if d <= 2)
    used = set()
    while todo:
        v = todo.popleft()
        if v in used:
            continue
        used.add(v)
        for w in g.adj[v] - used:
            degrees[w] -= 1
            if degrees[w] == 2:
                todo.append(w)
    return len(used) == len(g)


def girth(g):
    best = inf
    for root in range(len(g)):
        dist, parent, q = {root: 0}, {root: -1}, deque([root])
        while q:
            v = q.popleft()
            if 2 * dist[v] >= best:
                continue
            for w in g.adj[v]:
                if w not in dist:
                    dist[w], parent[w] = dist[v] + 1, v
                    q.append(w)
                elif parent[v] != w and parent[w] != v:
                    best = min(best, dist[v] + dist[w] + 1)
    return best


def exact_bfs(g, ell, starred, bound):
    adj = tuple(sum(1 << w for w in a) for a in g.adj)
    def bits(x):
        while x:
            b = x & -x
            yield b.bit_length() - 1
            x ^= b

    def layer_masks(root, mask):
        layer, seen = 1 << root, 0
        layers = []
        while layer:
            layers.append(layer)
            seen |= layer
            nex = 0
            for v in bits(layer):
                nex |= adj[v]
            layer = nex & mask & ~seen
        return layers

    @lru_cache(None)
    def can(mask, b):
        if not mask:
            return True
        if b < 0:
            return False
        root = next(bits(mask))
        cc = 0
        for x in layer_masks(root, mask):
            cc |= x
        if cc != mask:
            return can(cc, b) and can(mask ^ cc, b)
        n = mask.bit_count()
        if all((adj[v] & mask).bit_count() == n - 1 for v in bits(mask)):
            return starred or n <= b
        if b == 0:
            return False
        if any(can(mask ^ (1 << v), b - 1) for v in bits(mask)):
            return True
        for v in bits(mask):
            layers = layer_masks(v, mask)
            if len(layers) <= ell:
                continue
            if all(can(sum(layers[i:i+ell]), b - 1) for i in range(len(layers))):
                return True
        return False

    return can((1 << len(g)) - 1, bound)


@lru_cache(None)
def clique_path_bfs(weights):
    if not any(weights):
        return 0
    if 0 in weights:
        i = weights.index(0)
        return max(clique_path_bfs(weights[:i]), clique_path_bfs(weights[i+1:]))
    if len(weights) <= 2:
        return 0
    best = min(clique_path_bfs(weights[:i] + (a - 1,) + weights[i+1:]) for i, a in enumerate(weights))
    for i, a in enumerate(weights):
        ecc = max(i, len(weights)-1-i)
        if ecc < 2:
            continue
        vals = []
        for start in range(ecc + 1):
            w = tuple((int(start == 0) + (a-1)*int(start <= 1 < start+2)) if j == i else z*int(start <= abs(i-j) < start+2) for j,z in enumerate(weights))
            vals.append(clique_path_bfs(w))
        best = min(best, max(vals))
    return best + 1


def main():
    counts = dict(constructions=0, windows=0, sharp_components=0, girths=0, exact_rank_decisions=0, clique_path_exact=0, star9_components=0)
    for s in range(2, 6):
        for k in range(1, 5):
            g = construct(k, [s]*(k-1))
            assert len(g) == 2*(2*s)**(k-1)+2**k-1
            assert sum(g.color) == (2*s)**(k-1)
            assert len(list(components(g, range(len(g))))) == 1 and degenerate_two(g)
            counts['constructions'] += 1
            for m in range(1, s+1):
                for w in windows(g, m):
                    assert forest(g, w)
                    counts['windows'] += 1
            if k <= 3:
                assert girth(g) >= 4*s
                counts['girths'] += 1
    for k in range(2, 6):
        s_values = list(range(2, k+1))
        g = construct(k, s_values)
        b = 1
        for s in s_values:
            b *= 2*s
        assert sum(g.color) == b and len(g) == 2*b + 2**k - 1
        counts['constructions'] += 1
    for extra in range(3):
        L = 5+4*extra
        for k in range(1, 5):
            g = construct(k, sharp_extra=extra)
            assert len(g) == 2*(L+1)**(k-1) + 2**k - 1
            assert sum(g.color) == (L+1)**(k-1)
            assert len(list(components(g, range(len(g))))) == 1 and degenerate_two(g)
            counts['constructions'] += 1
            for w in windows(g, 2):
                assert forest(g, w)
                counts['windows'] += 1
                for cc in components(g, w):
                    # Faster certificate: check the hub if present; otherwise
                    # unique color-1 center (or singleton color-0).
                    hubs = cc & g.hubs
                    assert len(hubs) <= 1
                    if hubs:
                        h = next(iter(hubs))
                    else:
                        ones = [v for v in cc if g.color[v] == 1]
                        assert len(ones) <= 1
                        h = ones[0] if ones else next(iter(cc))
                    assert all(len(g.adj[v] & (cc-{h})) <= 1 for v in cc-{h})
                    counts['sharp_components'] += 1
            if k <= 3:
                assert girth(g) >= 2*L+2
                counts['girths'] += 1
    for extra in range(3):
        L = 9+4*extra
        for k in range(1, 5):
            g = construct(k, sharp_extra=extra, star9=True)
            assert len(g) == 2*(L+1)**(k-1) + 2**k - 1
            assert sum(g.color) == (L+1)**(k-1)
            assert len(list(components(g, range(len(g))))) == 1 and degenerate_two(g)
            counts['constructions'] += 1
            for w in windows(g, 2):
                assert forest(g, w)
                counts['windows'] += 1
                for cc in components(g, w):
                    assert max(len(g.adj[v] & cc) for v in cc) == len(cc)-1
                    counts['star9_components'] += 1
            if k <= 3:
                assert girth(g) >= 2*L+2
                counts['girths'] += 1
    for sharp in (False, True):
        for k in (1, 2, 3):
            g = construct(k, sharp_extra=0) if sharp else construct(k, [2]*(k-1))
            for starred in (True, False):
                value = k + (not starred)
                assert not exact_bfs(g, 2, starred, value-1)
                assert exact_bfs(g, 2, starred, value)
                counts['exact_rank_decisions'] += 2
    for r in range(1, 7):
        assert clique_path_bfs((r,r,r)) == r
        assert clique_path_bfs((r+1,r,r+1,r,r+1)) == r+1
        counts['clique_path_exact'] += 2
    print('PASS', counts)

if __name__ == '__main__':
    main()
