#!/usr/bin/env python3
"""Independent exact oracle for D4-free cyclic cores and transitive sinks.

Usage: python3 audit_d4_agent145.py [--core-max 12] [--sink-max 8]
No author implementation imports; literal graph BFS tests mathematical algorithms.
"""
from bisect import bisect_right
from collections import defaultdict
from itertools import combinations
from functools import lru_cache
import argparse


def compositions(n):
    for mask in range(1 << (n - 1)):
        c, a = [], 1
        for i in range(n - 1):
            if mask >> i & 1:
                c.append(a); a = 1
            else:
                a += 1
        c.append(a); c = tuple(c)
        if len(c) >= 3 and len(c) % 2 and c == min(c[i:] + c[:i] for i in range(len(c))):
            yield c


def bits(mask):
    while mask:
        b = mask & -mask; mask ^= b
        yield b.bit_length() - 1


class Core:
    def __init__(self, c):
        self.c, self.N, self.q = tuple(c), sum(c), len(c)
        self.r = self.q // 2
        p = [0]
        for b in c:
            p.append(p[-1] + b)
        self.p = p
        self.alpha = max(sum(c[(j + i) % self.q] for i in range(self.r + 1))
                         for j in range(self.q))

    def start(self, j):
        a, b = divmod(j, self.q)
        return a * self.N + self.p[b]

    def block(self, x):
        a, b = divmod(x, self.N)
        return a * self.q + bisect_right(self.p, b) - 1

    def R(self, x):
        return self.start(self.block(x) + self.r + 1) - 1

    def arcs(self):
        # Literal tournament definition, not the lift or wrap formulas.
        owner = [j for j, b in enumerate(self.c) for _ in range(b)]
        return [sum(1 << v for v in range(self.N)
                    if (owner[u] == owner[v] and u < v)
                    or 0 < (owner[v] - owner[u]) % self.q <= self.r)
                for u in range(self.N)]

    def lift(self, mask):
        a = tuple(bits(mask))
        if not a:
            return a
        candidates = []
        for i in range(len(a)):
            v = a[i:] + tuple(x + self.N for x in a[:i])
            if v[-1] <= self.R(v[0]):
                candidates.append(v)
        assert len(candidates) == 1, (self.c, mask, candidates)
        return candidates[0]

    @lru_cache(None)
    def regions(self, k):
        return tuple(x for x in range(self.N) if self.R(x) == x + k - 1)

    def region(self, k, x):
        a = self.regions(k); z, v = divmod(x, self.N)
        i = bisect_right(a, v - 1)
        return (a[i] + z * self.N if i < len(a) else a[0] + (z + 1) * self.N)

    def prev(self, k, s):
        a = self.regions(k); z, v = divmod(s, self.N)
        i = a.index(v)
        return a[i - 1] + (z - (i == 0)) * self.N

    def low(self, k, s):
        p = self.prev(k, s)
        return next(x for x in range(p + 1, s + 1) if self.R(x) >= x + k - 1)

    def extremal(self, k, s):
        l = self.low(k, s)
        return tuple(range(l, l + k)), tuple(range(s, s + k))

    def open(self, s):
        return s + 1 == self.start(self.block(s) + 1)

    def entry(self, k, s):
        return (self.start(self.block(s)),) + tuple(range(s + 1, s + k))

    def departure(self, k, s):
        p = self.prev(k, s)
        return tuple(range(p + 1, p + k)) + (self.R(p + 1),)

    @staticmethod
    def below(a, b):
        return all(x <= y for x, y in zip(a, b))

    def least_wrap(self, a, l, s):
        # Scan all donor blocks; compute minimum possible retained prefix.
        for d in range(self.block(a[-1]), self.block(self.R(s)) + 1):
            u = [max(a[0], self.start(d - self.r))]
            for x in a[1:-1]:
                u.append(max(x, u[-1] + 1))
            y = max(l, self.start(self.block(u[-1]) - self.r))
            if u[0] <= s and u[-1] < self.start(d) and y < self.start(d - self.r):
                return (y, *u)
        return None

    @lru_cache(None)
    def local_floor(self, a):
        k = len(a); s = self.region(k, a[0]); l = self.low(k, s)
        f = self.least_wrap(a, l, s)
        if f is None:
            return None
        for _ in range(k * (self.N + k) + 1):
            g = self.least_wrap(f, l, s)
            if g is None or g == f:
                return f
            assert self.below(g, f), (self.c, a, f, g)
            f = g
        raise AssertionError('descending iteration exceeded bound')

    def local(self, a, b):
        k = len(a)
        assert self.region(k, a[0]) == self.region(k, b[0])
        if self.below(a, b):
            return True
        f = self.local_floor(a)
        return f is not None and self.below(f, b)

    def reach(self, a, b):
        k = len(a)
        assert len(b) == k
        if k <= 1 or not self.regions(k):
            return True
        a = tuple(x - a[0] // self.N * self.N for x in a)
        seen = set()
        while a not in seen:
            seen.add(a)
            s, t = self.region(k, a[0]), self.region(k, b[0])
            if (s - t) % self.N == 0:
                bb = tuple(x + s - t for x in b)
                if self.local(a, bb):
                    return True
            p = self.prev(k, s)
            if not self.open(p) or not self.local(a, self.departure(k, s)):
                return False
            a = self.entry(k, p)
            a = tuple(x - a[0] // self.N * self.N for x in a)
        return False

    def strong(self, k):
        # New O(number of regions) criterion, not all H_s/L_t pairs.
        ss = self.regions(k)
        if k <= 1 or not ss:
            return True
        if len(ss) == 1:
            s = ss[0]; l, h = self.extremal(k, s)
            if self.local(h, l):
                return True
        for s in ss:
            p = self.prev(k, s)
            if not self.open(s) or not self.open(p):
                return False
            l, h = self.extremal(k, s)
            if not self.local(h, self.departure(k, s)):
                return False
            if not self.local(self.entry(k, s), l):
                return False
        return True

    def sink_reach(self, A, B, size):
        # Arbitrary pair in a cyclic core dominating a transitive sink.
        assert A.bit_count() == B.bit_count()
        coremask = (1 << self.N) - 1
        s, t = A & coremask, B & coremask
        a, b = tuple(bits(A >> self.N)), tuple(bits(B >> self.N))
        p, q = len(a), len(b)
        assert all(x < size for x in a + b)
        if p > q or not self.below(a, b[q-p:]):
            return False
        k = t.bit_count()
        if k <= 1:
            return True
        x, y = self.lift(s), self.lift(t)
        # Only consecutive windows of the original lifted ordered subset
        # are needed; each such window can reach every subset with same first.
        return any(self.reach(x[i:i+k], y) for i in range(len(x) - k + 1))


def graph(core, sink=0):
    n = core.N + sink
    out = core.arcs()
    tail = ((1 << n) - 1) ^ ((1 << core.N) - 1)
    out = [x | tail for x in out] + [((1 << n) - 1) ^ ((1 << (u + 1)) - 1)
                                       for u in range(core.N, n)]
    valid = [True] * (1 << n)
    for i, j, k in combinations(range(n), 3):
        cyc = (out[i] >> j & 1) + (out[j] >> k & 1) + (out[k] >> i & 1)
        if cyc == 0 or cyc == 3:
            valid[(1 << i) | (1 << j) | (1 << k)] = False
    states = defaultdict(list)
    for mask in range(1 << n):
        if valid[mask] and any(not valid[mask ^ (1 << j)] for j in bits(mask)):
            valid[mask] = False
        if valid[mask]:
            states[mask.bit_count()].append(mask)
    adj = {}
    for st in states.values():
        for mask in st:
            adj[mask] = tuple(mask ^ (1 << u) ^ (1 << v)
                              for u in bits(mask) for v in bits(out[u] & ~mask)
                              if valid[mask ^ (1 << u) ^ (1 << v)])
    return states, adj


def bfs(a, adj):
    queue = [a]; seen = {a}
    for v in queue:
        for w in adj[v]:
            if w not in seen:
                seen.add(w); queue.append(w)
    return seen


def run(core_max, sink_max):
    strong_cases = pair_cases = comparisons = 0
    for n in range(3, core_max + 1):
        for c in compositions(n):
            core = Core(c)
            states, adj = graph(core)
            rev = {a: [] for a in adj}
            for a, xs in adj.items():
                for b in xs:
                    rev[b].append(a)
            assert max(states) == core.alpha
            for k, st in states.items():
                s = st[0]
                actual = len(bfs(s, adj)) == len(st) and len(bfs(s, rev)) == len(st)
                pred = core.strong(k)
                assert actual == pred, ('strong', c, k, actual, pred)
                strong_cases += 1
            if n <= sink_max:
                for b in range(sink_max - n + 1):
                    states2, adj2 = graph(core, b)
                    for k, st in states2.items():
                        for a in st:
                            actual = bfs(a, adj2)
                            for z in st:
                                pred = core.sink_reach(a, z, b)
                                assert pred == (z in actual), ('pair', c, b, k, a, z, pred)
                                comparisons += 1
                        pair_cases += 1
            # Bound memoization across instances.
            Core.regions.cache_clear(); Core.local_floor.cache_clear()
        print(f'core n={n}: strong={strong_cases}, pair layers={pair_cases}, pairs={comparisons}', flush=True)
    print('PASS: independent literal BFS', strong_cases, pair_cases, comparisons, flush=True)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--core-max', type=int, default=12)
    ap.add_argument('--sink-max', type=int, default=8)
    a = ap.parse_args()
    run(a.core_max, a.sink_max)
