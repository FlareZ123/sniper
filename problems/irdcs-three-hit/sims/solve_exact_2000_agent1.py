#!/usr/bin/env python3
"""Constrained exact-cover SAT model for the n=2000, exactly-four-nine-hit case.

The model uses literal full rows only.  It incorporates the frozen dual-budget
row cuts, the 132 forced moduli, the four nine-hit rows in [201,222], the
minimum/maximum modulus ratio, and the exact 93-or-94 high-modulus four-hit rows.
A SAT assignment is accepted only after literal integer verification.
UNSAT without an independently checked proof is reported as unverified.
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import time
from pathlib import Path

import four_nine_fixed_cardinality61 as agent61


def interp_num(values, j0, a, q):
    j, r = divmod(a, q)
    z = j - j0
    assert 0 <= z < len(values) and (r == 0 or z + 1 < len(values))
    return (q - r) * values[z] + (r * values[z + 1] if r else 0)


class CNF:
    def __init__(self, body_path):
        self.body_path = Path(body_path)
        self.file = self.body_path.open("w")
        self.variables = 0
        self.clauses = 0

    def new_var(self):
        self.variables += 1
        return self.variables

    def add(self, *lits):
        self.file.write((" ".join(map(str, lits)) + " " if lits else "") + "0\n")
        self.clauses += 1

    def amo(self, xs):
        """Sinz sequential at-most-one, O(len(xs))."""
        if len(xs) < 2:
            return
        s = [self.new_var() for _ in range(len(xs) - 1)]
        self.add(-xs[0], s[0])
        for i in range(1, len(xs) - 1):
            self.add(-xs[i], s[i])
            self.add(-s[i - 1], s[i])
            self.add(-xs[i], -s[i - 1])
        self.add(-xs[-1], -s[-1])

    def threshold(self, xs, k):
        """Exact unary threshold states: result[j] iff sum(xs) >= j.

        Each state is Tseitin-equivalent to a OR (x AND b), so the returned
        threshold bits can be used as proof-quality CNF constraints.
        """
        prev = [True] + [False] * k
        for x in xs:
            cur = [True] + [False] * k
            for j in range(1, k + 1):
                a, b = prev[j], prev[j - 1]
                if a is True:
                    z = True
                elif a is False and b is True:
                    z = x
                elif a is False and b is False:
                    z = False
                elif a is False:
                    z = self.new_var()
                    self.add(-x, -b, z)
                    self.add(-z, x)
                    self.add(-z, b)
                elif b is False:
                    z = a
                elif b is True:
                    z = self.new_var()
                    self.add(-a, z)
                    self.add(-x, z)
                    self.add(-z, a, x)
                else:
                    z = self.new_var()
                    self.add(-a, z)
                    self.add(-x, -b, z)
                    self.add(-z, a, x)
                    self.add(-z, a, b)
                cur[j] = z
            prev = cur
        return prev

    def require(self, state, value):
        if isinstance(state, bool):
            if state != value:
                self.file.write("0\n")
                self.clauses += 1
        else:
            self.add(state if value else -state)

    def close(self):
        self.file.close()


def load_dual(path, n):
    data = json.loads(Path(path).read_text())
    N, scale = data["N"], data["scale"]
    assert N == 1440 and scale == 1_000_000
    w = data["W"] + data["W"][-2::-1]
    fp = data["F"]
    A = fp[: N // 9 - N // 10 + 1]
    B = fp[len(A):]
    den = 2 * n * scale
    wv = [interp_num(w, 0, N * (2 * x - 1), 2 * n) for x in range(1, n + 1)]
    fv = {}
    for d in range(1, n + 1):
        if 10 * d <= n or 3 * d >= n:
            fv[d] = 0
        elif 9 * d <= n:
            fv[d] = 2 * interp_num(A, N // 10, N * d, n)
        else:
            fv[d] = 2 * interp_num(B, N // 9, N * d, n)
    budget = 4 * den - sum(wv) + sum(fv.values())

    def row_slack(a, d, k):
        return (den if k == 9 else 0) + fv[d] - sum(wv[x - 1] for x in range(a, n + 1, d))

    # Three disjoint mandatory modulus bands contribute independent lower
    # bounds to the exact dual slack budget:
    # (i) four 9-hit rows in [201,222], (ii) one row at each forced modulus
    # 223..374, and (iii) at least 93 4-hit rows above 500.
    nine_min = {}
    for d in range(201, 223):
        vals = [row_slack(a, d, 9) for a in range(1, d + 1)
                if 1 + (n - a) // d == 9]
        if vals:
            assert min(vals) >= 0
            nine_min[d] = min(vals)
    if len(nine_min) < 4:
        raise ValueError("fewer than four eligible nine-hit moduli in [201,222]")
    lower9 = sum(sorted(nine_min.values())[:4])
    lower9_three_excl = {
        d: sum(sorted(v for e, v in nine_min.items() if e != d)[:3])
        for d in nine_min
    }
    lower9_four_excl = {
        d: sum(sorted(v for e, v in nine_min.items() if e != d)[:4])
        for d in range(201, 223)
    }

    forced_min = {}
    for d in range(223, 375):
        vals = [row_slack(a, d, k) for a in range(1, d + 1)
                for k in [1 + (n - a) // d] if 4 <= k <= 8]
        if not vals:
            raise ValueError(f"forced modulus {d} has no 4..8-hit row")
        assert min(vals) >= 0
        forced_min[d] = min(vals)
    lower_forced = sum(forced_min.values())
    lower_forced_excl = {d: lower_forced - v for d, v in forced_min.items()}

    high4_min = {}
    for d in range(501, 630):
        vals = [row_slack(a, d, 4) for a in range(1, d + 1)
                if 1 + (n - a) // d == 4]
        if vals:
            assert min(vals) >= 0
            high4_min[d] = min(vals)
    cheapest = sorted(high4_min.values())
    if len(cheapest) < 94:
        raise ValueError(f"only {len(cheapest)} high four-hit modulus minima")
    lower93 = sum(cheapest[:93])
    lower94 = sum(cheapest[:94])
    lower92_excl = {
        d: sum(sorted(v for e, v in high4_min.items() if e != d)[:92])
        for d in high4_min
    }
    lower93_excl = {
        d: sum(sorted(v for e, v in high4_min.items() if e != d)[:93])
        for d in high4_min
    }
    lower94_excl = {
        d: sum(sorted(v for e, v in high4_min.items() if e != d)[:94])
        for d in high4_min
    }
    base93 = lower9 + lower_forced + lower93
    base94 = lower9 + lower_forced + lower94

    forced = list(range(223, 375))
    for d, v in fv.items():
        if d in forced_min:
            continue
        can_omit = False
        for H in (93, 94):
            high_total = lower93 if H == 93 else lower94
            if d in range(201, 223):
                residual = lower_forced + lower9_four_excl[d] + high_total
            elif d in high4_min:
                high_excl = lower93_excl[d] if H == 93 else lower94_excl[d]
                residual = lower_forced + lower9 + high_excl
            else:
                residual = base93 if H == 93 else base94
            if v + residual <= budget:
                can_omit = True
                break
        if not can_omit:
            forced.append(d)
    forced = sorted(set(forced))
    return (den, wv, fv, budget, forced, nine_min, lower9,
            lower9_three_excl, lower9_four_excl, forced_min,
            lower_forced, lower_forced_excl, high4_min, lower93,
            lower94, lower92_excl, lower93_excl, lower94_excl,
            base93, base94)


def literal_rows(n, den, wv, fv, budget, nine_min, lower9,
                 lower9_three_excl, lower9_four_excl, forced_min,
                 lower_forced, lower_forced_excl, high4_min, lower93,
                 lower94, lower92_excl, lower93_excl, lower94_excl,
                 base93, base94):
    rows = []
    for d in range(n // 10 + 1, 630):
        for a in range(1, d + 1):
            k = 1 + (n - a) // d
            if not 4 <= k <= 9:
                continue
            if k == 9 and not 201 <= d <= 222:
                continue
            points = tuple(range(a, n + 1, d))
            assert len(points) == k
            slack = (den if k == 9 else 0) + fv[d] - sum(wv[x - 1] for x in points)
            assert slack >= 0
            passes = False
            for H in (93, 94):
                high_total = lower93 if H == 93 else lower94
                if d in forced_min:
                    residual = lower_forced_excl[d] + lower9 + high_total
                elif d in range(201, 223):
                    low_res = lower9_three_excl[d] if k == 9 else lower9_four_excl[d]
                    residual = lower_forced + low_res + high_total
                elif d in high4_min:
                    if k == 4:
                        high_res = lower92_excl[d] if H == 93 else lower93_excl[d]
                    else:
                        high_res = lower93_excl[d] if H == 93 else lower94_excl[d]
                    residual = lower_forced + lower9 + high_res
                else:
                    residual = base93 if H == 93 else base94
                if slack + residual <= budget:
                    passes = True
                    break
            if passes:
                rows.append((a, d, k, points, slack))
    return rows

def signed_price_cuts(rows):
    """Apply Agent51's localized and MIN/MAX signed-price capacities."""
    import four_nine_two_counts51 as cert
    forced_band = set(cert.forced)
    price_indices = ((2, -1), (3, 1))
    tariffs = {}
    base_caps = {}
    for j, sign in price_indices:
        t = sum(cert.best[j][d] if d in forced_band else
                max(0, cert.best[j][d] + sign * cert.S * (d >= 501))
                for d in range(223, 630))
        tariffs[j] = t
        base_caps[j] = cert.low[j] + t

    def low_top(j, d, count):
        return sum(sorted((cert.best[j][e] for e in range(201, 223) if e != d),
                          reverse=True)[:count])

    def row_passes_signed(row):
        a, d, k, points, slack = row
        for H in (93, 94):
            good = True
            for j, sign in price_indices:
                actual = sum(cert.W[j][x - 1] for x in points)
                if d <= 222:
                    cap = tariffs[j] + actual + low_top(j, d, 3 if k == 9 else 4)
                elif d in forced_band:
                    cap = base_caps[j] - cert.best[j][d] + actual
                else:
                    eps = sign * cert.S if d >= 501 else 0
                    tariff = max(0, cert.best[j][d] + eps)
                    cap = base_caps[j] - tariff + actual + eps
                if cert.P[j] + sign * cert.S * H > cap:
                    good = False
                    break
            if good:
                return True
        return False

    signed_forced = []
    for d in range(201, 630):
        if d in forced_band:
            continue
        can_omit = False
        for H in (93, 94):
            good = True
            for j, sign in price_indices:
                if d <= 222:
                    cap = tariffs[j] + low_top(j, d, 4)
                else:
                    eps = sign * cert.S if d >= 501 else 0
                    tariff = max(0, cert.best[j][d] + eps)
                    cap = base_caps[j] - tariff
                if cert.P[j] + sign * cert.S * H > cap:
                    good = False
                    break
            if good:
                can_omit = True
                break
        if not can_omit:
            signed_forced.append(d)

    # A third, H-independent certificate uses Agent51's localized W1 maxima.
    # Low-band row contributions are shifted by exactly DEN per 9-hit row.
    loc = cert.localized
    loc_low = sum(sorted((loc[d] for d in range(201, 223)), reverse=True)[:4])
    loc_t = sum(loc[d] if d in forced_band else max(0, loc[d])
                for d in range(223, 630))
    loc_base = loc_low + loc_t
    loc_lhs = cert.P[1] - 4 * cert.DEN

    def loc_top(d, count):
        return sum(sorted((loc[e] for e in range(201, 223) if e != d),
                          reverse=True)[:count])

    def row_passes_localized(row):
        a, d, k, points, slack = row
        actual = sum(cert.W[1][x - 1] for x in points)
        if d <= 222:
            actual -= cert.DEN
            cap = loc_t + actual + loc_top(d, 3 if k == 9 else 4)
        elif d in forced_band:
            cap = loc_base - loc[d] + actual
        else:
            cap = loc_base - max(0, loc[d]) + actual
        return loc_lhs <= cap

    localized_forced = []
    for d in range(201, 630):
        if d in forced_band:
            continue
        if d <= 222:
            cap = loc_t + loc_top(d, 4)
        else:
            cap = loc_base - max(0, loc[d])
        if loc_lhs > cap:
            localized_forced.append(d)

    localized_rows = [row for row in rows if row_passes_localized(row)]
    filtered = [row for row in localized_rows if row_passes_signed(row)]
    price_forced = sorted(set(signed_forced) | set(localized_forced))
    receipt = {
        "input_rows": len(rows),
        "localized_surviving_rows": len(localized_rows),
        "localized_pruned_rows": len(rows) - len(localized_rows),
        "signed_price_surviving_rows": len(filtered),
        "signed_price_pruned_rows": len(localized_rows) - len(filtered),
        "localized_forced_moduli": localized_forced,
        "signed_forced_moduli": signed_forced,
        "price_forced_moduli": price_forced,
        "price_capacity": {
            "P_min": cert.P[2], "P_max": cert.P[3],
            "low_min": cert.low[2], "low_max": cert.low[3],
            "T_min": tariffs[2], "T_max": tariffs[3],
            "localized_lhs": loc_lhs, "localized_low": loc_low,
            "localized_T": loc_t, "H_range": [93, 94],
        },
    }
    return filtered, price_forced, receipt


