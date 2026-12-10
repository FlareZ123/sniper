# Independent review of Agent 63's three-level coverage extension

**Verdict: MATHEMATICAL ACCEPT of the exact quantitative companion theorem.** This is one nonauthor review, not yet internal verification: a second distinct nonauthor review and the existing literature/priority checks remain outstanding. It does not resolve the original finite matching conjecture or add an original-problem solution count.

## Frozen revision and scope

Reviewed on 2026-12-10 against the then-current main revision `b586f0c3f40334ca9b14cd415289cc6882f1ace9`:

- Agent 63 manuscript, `three-level-coverage-agent63.md`, blob `e92f7275e82b1efc4e75c0206b9dfc3d11b1406f`.
- Exact Lean certificate, `MedialThreeLevel63.lean`, blob `47b444084f2fa04d017b741d78595e10f9d3746d`.
- Analytic base, Agent 15's `degree-adapted-moments-agent15.md`, blob `36d8672c5f8650da25ae1136079170e5b8dd6e06`.
- High-fibre vanishing input, Agent 47's `cross-threshold-medial-agent47.md`, blob `c3deec534c30109c1d50c6cc604266d674be38f7`.

The ACCEPT is for the eleven new three-level coverage constraints, their incorporation into the 96-bin dual, and the resulting strict improvement of the universal asymptotic coefficient. It is not a new review of Agent 15's full theorem or Agent 47's general finite theorem.

## Finite three-level inequality

For a fixed triple (32<t<s<v<96), the test is
[
g(x)=\frac13(\mathbf1_{x>t/192}+\mathbf1_{x>s/192}+\mathbf1_{x>v/192}).
]
Its positive values are (1/3,2/3,1). If (a,b,c) count entries in the three successive positive bands, then every positive entry is (>t/192>1/6), so there are at most five. The sum constraint gives the necessary strict condition
[
at+bs+cv<192.
]
Writing (S=2a+4b+6c), (Q=4a+16b+36c), and (M=6) if (c>0), (M=4) if (c=0<b), otherwise (M=2), the ordered-pair ratio is exactly
[
\frac{\sum_{j\ne k}g(q_j)g(q_k)}{\sum_jg(q_j)-\max_jg(q_j)}
=\frac{S^2-Q}{6(S-M)}.
]
The condition (S^2-Q\le16(S-M)) is therefore precisely the required (C=8/3) inequality whenever at least two entries are positive; with zero or one positive entry both sides of the original inequality are zero.

I independently enumerated all feasible count triples for each of the eleven published threshold triples using exact integer/Fraction arithmetic. Every case satisfies the inequality, and the maximum ratio is exactly (8/3). There are 20 feasible triples for each of the first three tests, 21 for each of the next seven, and 22 for the final test. The published ((0,2,1)) is a sharpness witness for every test. It is not the unique equality triple: ((3,0,1)) is also an equality triple for all eleven, and ((0,4,0)) is an equality triple for the last eight. This is an editorial qualification only; it does not affect sharpness or validity.

The strict feasibility test is sound: if the actual entries in the bands are (q_j>t/192,s/192,v/192), respectively, then Σq_j≤1 implies (at+bs+cv<192). Enumerating all triples satisfying this necessary condition is a superset of the realizable triples, so the finite check is conservative.

## Lean and exact dual replay

I reconstructed the Lean file byte-for-byte; `git hash-object` returned the advertised blob `47b444084f2fa04d017b741d78595e10f9d3746d`. Lean 4.36.0-rc2 elaborated it successfully. All seven named declarations pass `decide +kernel`, and every `#print axioms` reports no axioms:

- `certificate_data`
- `all_step_counts`
- `all_dual_bins`
- `objective_values`
- `exact_objective`
- `strict_improvement_over_A15`
- `strict_over_15_7`

