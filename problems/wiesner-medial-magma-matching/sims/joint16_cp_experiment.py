"""Explore the Agent59 charge-aware knapsack law as extra cuts in Agent16's row support function.

This is an exact rational experiment.  The CP bound is used only through the
valid lower Riemann estimate for F_t and a nonnegative Lagrange multiplier.
"""
from pathlib import Path
from bisect import bisect_left
from fractions import Fraction as F
import json
import verify_joint16 as base

HERE = Path(__file__).parent

def ceil_frac(x):
    return -((-x.numerator) // x.denominator)

def cp_linear_form(i, kk, r):
    # For P_j = nu([0,T_j]), this is a lower bound for
    # F_{T_i}=int_{x>T_i} x^{-1} dnu(x), using right endpoints T_{j+1}
    # and the cap h<=r for the final tail.
    a = [F(0)] * kk
    if i == kk - 1:
        a[i] = -1 / r
    else:
        a[i] = -1 / base.T[i + 1]
        for j in range(i + 1, kk - 1):
            a[j] = 1 / base.T[j] - 1 / base.T[j + 1]
        a[kk - 1] = 1 / base.T[kk - 1] - 1 / r
    return a, 1 / r

def cp_upper_charge(y, anchor, den=1536, lam_max=10, lam_step=10):
    _, omega, tau, rhs = anchor
    max_base = None
    max_cp = None
    base_witness = None
    cp_witness = None
    tail = list(__import__("itertools").accumulate(tau[::-1]))[::-1] + [F(0)]
    pref = [F(0)] + list(__import__("itertools").accumulate(omega))
    inv = 1 / (y * y)
    for j in range(1, den // 2 + 1):
        l = F(j - 1, den)
        r = F(j, den)
        if l * y >= 1:
            E = 1 - l - inv / l
        elif r * y <= 1:
            E = 1 - r - inv / r
        else:
            E = 1 - 2 / y
        if E < 0:
            continue
        k = bisect_left(base.T, r)
        kk = k
        if kk and base.T[kk - 1] == l:
            kk -= 1
        K = [(1 / base.T[i] - 1 / (base.T[i + 1] if i + 1 < k else l)) * inv
             for i in range(kk)]
        cap = base.sqrt_up(1 - 2 * l)
        sub = -pref[kk] - tail[k]
        v0 = base.water(E, cap, omega[:kk], K)
        b0 = rhs + sub + v0
        if max_base is None or b0 > max_base:
            max_base = b0
            base_witness = (l, r, k, kk, v0)
        best = b0
        best_info = None
        if kk:
            # Choose the lowest threshold with the smallest integer budget.
            # For t_i<l, CP gives F_{t_i}^2 <= y^2*(ceil((1-l)/t_i)-1).
            choices = []
            for i in range(kk):
                m = max(0, ceil_frac((1 - l) / base.T[i]) - 1)
                if 1 <= m <= 4:
                    choices.append((m, i))
            if choices:
                m, i = min(choices)
                a, const = cp_linear_form(i, kk, r)
                H = y * base.sqrt_up(F(m))
                for q in range(lam_max * lam_step + 1):
                    lam = F(q, lam_step)
                    adj = [max(F(0), omega[t] - lam * a[t]) for t in range(kk)]
                    v = lam * (H - const) + base.water(E, cap, adj, K)
                    candidate = rhs + sub + v
                    if candidate < best:
                        best = candidate
                        best_info = (i, m, lam, H, const)
        if max_cp is None or best > max_cp:
            max_cp = best
            cp_witness = (l, r, k, kk, best, best_info, b0)
    return max_base, max_cp, base_witness, cp_witness

def main():
    data = json.load(open(HERE / "joint16_anchors.json"))
    tests = json.load(open(HERE / "joint16_tests.json"))
    rows = base.make_rows(tests)
    anchors = base.prepare(rows, data)
    ys = [F(217,100), F(21744,10000), F(218,100), F(22,10)]
    for y in ys:
        nearest = sorted(anchors, key=lambda a: abs(a[0] - y))[:2]
        bounds = [cp_upper_charge(y, a) for a in nearest]
        bbase = min(x[0] for x in bounds)
        bcp = min(x[1] for x in bounds)
        low = base.positive_lower(y)
        print("y", y, "lower", low, "base", bbase, "cp", bcp,
              "base_gap", low-bbase, "cp_gap", low-bcp, flush=True)
        for a, z in zip(nearest, bounds):
            print(" anchor", a[0], "base_witness", z[2], "cp_witness", z[3], flush=True)

if __name__ == "__main__":
    main()
