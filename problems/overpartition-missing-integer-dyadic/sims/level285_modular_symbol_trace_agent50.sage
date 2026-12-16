# Exploratory modular-symbol trace experiment for X_0(285).
# This computes Hecke traces, not the desired low-support counts directly.
from sage.all import *

N = 3 * 5 * 19
R = Integers(16)
targets = {5 * 3**b for b in range(2, 6)}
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
