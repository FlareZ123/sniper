#!/usr/bin/env python3
"""Finite wildcard proof of the (1,1,1) and (2,1,1) residuals.
All colours are integers 0,1,2. Colour masks encode allowed sets, not choices.
The generic core has arbitrary size and colouring; large profile classes are
represented by lower-bound samples and unlimited label pools. See manuscript.
"""
from itertools import combinations, permutations, product
from collections import Counter
from functools import lru_cache
from math import inf

COLS = range(3)


def skeletons(sizes, actual):
    own = tuple(c for c, n in enumerate(sizes) for _ in range(n))
    m = len(own)
    W = tuple(range(m))
    pairs = list(combinations(W, 2))
    groups = [tuple(i for i in W if own[i] == d) for d in COLS]
    for colors in product(COLS, repeat=len(pairs)):
        h = dict(zip(pairs, colors))
        dev = [0] * m
        for (i, j), c in h.items():
            if own[i] != own[j]:
                dev[i] += c != own[i]
                dev[j] += c != own[j]
        if max(dev) > 2:
            continue

        def rec(i, E, h):
            if i == m:
                for cc in product(COLS, repeat=E * (E - 1) // 2):
                    hh = h | dict(zip(combinations(range(m, m + E), 2), cc))
                    cuts = [[] for _ in COLS]
                    covered = [set() for _ in COLS]
                    for d in COLS:
                        for k in (1, 2):
                            for A in combinations(groups[d], k):
                                N = tuple(j for j in range(m + E) if j not in A
                                          and any(hh[tuple(sorted((u, j)))] != d for u in A))
                                if len(N) > 2 or (len(N) == 2 and hh[N] != actual):
                                    continue
                                cuts[d].append((A, N))
                                covered[d].update(A)
                    if all(covered[d] == set(groups[d]) for d in COLS):
                        assert E <= 3
                        yield own, hh, E, cuts
                return
            # Order exceptional vertices by first incident exception; within a
            # first-occurrence tie allow either order and all edge colours.
            for k in range(3 - dev[i]):
                for added in range(k + 1):
                    for old in combinations(range(E), k - added):
                        selected = old + tuple(range(E, E + added))
                        for cs in product([c for c in COLS if c != own[i]], repeat=k):
                            newE = E + added
                            ex = dict(zip(selected, cs))
                            hh = h.copy()
                            for j in range(E, newE):
                                for u in range(i):
                                    hh[u, m + j] = own[u]
                            for j in range(newE):
                                hh[i, m + j] = ex.get(j, own[i])
                            yield from rec(i + 1, newE, hh)
        yield from rec(0, 0, h)


class Model:
    def __init__(self, own, h, E, actual, cuts, profiles, counts, large,
                 palette=7, known_palette=0):
        self.own, self.h, self.E, self.a, self.cuts = own, h, E, actual, cuts
        self.M, self.B = len(own), len(own) + E
        self.profiles, self.counts, self.large = profiles, counts, set(large)
        self.P, self.KP = palette, known_palette
        self.typ = {}
        j = self.B
        for t, count in enumerate(counts):
            for _ in range(count):
                self.typ[j] = t
                j += 1
        self.N, self.U, self.G = j, tuple(range(j)), tuple(range(self.B, j))
        self.twin_cache = {}

    def cs(self, i, j):
        assert i != j
        if i > j:
            i, j = j, i
        if j < self.B:
            return 1 << self.h[i, j]
        if i < self.M:
            return 1 << self.own[i]
        if i < self.B:
            return self.profiles[self.typ[j]][i - self.M]
        return self.P

    def non_twin(self, i, j, d, D, original):
        if not (self.cs(i, j) & (1 << d)):
            return True
        if original:
            # Exact compatible-small-side groups are invariant under every
            # colour-preserving automorphism (in particular a twin swap).
            if i < self.M and (j >= self.M or self.own[i] != self.own[j]):
                return True
            if j < self.M and (i >= self.M or self.own[i] != self.own[j]):
                return True
        return any(not (self.cs(i, k) & self.cs(j, k))
                   for k in D if k != i and k != j)

    def possible_twins(self, u, D, original):
        key = (u, D, original)
        if key not in self.twin_cache:
            self.twin_cache[key] = {d for d in COLS if any(
                not self.non_twin(u, v, d, D, original) for v in D if v != u)}
        return self.twin_cache[key]

    def original_cuts(self, c):
        for A, S0 in self.cuts[c]:
            other = [i for i in self.U if i not in A and i not in S0]
            for k in range(3 - len(S0)):
                for T in combinations(other, k):
                    S = S0 + T
                    if len(S) == 2 and not self.cs(*S) & (1 << self.a):
                        continue
                    B = tuple(i for i in other if i not in T)
                    if B:
                        yield A, S, B

    def possible_cuts(self, D, actual, c):
        for k in range(3):
            for S in combinations(D, k):
                if k == 2 and not self.cs(*S) & (1 << actual):
                    continue
                # Every actual cut is a union of components of the known
                # non-c graph. Uncertain edges are deliberately omitted.
                rem = set(D) - set(S)
                comps = []
                while rem:
                    comp = [rem.pop()]
                    for v in comp:
                        nn = [w for w in rem if not self.cs(v, w) & (1 << c)]
                        rem.difference_update(nn)
                        comp.extend(nn)
                    comps.append(tuple(comp))
                for mask in range(1, 1 << max(0, len(comps) - 1)):
                    A = tuple(u for i, Q in enumerate(comps) if mask >> i & 1 for u in Q)
                    B = tuple(u for i, Q in enumerate(comps) if not mask >> i & 1 for u in Q)
                    yield A, S, B

    def no_cross(self, A, S, R, repeat, D, original):
        # Exact-sized types use individual labels; large types have an
        # unlimited relaxed label pool, identified by self.N + type.
        avail = [i for i in D if i not in R and
                 (i < self.B or self.typ[i] not in self.large)]
        avail += [self.N + t for t in sorted(self.large)
                  if any(i >= self.B and self.typ[i] == t for i in D)]

        def labcs(i, j):
            if i >= self.N or j >= self.N:
                if i >= self.N and j >= self.N:
                    return self.P | ((1 << repeat) if i == j else 0)
                p, k = (i, j) if i >= self.N else (j, i)
                if k < self.M:
                    return 1 << self.own[k]
                if k < self.B:
                    return self.profiles[p - self.N][k - self.M]
                return self.P
            return 1 << repeat if i == j else self.cs(i, j)

        for root_order in permutations(R, len(S)):
            cand = {i: [j for j in avail if all(
                self.cs(i, s) & labcs(j, r) for s, r in zip(S, root_order))] for i in A}
            if any(not x for x in cand.values()):
                continue
            items = sorted(A, key=lambda i: len(cand[i]))
            f = {}

            def rec(k):
                if k == len(items):
                    return True
                i = items[k]
                for j in cand[i]:
                    if all(self.cs(i, i0) & labcs(j, j0) and
                           (j != j0 or j >= self.N or
                            not self.non_twin(i, i0, repeat, D, original))
                           for i0, j0 in f.items()):
                        f[i] = j
                        if rec(k + 1):
                            return True
                        del f[i]
                return False
            if rec(0):
                return False
        return True

    def safe(self, D, actual, desired, original=False):
        cuts = [list(self.original_cuts(c) if original else
                     self.possible_cuts(D, actual, c)) for c in COLS]
        if any(not T for T in cuts):
            return True
        seen = set()
        for R in combinations(D, 2):
            if self.cs(*R) != 1 << desired:
                continue
            # Generic labels of one profile are interchangeable in this
            # relaxed model, including their permitted twin colours.
            types = tuple(u if u < self.B else self.N + self.typ[u] for u in R)
            if types in seen:
                continue
            seen.add(types)
            P = [self.possible_twins(u, D, original) for u in R]
            good = set()
            for d in COLS:
                if any(all(self.no_cross(A, S, R, d, D, original) and
                           self.no_cross(B, S, R, d, D, original)
                           for A, S, B in T) for T in cuts):
                    good.add(d)
            # At most one actual forbidden twin colour at each root. For
            # every possible pair, at least one proven repeat remains.
            if good and all(good - {p, q} for p in P[0] | {-1} for q in P[1] | {-1}):
                return True
        return False

    def safe_all(self, D):
        return all(self.safe(D, a, b) for a in COLS for b in COLS if a != b)

    def pure(self, D):
        # The arbitrary-core pure two-anchor fixing theorem.
        for i, j in combinations([u for u in D if u < self.M], 2):
            if self.own[i] == self.own[j] or len(D) < 5:
                continue
            if all(self.cs(i, v) == 1 << self.own[i] and
                   self.cs(j, v) == 1 << self.own[j] for v in D if v not in (i, j)):
                return True
        return False

    def surj(self, D):
        seen = self.KP if all(g in D for g in self.G) else 0
        for i, j in combinations(D, 2):
            mask = self.cs(i, j)
            if mask in (1, 2, 4):
                seen |= mask
        return seen == 7

    def lower(self, u, D, d):
        # Lower bounds for each non-default colour and their sum.
        return tuple(sum(self.cs(u, v) == 1 << e for v in D if v != u)
                     for e in COLS if e != d) + (
            sum(not self.cs(u, v) & (1 << d) for v in D if v != u),)

    def upper(self, z, X, d):
        # Upper bounds; a large class may have unbounded multiplicity.
        cap = []
        for e in COLS:
            if e == d:
                continue
            if any(v >= self.B and self.typ[v] in self.large and
                   self.cs(z, v) & (1 << e) for v in X):
                cap.append(inf)
            else:
                cap.append(sum(bool(self.cs(z, v) & (1 << e)) for v in X))
        return tuple(cap) + (sum(cap),)

    def can_add(self, D, X, z):
        for d in COLS:
            cap = self.upper(z, X, d)
            if all(any(x > y for x, y in zip(self.lower(u, D, d), cap)) for u in D):
                return True
        return False

    def extension(self, D, X):
        if len(X) == self.N:
            return True
        return any(self.can_add(D, X, z) and self.extension(D, tuple(sorted(X + (z,))))
                   for z in range(self.B) if z not in X)

    def core_fix(self):
        # Omit only bounded skeleton vertices. All actual generic vertices
        # stay in the base, and at least one nongeneric anchor is retained.
        for k in range(1, self.B):
            for T in combinations(range(self.B), k):
                D = tuple(u for u in self.U if u not in T)
                if not any(u < self.M for u in D):
                    continue
                if self.surj(D) and self.extension(D, D) and (self.pure(D) or self.safe_all(D)):
                    return True
        return False

    def verdict(self):
        if self.core_fix():
            return 'extension'
        if all(self.safe(self.U, self.a, b, True) for b in COLS if b != self.a):
            return 'direct'
        return 'residual'


def signature(h):
    return ''.join(str(h[p]) for p in sorted(h))


def one_exception(own, h, actual, cuts, nmin):
    # Exact palette in the generic clique, and counts of its edges to
    # the sole exceptional vertex: 0,1,2,3,>=4 in each colour.
    L = 4
    stats = Counter()
    for counts in product(range(L + 1), repeat=3):
        if sum(counts) < nmin - len(own) - 1 and L not in counts:
            continue
        if sum(counts) < 3:
            continue
        for P in range(1, 8):
            m = Model(own, h, 1, actual, cuts, ((1,), (2,), (4,)), counts,
                      [t for t, k in enumerate(counts) if k == L], P, P)
            v = m.verdict()
            stats[v] += 1
            assert v != 'residual', (own, signature(h), actual, counts, P)
    return stats


def main():
    # Pure oriented cycles and the two-exception double group are handled
    # analytically in the manuscript. Exact literal signatures only.
    pure = {'021', '102'}
    special = {'112001200101211'}
    for sizes, actual, nmin in [((1, 1, 1), 0, 9), ((2, 1, 1), 0, 10), ((2, 1, 1), 1, 10)]:
        stats = Counter()
        for own, h, E, cuts in skeletons(sizes, actual):
            gmin = nmin - len(own) - E
            assert gmin >= 3
            m = Model(own, h, E, actual, cuts, ((7,) * E,), (gmin,), (0,))
            v = m.verdict()
            stats[v] += 1
            if v != 'residual':
                continue
            sig = signature(h)
            if E == 0:
                assert sizes == (1, 1, 1) and sig in pure, (sizes, actual, sig)
                print('analytic pure', sig)
            elif E == 1:
                row = one_exception(own, h, actual, cuts, nmin)
                print('one-exception', sizes, actual, sig, dict(sorted(row.items())))
            else:
                assert sizes == (2, 1, 1) and actual == 1 and E == 2 and sig in special, (sizes, actual, sig)
                print('analytic double', sig)
        print('skeletons', sizes, actual, dict(sorted(stats.items())), flush=True)
    print('PASS: all unbounded residual skeletons')


if __name__ == '__main__':
    main()