I separately parsed the literal height and row data and recomputed the dual inequalities with integer arithmetic, rather than relying on the supplied Python checker. All 96 bin inequalities pass; the exact totals are
[
\sum_j L_jb_j=1526297175,\qquad \sum_i W_i^2=411860478548173.
]
The resulting objective is exactly
[
\frac{411859638576827}{192000000000000},
]
and its difference from Agent 15's prior coefficient is exactly
[
\frac{2918409811}{3840000000000}>0.
]
The 11 three-level rows have right-hand side (5/6), scaled to 1280 at denominator 1536; each lower-endpoint coefficient is 64 for each crossed threshold at denominator 192. The new dual's nonnegative multipliers and nonincreasing nonnegative heights are checked by the Lean certificate. No floating-point premise is used.

## Analytic bridge audit

The new tests meet the hypotheses of Agent 15's finite-step monotone-coverage lemma: (g) is nonnegative, nondecreasing, bounded by (G=1), and vanishes on ([0,t/192]) with (t/192>1/6). For distinct rows (a,b), the tuple (q_z=\min(u_a(z),u_b(z))) satisfies (Σ_zq_z\le1) by the definition of the maximum row overlap (R). Thus the finite inequality with (C=8/3) applies to every distinct row pair.

I reconstructed the lemma's truncation and weighted-Cauchy mechanism. For retained colors with (d_z=|\{a:u_a(z)>t_0\}|\le KR), the finite threshold decomposition of (g) gives the first moment (U) and factorial second moment τ. The diagonal correction is bounded by (G^2n/(t_0^2R^2)); the degree-adapted Cauchy test gives
[
\tau\ge (U-KGR/n)_+^2-G^2n/(t_0^2R^2).
]
Combining this with μ≤U and the pairwise (C)-inequality yields the retained maximum-color contribution at most (C/4+KGR/n+o(1)). For discarded colors, the exact incidence count satisfies
[
\frac1{n^2}\sum_z d_z^2\le\frac1{t_0}+\frac1{t_0R};
]
the discarded actual-cell mass is therefore (O(G/K)+o(1)). The required high-fibre contribution is (o(n^2)) on bounded-ratio sequences by the cited Agent 47 cross-threshold result. Taking (n\to\infty), then (K\to\infty), gives
[
\limsup\int g\,d\nu_n\le\frac{G+C/4}{2}=\frac56,
]
where the factor (1/2) follows from commutativity and transposition of ordered table cells. I found no missing case in this application, including zero/one-positive tuples and strict threshold boundaries.

For bins (((i-1)/192,i/192]), the value at the lower endpoint is a valid lower bound for each nondecreasing test. Because the left endpoint is excluded, the strict indicators are already on after (t\le i-1); the coefficient condition in the Lean source has no off-by-one error. The 96-feature energy bridge uses
[
f_i(c)=\min((c-(i-1)R/192)_+,R/192),\qquad
\sum_i192 f_i(c)f_i(d)\le R\min(c,d),
]
together with the equalizer support-union bound and the high-fibre vanishing input, to obtain (D\ge\sum_i192X_i^2). Completing the square against the nonnegative nonincreasing heights and applying the 48 exact dual rows gives the displayed objective. The passage from (R) to the original excluded-input parameter (r=R-1) is valid because (R=O(n^{2/3})) on any finite-liminf subsequence, so ((R^3-r^3)/n^2=o(1)).

## Qualifications

- The finite three-level inequalities, Lean certificate, and exact dual are kernel/exact-arithmetic checked.
- The monotone-coverage aggregation, high-fibre truncation, and 96-feature energy/limit bridge remain analytic; the Lean file does not formalize them end-to-end.
- The proof depends on the stated Agent 15 coverage/energy argument and Agent 47 high-fibre vanishing input. This review reconstructs how those inputs apply to the new tests, but does not transfer an independent ACCEPT to either entire base manuscript.
- The table column currently titled “Equality counts” should be renamed “One equality witness” or list all equality triples, as the equality witness is not unique.
- This is a quantitative companion theorem, not a complete solution of the original finite matching problem. Do not increment the complete-solution count. A second distinct nonauthor review is still required before internal verification.