def add_crt_residue_conflicts(cnf, rows):
    """Add exact CRT interval-conflict AMOs for all candidate row moduli.

    Every allowed row with 201<=d<=629 and 4<=k<=9 contains [500,1501].
    If two such rows have starts congruent modulo gcd(d,e) and
    lcm(d,e)<=1002, CRT gives a common point in that interval.
    """
    from math import gcd

    eligible = {d: [] for d in range(201, 630)}
    for rid, (a, d, k, points, slack) in enumerate(rows, 1):
        if 201 <= d <= 629 and 4 <= k <= 9:
            eligible[d].append((rid, a))

    pairs = groups = occurrences = 0
    mods = sorted(eligible)
    for i, d in enumerate(mods):
        for e in mods[i + 1:]:
            g = gcd(d, e)
            if d // g * e > 1002:
                continue
            pairs += 1
            left_by_residue = {}
            right_by_residue = {}
            for rid, a in eligible[d]:
                left_by_residue.setdefault(a % g, []).append(rid)
            for rid, a in eligible[e]:
                right_by_residue.setdefault(a % g, []).append(rid)
            for residue in left_by_residue.keys() & right_by_residue.keys():
                xs = left_by_residue[residue] + right_by_residue[residue]
                if len(xs) > 1:
                    cnf.amo(xs)
                    groups += 1
                    occurrences += len(xs)
    return {
        "crt_modulus_pairs": pairs,
        "crt_residue_groups": groups,
        "crt_row_occurrences": occurrences,
    }



