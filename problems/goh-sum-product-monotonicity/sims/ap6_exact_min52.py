"""Exact CRT factor elimination for a six-term AP first-difference profile.

Minimizes Delta F(h)=F(h+1)-F(h) over the complete period, not by sampling h.
Each floor increment is a factor on prime-power CRT coordinates; min-sum
variable elimination preserves the global minimum exactly.
"""
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm, prod
import random
import numpy as np


def prime_powers(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            out.append(q)
        p += 1
    if n > 1:
        out.append(n)
    return out


def profile(a, d, k):
    assert a > 0 and d > 0 and gcd(a, d) == 1
    A = [a + i*d for i in range(k)]
    b = A[-1]
    base, by_den = 0, {}
    for r in range(1, k+1):
        sign = 1 if r % 2 else -1
        for S in combinations(A, r):
            ell = lcm(*S)
            t = (a*a*pow(ell, -1, d)) % d
            u = (b*S[0] - ell*t) // d
            v = (ell*t - a*S[-1]) // d
            assert (b*S[0] - ell*t) % d == 0
            assert (ell*t - a*S[-1]) % d == 0
            for w in (u, v):
                x = Fraction(w, ell)
                n, den = x.numerator, x.denominator
                base += sign * (n // den)
                rem = n % den
                if rem:
                    by_den.setdefault(den, []).append((rem, sign))
    return A, base, by_den


def cardinal(a, d, k, h):
    A = [a + i*d for i in range(k)]
    b = A[-1]
    total = 0
    for r in range(1, k+1):
        sign = 1 if r % 2 else -1
        for S in combinations(A, r):
            ell = lcm(*S)
            t = (a*a*pow(ell, -1, d)) % d
            u = (b*S[0] - ell*t) // d
            v = (ell*t - a*S[-1]) // d
            total += sign * ((h*u)//ell + (h*v)//ell + 1)
    return total


def delta_profile(base, by_den, h):
    total = base
    for den, terms in by_den.items():
        r = h % den
        for n, c in terms:
            total += c * (((r*n) % den) >= den-n)
    return int(total)


def exact_minimum(a, d, k):
    A, base, by_den = profile(a, d, k)
    period = lcm(*A)
    q = prime_powers(period)
    assert prod(q) == period

    # Factor = (CRT-coordinate indices, their moduli, value table).
    factors = []
    for den, terms in by_den.items():
        all_moduli = [gcd(den, qi) for qi in q]
        scope = tuple(i for i, m in enumerate(all_moduli) if m > 1)
        moduli = tuple(all_moduli[i] for i in scope)
        grids = np.indices(moduli, sparse=True, dtype=np.int64)
        coeffs = []
        for m in moduli:
            M = den // m
            coeffs.append((M * pow(M, -1, m)) % den)
        residue = np.zeros(moduli, dtype=np.int64)
        for axis, c in enumerate(coeffs):
            residue += grids[axis] * c
        residue %= den
        values = np.zeros(moduli, dtype=np.int16)
        for n, c in terms:
            values += c * (((residue*n) % den) >= den-n)
        factors.append((scope, moduli, values))

    table_entries = sum(f[2].size for f in factors)
    max_table_entries = max(f[2].size for f in factors)
    records, constant = [], 0
    remaining = set(range(len(q)))
    trace = []
    while remaining:
        choices = []
        for variable in remaining:
            involved = [f for f in factors if variable in f[0]]
            if not involved:
                union, mods = (variable,), {variable: 1}
            else:
                union = tuple(sorted(set().union(*(set(f[0]) for f in involved))))
                mods = {
                    i: max(f[1][f[0].index(i)] for f in involved if i in f[0])
                    for i in union
                }
            size = prod(mods[i] for i in union if i != variable)
            choices.append((size, len(union), variable, union, involved, mods))
        _, _, variable, union, involved, mods = min(choices)
        rest = tuple(i for i in union if i != variable)
        rest_mods = tuple(mods[i] for i in rest)
        shape = rest_mods
        best = np.full(shape, 32767, dtype=np.int16) if rest else np.array(32767, dtype=np.int16)
        argmin = np.zeros(shape, dtype=np.int16) if rest else np.array(0, dtype=np.int16)
        vmod = mods[variable]

        for x in range(vmod):
            total = np.zeros(shape, dtype=np.int16) if rest else np.array(0, dtype=np.int16)
            for scope, fmods, values in involved:
                axis = scope.index(variable)
                part = np.take(values, x % fmods[axis], axis=axis)
                other = [(i, m) for i, m in zip(scope, fmods) if i != variable]
                if other:
                    indices = [np.arange(mods[i], dtype=np.int64) % m for i, m in other]
                    part = part[np.ix_(*indices)]
                    reshape = [1] * len(rest)
                    for i, _ in other:
                        reshape[rest.index(i)] = mods[i]
                    part = part.reshape(reshape)
                total += part
            better = total < best
            if rest:
                argmin[better] = x
            elif bool(better):
                argmin = np.array(x, dtype=np.int16)
            best = np.minimum(best, total)

        records.append((variable, rest, argmin.copy()))
        factors = [f for f in factors if variable not in f[0]]
        if rest:
            factors.append((rest, rest_mods, best))
        else:
            constant += int(best)
        trace.append((q[variable], vmod, tuple(q[i] for i in union), shape))
        remaining.remove(variable)

    minimum = base + constant
    assignment = [0] * len(q)
    for variable, rest, argmin in reversed(records):
        if rest:
            index = tuple(assignment[i] % argmin.shape[j] for j, i in enumerate(rest))
            assignment[variable] = int(argmin[index])
        else:
            assignment[variable] = int(argmin)
    h = sum(assignment[i] * (period//qi) * pow(period//qi, -1, qi)
            for i, qi in enumerate(q)) % period
    assert delta_profile(base, by_den, h) == minimum
    assert cardinal(a, d, k, h+1) - cardinal(a, d, k, h) == minimum
    rng = random.Random(52)
    checks = [0, 1, period-1, h] + [rng.randrange(period) for _ in range(64)]
    for test_h in checks:
        exact_delta = cardinal(a, d, k, test_h+1) - cardinal(a, d, k, test_h)
        assert delta_profile(base, by_den, test_h) == exact_delta
        assert delta_profile(base, by_den, test_h+period) == exact_delta
    return minimum, h, period, q, trace, base, constant, table_entries, max_table_entries


def brute_minimum(a, d, k):
    A, base, terms = profile(a, d, k)
    return min(delta_profile(base, terms, h) for h in range(lcm(*A)))


if __name__ == "__main__":
    # Independent exhaustive-period checks validate the elimination code.
    for a, d in ((1, 1), (1, 2), (3, 2), (5, 2)):
        got, _, period, _, _, *_ = exact_minimum(a, d, 6)
        assert got == brute_minimum(a, d, 6)
        print("small full-period check", (a, d), "P", period, "min", got)

    minimum, h, period, q, trace, base, constant, table_entries, max_table_entries = exact_minimum(32, 65, 6)
    assert (minimum, h, period) == (2, 173098702336, 495795305376)
    assert cardinal(32, 65, 6, 144324867649) == 4285885890268
    assert cardinal(32, 65, 6, 144324867650) == 4285885890270
    print("A =", [32 + 65*i for i in range(6)])
    print("exact global minimum Delta F =", minimum, "base =", base, "eliminated factor minimum =", constant)
    print("CRT factor tables =", len(profile(32, 65, 6)[2]), "entries =", table_entries, "largest =", max_table_entries)
    print("period =", period, "prime powers =", q)
    print("minimizing h =", h)
    print("F(h), F(h+1) =", cardinal(32, 65, 6, h), cardinal(32, 65, 6, h+1))
    print("elimination trace =", trace)

    # Complete exact sweep of the 252 coprime parameter pairs in [1,20]^2.
    sweep_count = 0
    sweep_best = (10**9, None)
    for a in range(1, 21):
        for d in range(1, 21):
            if gcd(a, d) != 1:
                continue
            value, witness, sweep_period, _, _, *_ = exact_minimum(a, d, 6)
            sweep_count += 1
            if value < sweep_best[0]:
                sweep_best = (value, (a, d, witness, sweep_period))
            assert value >= 0
    assert sweep_count == 255
    assert sweep_best[0] == 6 and sweep_best[1][:2] == (13, 16)
    print("complete exact coprime parameter sweep 1<=a,d<=20:", sweep_count,
          "progressions; minimum =", sweep_best)
