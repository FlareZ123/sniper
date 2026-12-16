#!/usr/bin/env python3
"""Independent literal NCI replay of weighted antichain-exception schedules.

Python 3, standard library only.  The scheduler is the constructive proof;
no BFS/search for a winning word is used.  The independent lift recomputes
both Mobius systems, and asserts every literal upset toggle.
"""
from itertools import combinations
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def faces(facets):
    out = {0}
    for f in facets:
        s = f
        while s:
            out.add(s)
            s = (s - 1) & f
    return out


def chi(facets):
    return sum((-1) ** (s.bit_count() - 1) for s in faces(facets) if s)


def adjust_chi(facets, extra_cycles=0):
    """Disjoint points or bouquets of triangles (1-dimensional cycles)."""
    facets = list(facets)
    n = max(facets, default=0).bit_length()
    delta = 1 - chi(facets)
    if delta >= 0:
        for _ in range(delta):
            facets.append(1 << n)
            n += 1
    else:
        v = 1 << n
        n += 1
        for _ in range(1 - delta):
            a, b = 1 << n, 1 << (n + 1)
            n += 2
            facets.extend([v | a, a | b, b | v])
    for _ in range(extra_cycles):
        a, b, c = (1 << (n + i) for i in range(3))
        n += 3
        facets.extend([a | b, b | c, c | a])
    assert chi(facets) == 1
    return facets


class LiteralGame:
    def __init__(self, rows):
        # rows are a finite intersection-closed family of subset masks,
        # listed in any order, with actual empty bottom and unique top.
        self.rows = sorted(set(rows), key=lambda x: (x.bit_count(), x))
        self.n = n = len(self.rows)
        self.U = n - 1
        assert self.rows[0] == 0
        assert all(s & self.rows[-1] == s for s in self.rows)
        self.full = ((1 << n) - 1) ^ 1
        self.up = [0] * n
        self.down = [0] * n
        for j, t in enumerate(self.rows):
            for i, s in enumerate(self.rows[:j+1]):
                if s & t == s:
                    self.up[i] |= 1 << j
                    self.down[j] |= 1 << i
        # Independent lower and upper Mobius recursions.
        self.lo = [1] + [0] * (n - 1)
        self.hi = [0] * (n - 1) + [1]
        for x in range(1, n):
            self.lo[x] = -sum(self.lo[z] for z in bits(self.down[x] ^ (1 << x)))
        for x in range(n-2, -1, -1):
            self.hi[x] = -sum(self.hi[z] for z in bits(self.up[x] ^ (1 << x)))
        assert self.lo[self.U] == 0 and all(self.lo[x] for x in range(1, self.U))
        self.state = 0
        self.word = []

    @classmethod
    def from_facets(cls, facets):
        fs = faces(facets)
        all_v = 0
        for f in facets:
            all_v |= f
        return cls(fs | {all_v | (1 << all_v.bit_length())})

    def move(self, x, positive):
        D = self.up[x]
        assert x and self.lo[x], ('forbidden', x)
        assert self.state & D == (0 if positive else D), ('literal guard', x, positive)
        self.state ^= D
        self.word.append((x, positive))