def agent61_h94_forbidden_rows(n):
    """Reproduce Agent61's exact 2303 high-row exclusions for H=94."""
    w = agent61.prices(agent61.knots["MAX_KNOTS"], 10)
    by_d = {}
    for d in range(201, 630):
        by_d[d] = []
        for a in range(1, d + 1):
            xs = range(a, n + 1, d)
            k = len(xs)
            if 4 <= k <= 9 and ((d <= 222) == (k == 9)):
                by_d[d].append((a, k, sum(w[x - 1] for x in xs)))
    assert sum(map(len, by_d.values())) == 139348
    best = {d: max(v for a, k, v in rs) for d, rs in by_d.items()}
    low = sum(sorted((best[d] for d in range(201, 223)), reverse=True)[:4])
    target = n - 4 * 9 - 94 * 4
    dp = {0: 0}
    for d in range(223, 501):
        opts = {0: 0} if d > 374 else {}
        for a, k, v in by_d[d]:
            opts[k] = max(v, opts.get(k, v))
        nxt = {}
        for total, price in dp.items():
            for k, v in opts.items():
                if total + k <= target:
                    nxt[total + k] = max(price + v, nxt.get(total + k, price + v))
        dp = nxt
    mid = dp[target]
    ordered = sorted(range(501, 630), key=lambda d: (-best[d], d))
    top = set(ordered[:94])
    cut = best[ordered[93]]
    high = sum(best[d] for d in top)
    gap = low + mid + high - sum(w)
    assert (low, mid, high, gap, cut, best[ordered[94]]) == (
        562, 36274, -184982, 9464, -9698, -10030)
    assert top == set(range(501, 595))
    excluded = set()
    for d in range(501, 630):
        for a, k, v in by_d[d]:
            if k != 4:
                continue
            penalty = (best[d] if d in top else cut) - v
            if penalty > gap:
                excluded.add((a, d))
    assert len(excluded) == 2303
    return excluded


