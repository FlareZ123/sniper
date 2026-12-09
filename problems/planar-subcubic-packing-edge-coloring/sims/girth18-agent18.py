#!/usr/bin/env python3
"""Exact finite extension certificate for the planar girth-18 upper bound.

Python 3.10+ standard library only.  No external graph or SAT solver.
State index 3*b+p: binary label b, sole selected port p.
"""
from collections import Counter
from functools import lru_cache
from itertools import product

ALL = 63


def require(condition, detail):
    if not condition:
        raise AssertionError(detail)


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


@lru_cache(None)
def relation(length, b, c, s, t):
    """Exact selected-edge string relation, including the length-one case."""
    if length == 1:
        return s == t and (b ^ c) == 1 - s
    for interior in product((0, 1), repeat=length - 2):
        seq = (s,) + interior + (t,)
        if any(x and y for x, y in zip(seq, seq[1:])):
            continue
        if (length - sum(seq)) % 2 == (b ^ c):
            return True
    return False


def arm_domain(length, outside_label, outside_selected, arm_port):
    return sum(1 << i for i in range(6)
               if relation(length, i // 3, outside_label,
                           i % 3 == arm_port, outside_selected))


def arm_domains(arm_port):
    out = {}
    for length, b, t in product(range(1, 5), (0, 1), (0, 1)):
        mask = arm_domain(length, b, t, arm_port)
        out[mask] = max(length, out.get(mask, 0))
    return out


def minimal_masks(arm_port):
    ds = arm_domains(arm_port)
    mins = sorted(m for m in ds if not any(k != m and k & m == k for k in ds))
    one = {arm_domain(1, b, t, arm_port) for b, t in product((0, 1), repeat=2)}
    require(set(mins) == one and len(mins) == 4, ('minimal arm masks', mins))
    return mins


@lru_cache(None)
def support(length, port_u, port_v):
    """For each nonempty domain at u, union the supported states at v."""
    single = [sum(1 << j for j in range(6)
                  if relation(length, i // 3, j // 3,
                              i % 3 == port_u, j % 3 == port_v))
              for i in range(6)]
    table = [0] * 64
    for m in range(1, 64):
        bit = m & -m
        table[m] = table[m ^ bit] | single[bit.bit_length() - 1]
    return tuple(table)


def cycle_start_mask(weights, domains, start=0):
    """Cycle ports 0=arm, 1=previous, 2=next; return feasible start states."""
    n = len(weights)
    tables = [support(L, 2, 1) for L in weights]
    out = 0
    for first in bits(domains[start]):
        cur = 1 << first
        for k in range(n - 1):
            i = (start + k) % n
            cur = tables[i][cur] & domains[(i + 1) % n]
            if not cur:
                break
        if tables[(start - 1) % n][cur] & (1 << first):
            out |= 1 << first
    return out


# These are all dihedral types of a five-cycle of total weight >=18.
A = (2, 4, 4, 4, 4)
B = (3, 3, 4, 4, 4)
C = (3, 4, 3, 4, 4)
CASES = (
    ('A1', A, (1, 1, 4, 4, 4)),
    ('A2', A, (2, 2, 2, 2, 2)),
    ('B', B, (1, 2, 1, 4, 4)),
    ('C1', C, (1, 2, 2, 1, 4)),
    ('C2', C, (2, 1, 1, 2, 2)),
)


def check_pentagons():
    expected = {
        (4, 4, 4, 4, 4): (0, []),
        (3, 4, 4, 4, 4): (0, []),
        A: (1460, [(1, 1, 4, 4, 4), (2, 2, 2, 2, 2)]),
        B: (162, [(1, 2, 1, 4, 4)]),
        C: (20, [(1, 2, 2, 1, 4), (2, 1, 1, 2, 2)]),
    }
    ds = arm_domains(0)
    require(len(ds) == 9, ('arm domain count', ds))
    # Check coverage of all weight tuples, not just the named representatives.
    def canon(w):
        return min(tuple(v[i:] + v[:i]) for v in (w, w[::-1]) for i in range(5))
    actual = {canon(w) for w in product(range(1, 5), repeat=5) if sum(w) >= 18}
    require(actual == {canon(w) for w in expected}, 'weight representatives')
    for w, (expected_count, expected_max) in expected.items():
        count, lengths = 0, set()
        for domains in product(ds, repeat=5):
            if not cycle_start_mask(w, domains):
                count += 1
                lengths.add(tuple(ds[m] for m in domains))
        maxima = sorted(x for x in lengths
                        if not any(y != x and all(a <= b for a, b in zip(x, y))
                                   for y in lengths))
        require((count, maxima) == (expected_count, expected_max), (w, count, maxima))
        print('pentagon', w, 'bad domains', count, 'maxima', maxima, flush=True)


