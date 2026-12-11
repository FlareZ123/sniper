#!/usr/bin/env python3
"""Independent exact check of Agent 69's q <= 143 finite residual.

This deliberately does not use the manuscript's discriminant criterion.
For each P,R it enumerates every v in GF(q^2) with N(v)=R and records
N(C+v) directly. It then checks either nonreal norm-one selectors or the
exact two-sided circle-label minimum-degree threshold. Standard library only.
"""
from math import isqrt


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def primepower(q):
    for p in range(3, q + 1, 2):
        if prime(p):
            n, f = q, 0
            while n % p == 0:
                n //= p
                f += 1
            if n == 1:
                return p, f
    return 0, 0


class KField:
    def __init__(self, q):
        self.q = q
        self.p, self.f = primepower(q)
        assert self.p and self.f
        p, f = self.p, self.f
        self.digits = []
        for i in range(q):
            x, row = i, []
            for _ in range(f):
                row.append(x % p)
                x //= p
            self.digits.append(row)

        def enc(v):
            n = 0
            for k in range(f - 1, -1, -1):
                n = n * p + (v[k] % p + p) % p
            return n

        def rawmul(i, j, poly):
            if f == 1:
                return i * j % p
            z = [0] * (2 * f - 1)
            for a in range(f):
                for b in range(f):
                    z[a + b] += self.digits[i][a] * self.digits[j][b]
            for k in range(2 * f - 2, f - 1, -1):
                t = z[k] % p
                for j0 in range(f):
                    z[k - f + j0] -= t * poly[j0]
            return enc(z)

        def rawpow(a, n, poly):
            x = 1
            while n:
                if n & 1:
                    x = rawmul(x, a, poly)
                n //= 2
                if n:
                    a = rawmul(a, a, poly)
            return x

        if f == 1:
            poly = [0]
        else:
            poly = None
            for c in range(1, q):
                if c % p == 0:
                    continue
                candidate = self.digits[c]
                # All nonzero residues satisfying x^(q-1)=1 certify a field:
                # every nonzero element is then a unit.
                if all(rawpow(x, q - 1, candidate) == 1 for x in range(1, q)):
                    poly = candidate
                    break
            assert poly is not None

        self.add = [[0] * q for _ in range(q)]
        self.mul = [[0] * q for _ in range(q)]
        self.neg = [0] * q
        self.square = [0] * q
        for i in range(q):
            self.neg[i] = enc([-x for x in self.digits[i]])
            for j in range(q):
                self.add[i][j] = enc([
                    self.digits[i][k] + self.digits[j][k] for k in range(f)
                ])
                self.mul[i][j] = rawmul(i, j, poly)
            self.square[i] = self.mul[i][i]

        squares = set(self.square)
        self.D = next(x for x in range(1, q) if x not in squares)
        self.logs = [-1] * q
        for g in range(2, q):
            logs = [-1] * q
            x = 1
            for j in range(q - 1):
                if logs[x] >= 0:
                    break
                logs[x] = j
                x = self.mul[x][g]
            if x == 1 and j == q - 2:
                self.generator = g
                self.logs = logs
                break
        else:
            raise AssertionError("no primitive generator")
        assert all(self.logs[x] >= 0 for x in range(1, q))
        self.two = self.add[1][1]
        self.four = self.mul[self.two][self.two]

    def fadd(self, a, b):
        return (self.add[a[0]][b[0]], self.add[a[1]][b[1]])

    def fmul(self, a, b):
        x = self.add[self.mul[a[0]][b[0]]][
            self.mul[self.D][self.mul[a[1]][b[1]]]
        ]
        y = self.add[self.mul[a[0]][b[1]]][self.mul[a[1]][b[0]]]
        return (x, y)

    def fconj(self, a):
        return (a[0], self.neg[a[1]])

    def fnorm(self, a):
        return self.add[self.square[a[0]]][
            self.neg[self.mul[self.D][self.square[a[1]]]]
        ]