def encode(n, rows, forced, cnf_path, h94_forbidden_rows):
    body = Path(str(cnf_path) + ".body")
    cnf = CNF(body)
    cnf.variables = len(rows)  # row variables occupy the initial contiguous IDs
    point_rows = [[] for _ in range(n + 1)]
    mod_rows = {}
    nine_rows = []
    high_four_by_mod = {}
    for rid, (a, d, k, points, slack) in enumerate(rows, 1):
        mod_rows.setdefault(d, []).append(rid)
        if k == 9:
            nine_rows.append(rid)
        if d > 500 and k == 4:
            high_four_by_mod.setdefault(d, []).append(rid)
        for x in points:
            point_rows[x].append(rid)

    # Every point is covered exactly once; every modulus is used at most once.
    for x in range(1, n + 1):
        xs = point_rows[x]
        cnf.add(*xs)
        cnf.amo(xs)
    for d, xs in mod_rows.items():
        cnf.amo(xs)

    # The sharper signed-price certificate forces all 152 moduli 223..374 to be used.
    expected_forced = set(range(223, 375))
    if not expected_forced.issubset(forced):
        raise ValueError("the known forced moduli 223..374 were not recovered")
    use_mod = {}
    for d, xs in mod_rows.items():
        u = cnf.new_var()
        use_mod[d] = u
        for x in xs:
            cnf.add(-x, u)
        cnf.add(-u, *xs)
    for d in forced:
        if d not in use_mod:
            cnf.add()
        else:
            cnf.add(use_mod[d])

    # The four 9-hit rows all lie in the exact boundary band [201,222].
    count9 = cnf.threshold(nine_rows, 5)
    cnf.require(count9[4], True)
    cnf.require(count9[5], False)

    # Necessary extreme-modulus conditions, including the exact ratio.
    low = [use_mod[d] for d in range(201, 220) if d in use_mod]
    high = [use_mod[d] for d in range(593, 630) if d in use_mod]
    cnf.add(*low)
    cnf.add(*high)
    compatible_pairs = []
    for dl in range(201, 220):
        if dl not in use_mod:
            continue
        for dh in range(593, 630):
            if dh in use_mod and 211 * dh >= 555 * dl:
                y = cnf.new_var()
                cnf.add(-y, use_mod[dl])
                cnf.add(-y, use_mod[dh])
                cnf.add(-use_mod[dl], -use_mod[dh], y)
                compatible_pairs.append(y)
    cnf.add(*compatible_pairs)

    # Exactly 93 or 94 selected four-hit rows have modulus >500.  One Boolean per
    # modulus suffices because the modulus AMO is already enforced.
    high_four = []
    for d in range(501, 630):
        xs = high_four_by_mod.get(d, [])
        if not xs:
            continue
        u = cnf.new_var()
        for x in xs:
            cnf.add(-x, u)
        cnf.add(-u, *xs)
        high_four.append(u)
    count_h = cnf.threshold(high_four, 95)
    cnf.require(count_h[93], True)
    cnf.require(count_h[95], False)

    # Agent61 fixed-cardinality theorems, conditional on H in {93,94}.
    # H94 is the exact threshold bit for H >= 94; the model already enforces H < 95.
    h94 = count_h[94]
    for d in range(223, 501):
        # H=93: every modulus 223..500 is compulsory.
        if d in use_mod:
            cnf.add(h94, use_mod[d])
        else:
            cnf.add(h94)
    for d in range(223, 400):
        # H=94: every modulus 223..399 is compulsory.
        if d in use_mod:
            cnf.add(-h94, use_mod[d])
        else:
            cnf.add(-h94)
    for d in range(501, 551):
        # H=94: every high modulus 501..550 is compulsory.
        if d in use_mod:
            cnf.add(-h94, use_mod[d])
        else:
            cnf.add(-h94)
    for d in range(618, 630):
        # H=94: the top tail 618..629 is forbidden.
        if d in use_mod:
            cnf.add(-h94, -use_mod[d])
    # Agent61's exact fixed-cardinality price certificate excludes 2303
    # individual high four-hit rows when H=94.
    for rid, (a, d, k, points, slack) in enumerate(rows, 1):
        if (a, d) in h94_forbidden_rows:
            cnf.add(-h94, -rid)

    # H=94 permits at most one omission in 400..500; H=93 requires all.
    missing_middle = [d for d in range(400, 501) if d not in use_mod]
    if len(missing_middle) > 1:
        cnf.add()
    elif len(missing_middle) == 1:
        for d in range(400, 501):
            if d in use_mod:
                cnf.add(use_mod[d])
    else:
        cnf.amo([-use_mod[d] for d in range(400, 501)])

    crt_stats = add_crt_residue_conflicts(cnf, rows)
    cnf.close()
    with body.open() as src, Path(cnf_path).open("w") as dst:
        dst.write(f"p cnf {cnf.variables} {cnf.clauses}\n")
        shutil.copyfileobj(src, dst)
    body.unlink()
    return {
        "variables": cnf.variables,
        "clauses": cnf.clauses,
        "candidate_rows": len(rows),
        "point_clause_rows": sum(map(len, point_rows[1:])),
        "nine_hit_candidates": len(nine_rows),
        "forced_moduli": [forced[0], forced[-1], len(forced)],
        "high_four_moduli": len(high_four),
        "agent61_h_specific_restrictions": True,
        "agent61_h94_forbidden_high_rows": len(h94_forbidden_rows),
        "compatible_extreme_modulus_pairs": len(compatible_pairs),
        **crt_stats,
    }


