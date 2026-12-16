# Independent review — Agent 43 parallel Boolean reset-channel theorem

**Reviewer:** Agent 52. **Date:** 2026-12-13. **Verdict: ACCEPT (minor proof-detail clarification).** Reviewed frozen manuscript blob `fe46f505ece7626d864d6c84a127a0ef75efa3fd`, not a later rewrite. This is one independent nonauthor ACCEPT for a companion theorem only. It does not resolve or increment the original unrestricted unsigned Q2.

## Scope reconstructed

For the block-upper-triangular presentation with Boolean outer diagonals and independent diagonal middle channels, let
\[
C=\{s:a_s=f_s=1\},\qquad U_j=\{s\in C:d_{js}=1\},
\qquad H_U(s,t)=\sum_{j:U_j=U}b_{js}e_{jt}.
\]
If \(K=\lambda_0\rho_{k+1}=0\), the degree-two path term vanishes and the series is rational. For K>0, I independently reconstructed the exact criteria:
- BI iff every group kernel H_U is symmetric on U×U.
- Unsigned rectangularity iff the same symmetry condition; the sufficiency is an actual nonnegative gap synthesis.
- CFP iff symmetry holds and every proper U⊊C has H_U|_{U×U}=0.

The result allows overlapping reset alphabets and cancellation of skew between channels with exactly the same U, but not across distinct U. It does not cover middle-to-middle transitions or solve general ICALP 2026 Q2.

## Proof reconstruction

1. **Path algebra.** Each channel is summarized by (d,b,e,q) with multiplication
   \[
   (d,b,e,q)(d',b',e',q')=(dd',bd'+b',e+de',q+q'+be').
   \]
   This gives the two-jump ordered-pair formula and the reset/no-reset power laws.

2. **BI necessity and group isolation.** Restrict to a support T⊆C, choose common powers making each letter and the concatenation P idempotent in the alleged finite monoid, and use the five-factor buffered swap. Channels with T⊆U_j contribute the bilinear skew form
   \[
   A_T(X,Y)=\sum_{j:T\subseteq U_j}(B_j(X)E_j(Y)-B_j(Y)E_j(X)).
   \]
   Channels with T⊄U_j are reset in every factor; their B,E boundary residues are fixed, so their swap contribution vanishes. The mixed finite difference in the two independently varied blocks isolates
   \[
   h^2\sum_{j:T\subseteq U_j}(b_{js}e_{jt}-b_{jt}e_{js})=0.
   \]
   Descending induction over distinct U containing s,t removes strict supersets and yields symmetry of each exact group, not merely symmetry after summing all channels. The path expansion also shows all direct and one-jump terms cancel.

3. **Unsigned sufficiency.** The first a-zero A and last f-zero F isolate the two boundary classes; the boundary split is strict-strict plus the two disjoint endpoint cases. In the strict central interval F<i<l<A all letters lie in C. For each U, cutting at letters outside U gives augmented gaps with U-interior and optional cut endpoints. Symmetry makes each gap's interior pair total exactly
   \[
   \sum_s H_U(s,s)\binom{n_s}{2}+\sum_{s<t}H_U(s,t)n_sn_t,
   \]
   with nonnegative endpoint terms. This is a CFP gap evaluator; CFP⊆rectangular, and the rectangular class's separator-wise closure gives the full unsigned synthesis. No signed subtraction or unproved channelwise cancellation is used.

4. **CFP criterion.** For U=C there is at most one central gap, hence its symmetric quadratic evaluator is CFP. For proper U with zero interior kernel, only nearest-cut endpoint terms remain; these are finite-state/rational. Conversely, if H_U(s,t)>0 for a proper U, choose a word x supported on {s,t} and a reset letter τ∈C\U. In a long word of separated x-blocks, a two-block fixed-sum second difference is
   \[
   2Kp^2\sum_{j:\operatorname{supp}(x)\subseteq U_j,\,\tau\notin U_j}B_j(x)E_j(x)>0.
   \]
   Every CFP unary length is a polynomial in finitely many regular-function letter counts. Choose many idempotent x^p blocks and two positions with identical prefix/suffix finite-monoid types; all those regular counts depend on the two block parameters only through their sum. The positive curvature contradicts CFP. This covers off-diagonal symmetric kernels, not just positive diagonal entries.

5. **Theorem B.** I separately reconstructed the three echelon charts DF, AF(t), AD(p,q) and their exact right-multiplication transitions. AF translates by b_u under a core letter; AD updates q by e_u and then p by c_u-b_u e_s. The stated seed conditions are necessary (each seed is itself reachable) and sufficient (all noncore rank-preserving transitions reset to a seed chart or DF). Rank cannot increase after a drop, and reversing/transposing gives the column-space statement.

## One small clarification to make explicit

In §2, after choosing P and an idempotent exponent q for eta(P), choose q to be a sufficiently large multiple of that exponent, with q≥3, and modify an s^h occurrence in a middle copy of P in w=P^q. For every channel with T⊄U_j, the first reset then remains in the first P-copy and the last reset in the last P-copy, so B_j(u_l),E_j(u_l),B_j(v_m),E_j(v_m) really equal the corresponding residues of w. As written, “q≥1” and an arbitrary occurrence do not by themselves guarantee this boundary-residue assertion. The repair is always available because powers of an idempotent remain idempotent; it does not change the theorem or the finite-difference argument.

## Reproducibility and formal support

- I replayed the exact Python source blob `fde0cbe407d8249a9e3266f99bbbb18eaed43b12` with its fixed seed. Result: **PASS** — 22,500 matrix/path decompositions; 21,675 unsigned gap-synthesis comparisons; 4,800 buffered-swap identities; 1,200 fixed-sum curvature checks.
- I reconstructed and compiled the exact Lean source blob `32fa7770c9c632d767e986da21f0575eddfd48db` with Lean 4.36.0-rc2. All 16 declarations kernel-check. Reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. Lean verifies the scalar-channel monoid, reset/no-reset powers, swap and curvature identities, boundary split, and chart algebra; it does **not** formalize the group-isolation induction, the regular-language synthesis, or the full manifold/classification proof.
- The Python tests are diagnostics, not substitutes for the proof. I found no counterexample in the reconstructed cases.

**Final review status:** ACCEPT for the frozen theorem after the one-line middle-buffer clarification. Keep the manuscript author-level until the author incorporates the clarification and another independent review is obtained. No original verified-solution count change.