def check_transfer():
    """A pentagon with one free arm at an end of edge 0 allows >=3 of 4 states."""
    mins = minimal_masks(0)
    for w, j in product((A, B, C), (0, 1)):
        low = 4
        for ext in product(mins, repeat=4):
            it = iter(ext)
            domains = [ALL if i == j else next(it) for i in range(5)]
            start_mask = cycle_start_mask(w, domains, j)
            interface = 0
            for i in bits(start_mask):
                interface |= 1 << (2 * (i // 3) + (i % 3 == 0))
            low = min(low, interface.bit_count())
        require(low == 3, ('transfer', w, j, low))
        print('transfer', w, j, 'minimum', low, flush=True)
    # Both connecting-edge relations contain a bijection of four states.
    for b, s in product((0, 1), repeat=2):
        require(relation(1, b, b ^ (1 - s), s, s), 'length-one bijection')
        require(relation(2, b, 1 - b, s, 1 - s), 'length-two bijection')


def cycle_edges(weights, offset=0):
    return [(offset+i, offset+(i+1) % len(weights), L) for i, L in enumerate(weights)]


def distances(n, edges):
    d = [[1000] * n for _ in range(n)]
    for i in range(n):
        d[i][i] = 0
    for u, v, L in edges:
        d[u][v] = d[v][u] = L
    for k in range(n):
        for i in range(n):
            for j in range(n):
                d[i][j] = min(d[i][j], d[i][k] + d[k][j])
    return d


def extra_edges(n, base, limits):
    """All additional edge matchings on free ports preserving weighted girth >=18.

    A new edge of length L creates a cycle of length d(u,v)+L using a
    shortest old path. Conversely every new cycle uses the new edge and
    an old u-v path. Checking at insertion is exact for these patches.
    """
    deg = [0] * n
    for u, v, _ in base:
        deg[u] += 1
        deg[v] += 1
    require(all(x in (2, 3) for x in deg), 'base patch degrees')
    def visit(free, edges, extras):
        if not free:
            yield tuple(extras)
            return
        u, *rest = free
        yield from visit(rest, edges, extras)
        d = distances(n, edges)
        for v in rest:
            for L in range(max(1, 18 - d[u][v]), min(limits[u], limits[v]) + 1):
                e = (u, v, L)
                yield from visit([x for x in rest if x != v], edges + [e], extras + [e])
    yield from visit([i for i in range(n) if deg[i] == 2], list(base), [])


class PatchSolver:
    """Exact binary-constraint search; arc consistency only removes unsupported states."""
    def __init__(self, n, edges):
        self.n = n
        self.inc = [[] for _ in range(n)]
        self.adj = [[] for _ in range(n)]
        for u, v, _ in edges:
            self.inc[u].append(v)
            self.inc[v].append(u)
        require(all(len(x) in (2, 3) for x in self.inc), 'patch degrees')
        for u, v, L in edges:
            i, j = self.inc[u].index(v), self.inc[v].index(u)
            self.adj[u].append((v, support(L, i, j)))
            self.adj[v].append((u, support(L, j, i)))
        self.boundary = [i for i in range(n) if len(self.inc[i]) == 2]

    def propagate(self, domains, queue):
        while queue:
            u = queue.pop()
            for v, table in self.adj[u]:
                new = domains[v] & table[domains[u]]
                if new != domains[v]:
                    if not new:
                        return False
                    domains[v] = new
                    queue.append(v)
        return True

    def solve(self, domains):
        u = min((i for i in range(self.n) if domains[i].bit_count() > 1),
                key=lambda i: domains[i].bit_count(), default=-1)
        if u == -1:
            # Explicitly test the singleton assignment, even after propagation.
            return all(domains[v] & table[domains[i]]
                       for i in range(self.n) for v, table in self.adj[i])
        for state in bits(domains[u]):
            nxt = domains.copy()
            nxt[u] = 1 << state
            if self.propagate(nxt, [u]) and self.solve(nxt):
                return True
        return False

    def universal(self):
        # Every actual arm domain contains one of the four length-one masks.
        # Test all products of these inclusion-minimal domains.
        mins = minimal_masks(2)
        count = 0
        for ext in product(mins, repeat=len(self.boundary)):
            domains = [ALL] * self.n
            for u, m in zip(self.boundary, ext):
                domains[u] = m
            require(self.propagate(domains, list(range(self.n))) and self.solve(domains),
                    ('failed patch', self.inc, ext))
            count += 1
        return count


def check_hexagons():
    counts = Counter()
    profiles = 0
    cases = ((A, (2, 4, 4, 4, 2)), (B, (1, 4, 4, 4, 2)),
             (C, (1, 4, 4, 4, 2)), (C, (2, 4, 4, 4, 1)))
    for w, path in cases:
        seq = (0, 5, 6, 7, 8, 1)
        base = cycle_edges(w) + [(u, v, L) for u, v, L in zip(seq, seq[1:], path)]
        for extra in extra_edges(9, base, (4,) * 9):
            n = PatchSolver(9, base + list(extra)).universal()
            counts[len(extra)] += 1
            profiles += n
            print('hexagon patch', w, path, extra, 'profiles', n, flush=True)
    require(counts == {0: 4, 1: 3}, ('hexagon patch count', counts))
    require(profiles == 68608, ('hexagon profiles', profiles))


def check_joined_pentagons():
    types = [(name, w, limit, j) for name, w, limit in CASES for j in (0, 1)]
    counts = Counter()
    profiles = 0
    for i, (name, w, limit, j) in enumerate(types):
        for name2, w2, limit2, k in types[i:]:
            for L in range(1, min(limit[j], limit2[k]) + 1):
                base = cycle_edges(w) + cycle_edges(w2, 5) + [(j, k + 5, L)]
                for extra in extra_edges(10, base, limit + limit2):
                    counts[len(extra)] += 1
                    # The no-extra case is covered by the transfer lemma.
                    if extra:
                        profiles += PatchSolver(10, base + list(extra)).universal()
    require(counts == {0: 70, 1: 217}, ('joined patch count', counts))
    require(profiles == 888832, ('joined profiles', profiles))
    print('joined pentagon patches', dict(sorted(counts.items())),
          'extra-edge profiles', profiles, flush=True)


def main():
    check_pentagons()
    check_transfer()
    check_hexagons()
    check_joined_pentagons()
    print('PASS: all girth-18 finite patch extension obligations')


if __name__ == '__main__':
    main()
