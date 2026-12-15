#!/usr/bin/env python3
"""Exact small q-sector certificate for X=256, P=243, q=257.

Mathematical justification: ../im-results/fermat243-q-graph-agent9.md.
No full support masks, numerical Fourier transforms, or external packages.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import reduce
from itertools import product
import hashlib
import json
from operator import or_

X, P, Q, E = 256, 243, 257, 27
T = X * P + Q - E
BW = (1, 1, 2, 4, 8, 16, 32, 64, 128)
YW = (1, 2, 6, 18, 54, 162)
BC = tuple(sum(w for i, w in enumerate(BW) if m >> i & 1)
           for m in range(512))


def data(pat):
    j = len(pat) - 1
    D = 3 ** j
    M = reduce(or_, pat)
    H = 1 << (M.bit_length() - 1)
    S = BC[M]
    w = sum(YW[l] for l, m in enumerate(pat) if m)
    W = sum(YW[l] * BC[m] for l, m in enumerate(pat))
    return D, H, S, w, W, M


def gap(D, H, S, w, W):
    return X * (W - w) - (S - 1) * (P - D) - H * (D + 1 - w) + E


def candidates(j):
    """All strict-gap q patterns with top Y level j, twisted to binary 0.

    DP state = weighted cost W, Y-union cost w, binary union M, before
    adding fixed top row (1). Counts track all exact predecessor paths.
    """
    cap = (T - 1) // X - YW[j]
    dp = [{(0, 0, 0): 1}]
    for l in range(j):
        nex = defaultdict(int)
        opts = [(m, YW[l] * BC[m], YW[l] if m else 0)
                for m in range(512) if YW[l] * BC[m] <= cap]
        for (W, w, M), count in dp[-1].items():
            for m, ww, v in opts:
                if W + ww <= cap:
                    nex[(W + ww, w + v, M | m)] += count
        dp.append(dict(nex))
    good = []
    for W, w, M in dp[-1]:
        U = M | 1
        if U < 4:  # parity-only sector already proved analytically
            continue
        H = 1 << (U.bit_length() - 1)
        if gap(3 ** j, H, BC[U], w + YW[j], W + YW[j]) < 0:
            good.append((W, w, M))

    def back(l, state):
        if l == 0:
            assert state == (0, 0, 0)
            yield ()
            return
        W, w, M = state
        m = M
        while True:
            ww = YW[l - 1] * BC[m]
            v = YW[l - 1] if m else 0
            if ww <= W and v <= w:
                fixed = M ^ m
                z = m
                while True:
                    prev = (W - ww, w - v, fixed | z)
                    if prev in dp[l - 1]:
                        for pat in back(l - 1, prev):
                            yield pat + (m,)
                    if not z:
                        break
                    z = (z - 1) & m
            if not m:
                break
            m = (m - 1) & M

    pats = [pat + (1,) for st in good for pat in back(j, st)]
    assert len(pats) == sum(dp[-1][st] for st in good)
    assert len(pats) == len(set(pats))
    assert all(p[-1] == 1 and gap(*data(p)[:5]) < 0 for p in pats)
    stats = (len(dp[-1]), len(good), len(pats))
    print('Q-DP', j, *stats, flush=True)
    return pats, stats


def connected(pat):
    """Connectivity of the occupied binary/Y conductor incidence graph."""
    u = 1  # fixed top Y row touches binary level 0
    while True:
        v = u
        for m in pat:
            if m & u:
                v |= m
        if u == v:
            return v == reduce(or_, pat)
        u = v


def cases(pat):
    D, H, S, w, W, _ = data(pat)
    s, t = D + 1 - w, H + 1 - S
    base = T + gap(D, H, S, w, W)
    unique = all(m.bit_count() <= 1 for m in pat)
    for row_eq, col_eq in product((False, True), repeat=2):
        # If both equality witnesses exist, all marginal trace masses
        # are positive with coprime denominator primes, hence connected.
        if row_eq and col_eq and not connected(pat):
            continue
        rr, cc = s + int(not row_eq), t + int(not col_eq)
        # Unique Y rows + ternary equality => nonzero q offset at H/2.
        # Each high Y column must then have both half-coset signs.
        if row_eq and unique:
            cc = max(cc, H // 2 + 1)
        if col_eq and cc > t:
            continue
        lb = base + (X - H) * (rr - s) + (P - D) * (cc - t)
        if lb < T:
            yield pat, row_eq, col_eq, rr, cc, T - 1 - lb


def binary_groups(A, B, n, mass=Fraction(1)):
    """Safe known positive grouped B-trace masses during binary descent.

    A,B encode allowed conductors on C_(2**n). At a uniquely owned top,
    averaging halves the mass of its owner. At shared top with A top-only,
    B vanishes at the nonzero self-opposite point, so its top and lower
    masses are equal. Other shared cases conservatively group all B levels.
    """
    assert A and B
    if n == 0:
        return [(B, mass)]
    top = 1 << n
    aa, bb = bool(A & top), bool(B & top)
    assert aa or bb
    if aa and bb:
        if A == top and B != top:
            return [(top, mass / 2), (B ^ top, mass / 2)]
        return [(B, mass)]
    if aa:
        return binary_groups(A ^ top, B, n - 1, mass)
    return [(top, mass / 2)] + binary_groups(A, B ^ top, n - 1, mass / 2)


def exclude_case(case):
    pat, row_eq, col_eq, rr, cc, slack = case
    D, H, S, w, W, M = data(pat)
    s, t = D + 1 - w, H + 1 - S
    assert row_eq != col_eq
    if not row_eq:
        # At least one high row has exactly one unit of slack;
        # otherwise all high rows would exceed the remaining budget.
        assert rr == s + 1 and slack < X - H and col_eq
        # Ternary one-unit-slack descent must terminate in a shared
        # conductor 3 with exactly one additional constant. If B lacks
        # level 1, there is no such descent at all.
        if not pat[1]:
            return 'ternary_missing_bottom'
        # Above level 1 all B trace masses are positive 3-adic rationals.
        # The total of levels 0/1 is one positive 3-adic rational too.
        # Merge those vertices; a disconnected graph is still impossible
        # against the positive dyadic equality marginals.
        merged = (pat[0] | pat[1],) + pat[2:]
        assert not connected(merged), case
        return 'ternary_grouped_disconnect'

    # At least one high column has exactly one unit of slack.
    assert cc == t + 1 and slack < P - D and row_eq
    n = H.bit_length() - 1
    # The remaining four patterns have all high binary q levels at Y=0
    # and all other Y levels at binary 0/1. Any possible low column of
    # cost t+1 forces the high binary trace share to equal 3/4.
    assert pat[0] and not (pat[0] & 3)
    assert all(not (m & ~3) for m in pat[1:])
    opts = [A for A in range(1, 1 << (n + 1)) if BC[A] == t + 1]
    assert opts
    for A in opts:
        groups = binary_groups(A, M, n)
        assert sum(v for _, v in groups) == 1
        assert reduce(or_, (m for m, _ in groups)) == M
        assert all(not (m & 3) or not (m & ~3) for m, _ in groups)
        assert sum(v for m, v in groups if m & ~3) == Fraction(3, 4)
    # Ternary equality gives the Y=0 trace a 3-power denominator;
    # it cannot equal the high binary trace 3/4 of the same block sum.
    return 'binary_three_quarters'


def digest(x):
    return hashlib.sha256(json.dumps(x, separators=(',', ':')).encode()).hexdigest()


def main():
    pats, stats = [], []
    for j in range(1, 5):
        a, b = candidates(j)
        pats += a
        stats.append(b)
    assert stats == [(483, 15, 15), (17094, 39, 47),
                     (58062, 56, 83), (96053, 44, 71)]
    assert len(pats) == len(set(pats)) == 216
    assert max(data(p)[1] for p in pats) == 32
    cs = [c for pat in pats for c in cases(pat)]
    assert len(cs) == 25 and len({c[0] for c in cs}) == 22
    counts = Counter(exclude_case(c) for c in cs)
    assert counts == {'ternary_missing_bottom': 3,
                      'ternary_grouped_disconnect': 18,
                      'binary_three_quarters': 4}, counts
    print('PATTERNS', len(pats), 'SHA256', digest(sorted(pats)))
    print('CASES', len(cs), 'SHA256', digest(sorted(cs)))
    print('EXCLUSIONS', dict(sorted(counts.items())))
    print('PASS: all higher-binary q-sector candidates excluded')


if __name__ == '__main__':
    main()