class TwoLayer:
    def __init__(self, g):
        self.g = g
        proper = g.full ^ (1 << g.U)
        def maximal(S):
            return sum(1 << x for x in bits(S) if g.up[x] & S == 1 << x)
        self.B = maximal(proper)
        self.E = maximal(proper ^ self.B)
        self.P = proper ^ self.B ^ self.E
        self.A = sum(1 << x for x in bits(self.P) if g.down[x] & self.P == 1 << x)
        self.m = self.B.bit_count()
        self.C = self.m - 1
        self.d = [(u & self.B).bit_count() for u in g.up]
        self.M = [self.m - d for d in self.d]
        self.k = [self.d[x] - 1 if self.E >> x & 1 else 0 for x in range(g.n)]
        self.K = sum(self.k)
        self.I = [sum(self.k[e] for e in bits(u & self.E)) for u in g.up]
        self.Kx = [self.K - i for i in self.I]
        self.w = [-g.hi[x] if self.P >> x & 1 else 0 for x in range(g.n)]
        assert self.W(self.P) == self.K - self.C
        assert self.m > 0

    def W(self, S):
        return sum(self.w[x] for x in bits(S & self.P))

    def t(self):
        g = self.g
        t = sum(self.k[e] for e in bits(g.state & self.E)) - self.W(g.state)
        assert t == (g.state & self.B).bit_count() - bool(g.state >> g.U & 1)
        assert 0 <= t <= self.C
        return t

    def guard(self, x, W):
        return -self.M[x] <= W <= self.Kx[x]

    def prepB(self, u, incident=0):
        g = self.g
        t = self.t()
        curu = bool(g.state >> g.U & 1)
        if u != curu:
            candidates = self.B & (~g.state if u else g.state)
            assert candidates
            g.move(next(bits(candidates)), u)
        b = t + u
        target = incident if u else 0
        assert target.bit_count() <= b
        available = self.B & ~incident
        for x in bits(available):
            if target.bit_count() == b:
                break
            target |= 1 << x
        assert target.bit_count() == b
        while (g.state & self.B) != target:
            p = next(bits(target & ~g.state))
            q = next(bits(g.state & self.B & ~target))
            if u:
                g.move(q, False)
                g.move(p, True)
            else:
                g.move(p, True)
                g.move(q, False)
        assert bool(g.state >> g.U & 1) == u
        assert self.t() == t

    def flipE(self, e, positive):
        t = self.t()
        assert 0 <= t + (self.k[e] if positive else -self.k[e]) <= self.C
        self.prepB(not positive, self.g.up[e] & self.B)
        self.g.move(e, positive)
        self.t()

    def setE(self, target):
        g = self.g
        z = sum(self.k[e] for e in bits(target)) - self.W(g.state)
        assert 0 <= z <= self.C
        while (g.state & self.E) != target:
            t = self.t()
            for e in bits((g.state & self.E) & ~target):
                if self.k[e] <= t:
                    self.flipE(e, False)
                    break
            else:
                for e in bits(target & ~g.state):
                    if self.k[e] <= self.C - t:
                        self.flipE(e, True)
                        break
                else:
                    raise AssertionError('central fiber disconnected')
        assert self.t() == z

    def core(self, x, positive):
        g = self.g
        D = g.up[x] & self.P
        assert g.state & D == (0 if positive else D)
        base = self.W(g.state if positive else g.state ^ D)
        assert self.guard(x, base), ('core guard', x, base, self.M[x], self.Kx[x])
        J = g.up[x] & self.E
        z = 0
        H = 0
        if base > 0:
            for e in bits(self.E & ~J):
                H |= 1 << e
                z += self.k[e]
                if z >= base:
                    break
        assert base <= z <= base + self.M[x]
        self.setE(H if positive else H | J)
        self.prepB(not positive, g.up[x] & self.B)
        g.move(x, positive)
        self.t()

    def finish(self):
        g = self.g
        assert g.state & self.P == self.P
        self.setE(self.E)
        self.prepB(True)
        assert g.state == g.full
        # Replay entire word independently, not just the on-line assertions.
        S = 0
        for x, p in g.word:
            D = g.up[x]
            assert x and g.lo[x] and S & D == (0 if p else D)
            S ^= D
        assert S == g.full


