#!/usr/bin/env python3
"""Independent exact Q8 threshold-7 certificate, Agent 133.
Python >=3.10; standard library; no numerical solver or random search.
See exact-max-q8-agent133.md for reductions and exhaustive-search proof.
"""
from itertools import combinations

D = 8
EVEN = tuple(x for x in range(1 << D) if x.bit_count() % 2 == 0)
ODD = tuple(x for x in range(1 << D) if x.bit_count() % 2 == 1)


def neighbors(x):
    return frozenset(x ^ (1 << i) for i in range(D))


def harper_table():
    # Simplicial order, with lex order on subsets at each weight.
    order = sorted(range(128), key=lambda x: (x.bit_count(), -x))
    closed = set()
    boundary = []
    for m, x in enumerate(order[:55], 1):
        closed.add(x)
        closed.update(x ^ (1 << i) for i in range(7))
        boundary.append(len(closed) - m)
    assert min(boundary[9:]) == 28 > 26
    assert min(boundary[4:]) == 21 > 20
    return boundary


class Pack:
    """Use a bitset of compatible block *indices*, with literal vertex sets."""
    def __init__(self, points, centers):
        self.points = frozenset(points)
        self.N = {x: neighbors(x) & self.points for x in centers}
        self.blocks = [(self.N[x], (x,)) for x in centers]
        self.blocks += [(self.N[x] | self.N[y], (x, y))
                        for x, y in combinations(centers, 2)
                        if (x ^ y).bit_count() == 2]
        assert all(len(b) == (8 if len(t) == 1 else 14)
                   for b, t in self.blocks)
        self.point_blocks = {x: sum(1 << i for i, (b, _) in enumerate(self.blocks)
                                    if x in b) for x in self.points}
        self.conflicts = [sum(1 << i for i, (b, _) in enumerate(self.blocks)
                              if b & a) for a, _ in self.blocks]
        self.pair_mask = sum(1 << i for i, (_, t) in enumerate(self.blocks)
                             if len(t) == 2)
        self.all_mask = (1 << len(self.blocks)) - 1
        self.single_mask = self.all_mask ^ self.pair_mask

    def solve(self, p, s, occupied=frozenset()):
        free = self.points - occupied
        opts = self.all_mask
        for x in occupied:
            opts &= ~self.point_blocks[x]
        slack = len(free) - 14 * p - 8 * s
        assert slack >= 0
        nodes = 0

        def dfs(free, opts, p, s, h):
            nonlocal nodes
            nodes += 1
            assert len(free) == 14 * p + 8 * s + h
            if p == s == 0:
                return ()
            if p == 0:
                opts &= self.single_mask
            if s == 0:
                opts &= self.pair_mask
            if (opts & self.pair_mask).bit_count() < p:
                return None
            if (opts & self.single_mask).bit_count() < s:
                return None
            uncovered = frozenset(x for x in free if not opts & self.point_blocks[x])
            if len(uncovered) > h:
                return None
            free -= uncovered
            h -= len(uncovered)
            point = min(free, key=lambda x: ((opts & self.point_blocks[x]).bit_count(), x))
            choices = opts & self.point_blocks[point]
            while choices:
                bit = choices & -choices
                choices ^= bit
                i = bit.bit_length() - 1
                b, t = self.blocks[i]
                assert b <= free
                ans = dfs(free - b, opts & ~self.conflicts[i],
                          p - (len(t) == 2), s - (len(t) == 1), h)
                if ans is not None:
                    return (t,) + ans
            if h:
                return dfs(free - {point}, opts & ~self.point_blocks[point], p, s, h - 1)
            return None

        answer = dfs(free, opts, p, s, slack)
        return answer, nodes, slack


def cases(n, capacity):
    return [(p, n - 2 * p) for p in range(n // 2, -1, -1)
            if 14 * p + 8 * (n - 2 * p) <= capacity]


def pure_parity():
    pack = Pack(ODD, EVEN)
    assert len(pack.blocks) == 128 + 1792
    fixed = neighbors(0) | neighbors(3)
    assert len(fixed) == 14
    expected = {18: [(9, 0), (8, 2)], 17: [(8, 1), (7, 3), (6, 5), (5, 7), (4, 9)]}
    for n in (18, 17):
        assert cases(n, 128) == expected[n]
        for p, s in cases(n, 128):
            ans, nodes, slack = pack.solve(p - 1, s, fixed)
            print('pure', n, p, s, 'slack', slack, 'nodes', nodes, 'answer', ans)
            assert ans is None


def mixed_single_low():
    points = tuple(x for x in EVEN if x)
    centers = tuple(x for x in ODD if x.bit_count() != 1)
    pack = Pack(points, centers)
    # a=0 reduces to pure 18 (since 0 not in any odd center's neighborhood).
    # Remaining special component representatives, by permutations fixing 0.
    expected = {(1,): (7, [(8, 1)]),
                (1, 7): (13, [(8, 0), (7, 2)]),
                (1, 2): (13, [(8, 0), (7, 2)]),
                (1, 2, 13): (19, [(7, 1), (6, 3)]),
                (1, 2, 4): (18, [(7, 1), (6, 3)])}
    for special, (volume, expected_cases) in expected.items():
        occupied = frozenset.union(*(neighbors(x) - {0} for x in special))
        assert len(occupied) == volume
        assert cases(18 - len(special), 127 - volume) == expected_cases
        for p, s in expected_cases:
            ans, nodes, slack = pack.solve(p, s, occupied)
            print('mixed', special, p, s, 'slack', slack, 'nodes', nodes, 'answer', ans)
            assert ans is None


def local_reduction_check():
    # With |S|=145, e(U)<=9. For m=2..9 choose a minimum-degree low vertex.
    for m in range(2, 10):
        a = 8 - 9 // m
        assert a * (a - 1) // 2 - (m - 1) > a
    # With |S|=146, e(U)<=2, m<=4, every low vertex has a>=6.
    for m in range(1, 5):
        assert 6 * 5 // 2 - (m - 1) > 6


def lower_witness():
    def syndrome(x):
        r = 0
        for i in range(8):
            if x >> i & 1:
                r ^= i
        return r
    code = [x for x in EVEN if syndrome(x) == 0]
    assert len(code) == 16
    assert all(len(neighbors(y) & set(code)) == 1 for y in ODD)
    # Orient all edges toward the odd endpoint except when the even endpoint
    # is in the code, in which case orient toward that code vertex.
    indeg = [0] * 256
    for x in EVEN:
        for y in neighbors(x):
            indeg[x if x in code else y] += 1
    assert sum(i >= 7 for i in indeg) == 144
    assert sum(indeg) == 1024
    print('code', code, 'high', sum(i >= 7 for i in indeg))


if __name__ == '__main__':
    print('Harper boundary:', harper_table())
    local_reduction_check()
    pure_parity()
    mixed_single_low()
    lower_witness()
    print('ALL EXACT CHECKS PASS: Q8 threshold-7 maximum 144')
