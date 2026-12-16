# Exploratory modular-symbol trace experiment for X_0(285).
# This computes Hecke traces, not the desired low-support counts directly.
from sage.all import *

N = 3 * 5 * 19
R = Integers(16)
targets = {1, 3, 5, 7, 9, 15, 17} | {5 * 3**b for b in range(2, 6)}
divs = [1, 3, 5, 15, 19, 57, 95, 285]

M = ModularSymbols(Gamma0(N), 2, sign=1)
S = M.cuspidal_submodule()
d = S.dimension()
assert d == 37, ("unexpected cusp dimension", d)

A = matrix(R, S.hecke_operator(2).matrix())
W = {}
for q in divs:
    W[q] = matrix(R, S.atkin_lehner_operator(q).matrix())
    assert W[q].nrows() == d

Tprev = identity_matrix(R, d)  # T_(2^0)
Tcurr = A                         # T_(2^1)
traces = {0: {q: (W[q] * Tprev).trace() for q in divs},
          1: {q: (W[q] * Tcurr).trace() for q in divs}}

for n in range(1, max(targets)):
    Tnext = A * Tcurr - 2 * Tprev
    Tprev, Tcurr = Tcurr, Tnext
    if n + 1 in targets:
        traces[n + 1] = {q: (W[q] * Tcurr).trace() for q in divs}

print("N", N, "genus", 37, "cusp_dimension", d)
for t in sorted(targets):
    print("t", t, "twisted_Hecke_traces_mod16",
          {q: int(traces[t][q]) for q in divs})
print("Interpretation warning: these are raw modular-symbol traces; conversion to CM sign-sector sums requires the correct Eichler-Selberg/cusp corrections.")


# Divisor-level point counts and exact ordinary sign-sector inversion.
# For odd t, the supersingular fiber is constant: Frobenius on
# E0:y^2+y=x^3 over F2 has trace 0, hence pi^2=[-2], which preserves
# every cyclic subgroup of odd order. The t=1 correction is computed
# from the eight small T_2 traces.
Rmom = Integers(256)
level_data = {}
for d in divs:
    Md = ModularSymbols(Gamma0(d), 2, sign=1)
    Sd = Md.cuspidal_submodule()
    dimd = Sd.dimension()
    Azz = matrix(ZZ, Sd.hecke_operator(2).matrix())
    tr2 = ZZ(Azz.trace())
    primes_d = list(prime_divisors(d))
    cusp_count = 2 ** len(primes_d)
    ordinary_at_2 = prod(1 + kronecker_symbol(-7, p) for p in primes_d)
    ss_count = 3 - tr2 - cusp_count - ordinary_at_2
    assert ss_count >= 0, ("negative supersingular correction", d, ss_count)

    A = matrix(Rmom, Azz)
    Tprev = identity_matrix(Rmom, dimd)
    Tcurr = A
    traces_d = {1: Integer(Tcurr.trace())}
    for n in range(1, max(targets)):
        Tnext = A * Tcurr - 2 * Tprev
        Tprev, Tcurr = Tcurr, Tnext
        if n + 1 in targets:
            traces_d[n + 1] = Integer(Tcurr.trace())
    level_data[d] = (ss_count, cusp_count, traces_d)

print("divisor_level_odd_ray_moments_mod256")
sector_cumulative = {}
for t in sorted(targets):
    moments = {}
    for d in divs:
        ss_count, cusp_count, traces_d = level_data[d]
        moments[d] = int((pow(2, t, 256) + 1 - traces_d[t]
                          - cusp_count - ss_count) % 256)
    print("t", t, "ordinary_moments", moments)

    # Invert A_S = 2^|S| sum_{T superset S} B_T.
    # Since the moments are known mod 2^8 and |S|<=3, B_T is known mod 32.
    sectors = {}
    for Tmask in range(8):
        total = 0
        Tset = {i for i in range(3) if (Tmask >> i) & 1}
        for Smask in range(8):
            Sset = {i for i in range(3) if (Smask >> i) & 1}
            if not Tset.issubset(Sset):
                continue
            d = prod([3, 5, 19][i] for i in Sset)
            ss_count, cusp_count, traces_d = level_data[d]
            moment = (pow(2, t, 256) + 1 - traces_d[t]
                      - cusp_count - ss_count) % 256
            divisor = 2 ** len(Sset)
            assert int(moment) % divisor == 0, ("moment divisibility", t, d, moment)
            term = int(moment) // divisor
            total += (-1) ** (len(Sset) - len(Tset)) * term
        sectors[tuple([3, 5, 19][i] for i in sorted(Tset))] = total % 32
    print("t", t, "ordinary_split_sector_class_number_sums_mod32", sectors)
    sector_cumulative[t] = {
        mask: sectors[tuple([3, 5, 19][i] for i in range(3) if (mask >> i) & 1)]
        for mask in range(8)
    }


# Independent reduced-form audit of the Deuring point-count formula.
# This checks the actual class-number weights, not just the local
# invariant-line dictionary, against the modular-symbol point counts.
import sys
sys.path.insert(0, "problems/overpartition-missing-integer-dyadic/sims")
from test_deuring_trace_bridge_agent50 import direct_ordinary_moments, direct_sign_sectors

audit_targets = (1, 3, 5, 7, 9, 15, 17)
for t in audit_targets:
    direct = direct_ordinary_moments(t)
    for d in divs:
        ss_count, cusp_count, traces_d = level_data[d]
        point_count = (pow(2, t, 256) + 1 - traces_d[t]
                       - cusp_count - ss_count) % 256
        assert point_count == direct[d] % 256, (
            "Deuring/modular-symbol mismatch", t, d, point_count, direct[d])
    print("PASS direct reduced-form Deuring vs X0(d) point counts mod256, t", t)

# Exact-order inversion is checked independently in each of the eight
# local Frobenius split sectors, not merely after summing all sectors.
direct_cumulative = {t: direct_sign_sectors(t) for t in audit_targets}
exact_trace = {}
exact_direct = {}
for t in audit_targets:
    lower = [d for d in audit_targets if d < t and t % d == 0]
    exact_trace[t] = {}
    exact_direct[t] = {}
    for mask in range(8):
        exact_trace[t][mask] = (
            sector_cumulative[t][mask]
            - sum(exact_trace[d][mask] for d in lower)
        ) % 32
        exact_direct[t][mask] = (
            direct_cumulative[t][mask]
            - sum(exact_direct[d][mask] for d in lower)
        )
        assert exact_trace[t][mask] == exact_direct[t][mask] % 32, (
            "exact-order Deuring sector mismatch", t, mask,
            exact_trace[t][mask], exact_direct[t][mask])
    print("PASS exact-order eight-sector trace vs direct forms mod32, t", t)