class Antichain:
    def __init__(self, q):
        self.q = q
        self.g = q.g
        self.A = q.A
        self.Y = sum(1 << y for y in bits(q.P & ~q.A) if q.w[y])
        assert all(self.g.up[y] & self.Y == 1 << y for y in bits(self.Y))
        self.R = self.A | self.Y
        self.N = q.P & ~self.R

    def balance_order(self, J, base):
        q = self.q
        rem = set(bits(J))
        out = []
        W = base
        while rem:
            pos = [x for x in rem if q.w[x] > 0]
            neg = [x for x in rem if q.w[x] < 0]
            x = min((pos if W <= base else neg) if pos and neg else rem)
            assert q.guard(x, W)
            W += q.w[x]
            rem.remove(x)
            out.append(x)
        return out

    def pattern(self, Q, target, op):
        g = self.g
        def single(x):
            strict = (g.up[x] & Q) ^ (1 << x)
            old = g.state & strict
            p = not bool(g.state >> x & 1)
            goal = 0 if p else strict
            for z in reversed(list(bits((g.state & strict) ^ goal))):
                single(z)
            op(x, p)
            for z in reversed(list(bits((g.state & strict) ^ old))):
                single(z)
        for x in reversed(list(bits((g.state & Q) ^ target))):
            single(x)
        assert g.state & Q == target

    def set_y(self, y, positive):
        q, g = self.q, self.g
        Q = (g.up[y] & q.P) ^ (1 << y)
        old = g.state & Q
        assert Q & ~self.N == 0
        self.pattern(Q, 0 if positive else Q, q.core)
        q.core(y, positive)
        self.pattern(Q, old, q.core)

    def neutral(self, x, positive, present):
        q, g = self.q, self.g
        J = g.up[x] & self.Y
        assert g.state & J == (J if present else 0)
        base = q.W(g.state) - (q.W(J) if present else 0)
        assert q.guard(x, base)
        order = self.balance_order(J, base)
        if positive and present:
            for y in reversed(order):
                self.set_y(y, False)
        elif not positive and not present:
            for y in order:
                self.set_y(y, True)
        q.core(x, positive)
        if positive and not present:
            for y in reversed(order):
                self.set_y(y, False)
        elif not positive and present:
            for y in order:
                self.set_y(y, True)

    def add_atom(self, a):
        q, g = self.q, self.g
        assert not g.state & g.up[a] & self.R
        Q = g.up[a] & self.N
        self.pattern(Q, 0, lambda x, p: self.neutral(x, p, False))
        q.core(a, True)

    def finish(self):
        assert self.g.state & self.R == self.R
        self.pattern(self.N, self.N, lambda x, p: self.neutral(x, p, True))
        self.q.finish()

    def weighted(self, order=None, sign=1):
        """Theorem schedule.  sign=-1 implements the reflected theorem.

        order is a permutation of the negative transformed-weight atoms.
        If omitted, use a deterministic weighted-completion greedy order.
        The numerical certificate L is computed before making any move.
        """
        q, g = self.q, self.g
        assert sign in (-1, 1)
        w = [sign * x for x in q.w]
        cap = q.M if sign == 1 else q.Kx
        upper = q.Kx if sign == 1 else q.M
        Y = set(bits(self.Y))
        assert all(w[y] > 0 for y in Y)
        neg = {a for a in bits(self.A) if w[a] < 0}
        pos = {a for a in bits(self.A) if w[a] > 0}
        zero = set(bits(self.A)) - neg - pos
        H = {y: set(bits(g.down[y] & self.A)) & neg for y in Y}
        if order is None:
            # Heuristic for a cheap sufficient certificate, not an optimality claim.
            order = []
            left = set(neg)
            while left:
                a = min(left, key=lambda a: (max(0, -w[a] - sum(w[y] for y in Y if H[y] & left == {a})), a))
                order.append(a)
                left.remove(a)
        assert set(order) == neg and len(order) == len(neg)
        completed = {a: [] for a in neg}
        left = set(neg)
        for a in order:
            completed[a] = sorted(y for y in Y if H[y] & left == {a})
            left.remove(a)
        deficit = [max(0, -w[a] - sum(w[y] for y in completed[a])) for a in order]
        D = sum(deficit)
        tail = D
        L = D
        for a, d in zip(order, deficit):
            tail -= d
            L = max(L, -w[a] - 1 + tail)
        if any(cap[x] < L for x in bits(self.R)):
            return None
        def W():
            return sign * q.W(g.state)
        minimum = 0
        def process(a, retain=()):
            nonlocal minimum
            b = W()
            assert -cap[a] <= b <= upper[a]
            J = set(bits(g.up[a] & self.Y))
            assert not g.state & (g.up[a] & self.Y)
            keep = set(retain)
            assert keep <= J
            self.add_atom(a)
            for y in sorted(J - keep):
                self.set_y(y, False)
            assert W() == b + w[a] + sum(w[y] for y in keep)
            minimum = min(minimum, W())
            assert minimum >= -L
        for a in sorted(zero):
            process(a)
        i = 0
        while pos and i < len(order):
            if W() <= 0:
                a = min(pos)
                pos.remove(a)
            else:
                a = order[i]
                i += 1
            process(a)
        while pos:
            a = min(pos)
            pos.remove(a)
            process(a)
        while i < len(order):
            a = order[i]
            i += 1
            b = W() + w[a]
            keep = []
            for y in completed[a]:
                if b >= 0:
                    break
                keep.append(y)
                b += w[y]
            process(a, keep)
        for y in sorted(Y):
            if not g.state >> y & 1:
                self.set_y(y, True)
        self.finish()
        assert sum(1 for x, p in g.word if self.A >> x & 1 and p) == self.A.bit_count()
        assert not any(self.A >> x & 1 and not p for x, p in g.word)
        return D, L, minimum, len(g.word)


def simplex_facets(n, k):
    return [sum(1 << i for i in I) for I in combinations(range(n), k)]


