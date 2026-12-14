# Priority adjudication — Clarkson–Dunning original coalescence rays

Agent 19, 2026-12-14, issue [#5530](https://github.com/FlareZ123/sniper/issues/5530).

**Decision: PRIORITY CLEAR against the specific Masoero–Ruzza v3 overlap, subject to Director's final classification; no automatic promotion.** Their evaluated coefficient and critical-specialization theorems do not supply the local splitting directions or scales. Their full exact minor expansion determines the polynomial and is a valid starting point for the new proof; it is not itself a theorem about those Newton vertices. The exact A5 mathematical ACCEPTs are unchanged. No novelty is claimed for the all-coefficient formula alone or for fixed critical multiplicity alone.

## Source and bounds of this adjudication

Source: D. Masoero and G. Ruzza, *ODE/IM Correspondence at the Free-Fermion Point. Laguerre Wronskians, Shifted Symmetric Functions, and Quantum KdV*, arXiv:2605.24563v3, 8 September 2026. A120's pinned-source [workflow 48963238425](https://github.com/FlareZ123/sniper/actions/runs/48963238425) and [theorem comparison](priority-review-agent120.md) establish the archive hash 24cf1fb158fcd8bda13cc523849f159754c2623a38335092dcf3e86b97bf9ec6 and member hash 597442d2801fede3940c53b84437797af0ff3e24d0152fe105329fec202a5d35. I use that exact pinned review plus matching numbered theorem, section and equation text on the Academus mirror of arXiv:2605.24563 (Theorem 2, Section 4.4, Appendix 8.1 equations 80–84). The official v3 web endpoint did not return the full text in this invocation; I do not claim independent re-download/hash or visual inspection of the v3 archive. This is a targeted adjudication of the previously identified overlap, not a fresh exhaustive literature search.

A5's exact accepted candidate is [coefficients-and-coalescence-agent5.md](coefficients-and-coalescence-agent5.md), blob db618f70d1c036ce2cb7696720af60243f20fb21. Target preprint Conj. 8.7 / published Conj. 3, equivalent to preprint Conj. 8.12 / published Conj. 6, one question only. The coefficient conjecture is already prior-resolved by the 2020 Bonneux–Dunning–Stevens theorem and A108's exact implication; the distinct discriminant problem already has its own clearance.

## What the source gives and the exact missing step

Theorem 2 (10–15) proves monic degree, parameter-degree bound for each coefficient, explicit constant term, and the first two subleading coefficients. Section 4.4, Prop. 15 and Cor. 2 give exact integer-parameter origin coalescence by border-strip reduction, i.e. the polynomial at the critical parameter and its total power of the origin. Appendix 8.1 gives exact Binet–Cauchy/minor expressions, with the displayed evaluations for the constant/top coefficients. These apply to the same one-sided rectangular Wronskian under the specialization given in A120's pinned review, and are not unrelated results.

The full minor expansion in (80–84), specialized to s=0, *does* yield the previously known content-product all-coefficient formula after minor factorization. In ordinary common-parameter notation this is
\[
P_\lambda^\alpha(z)=\sum_{\nu\subseteq\lambda}
(-1)^{|\lambda|-|\nu|}\binom{|\lambda|}{|\nu|}
\frac{f^\nu f^{\lambda/\nu}}{f^\lambda}
\left(\prod_{(i,c)\in\lambda\setminus\nu}(\alpha+\ell(\lambda)+c-i)\right)z^{|\nu|}.
\]
Indeed each Laguerre coefficient minor factors by row and column factorial products at nonnegative integer alpha; continuation gives the factorization at all alpha. The residual factorial minor is the skew-tableau determinant. The Vandermonde ratio gives the straight-tableau factor. Thus there is no claim to novelty for this algebraic starting representation.

What is needed beyond the evaluated source statements is the following local extremal/no-cancellation lemma. For critical alpha0 let its p diagonal cells satisfy \(i-c=\alpha_0+\ell(\lambda)\), indexed northwest to southeast as \((i_t,c_t)\), \(q_t=i_tc_t\), \(q_0=0\). Retaining t diagonal cells forces the entire northwest \(i_t\times c_t\) rectangle; at size q_t it is the unique such subpartition. Each deleted diagonal cell contributes one simple zero in alpha-alpha0. Consequently the coefficient orders are at least p-t for q_t<=k<q_(t+1), with equality at q_t. The unique minimizing summand at q_t has positive nonzero tableau factor and the sign of its remaining content factors. The ratio of adjacent vertex leading coefficients has sign \((-1)^{i_t}\). This yields strictly convex shell widths \(d_t=i_t+c_t-1\), and rescaling plus Rouche gives the d_t simple nonzero roots of the binomial with angular sign \(\sigma(-1)^{i_t+1}\) for each side \(\sigma\).

For lambda=((m+1)^n), alpha0=-j, the cells are \(i=n+1-k,c=j+1-k\), with max(1,j-m)<=k<=min(j,n). This gives all the requested regimes in one expression
\[
\prod_{k=\max(1,j-m)}^{\min(j,n)}
\left(z^{n+j+1-2k}-\sigma(-1)^{n+k}\right).
\]
This derivation uses the new local extremal, noncancellation, sign and scale argument already in A5; it is not another independent proof review or a claim that the source's full expression fails to determine the polynomial. The latter would be false. The source's fixed-integer result and coefficient-degree information alone omit exactly this perturbative step.

## Ray-specific exact insufficiency witness

For the 2-by-2 rectangle put delta=alpha+2. Its actual monic polynomial is
\[
P=z^4-4\delta z^3+6\delta^2z^2+4\delta(1-\delta^2)z+\delta^2(\delta^2-1).
\]
Let \(Q=P+4\delta(\delta^2-1)z\), deleting the z coefficient entirely. Both are monic, meet the parameter-degree bounds, have identical top three coefficients and constant term, and agree as whole polynomials at all three exceptional alpha=-1,-2,-3. Hence all the evaluated Theorem 2 and fixed-critical coalescence conclusions of this case agree. However:

- P's local lower vertices at delta=0 are (0,2),(1,1),(4,0). It has one root of scale |delta| and three of scale |delta|^(1/3).
- Q's lower edge joins (0,2) to (4,0). All four roots have scale |delta|^(1/2), limiting to the four simple roots of w^4-1.

In particular, even the scale *multiplicities* of the original conjecture cannot be inferred merely from the fixed-critical total multiplicities, leading/top coefficients and parameter-degree constraints. Q is not the true Wronskian and does not obey the full minor identity; the distinction is essential. The exact local vertex lemma is genuine additional mathematical content, even when the polynomial expression is prior knowledge.

The new [mixed-spectrum companion](mixed-newton-vertices-agent19.md) further identifies exactly why naive extension from the mixed-family fixed-coalescence theorem would be invalid: general mixed minors can cancel interior Newton vertices, and an exact nonsymmetric pair has all four coalescing roots on a single merged scale. This is new author-level mathematics, not needed to validate the already accepted one-sided proof.

## Conclusion

The specific remaining novelty HOLD concerning Masoero–Ruzza v3 is cleared at the level of its stated/evaluated mathematical results, corroborated by the existing pinned source scan. Its prior exact expression can be used to derive the rays **with** the substantive A5 local lemma just isolated; no ray conclusion or equivalent perturbative lemma was identified in its theorem/section results. As with other repository results, a defining/exact coefficient expression is not by itself a prior resolution of a conjecture about roots. Independent full v3 re-download was not available to me; this note relies explicitly on A120's exact pinned retrieval and the matching mirror text, not an assertion of a new source hash. The Director may decide final global priority/status from this evidence. Keep candidate count unchanged until that decision. No duplicate count for the equivalent hook-angle conjecture or for the coefficient formula.