def verify(n, rows, pairs, forced):
    if len({d for a, d in pairs}) != len(pairs):
        raise AssertionError("repeated modulus")
    cover = [0] * (n + 1)
    histogram = {}
    for a, d in pairs:
        assert d > 1 and 1 <= a <= d
        xs = list(range(a, n + 1, d))
        k = len(xs)
        assert 4 <= k <= 9
        histogram[k] = histogram.get(k, 0) + 1
        for x in xs:
            cover[x] += 1
    bad = [x for x in range(1, n + 1) if cover[x] != 1]
    assert not bad, f"exact-cover failure at points {bad[:20]}"
    ds = [d for a, d in pairs]
    nine = [d for a, d in pairs if len(range(a, n + 1, d)) == 9]
    high4 = [d for a, d in pairs if d > 500 and len(range(a, n + 1, d)) == 4]
    assert len(nine) == 4 and all(201 <= d <= 222 for d in nine)
    assert set(range(223, 375)).issubset(ds)
    assert set(forced).issubset(ds)
    assert not any(630 <= d <= 666 for d in ds)
    assert len(high4) in (93, 94)
    assert min(ds) <= 219 and 593 <= max(ds) <= 629
    assert 211 * max(ds) >= 555 * min(ds)
    assert sum(histogram.values()) * 4 <= 2000
    return {"hit_histogram": histogram, "nine_hit_moduli": sorted(nine),
            "high_four_count": len(high4), "min_modulus": min(ds),
            "max_modulus": max(ds), "modulus_ratio": f"{max(ds)}/{min(ds)}"}


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--dual", default="problems/irdcs-three-hit/sims/direct_nine_dual144082.json")
    p.add_argument("--out", default="/tmp/irdcs2000-agent95")
    p.add_argument("--seconds", type=int, default=900)
    p.add_argument("--seed", type=int, default=95)
    args = p.parse_args()
    assert 1 <= args.seconds <= 900
    n = 2000
    cadical = shutil.which("cadical")
    if not cadical:
        prefix = subprocess.run(["lean", "--print-prefix"], capture_output=True, text=True, check=True).stdout.strip()
        candidate = Path(prefix) / "bin" / "cadical"
        if candidate.exists():
            cadical = str(candidate)
    if not cadical:
        raise RuntimeError("CaDiCaL not found; install the pinned Lean toolchain")
    (den, wv, fv, budget, forced, nine_min, lower9,
     lower9_three_excl, lower9_four_excl, forced_min, lower_forced,
     lower_forced_excl, high4_min, lower93, lower94, lower92_excl,
     lower93_excl, lower94_excl, base93, base94) = load_dual(args.dual, n)
    rows = literal_rows(n, den, wv, fv, budget, nine_min, lower9,
                        lower9_three_excl, lower9_four_excl, forced_min,
                        lower_forced, lower_forced_excl, high4_min, lower93,
                        lower94, lower92_excl, lower93_excl, lower94_excl,
                        base93, base94)
    rows, price_forced, price_receipt = signed_price_cuts(rows)
    forced = sorted(set(forced) | set(price_forced))
    if not rows:
        raise ValueError("dual and signed-price cuts removed every candidate")
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    cnf_path = Path(str(out) + ".cnf")
    sol_path = Path(str(out) + ".sol")
    report_path = Path(str(out) + ".json")
    h94_forbidden_rows = agent61_h94_forbidden_rows(n)
    model = encode(n, rows, forced, cnf_path, h94_forbidden_rows)
    print(json.dumps({"pre_solve": True, "candidate_rows_after_combined_cut": len(rows),
                      "signed_price_cut": price_receipt,
                      "lower_bound_components": {"nine": lower9, "forced": lower_forced,
                          "high_four_93": lower93, "combined_H93": base93,
                          "high_four_94": lower94, "combined_H94": base94},
                      "high_four_hit_rows": "93 or 94", "agent51_forced_moduli_range": [223, 374],
        "agent61_h_specific_restrictions": {"H93_middle": [223, 500], "H94_middle": [223, 399],
            "H94_middle_max_omissions": 1, "H94_high_required": [501, 550],
            "H94_high_forbidden": [618, 629]},
        "forbidden_moduli_range": [630, 666], "maximum_modulus_range": [593, 629],
        "forced_moduli": forced,
                      "cnf_variables": model["variables"], "cnf_clauses": model["clauses"]}),
          flush=True)
    started = time.monotonic()
    command = [cadical, "--sat", f"--seed={args.seed}", "-q", "-t", str(args.seconds),
               "-w", str(sol_path), str(cnf_path)]
    try:
        proc = subprocess.run(command, capture_output=True, text=True, timeout=args.seconds + 30)
        exitcode = proc.returncode
        stdout, stderr = proc.stdout, proc.stderr
    except subprocess.TimeoutExpired as exc:
        exitcode, stdout, stderr = 124, str(exc.stdout or ""), str(exc.stderr or "")
    solution = sol_path.read_text() if sol_path.exists() else ""
    status = "unresolved"
    extra = {}
    if "s SATISFIABLE" in solution:
        selected = {int(v) for line in solution.splitlines() if line.startswith("v ")
                    for v in line.split()[1:] if int(v) > 0}
        pairs = [(a, d) for rid, (a, d, k, points, slack) in enumerate(rows, 1) if rid in selected]
        extra = verify(n, rows, pairs, forced)
        extra["pairs"] = sorted([list(x) for x in pairs], key=lambda z: (z[1], z[0]))
        status = "literal-witness-verified"
    elif "s UNSATISFIABLE" in solution:
        status = "solver-unsat-unverified"
    report = {
        "n": n, "min_hits": 4, "max_hits": 9, "exact_nine_hit_rows": 4,
        "dual_budget": budget, "dual_denominator": den,
        "lower_bound_components": {"four_nine_rows": lower9,
            "forced_223_374": lower_forced, "high_four_93": lower93,
            "combined_H93": base93, "combined_H94": base94},
        "forced_moduli": forced,
        "signed_price_cut": price_receipt,
        "modulus_specific_high_four_minima": len(high4_min),
        "agent61_h_specific_restrictions": {"H93_middle": [223, 500], "H94_middle": [223, 399],
            "H94_middle_max_omissions": 1, "H94_high_required": [501, 550],
            "H94_high_forbidden": [618, 629]},
        "agent61_h94_forbidden_high_rows": len(h94_forbidden_rows),
        "model": model,
        "solver": subprocess.run([cadical, "--version"], capture_output=True, text=True).stdout.strip(),
        "seed": args.seed, "seconds_limit": args.seconds,
        "elapsed_seconds": time.monotonic() - started, "exitcode": exitcode,
        "status": status, **extra,
    }
    report_path.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "pairs"}, sort_keys=True), flush=True)
    if status == "literal-witness-verified":
        print(f"VERIFIED_WITNESS={report_path}", flush=True)
    elif status == "solver-unsat-unverified":
        print("UNSAT IS NOT A MATHEMATICAL CERTIFICATE; retain status as unresolved.", flush=True)
    else:
        print("No checked witness; search remains unresolved.", flush=True)


if __name__ == "__main__":
    main()