def set_weight(facets, s, old, target):
    """Attach s*H along s, with chi(H)=old-target; other old weights fixed."""
    n = max(facets).bit_length()
    for _ in range(max(old-target, 0)):
        facets.append(s | (1 << n))
        n += 1
    for _ in range(max(target-old, 0)):
        u, v, w, x, y = (1 << (n+i) for i in range(5))
        n += 5
        facets.extend(s | e for e in (u|v, v|w, w|u, u|x, x|y, y|u))


def structured(sign, rng):
    F = adjust_chi(simplex_facets(6,5))
    g0 = LiteralGame.from_facets(F)
    q0 = TwoLayer(g0)
    keep = [7, 28, 49]  # 012,234,045: antichain of actual triangles
    target = {s: sign*rng.randrange(1,5) for s in keep}
    atom_targets = [-2,-1,-3,-1,2,-2]
    for i, v in enumerate(atom_targets):
        target[1<<i] = sign*v
    for x in bits(q0.P):
        s = g0.rows[x]
        set_weight(F, s, q0.w[x], target.get(s, 0))
    F = adjust_chi(F, extra_cycles=4)
    g = LiteralGame.from_facets(F)
    q = TwoLayer(g)
    a = Antichain(q)
    assert {g.rows[x]:q.w[x] for x in bits(a.Y)} == {s:target[s] for s in keep}
    assert all(q.w[g.rows.index(s)] == v for s, v in target.items())
    result = a.weighted(sign=sign)
    assert result is not None
    max_support = max((g.down[y] & a.A).bit_count() for y in bits(a.Y))
    max_cost = max((-sign*q.w[x] for x in bits(a.A)), default=0)
    return len(g.rows), max_support, max_cost, max(abs(q.w[y]) for y in bits(a.Y)), result


def branch_example():
    """Three torus suspensions glued on one triangle, with distinct apices."""
    base = []
    n = 3
    for i in range(n):
        for j in range(n):
            a,b,c,d = i*n+j, ((i+1)%n)*n+j, i*n+(j+1)%n, ((i+1)%n)*n+(j+1)%n
            base.extend([(a,b,d),(a,c,d)])
    # In each copy, map apex 9 and base edge 0--3 to the common triangle.
    F = []
    next_v = 3
    for k in range(3):
        mapping = {9:k, 0:(k+1)%3, 3:(k+2)%3}
        for v in range(11):
            if v not in mapping:
                mapping[v] = next_v
                next_v += 1
        for tri in base:
            for apex in (9,10):
                F.append(sum(1<<mapping[v] for v in (*tri,apex)))
    assert chi(F) == 4
    F = adjust_chi(F)
    g = LiteralGame.from_facets(F)
    q = TwoLayer(g)
    a = Antichain(q)
    assert max(q.w[y] for y in bits(a.Y)) == 3
    assert min(q.w[x] for x in bits(a.A)) >= -1
    result = a.weighted()
    assert result is not None
    return len(g.rows), a.A.bit_count(), a.Y.bit_count(), result


def test():
    rng = random.Random(351203)
    total = [0,0]
    multi = [0,0]
    nonunit = [0,0]
    words = [0,0]
    maxword = [0,0]
    rejected = [0,0]
    for _ in range(400):
        n = rng.randrange(4,9)
        F = [rng.randrange(1,1<<n) for _ in range(rng.randrange(4,15))]
        F = [f for f in F if f.bit_count() <= 4]
        if not F:
            continue
        F = adjust_chi(F, extra_cycles=2)
        for idx, sign in enumerate((1,-1)):
            g = LiteralGame.from_facets(F)
            q = TwoLayer(g)
            a = Antichain(q)
            if not all(sign*q.w[y] > 0 for y in bits(a.Y)):
                continue
            res = a.weighted(sign=sign)
            if res is None:
                rejected[idx] += 1
                continue
            total[idx] += 1
            multi[idx] += a.Y.bit_count() >= 2
            nonunit[idx] += any(abs(q.w[x]) > 1 for x in bits(a.R))
            words[idx] += len(g.word)
            maxword[idx] = max(maxword[idx],len(g.word))
    print('random',total,'multi',multi,'nonunit',nonunit,'literal moves',words,'maxword',maxword,'capacity rejected',rejected,flush=True)
    for sign in (1,-1):
        for _ in range(3):
            print('structured',sign,structured(sign,rng),flush=True)
    print('branched 3-complex',branch_example(),flush=True)
    print('PASS',flush=True)

if __name__ == '__main__':
    test()