def direct_good_table(F):
    q = F.q
    all_f = [(x, y) for x in range(q) for y in range(q)]
    norm = {z: F.fnorm(z) for z in all_f}
    reps = {}
    bynorm = {r: [] for r in range(1, q)}
    for z in all_f:
        n = norm[z]
        reps.setdefault(n, z)
        if n:
            bynorm[n].append(z)
    assert len(reps) == q

    good = [[set() for _ in range(q)] for _ in range(q)]
    for P in range(q):
        C = reps[P]
        # Any other C' with N(C')=P is u*C for N(u)=1; v -> u*v
        # preserves N(v) and N(C+v), so one representative suffices.
        for R in range(1, q):
            vals = set()
            for v in bynorm[R]:
                m = norm[F.fadd(C, v)]
                if m:
                    vals.add(m)
            good[P][R] = vals
    return norm, good


def selector_coverage(F, r):
    q, got = F.q, set()
    for x in range(q):
        for y in range(1, q):
            if F.fnorm((x, y)) == 1:
                m = F.fnorm((F.add[1][F.neg[x]], y))
                assert m != 0
                got.add(F.logs[m] % r)
    return len(got) == r


def exact_min_degree(F, r, norm, good):
    q = F.q
    circles = [(u, v) for u in range(1, q) for v in range(q)]
    minimum = [q * q] * r
    for y in range(q):
        a = (1, y)
        ca = F.logs[F.fnorm(a)] % r
        counts = [[0] * r for _ in range(r)]
        totals = [0] * r
        for e in circles:
            C = F.fadd((1, 0), F.fmul(a, F.fconj(e)))
            P = norm[C]
            R = F.mul[F.four][e[0]]
            ce = F.logs[norm[e]] % r
            # Count one circle-label edge per target class, even if several
            # actual norm values in that class witness it.
            for t in {F.logs[m] % r for m in good[P][R]}:
                counts[t][ce] += 1
                totals[t] += 1
        for t in range(r):
            for k in range(r):
                for sig in (-1, 1):
                    if (ca + k + sig * t) % r == 0:
                        continue
                    forbidden = (k + sig * t) % r
                    minimum[t] = min(
                        minimum[t], totals[t] - counts[t][forbidden]
                    )
    M = q * (q - 1) * (r - 1) // r
    S = (q - 1) * (r - 1) // r
    need = (M + S + 1) // 2
    return min(minimum), need


def main():
    cases = selectors = dense = 0
    for q in range(3, 144, 2):
        p, f = primepower(q)
        if not p:
            continue
        rs = [r for r in range(3, q, 2) if (q - 1) % r == 0]
        if not rs:
            continue
        F = KField(q)
        coverage = {r: selector_coverage(F, r) for r in rs}
        norm = good = None
        if any(not x for x in coverage.values()):
            norm, good = direct_good_table(F)
        for r in rs:
            cases += 1
            if coverage[r]:
                selectors += 1
                print(f"{q} {r} selector PASS")
            else:
                m, need = exact_min_degree(F, r, norm, good)
                assert m >= need, (q, r, m, need)
                dense += 1
                print(f"{q} {r} direct_min={m} need={need} PASS")
    assert (cases, selectors, dense) == (66, 43, 23), (
        cases, selectors, dense
    )
    print(f"TOTAL cases={cases} selector={selectors} direct_dense={dense} PASS")

    # Independent boundary sanity checks just beyond the finite residual.
    for q, r in ((149, 37), (169, 21)):
        F = KField(q)
        assert not selector_coverage(F, r)
        norm, good = direct_good_table(F)
        m, need = exact_min_degree(F, r, norm, good)
        assert m >= need, (q, r, m, need)
        print(f"{q} {r} analytic-boundary direct_min={m} need={need} PASS")


if __name__ == "__main__":
    main()
