#!/usr/bin/env python3
"""Exact threshold profile for a single monomial equal to a nonzero constant.
No external dependencies. All arithmetic is integer arithmetic. Run Python 3.
"""
from itertools import combinations


def bipartite(edges):
    g = {}
    for u, v in edges:
        if u == v:
            return False
        g.setdefault(u, []).append(v)
        g.setdefault(v, []).append(u)
    color = {}
    for u in g:
        if u in color:
            continue
        color[u] = 0
        queue = [u]
        for v in queue:
            for w in g[v]:
                if w not in color:
                    color[w] = 1 - color[v]
                    queue.append(w)
                elif color[w] == color[v]:
                    return False
    return True


def odd_cycles(edges):
    """All simple odd cycles, once up to rotation/reversal."""
    g = {}
    for u, v in edges:
        g.setdefault(u, set()).add(v)
        g.setdefault(v, set()).add(u)
    for start in sorted(g):
        def visit(path):
            v = path[-1]
            for w in sorted(g[v]):
                if w == start:
                    if len(path) >= 3 and len(path) % 2 and path[1] < v:
                        yield tuple(path)
                elif w > start and w not in path:
                    yield from visit(path + [w])
        yield from visit([start])


def monoid(D, generators):
    """Reachable sums <= D: ascending dynamic program."""
    M = 1
    mask = (1 << (D + 1)) - 1
    for g in generators:
        for _ in range(D // g):
            new = M | ((M << g) & mask)
            if new == M:
                break
            M = new
    return M


def analyze(D, a, b):
    """Closure under addition and symmetry, forbidding every diagonal."""
    forbidden = {D - (a+b)*r for r in range(D // (a+b) + 1)}
    rules = [set() for _ in range(D + 1)]
    pairs = []
    for r in range(D // a + 1):
        for s in range((D - a*r) // b + 1):
            x, y = D - a*r - b*s, D - a*s - b*r
            if y < 0:
                forbidden.add(x)
            else:
                rules[x].add(y)
            if r < s and y >= 0:
                pairs.append((r, s, x, y))
    ban = sum(1 << x for x in forbidden)
    mask = (1 << (D + 1)) - 1
    rm = [sum(1 << y for y in row) for row in rules]

    def close(seed):
        # Add each new element once. The last-added member of any pair
        # forces its sum with every already-present member, including itself.
        M = 1
        todo = (seed | rm[0]) & ~1
        if ban & 1:
            return None
        while todo:
            if todo & ban:
                return None
            bit = todo & -todo
            todo ^= bit
            i = bit.bit_length() - 1
            M |= bit
            todo |= ((M << i) | rm[i]) & mask & ~M
        return M

    base = close(0)
    if base is None:
        return None
    union = [(r, s) for r, s, x, y in pairs
             if close((1 << x) | (1 << y)) is not None]
    if bipartite(union):
        return None
    # Every actual odd cycle is in this finite union; force its edges jointly.
    feasible = []
    for cy in odd_cycles(union):
        seed = 0
        for r, s in zip(cy, cy[1:] + cy[:1]):
            seed |= 1 << (D-a*r-b*s)
            seed |= 1 << (D-a*s-b*r)
        if close(seed) is not None:
            feasible.append(cy)
    if not feasible:
        return (union, feasible, None)
    allow = [g for g in range(1, D+1) if close(1 << g) is not None]

    def witnesses(k):
        for gens in combinations(allow, k):
            M = monoid(D, gens)
            if M & ban or base & ~M:
                continue
            if any((M >> i) & 1 and rm[i] & ~M for i in range(D+1)):
                continue
            edges = [(r, s) for r, s, x, y in pairs if M >> x & 1]
            if not bipartite(edges):
                yield gens, edges
    return union, feasible, witnesses


def directed_edges(D, a, b, gens):
    """Independent direct valuation check for published witnesses."""
    M = {0}
    for n in range(1, D+1):
        if any(n-g in M for g in gens):
            M.add(n)
    return {(r, s) for r in range(D+1) for s in range(D+1)
            if D-a*r-b*s in M}


def main():
    # Prove arbitrary-generator exclusion through D=34; then exclude all
    # smaller counts before the next record. Search exact k up to current best.
    # The upper-bound witnesses are independently verified below.
    best = 6
    records = []
    candidate_counts = {}
    for D in range(1, 47):
        union_count = feasible_count = 0
        for a in range(1, D):
            for b in range(a+1, D+1):
                data = analyze(D, a, b)
                if data is None:
                    continue
                union, feasible, witnesses = data
                union_count += 1
                if not feasible:
                    continue
                feasible_count += 1
                assert D >= 35, (D, a, b, union, feasible)
                for k in range(1, best):
                    w = next(witnesses(k), None)
                    if w is not None:
                        best = k
                        records.append((D, k, a, b, w[0], w[1]))
                        break
        candidate_counts[D] = (union_count, feasible_count)
        print(D, union_count, feasible_count, best)
    assert [(D,k) for D,k,*_ in records] == [(35,5),(40,4),(43,3),(46,2)], records
    expected = [
        (35,6,8,(13,14,15,19,23), {(0,1),(0,2),(1,2)}),
        (40,7,9,(11,15,16,17), {(0,1),(0,2),(1,2)}),
        (43,8,10,(6,15,17), {(0,1),(0,2),(1,2)}),
        (46,8,9,(7,10), {(0,1),(0,2),(0,4),(1,2)}),
    ]
    from math import gcd
    for D,a,b,gens,undirected in expected:
        E = directed_edges(D,a,b,gens)
        assert E == undirected | {(s,r) for r,s in undirected}
        assert gcd(*gens) == 1
    print('RECORDS:', records)
    print('PASS: exact threshold profile and four prime-independent witnesses')


if __name__ == '__main__':
    main()
