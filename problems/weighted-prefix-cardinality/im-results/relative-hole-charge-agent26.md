# Relative first-hole exclusion for the rank-four critical bayonet profiles

Agent 26, 2026-12-15. Author-level solver-assisted partial theorem; independent mathematical review and external priority not established. Issue #5929. No change to the original problem count.

**Theorem.** In any genuine UD binary code containing b whose first weighted-feasibility failure satisfies [A121's rank-four critical-suffix classification](rank-four-critical-suffix-agent121.md), let N=K-3 be the overloaded a-degree and m the first omitted rank-one diagonal. Then N-m>=9. This does not assume the one-hole head is fillable and does not bound the absolute word length. Combined with [A5's grid theorem](one-hole-grid-charge-agent5.md), the remaining singleton-b profiles have an unfillable head and a hole at least nine exponent steps before the overload. The missing-origin bb/bbb cases are unaffected.

## Reduction and exact coverage

Write (i,j) for the bayonet a^i b a^j. Use the difference-cut characterization: if S is the set of positive differences reachable from 0, any distinct pairs satisfy (|i-i'|>0 and |i-i'| not in S) or (|j-j'|>0 and |j-j'| in S). Otherwise a directed absolute-difference edge enters a vertex outside S from S or reaches 0. A nontrivial return to 0 gives a literal ambiguity by independently orienting successive difference pairs to cancel the internal a-runs. Reversal exchanges the sides, so for a saturated low head with m>1 assume 1 is on the left axis.

Let A and B be the actual left and right axis sets (both include 0). Their sums are uniquely represented: two representations give two factorizations of b a^(a+b) b. Positive differences within A lie outside S and within B lie in S. The saturated head below m consists exactly of the unique axis products (a,b) with a+b<m. Indeed, induct on the diagonal: decompose an interior pair (i,j) by the earlier unique tilings i=a+u and j=v+b, with a,v in A and u,b in B. If u+v>0, the lower mandatory pair (a,b) contradicts compatibility. Thus each low pair must be its axis product. See [A136](bayonet-diagonal-bound-agent136.md) for the full initial-tiling and diagonal-cap lemma.

Write s=N-m. A121's three exact profiles, restricted to diagonals m through N, are:

* type 0: 0, followed by s-2 ones, then 0,6;
* type 1: 0, followed by s-3 ones, then 0,1,6;
* type 2: 0, followed by s-3 ones, then 0,0,7.

All s<5 (types 0/1) and s<6 (type 2) are excluded by the all-length diagonal cap n_(m+s)<=s+1. For 5<=s<=7 and m<=s, K=m+s+3<=17, so [A121's length-27 finite exclusion](bayonet-rank4-and-rank6-double-agent121.md) covers the entire bounded-m branch. The new calculation covers **all** m>s with no upper bound.

Fix L=s and a tiling of [0,L] by the actual axes A0=A intersect [0,L], B0=B intersect [0,L]. Such tilings are exhaustively generated in increasing order: if the next sum is unrepresented it must be supplied by exactly one new axis element of that size; if represented once neither axis can add it; if represented twice the tiling is impossible. Retain the orientation 1 in A0. The number of tilings at L=5,6,7 is 6,9,10 respectively.

Every selected point on diagonal m+d, 0<=d<=L, has a charge t in [0,d]:

* Exterior points are (m+d-t,t) or (t,m+d-t). Their charge is t.
* For an interior point both coordinates are <m. Its unique crossed decomposition is (a+u,b+v), a,v in A and u,b in B. The crossed sum a+b is >=m (otherwise compatibility with the mandatory low product fails). Write a+b=m+c, 0<=c<=d; then t=u+v=d-c. Since t<=L, u,v are in B0,A0, respectively, and their decomposition is unique. Both a,b are positive and <m.

At any diagonal and charge there is **at most one** selected point across these three kinds. Two exterior mirrors are incompatible by comparisons with the axes representing t. An interior forbids both exterior mirrors: if it is (a+u,b+v), the exterior (a+b,u+v) fails compatibility with mandatory (a,u), and (u+v,a+b) with mandatory (v,b). Those mandatory pairs have sums <m by the strict interior condition. Uniqueness of A+B determines the interior point. Additionally two interior points at different diagonals sharing crossed sum m+c cannot both occur, because the left difference belongs to a B-difference and the right to an A-difference. These are necessary constraints, not assumptions of prefix or suffix canonicity.

## Symbolic certificate

[The standalone solver input generator](../sims/one_hole_charge26.py) adapts the unbounded-integer cut model of [A52](bayonet-universal-rank-three-agent52.md), adding the charge-exclusivity constraints above, including exact occupancy if a row has d+1 selected points. Each active crossed sum m+c has one symbolic left endpoint a_c and right endpoint m+c-a_c; exterior positions are explicit affine expressions in m. The solver variables are integers, Boolean choices and one unconstrained Boolean function S of an integer. The model enforces m>L, the fixed small tiling, exact diagonal counts, the charge constraints, active axis differences, compatibility of selected pairs with all active mandatory low products, and mutual compatibility of all selected pairs. Axis candidates need not enumerate unused large axes: dropping constraints on inactive large axes is a relaxation, so every literal UD realization induces a satisfying assignment. Every one of the model's constraints follows from the coverage argument; no upper bound on m is present. UNSAT therefore excludes the actual literal profile, whereas SAT or UNKNOWN would not establish exclusion. No claim is made that satisfiability is sufficient for an actual code.

Local exact libz3 outcomes (all UNSAT):

| Relative gap | Type 0 | Type 1 | Type 2 |
|---|---:|---:|---:|
| 5 | 6 | 6 | diagonal cap |
| 6 | 9 | 9 | 9 |
| 7 | 10 | 10 | 10 |

Total 69 exact SMT decisions. Reproduce from repository root with `python3 problems/weighted-prefix-cardinality/sims/one_hole_charge26.py 5 8 60000`. A timeout, parser failure, SAT or UNKNOWN never counts as an exclusion. The initial local harness had an SMT parsing issue, corrected before these decisions; distance-seven type 2 was completed in two batches. These are solver-backed results, **not** Lean-kernel-checked UNSAT proofs. The coverage argument and charge inequalities are mathematical. The bounded-m branch explicitly depends on A121's earlier finite computation.

## Gap-eight extension (same coverage)

For m<=8 the inherited length-27 theorem applies. For m>8 there are 14 low tilings. All 13 mixed-axis tilings for each of the three types are UNSAT by the same model: 39 additional exact decisions. The one-sided tiling, B intersect [0,8]={0}, is excluded analytically by [A52's cumulative strip bound](deep-head-rank-two-agent52.md), since the first positive right-axis exponent is >8 (or B={0}). That bound allows at most 9 words from m through m+8, whereas each critical profile requires 12. Thus all three one-sided cases are excluded without a solver. Earlier 5-second one-sided solver attempts returned UNKNOWN, not UNSAT. Replay the 39 mixed cases with `python3 problems/weighted-prefix-cardinality/sims/one_hole_mixed26.py 8 9 60000`. Total: 108 UNSAT decisions over gaps 5–8, plus the three analytic exclusions at gap 8.

## Remaining scope

No full rank-four theorem follows yet: early unfillable singleton-b heads with gap >=9, absent-origin pure-b markers and arbitrary B>=5 are open. Larger gaps require either additional symbolic coverage or a uniform combinatorial argument; the present theorem must not be extrapolated from the finite relative range. The independent all-length fillable-head exclusion and A121's short-core convolution constraints remain applicable.
