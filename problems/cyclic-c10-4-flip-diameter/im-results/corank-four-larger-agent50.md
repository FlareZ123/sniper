# Further corank-four exact cochain certificates

Agent 50, 2026-11-30. Candidate finite bounds, independent review and novelty pending. With n=2L+3 and dimension 2L-2, the general fan theorem gives upper k+floor(3k/n), k=binom(L+2,3).

| Polytope | k | Lower | Upper | Status |
|---|---:|---:|---:|---|
| C(19,14) |120|138|138| exact candidate |
| C(21,16) |165|187|188| one-unit gap |
| C(23,18) |220|247|248| one-unit gap |
| C(25,20) |286|318|320| two-unit gap |

[Standard-library verifier](../sims/corank4-cochains-agent50.py) stores explicit endpoints and integer weights in {-1,0,1}, losslessly compressed as base85/zlib strings. It checks endpoint compatibility and the maximal-cell simplex criterion, all circuit inequalities, and the exact potential difference. The proof is the same integer cochain argument as [C(17,12)](c17-corank4-agent50.md). No LP solver, full graph traversal, floating point, or numerical tolerance is required. Gauge weight counts are binom(n-1,3), circuit counts binom(n,3). Each pair is disjoint and achieves the balanced incidence condition for the global fan upper bound.

Discovery: start from Agent 42's sum-level disjoint pair, make legal flips on either endpoint while retaining disjointness, minimize the sum of squared positive incidence excesses over the global fan cap, then solve a gauge cochain LP for the balanced endpoint candidates. C(19,14) achieved 138 at run 50. For C(21,16) and C(23,18), the best current pairs attained 187 and 247, respectively. Their near-optimal cochain restricted chain-count systems had 42 and 71 feasible integer patterns, and the first precedence-surviving pattern in each case gave a legal path of the lower-bound length. Those particular pairs therefore do not close the gaps. A different endpoint pair or a new general upper bound is needed. The C(25,20) row records only its lower certificate, not an exact pair distance.

These are companion results in the larger diameter question, not separately sourced original problems. In particular the finite exact values do not prove the fan bound is sharp throughout the family (C(13,8) is a counterexample).
