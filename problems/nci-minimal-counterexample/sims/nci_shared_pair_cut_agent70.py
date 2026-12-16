#!/usr/bin/env python3
"""Exact shared-pair triangle-block game and cut-fiber quotient.

No third-party packages.  The 33-vertex instance disproves sufficiency of
point-trace reachability in the local guard graph.  Small random cases
compare the complete literal (point,pair) graph with the cut quotient,
including every fiber and every adjacency, not just the winning verdict.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from itertools import combinations
import random


def bit(s, i):
    return (s >> i) & 1


def bits(s):
    while s:
        b = s & -s
        yield b.bit_length() - 1
        s ^= b


@dataclass(frozen=True)
class Fiber:
    homogeneous: int
    cut: int
    baseline: int
    forced: int
    forbidden: int
    caps: tuple

    def accepts(self, z):
        return (not z & ~self.homogeneous and self.forced & z == self.forced
                and not z & self.forbidden
                and all((z & c).bit_count() <= 1 for c in self.caps))

    def pair_bits(self, crossing, slack):
        assert self.accepts(slack)
        return crossing | (self.baseline ^ slack)


class System:
    def __init__(self, n, blocks, extra_pairs=()):
        self.n = n
        self.blocks = tuple((u, tuple(sorted(m))) for u, m in blocks)
        assert all(len(m) == 3 and len(set(m)) == 3 and u not in m
                   and all(0 <= x < n for x in (u, *m)) for u, m in self.blocks)
        marks = [m for u, m in self.blocks]
        assert len(set(marks)) == len(marks)
        arcs = [tuple(sorted((u, x))) for u, m in self.blocks for x in m]
        assert len(set(arcs)) == len(arcs)
        self.pairs = tuple(sorted(set(extra_pairs) | {p for m in marks for p in combinations(m, 2)}))
        assert all(0 <= a < b < n for a, b in self.pairs)
        assert not set(arcs) & set(self.pairs)
        self.k = len(self.pairs)
        self.full = (1 << n) - 1
        self.efull = (1 << self.k) - 1
        ei = {e: i for i, e in enumerate(self.pairs)}
        self.data = tuple((u, sum(1 << x for x in m),
                           sum(1 << ei[e] for e in combinations(m, 2)))
                          for u, m in self.blocks)
        self.inc = tuple(sum(1 << i for i, e in enumerate(self.pairs) if x in e)
                         for x in range(n))
        self.order = n + self.k + len(self.blocks) + 2
        self.bottom_mu = n - self.k - 1
        assert self.bottom_mu != 0, "bottom suppression requires nonzero Mobius value"

    def check_lattice(self):
        rows = [0, self.full] + [1 << x for x in range(self.n)]
        rows += [(1 << a) | (1 << b) for a, b in self.pairs]
        rows += [m | (1 << u) for u, m, _ in self.data]
        assert len(rows) == len(set(rows)) == self.order
        assert all(a & b in rows for a in rows for b in rows)
        mu = {}
        for r in sorted(rows, key=int.bit_count):
            mu[r] = 1 if r == 0 else -sum(v for s, v in mu.items() if s & r == s)
        assert mu[self.full] == self.bottom_mu
        assert {r for r in rows if mu[r] == 0} == {m | (1 << u) for u, m, _ in self.data}
        return mu

    def compatible(self, t, p):
        return all(0 <= (p & es).bit_count() - (t & m).bit_count() + bit(t, u) <= 1
                   for u, m, es in self.data)

    def block_bits(self, t, p):
        assert self.compatible(t, p)
        return tuple((p & es).bit_count() - (t & m).bit_count() + bit(t, u)
                     for u, m, es in self.data)

    def local_legal(self, t, x):
        for u, m, _ in self.data:
            if not bit(m, x):
                continue
            others = m ^ (1 << x)
            b = (t & others).bit_count()
            if b in (0, 2) and b // 2 != bit(t, u):
                return False
        return True

    def cut_data(self, t):
        cut = baseline = 0
        for i, (a, b) in enumerate(self.pairs):
            sa, sb = bit(t, a), bit(t, b)
            if sa != sb:
                cut |= 1 << i
            elif sa:
                baseline |= 1 << i
        return cut, baseline

    def fiber(self, t, c):
        cut, baseline = self.cut_data(t)
        assert not c & ~cut
        h = self.efull ^ cut
        force = forbid = 0
        caps = []
        for u, m, es in self.data:
            j = (t & m).bit_count()
            major = int(j >= 2)
            sigma = bit(t, u) ^ major
            if j in (0, 3):
                if sigma:
                    forbid |= es
                else:
                    caps.append(es)
                continue
            e = es & h
            assert e.bit_count() == 1
            r = (c & es & cut).bit_count()
            if major:
                r = 2 - r
            if sigma:
                if r == 2:
                    return None
                if r == 1:
                    forbid |= e
            elif r == 0:
                force |= e
            elif r == 2:
                forbid |= e
        f = Fiber(h, cut, baseline, force, forbid, tuple(caps))
        return f if f.accepts(force) else None

    def literal_neighbors(self, t, p):
        assert self.compatible(t, p)
        for i in range(self.k):
            q = p ^ (1 << i)
            if self.compatible(t, q):
                yield t, q
        for x in range(self.n):
            if (p & self.inc[x]) != (self.inc[x] if bit(t, x) else 0):
                continue
            s, q = t ^ (1 << x), p ^ self.inc[x]
            if self.compatible(s, q):
                yield s, q

    def cut_key(self, t, p):
        return t, p & self.cut_data(t)[0]

    def quotient_neighbors(self, t, c):
        f = self.fiber(t, c)
        assert f is not None
        for i in bits(f.cut):
            d = c ^ (1 << i)
            g = self.fiber(t, d)
            if g is not None:
                z = f.forced | g.forced
                if f.accepts(z) and g.accepts(z):
                    yield t, d
        for x in range(self.n):
            inc = self.inc[x]
            old = bit(t, x)
            if c & inc != (f.cut & inc if old else 0):
                continue
            s = t ^ (1 << x)
            new_cut, _ = self.cut_data(s)
            d = (c & ~inc) | (new_cut & inc if not old else 0)
            g = self.fiber(s, d)
            if g is None or (f.forced | g.forced) & inc:
                continue
            z = f.forced | g.forced
            if f.accepts(z) and g.accepts(z):
                yield s, d

    def check_complete_quotient(self):
        """Exhaustive literal states, fibers, and all quotient edges."""
        actual = defaultdict(set)
        representatives = defaultdict(set)
        for t in range(1 << self.n):
            for p in range(1 << self.k):
                key = self.cut_key(t, p)
                f = self.fiber(*key)
                predicted = f is not None and f.accepts((p ^ f.baseline) & f.homogeneous)
                assert predicted == self.compatible(t, p), (t, p)
                if not predicted:
                    continue
                representatives[key].add(p)
                for s, q in self.literal_neighbors(t, p):
                    k = self.cut_key(s, q)
                    if k != key:
                        actual[key].add(k)
        for key, ps in representatives.items():
            f = self.fiber(*key)
            assert f.pair_bits(key[1], f.forced) in ps
            assert set(self.quotient_neighbors(*key)) == actual[key], key
            # Explicitly verify the connectivity of each contracted fiber.
            todo = [f.pair_bits(key[1], f.forced)]
            seen = set(todo)
            for p in todo:
                for i in bits(f.homogeneous):
                    q = p ^ (1 << i)
                    if q in ps and q not in seen:
                        seen.add(q)
                        todo.append(q)
            assert seen == ps
        # All proposed quotient nodes have a literal representative.
        for t in range(1 << self.n):
            cut, _ = self.cut_data(t)
            c = cut
            while True:
                assert (self.fiber(t, c) is not None) == ((t, c) in representatives)
                if not c:
                    break
                c = (c - 1) & cut
        return sum(map(len, representatives.values())), len(representatives)


def false_positive():
    # x=0, y0..3=1..4. Four positive sources p0..3=5..8.
    # Two negative sources n0,n1=9,10; two homogeneous blockers 11,12.
    blocks = [(5+i, (0, 1+i, 1+((i+1) % 4))) for i in range(4)]
    blocks += [(9, (0, 1, 3)), (10, (0, 2, 4)),
               (11, (1, 2, 3)), (12, (1, 3, 4))]
    s = System(13, blocks)
    s.check_lattice()
    t = 0
    path = [0, 9, 10, 11, 12]
    for x in path:
        assert s.local_legal(t, x)
        t ^= 1 << x
    assert s.order == 33 and s.bottom_mu == 2
    assert not any(s.compatible(t, p) for p in range(1 << s.k))
    cut, _ = s.cut_data(t)
    c = cut
    while True:
        assert s.fiber(t, c) is None
        if not c:
            break
        c = (c - 1) & cut
    print(f"33-element false positive: {len(path)} local flips, {1 << s.k} literal pair assignments excluded, {1 << cut.bit_count()} cut assignments excluded; bottom mu={s.bottom_mu}")


def random_small():
    rng = random.Random(20261204)
    totals = [0, 0]
    cases = 0
    for n in range(5, 9):
        for _ in range(5):
            cand = [(u, m) for m in combinations(range(n), 3) for u in range(n) if u not in m]
            rng.shuffle(cand)
            blocks, selected, arcs, marks = [], set(), set(), set()
            for u, m in cand:
                es = set(combinations(m, 2))
                a = {tuple(sorted((u, x))) for x in m}
                if (m in marks or a & (selected | arcs) or es & arcs
                        or len(selected | es) > 8):
                    continue
                blocks.append((u, m))
                marks.add(m)
                selected |= es
                arcs |= a
                if len(blocks) >= 3:
                    break
            if n == len(selected) + 1:
                continue
            s = System(n, blocks)
            s.check_lattice()
            a, b = s.check_complete_quotient()
            totals[0] += a
            totals[1] += b
            cases += 1
    print(f"Exact quotient: {cases} seeded systems, {totals[0]} compatible literal states, {totals[1]} quotient states; all fibers and edges PASS")


if __name__ == '__main__':
    false_positive()
    random_small()
