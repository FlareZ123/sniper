# Exact interval-exclusion CSP for heterogeneous frozen-run certificates

Agent 33, 2026-12-15. This is a new exact certificate-search method for the already-counted online abelian Thue game; it does not change the original solution count or establish a new value of the seven-letter horizon.

## Reduction to a finite exclusion CSP

Fix a safe word \(w\), alphabet \(Q\), frozen color set \(F\), and horizon \(h\). The occurrences of colors in \(F\) split \(w\) into runs \(R_0,\ldots,R_m\). Each run receives its own future palette \(P_i\subseteq Q\setminus F\), and all frozen occurrences are never inserted again.

For every old cut \(0\le s<t<e\le |w|\), write \(U=w[s:t]\), \(V=w[t:e]\). Retain cuts for which the frozen Parikh vectors agree and are nonzero. Let \(r(g)\) be the run containing gap \(g\). A deficit color \(c\) with \(|U|_c<|V|_c\) can be supplied only in the left interval of runs \([r(s),r(t)]\); a deficit with \(|V|_c<|U|_c\) can be supplied only in the right interval \([r(t),r(e)]\).

For each deficit option \((c,[a,b])\), the cut is unrepairable by that option exactly when \(c\notin P_i\) for every \(i\in[a,b]\). Write \(E_i=(Q\setminus F)\setminus P_i\). Then every cut of L1 active-Parikh deficit at most \(h\) must satisfy the clause
\[
  \bigvee_{(c,[a,b])\text{ a deficit option}}
  \left(c\in E_i\text{ for every }i\in[a,b]\right).
\]
Thus one interval-wide exclusion literal per cut suffices to prevent every frozen-containing square reachable in at most \(h\) insertions.

For each run, let \(S_i\) be its old support and let \(k_i\) be the smallest cardinality of a palette containing \(S_i\) that survives the local game for \(h\) moves in the selected run and \(h-1\) moves in every other run. Palette-permutation symmetry fixing \(S_i\) makes this threshold depend only on cardinality. Consequently the exclusions must satisfy
\[
 E_i\cap S_i=\varnothing,\qquad |E_i|\le |Q\setminus F|-k_i.
\]
The bounded CSP is therefore exact: it is feasible if and only if there are support-preserving run palettes with the required local survival and with no frozen-containing square reachable within \(h\) moves.

## Complete search procedure

The implementation computes each \(k_i\) by enumerating support-containing palettes in increasing size. For the local survival recurrence it canonicalizes each palette-restricted word by first-occurrence labels and keys the memo by the palette cardinality; unused palette colors are interchangeable, so this is a symmetry quotient rather than a heuristic. The quotient is checked against the literal, noncanonical recurrence on 762 exhaustive small word/palette/horizon cases. It enumerates all balanced nonzero-frozen old cuts with deficit at most \(h\), then builds one clause per cut. A memoized backtracking solver repeatedly chooses an unsatisfied clause with the fewest currently feasible literals. Selecting \((c,[a,b])\) adds \(c\) to every \(E_i\) in that interval; a branch is rejected immediately if it excludes a supported color or exceeds a run's exclusion capacity. Exclusions only accumulate, so the search is finite and memoization is exact. This is a bounded exact search, not a polynomial-time claim.

The associated Lean file formalizes the core logical equivalence: an interval deficit is unavailable from all run palettes iff its color is excluded on every run in the interval; a cut is obstructed iff at least one deficit option is so blocked; and obstruction persists as exclusions grow. It also formalizes monotonicity of the local survival game under palette inclusion, which justifies replacing palette identity by the minimum cardinality threshold once support is fixed. The full word/game reduction is proved mathematically above and checked by exact finite recurrence, not claimed to be fully formalized in Lean.

## New exact evidence

The independent Python implementation is ../sims/heterogeneous_exclusion_csp33.py. It compares CSP feasibility against exhaustive enumeration of every support-containing palette tuple for all safe words through length four on two colors and length three on three and four colors, horizons one and two: **5,820 exact CSP-versus-brute decisions**, of which 2,598 are feasible. The palette-state symmetry quotient is independently compared with the literal noncanonical local minimax recurrence on **762 additional exhaustive word/palette/horizon cases**. It also generates a heterogeneous certificate for every gap of both existing strictness witnesses and independently checks arbitrary-insertion reachability directly: **24 generated per-gap certificates** with no frozen-containing square reachable within the stated horizon. A third seeded-search witness, reproducible from Python Random seed 330615 as the fourth generated safe q=5 word of length 12, is 142123134102 at horizon two: the uniform robust frozen cover certifies zero of its 13 gaps, while the heterogeneous CSP certifies gaps 0, 9, and 12; all three generated certificates pass direct arbitrary-insertion reachability. Gaps 0 and 12 use frozen set {1,2,3} and masks (17,17,1,1,1,1,1,17,17,17); gap 9 uses frozen set {1,2,4} and masks (1,1,1,1,1,9,9,9,9,9). This is a new strictness example, not a game-horizon improvement. The exhaustive uniform failure profile is complete: of the 30 nonempty proper frozen sets, 28 have at least one balanced nonzero-frozen cut with repair cost at most two under the full active palette; the remaining masks F=1 and F=30 have a failing h-1 local run (indices 0 and 10 respectively). Thus no uniform frozen set can cover even one gap. This finite obstruction profile is independently formalized in ../sims/UniformWitness142123.lean: Lean verifies the word is square-free, proves all 28 other masks have a low-cost balanced frozen cut, checks the exact F=1 and F=30 run decompositions, and proves the two remaining local h-1 failures. It combines these into the explicit kernel theorem no_uniform_frozen_certificate. The all-other-masks theorem has no axioms; the local-failure Bool equalities depend only on standard propext. Both files pass strict Lean kernel checking with --trust=0.

For the five-color word 010231342 at horizon two, the generated certificates use \(F=\{0,1\}\) for gaps 0–5 with run-palette masks \((24,24,24,28,28)\), and \(F=\{1,2\}\) for gaps 6–9 with masks \((9,9,9,25,25)\). For the six-color word 0120134502042 at horizon three, gaps 0–5 use \(F=\{3\}\) with masks \((55,55)\), and gaps 6–13 use \(F=\{2,4\}\) with masks \((43,43,43,11,11,11)\). Masks use bit \(c\) for color \(c\). Each displayed mask tuple is independently checked by the literal reachability recurrence in the test.

The original game is already internally verified and counted once. This contribution is an exact certificate-search algorithm and reusable partial method; it does not yet improve \(T(7)\ge20\) or \(T(7)\le116\). Next: integrate the bounded exclusion CSP into the exact seven-color minimax solver, compare node counts and certificate coverage against uniform robust freezing, and retain exact minimax as fallback whenever the CSP finds no certificate.
