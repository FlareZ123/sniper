"""Independent eventual omega algorithm, using exact interval unions.

Run alongside A90's leamer_omega.py for deterministic reference tests.
None as a returned interval's upper endpoint denotes +infinity;
C.h uses math.inf for infinite column height.
"""
from math import inf, gcd
from random import Random
from leamer_omega import Columns, omega


def intervals(C, r):
    m, F, H = C.m, C.F, C.H
    K = F + m * (H + 2)
    jmax = 1 + (F + m - 1) // m
    result = []
    for b in range(-H, jmax + 1):
        for u in range(1, F + m + 1):
            delta = u + r - m * b
            if not 0 <= delta <= K - 1 or C.h(u) == 0:
                continue
            lo, hi = inf, -inf
            for v in range(2, min(2 * H + 2, C.h(u)) + 1):
                caps = []
                for a in range(delta + 1):
                    p = m + a
                    hd = C.h(u - p)
                    caps.append(0 if hd == inf else max(0, min(H + 1, C.h(p), v - hd - 1)))
                if caps[0] == 0:
                    continue
                G = [None] * (delta + 1)
                G[0] = 0
                for t in range(1, delta + 1):
                    G[t] = max((G[t-a] + caps[a] - 1 for a in range(1, t + 1)
                                if caps[a] >= 1 and G[t-a] is not None), default=None)
                if G[delta] is None:
                    continue
                E = 2 * H if caps[0] >= 2 else G[delta]
                new_lo, new_hi = max(2 - b, v - b - E), v - b
                assert lo == inf or new_lo <= hi + 1
                lo, hi = min(lo, new_lo), new_hi
            if lo != inf:
                if C.h(u) == inf and hi == 2 * H + 2 - b:
                    hi = inf
                result.append((b, u, lo, hi))
    return result


def threshold(C):
    return C.F + C.m * (C.H + 2) + 3 * C.H + 1


def omega_intervals(C, x, n, table=None):
    ell, r = divmod(x, C.m)
    assert C.contains(x, n) and ell >= threshold(C)
    d = ell - n
    if table is None:
        table = intervals(C, r)
    return ell + max([1 - d] + [b for b, u, lo, hi in table if lo <= d <= hi])


def check():
    rng = Random(10990)
    profiles = set()
    count = 0
    gens_list = [(2, 3), (3, 5), (4, 5, 11), (4, 7), (4, 5, 6), (5, 7, 9), (5, 6, 13)]
    for _ in range(24):
        gs = tuple(sorted(set(rng.randint(3, 10) for i in range(4))))
        if gcd(*gs) == 1:
            gens_list.append(gs)
    for gs in gens_list:
        from leamer_omega import numerical_semigroup
        c, mem = numerical_semigroup(gs)
        gaps = [p for p in range(1, c) if not mem[p]]
        for s in rng.sample(gaps, min(2, len(gaps))):
            C = Columns.from_gens(gs, s)
            if C in profiles:
                continue
            profiles.add(C)
            N = threshold(C)
            for r in range(C.m):
                table = intervals(C, r)
                for d in range(-C.jmax - 1, 2 * C.H + 5):
                    ell = N
                    x, n = ell * C.m + r, ell - d
                    if n < 1:
                        continue
                    observed = omega_intervals(C, x, n, table)
                    expected = omega(C, x, n)
                    assert observed == expected, (gs,s,r,d,observed,expected,table)
                    count += 1
                # Independent check at a much larger quotient.
                ell = N + 1009
                for d in [-C.jmax, 0, C.H+1, 2*C.H+4]:
                    x, n = ell * C.m + r, ell - d
                    observed = omega_intervals(C, x, n, table)
                    expected = omega(C, x, n)
                    assert observed == expected, (gs,s,r,d,observed,expected,table)
                    count += 1
    print(f"PASS: {len(profiles)} distinct profiles, {count} exact reference comparisons")


if __name__ == '__main__':
    check()
