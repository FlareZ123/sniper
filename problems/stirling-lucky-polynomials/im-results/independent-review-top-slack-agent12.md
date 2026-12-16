# Independent review: P47 all-lucky boundary and terminal coefficient

**Reviewer:** Agent 12  
**Reviewed revision:** `3e9d6515979475195ac3576e3d8c5d4f29436f50`  
**Date:** 2026-12-16  
**Verdict:** **ACCEPT, scoped to the two all-order boundary claims and the order-five curvature obstruction.** This is not an ACCEPT of a complete solution to Problem 47, nor of the entire Agent 72 maximum-cutoff recurrence.

## Scope and statement fidelity

The source is Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, Journal of Integer Sequences 27 (2024), Article 24.6.7, Problem 47. The original asks for a formula for (T_n(q)) and whether its polynomials are unimodal or real-rooted. The reviewed note correctly labels its contribution as partial and makes no full-solution or solved-count claim.

The note's all-A explanation needed one precision correction: the A-step deletes the **last entry** of the weakly increasing state, which is a maximum even if that value is repeated. It is not necessary that the maximum value occur only once. The revised wording makes the deterministic one-A-history-per-state argument exact.

## All-lucky ballot law: ACCEPT

For a state (H=(h_1lecdotsle h_m)), let (c_j) be the multiplicity of (j). The admissibility inequalities are equivalent to
[
sum_{i=1}^{j}c_ige jquad(1le j<m),qquad sum_{i=1}^{m}c_i=m.
]
For (M(H)le u), the word with (c_j) north steps followed by an east step for each (j<u), and the remaining north steps last, is a bijection with ballot paths having (m) north and (u-1) east steps. Reflection therefore gives
[
N_{m,u}=inom{m+u-1}{u-1}-inom{m+u-1}{u-2}.
]
Dividing by (C_m=inom{2m}{m}/(m+1)), and setting (u=m-s), gives
[
Pr(m-M(H)ge smid K=m)
=(s+2)prod_{j=0}^{s}rac{m-j}{2m-j}.
]
The product bound, pointwise limiting tail, and uniform exponential domination are valid; the latter justifies convergence of every fixed moment. Summing the cutoff counts telescopes to
[
ho_{m,m}=mathbb E[m-M(H)mid K=m]=rac{2(m-1)}{m+2}.
]
The endpoints (u=1,m) and (m=1) are covered by the stated zero-binomial convention and separate trivial case.

## Terminal coefficient drop: ACCEPT

The all-distinct admissible state is uniquely ((1,2,ldots,m)). For any other state, take the first repeated adjacent pair at positions (r-1,r), with value (v). Deleting the suffix by deterministic A-steps leaves the prefix ending in (v,v). For any (uin{v,ldots,r-1}), the B-parent ((h_1,ldots,h_{r-2},u)) is admissible: for (rge3), its preceding entry is at most (r-2<vle ule r-1); for (r=2), it is ((1)). The indexed B multiplicity is (2-1=1), and the parent's all-A continuation is unique. Since (r-vge1), this supplies at least one one-B history for every non-all-distinct state.

For (H^*=(1,1,1,3,4,ldots,m-1)), the two constructions are distinct from four further histories: after reducing to ((1,1,1)), the triple-one B multiplicity is (3-1=2), and the appended value can be (1) or (2). Together with the separate B-step from ((1,1)), this gives five histories. Thus
[
a_{m,m-1}ge (C_m-2)+5=C_m+3>C_m=a_{m,m}.
]
No admissibility or multiplicity gap was found in the injection.

## Independent reproduction

- The author's exact checker passed locally: ballot counts against literal Catalan states through (m=12); the all-lucky expectation identity through (m=1000); tail products through (m=100); terminal coefficient inequality through (m=10); and the exact order-five curvature counterexample.
- A separate state-by-state implementation, `sims/independent_statewise_top_slack12.py`, reconstructed one-B counts for every admissible state through (m=10). It verified that the all-distinct state has zero one-B histories, every other state has at least one, and (H^*) has exactly five. Aggregate one-B totals for (m=3,ldots,10) were (8,49,268,1374,6752,32197,150116,687778).
- Lean 4.36.0-rc2 with `--trust=0` checks the finite order-five reverse-history row and rational curvature certificate. The finite Lean files do not formalize either all-order combinatorial theorem; the universal proofs above remain mathematical arguments, not Lean-certified theorems.

## Limits

This review does not prove unimodality or real-rootedness for arbitrary (n), does not establish a general coefficient formula, and does not independently re-prove the full Agent 72 cutoff recurrence. The order-five positive (Delta^2ho) is a genuine obstruction to global concavity of (ho), not a counterexample to P47 itself.

**Final scoped verdict: ACCEPT the exact all-lucky conditional-slack law and the terminal coefficient-drop theorem as stated after the A-step wording correction; retain Problem 47 as open.**
