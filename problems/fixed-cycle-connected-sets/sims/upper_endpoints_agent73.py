#!/usr/bin/env python3
"""Literal independent checks for the C-3 and C-4 zero-surplus endpoint formulas."""
from itertools import combinations


def adjacency(n, edges):
    g = [0] * n
    for u, v in edges:
        assert u != v and not (g[u] >> v & 1)
        g[u] |= 1 << v
        g[v] |= 1 << u
    return g


def flood(g, allowed, seeds):
    seen = seeds
    frontier = seeds
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        extra = g[bit.bit_length() - 1] & allowed & ~seen
        seen |= extra
        frontier |= extra
    return seen


def stats(n, edges):
    g = adjacency(n, edges)
    counts = [0] * 4
    for m in range(1 << (n - 2)):
        interior = m << 2
        for k, (roots, seeds) in enumerate(((1, 1), (2, 2), (3, 3), (3, 1))):
            allowed = interior | roots
            counts[k] += flood(g, allowed, seeds) == allowed
    return tuple(counts)


def connected_count(g):
    return sum(flood(g, m, m & -m) == m for m in range(1, 1 << len(g)))


def simple_cycles(g):
    # Start at the smallest vertex, count the two orientations separately.
    total = 0
    for start in range(len(g)):
        def visit(v, used):
            hits = int(used.bit_count() >= 3 and bool(g[v] & (1 << start)))
            todo = g[v] & ~used & ~((1 << (start + 1)) - 1)
            while todo:
                bit = todo & -todo
                todo ^= bit
                hits += visit(bit.bit_length() - 1, used | bit)
            return hits
        total += visit(start, 1 << start)
    assert total % 2 == 0
    return total // 2


def paths(g, u=0, v=1):
    def visit(x, used):
        if x == v:
            return 1
        todo = g[x] & ~used
        ans = 0
        while todo:
            bit = todo & -todo
            todo ^= bit
            ans += visit(bit.bit_length() - 1, used | bit)
        return ans
    return visit(u, 1 << u)


def twins(edges, u, v, first, count):
    edges.extend((z, x) for z in range(first, first + count) for x in (u, v))


def subdiv(edges, i, z):
    a, b = edges[i]
    return edges[:i] + edges[i + 1:] + [(a, z), (b, z)]


def verify():
    triangles = [(0, 2), (0, 3), (2, 3), (1, 2), (1, 4), (2, 4)]
    diamond = [(0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    assert stats(5, triangles) == (6, 6, 8, 4)
    tri_sub = [stats(6, subdiv(triangles, i, 5)) for i in range(6)]
    assert max(sum(s[:3]) for s in tri_sub) == 36
    connector = [(0, 2), (0, 3), (2, 3), (1, 5), (1, 4), (5, 4), (2, 5)]
    assert stats(6, connector) == (8, 8, 16, 4)
    dia_sub = [stats(5, subdiv(diamond, i, 4)) for i in range(5)]
    assert max(4 * s[0] + s[1] + 4 * s[2] for s in dia_sub) == 66
    assert simple_cycles(adjacency(5, triangles)) == 2
    assert paths(adjacency(5, triangles)) == 4
    cases = 0
    for C in range(6, 12):
        # C-3: two triangles sharing their junction, plus C-2 common twins.
        e = triangles.copy()
        twins(e, 0, 1, 5, C - 2)
        g = adjacency(C + 3, e)
        assert simple_cycles(g) == C * (C + 1) // 2 + C - 3
        assert connected_count(g) == 20 * 2 ** (C - 2) + C
        cases += 1
        # C-4: two diamond edges, triangle and pendant leaf at u.
        r = C - 2
        e = []
        twins(e, 0, 1, 2, r)
        e += [(2, 3), (4, 5)]
        a, b, c = r + 2, r + 3, r + 4
        e += [(0, a), (0, b), (a, b), (0, c)]
        g = adjacency(C + 3, e)
        assert simple_cycles(g) == C * (C + 1) // 2 + C - 4
        best = 17 * 2 ** (C - 2) + C - 4
        assert connected_count(g) == best
        cases += 1
        # Same-density competitors, both allocations of two diamond edges.
        for y in range(1, C - 2):
            t = C - 2 - y
            for k in range(3):
                if y < 2 * k or t < 2 * (2 - k):
                    continue
                e = [(1, 2)]
                twins(e, 0, 1, 3, y)
                twins(e, 0, 2, 3 + y, t)
                e += [(3 + 2 * j, 4 + 2 * j) for j in range(k)]
                e += [(3 + y + 2 * j, 4 + y + 2 * j) for j in range(2 - k)]
                a, b = C + 1, C + 2
                e += [(0, a), (0, b), (a, b)]
                g = adjacency(C + 3, e)
                assert simple_cycles(g) == C * (C + 1) // 2 + C - 4
                expected = 17 * 2 ** (C - 2) - 3 * (2 ** y + 2 ** t) + C - 1
                assert connected_count(g) == expected < best
                cases += 1
    print('two-triangle atom and six first subdivisions, one connector PASS')
    print('five diamond first subdivisions PASS')
    print(f'{cases} literal full-graph cycle and connected-set counts PASS')


if __name__ == '__main__':
    verify()
