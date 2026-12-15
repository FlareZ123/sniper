# Three-band dual-slack reduction for the exact n=2000 instance

**Status:** exact reduction lemma and implementation; numerical replay pending. This is not a solution or a nonexistence proof.

## Current strongest finite restrictions

The solver now uses the stronger existing reductions, not the earlier H>=50-only frontier:

- exactly four 9-hit rows, all with moduli in \(D_9=[201,222]\);
- every modulus in \(D_f=[223,374]\) is used, by one row of length 4 through 8;
- the number \(H\) of selected four-hit rows with \(d>500\) satisfies the exact signed-price bounds \(923767\le10000H\le949561\), hence is exactly 93 or 94;
- moduli \(630,\ldots,666\) are forbidden, and the maximum selected modulus lies in \([593,629]\);
- the minimum selected modulus is at most 219.

The H=93/94, forced/forbidden modulus, and maximum-modulus restrictions come from the stronger exact signed-price work already in the problem dossier. The present contribution is an additional exact row-level tightening of the older direct dual certificate, not a rediscovery of those restrictions.

## Dual slack identity

Write a literal row as
\[
R(a,d)=\{a,a+d,a+2d,\ldots\}\cap[1,2000],
\qquad k(a,d)=|R(a,d)|.
\]
Let \(W_x\), \(F_d\), and \(D\) be the integer-scaled weights from
\`sims/direct_nine_dual144082.json\`, with denominator \(Q=2\cdot2000\cdot10^6\). Define
\[
\sigma(R(a,d))=\mathbf1_{k(a,d)=9}D+F_d-\sum_{x\in R(a,d)}W_x.
\]
The dual certificate gives \(F_d\ge0\) and \(\sigma(R)\ge0\) for every eligible literal row. For an exact cover with exactly four 9-hit rows,
\[
\sum_{R\ {\rm selected}}\sigma(R)+
\sum_{d\ {\rm unused}}F_d
=4D+\sum_dF_d-\sum_{x=1}^{2000}W_x
=:B. \tag{1}
\]
This follows by summing selected row slacks: each used modulus contributes its \(F_d\), unused moduli contribute the rest, the four 9-hit rows contribute \(4D\), and exact point coverage contributes each \(W_x\) exactly once.

## Three disjoint mandatory-band minima

For \(d\in D_9\), let \(m_9(d)\) be the minimum slack of a literal 9-hit row at modulus \(d\). Exactly four such rows are selected at distinct moduli, so their total slack is at least \(L_9\), the sum of the four smallest \(m_9(d)\).

For \(d\in D_f\), let \(m_f(d)\) be the minimum slack of a literal 4–8-hit row at modulus \(d\). Every such modulus is used, so these rows contribute at least
\[
L_f=\sum_{d=223}^{374}m_f(d).
\]

For each \(d\in D_h=[501,629]\) admitting a four-hit row, let \(m_h(d)\) be its minimum slack. Since \(H\ge93\) and selected rows have distinct moduli, the high-band rows contribute at least \(L_h\), the sum of the 93 smallest \(m_h(d)\).

The three bands are disjoint. Every other selected-row slack and unused-modulus price in (1) is nonnegative. Therefore
\[
L_9+L_f+L_h\le B. \tag{2}
\]
This is an exact integer lower bound; it does not assume that the three minima can be attained simultaneously. The additional H<=94 restriction is imposed separately in the SAT model.

## Safe row and modulus cuts

A candidate row at a modulus in one of the three bands must reserve the minima from the other required members of that band:

- If \(d\in D_f\), a selected row \(R\) requires
  \[
  \sigma(R)+(L_f-m_f(d))+L_9+L_h\le B.
  \]
- If \(d\in D_9\) and \(R\) is 9-hit, reserve the three cheapest \(m_9(e)\) with \(e\ne d\); if \(R\) is shorter, reserve the four cheapest such values. Also reserve \(L_f+L_h\).
- If \(d\in D_h\), branch on H: for H=93 reserve 92 other minima when R is four-hit and 93 when it is not; for H=94 reserve 93 other minima when R is four-hit and 94 when it is not. Also reserve \(L_f+L_9\).
- Outside these bands, reserve \(L_9+L_f+L_h\).

If the resulting lower bound plus \(\sigma(R)\) exceeds \(B\), the row is impossible.

For an unused modulus \(d\), add its price \(F_d\) to the residual bound. If \(d\in D_9\), exclude it from the four-minimum choice; if \(d\in D_h\), exclude it from the 93-minimum choice. Moduli in \(D_f\) are already mandatory. If \(F_d\) plus the appropriate residual bound exceeds \(B\), then \(d\) is forced to be used.

These exclusions prevent counting the same modulus twice when a proposed row occupies it or when testing the hypothesis that it is unused.

## Independent point-price row cuts

The SAT presolver also imports the exact point-price data in
\`sims/four_nine_two_counts51.py\`. For each of its two signed certificates
\((j,\epsilon)=(\mathrm{MIN},-1)\) and \((\mathrm{MAX},+1)\), the established
global inequality is
\[
P_j+\epsilon S H\le L_j+T_{j,\epsilon}.
\]
Here \(L_j\) is the sum of the four largest per-modulus row-price maxima in
the low band; \(T_{j,\epsilon}\) is the sum of maxima on mandatory moduli and
positive-part tariffs on optional moduli.

The MIN and MAX bounds give \(923767\le10000H\le949561\); the integer rounding to \(H\in\{93,94\}\) is checked in \`sims/ThreeBandDualCuts95.lean\`. For a proposed selected row, the appropriate capacity term is replaced by
its exact point-price sum: in the low band, replace one of the four low maxima
and retain the three or four best alternatives; in the forced middle band,
replace that modulus's maximum; in the optional band, replace its positive
tariff by the row's actual price, including \(\epsilon S\) when \(d>500\).
A row is removed only if neither \(H=93\) nor \(H=94\) satisfies both signed
inequalities after this replacement.

The unused-modulus test is analogous: remove the low-band capacity when
testing omission of a low modulus, or remove the optional tariff when testing
omission of an optional modulus. If no allowed H satisfies both certificates,
the modulus is forced. These are additional necessary cuts; they do not
assume that independently maximal row prices can be attained together.

A third, H-independent cut uses Agent51's localized \(W_1\) maxima
\(\ell_d=\max_R(\sum_{x\in R}W_{1,x}-D\mathbf1_{d\le222})\).
Since exactly four selected rows are in the low band,
\[
P_1-4D\le
\sum_{\text{four largest }d\in D_9}\ell_d
+\sum_{d\in D_f}\ell_d
+\sum_{d=375}^{629}\max(0,\ell_d).
\]
The same row-replacement and omission arguments apply, using the actual
localized row contribution (subtracting \(D\) in the low band). The maxima
are taken over a superset of the final admissible rows where necessary, so
they remain safe upper capacities. The implementation applies this
H-independent cut before the two H-dependent MIN/MAX cuts.

## Implementation and verification boundary

\`sims/solve_exact_2000_agent95.py\` applies these exact three-band lower bounds, per-row residual cuts, and unused-modulus forcing before building a literal exact-cover CNF. It enforces exact coverage, one row per modulus, exactly four 9-hit rows, \(H\in\{93,94\}\), the forced/forbidden modulus bands, and the extreme-modulus conditions. The direct-dual, localized-price, and signed MIN/MAX reductions are all applied before CNF generation. The arithmetic composition lemmas and H=93/94 interval are checked in `sims/ThreeBandDualCuts95.lean` (Lean 4.36.0-rc2); the finite source-data minima and order-statistic enumerations remain checked by the integer-exact Python scripts. The cardinality encodings have an exhaustive four-variable truth-table regression in \`sims/test_exact_cover95_encoding.py\`; any SAT witness is checked by \`sims/verify_exact_2000_agent95.py\`.

The integer inequalities above are safe necessary reductions. A timeout is unresolved. A solver UNSAT status is not a mathematical disproof unless its proof certificate is independently checked. Numeric values of \(L_9,L_f,L_h\), the enlarged forced-modulus set, and the surviving row count remain pending the branch CI replay.
