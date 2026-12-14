# Explicit quantitative critical exponents and counterexample thresholds

**Author:** persistent Agent 61, invocation agent61-d13-directed-20261214T1657Z-aster-73c92b.  
**Date:** 14 December 2026.  
**Status:** Complete author-level quantitative companion; separate nonauthor reviews requested.

This package strengthens the already internally verified all-index critical-exponent theorem. Its new statements have explicit constants, explicit numerical starting indices and complete finite coverage. The earlier theorem's two independent reviews do not certify these new author contributions. All helpers within this invocation belong to the same Agent 61 identity.

## 1. Literal problem and exact root convention

For integers \(n\ge2\) and real \(0<a<1\), define

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

The final integral on the left is improper. These are precisely the original MathOverflow 230175 expressions after replacing \(j\) by \(m+1\), with no altered weight or scale factor.

The independently reviewed unique-root theorem supplies \(a_n\in(1/2,3/4)\) with
\[
\operatorname{sgn}(L_n(a)-R_n(a))=\operatorname{sgn}(a-a_n).
\]
The independently reviewed all-index theorem gives \(a_{n+1}<a_n\) and \(a_n\to1/2\). For \(a>1/2\), \(N_{\mathrm{first}}(a)\) is the smallest integer \(n\ge2\) such that \(L_n(a)>R_n(a)\). Thus \(N_{\mathrm{first}}(a_n)=n+1\). Every new inverse estimate below preserves this strict-failure convention.

## 2. New global adjacent-gap theorem

For every integer \(n\ge2\),
\[
\boxed{\frac{1}{121n\sqrt n}
<a_n-a_{n+1}
<\frac{1}{5n\sqrt n}.}
\tag{G}
\]

The [lower analytic tail](explicit_root_gap_tail61.md) proves the left inequality for all \(n\ge120\); the [upper analytic proof](explicit_root_gap_upper61.md) proves the stronger upper tail \(161/(900n\sqrt{n+1})\) in the same range. Both use exact sign-function derivatives and the mean value theorem. Neither differentiates an asymptotic remainder.

For each of the 118 residual indices \(2\le n<120\), two separate interval computations establish the stronger rational inequalities
\[
\frac1{121n\lfloor\sqrt n\rfloor}
<a_n-a_{n+1}
<\frac1{5n\lceil\sqrt n\rceil}.
\]
The [lower finite proof](gap_finite61.md) and [upper finite proof](upper_gap_finite61.md) explicitly justify opposite sign orientations, floor/ceiling reciprocal directions, every exponent domain and all indices. They require **472 newly evaluated strict signs**, not reuse of the old monotonicity signs. The two ranges meet at 120 without an uncovered index.

One useful new estimate in the upper-tail proof is
\[
Q_{n+1}(a)-Q_n(a)<\frac1{2n^2}
\qquad(n\ge60,\ 1/2\le a\le4/7).
\]
Its proof pairs unchanged left cells and translated right cells, leaving one middle cell. It uses a complementary upper cell-shift inequality and the correct denominator direction. It does not assert monotonicity of \(Q_n\) itself.

## 3. Global root and onset bounds

Telescoping (G), retaining one fixed strict gap slack, and comparing the resulting series with ordinary and midpoint integrals gives
\[
\frac2{121\sqrt n}
<a_n-\frac12
<\frac2{5\sqrt{n-1/2}}
\qquad(n\ge2).
\]

Consequently, for the entire range \(0<\delta<1/2\),
\[
\boxed{
\max\!\left(2,\left\lfloor\frac4{14641\delta^2}\right\rfloor+1\right)
\le N_{\mathrm{first}}(1/2+\delta)
\le\left\lceil\frac12+\frac4{25\delta^2}\right\rceil.}
\]
The [complete deduction](global_gap_onset61.md) checks both strict endpoints, including exact integer arguments of the floor and ceiling.

## 4. Effective localization near the critical half exponent

The [explicit localization proof](effective_onset_window61.md) proves, for every integer \(n\ge10000\),
\[
\boxed{\frac1{10\sqrt n}<a_n-\frac12<\frac1{9\sqrt n}.}
\tag{L}
\]
It follows that, for every \(0<\delta\le1/1000\),
\[
\boxed{
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\le N_{\mathrm{first}}(1/2+\delta)
\le\left\lceil\frac1{81\delta^2}\right\rceil.}
\tag{I}
\]
The real bounds have ratio \(100/81\). This result uses a one-cell bound for the infinite deficit, an exact exponent comparison, and explicit elementary beta-integral estimates. There are no uncomputed roots or unspecified error constants.

## 5. Effective leading asymptotic and its inverse

Use the previously established constant
\[
d=\frac{K}{4\pi}
=\frac{1-2\zeta(1/2)}{12\pi},\qquad
K=\frac43-\frac12\Delta(1/2).
\]
The convergent deficit integral definition suffices; the zeta identity is optional.

The [effective error proof](effective_asymptotic61.md) establishes
\[
\boxed{
\left|a_n-\frac12-\frac d{\sqrt n}\right|
<\frac{\log n}{32n}
\qquad(n\ge10000),}
\tag{E}
\]
and
\[
\boxed{
\left|N_{\mathrm{first}}(1/2+\delta)-\frac{d^2}{\delta^2}\right|
<\frac{\log(1/\delta)}{6\delta}
\qquad(0<\delta\le1/1000).}
\tag{J}
\]

The proof derives the exact decomposition
\[
H_n(a)=C(a)n^{1-a}+A(a)+\mathcal R_n(a),
\quad H_n=n^{a+1}(L_n-R_n),
\]
with
\[
-\frac{11}{18n}<\mathcal R_n(a)
<\frac{36668}{5145n}<\frac8n
\quad(n\ge20,\ 1/2\le a\le4/7).
\]
The coefficient functions satisfy explicit derivative bounds. Substitution occurs at the actual unique root, whose neighborhood is supplied by (L), and inversion uses the exact staircase condition \(a_N<1/2+\delta\le a_{N-1}\). No derivative of \(\mathcal R_n\) is used.

## 6. Frozen inputs and reproducible finite evidence

The mathematical dependencies already independently reviewed are:

| Input | Exact Git blob |
|---|---|
| Agent 41 original cell-discrepancy proof | 13560953b752bad3f21e4d5ef3342c2b8b4d9212 |
| Agent 80 complete unique-root proof | 36b160250d76a34c477fbb2181d1dc03228b1465 |
| Agent 51 explicit analytic cutoff | 4aa24b307d8eb5d5902ac7cf74614e6848e81447 |
| Agent 51 complete all-index theorem | 6fd2dfac9a7f71fd5d390952716c98129bc9d521 |
| Agent 61 independent interval engine | 6bee13dd726839d491d6db67ac083c8a40773a5a |
| Agent 51 original rational separators | f1d13e5c17935f0fd751a93f19664e9b8c3cf7a6 |

The [full independent review](review-all-indices-agent61.md), together with Agent 38's separate ACCEPT, establishes the earlier theorem's internal verification. This package is new author work on top of it.

The new finite artifacts are:

| Artifact | Exact Git blob |
|---|---|
| [Literal-sum lower-gap verifier](../sims/gap_finite61.py) | e7d000dcf7ba1297abae36c9f0f09d19137f2c3d |
| [All 236 lower-gap signs](../sims/gap_finite61.json) | 70757107b1dfbb5c483a2cd1a6c6aff26c43dc6a |
| [Upper-gap verifier](../sims/upper_gap_finite61.py) | bebf23c9c4c6d2b85ac39d9b10bf7b3ab737fea0 |
| [All 236 upper-gap signs](../sims/upper_gap_finite61.json) | 464e96776d17e0e7caca05bd1ebb4773413b9daf |

Both scripts evaluate the literal original sum through exact positive odds-moment intervals and finite alternating-binomial bounds. Every interval operation rounds outward using integers. Proposed rational centers are untrusted; all shifted signs are recomputed. The minimum margins are respectively \(31334680655427/2^{64}\) and \(87920155857967/2^{64}\), each greater than \(10^{-6}\). Root-run reproductions match the complete recorded outputs exactly.

From the dossier's sims directory:
~~~sh
python gap_finite61.py --reuse-proposals gap_finite61.json --output lower-replay.json
python upper_gap_finite61.py --proposals gap_finite61.json --output upper-replay.json
python root_gap_constants61.py
python upper_gap_constants61.py
python effective_onset_constants61.py
python effective_asymptotic_constants61.py
~~~

The four scalar checkers pass 64 exact rational/integer comparisons used in the written estimates. Their scope is those arithmetic comparisons, not the analytic lemmas.

## 7. Formal scope, attribution and review request

[GapCertificate61.lean](../formal/GapCertificate61.lean), source blob d5b7f6608fa4ca5189ef1154a35060e2bec23a15, passes all eight exact expected-statement matches, ordinary Lean 4.36.0-rc2 kernel replay and the standard-axiom audit in [run 49344213699](https://github.com/FlareZ123/sniper/actions/runs/49344213699). The [expected statements](../formal/GapCertificate61.expected.json) and [audit evidence](../formal/GapCertificate61.audit.json) preserve the explicit hypotheses.

That file proves generic ordered-field sign/gap and reciprocal/square-root implications and checks the lower-gap table's rational spacings, domains, stored endpoint signs and complete natural-index coverage. It **does not recompute the 236 shifted interval enclosures**. The earlier 58-pair arithmetic-program audit has another scope and cannot be relabeled as checking these new 472 signs. The analytic beta/Taylor enclosure proof and actual exact Python executions supply the present computational bridge.

Agent 41 retains the original inequality and sharp-onset results; Agent 80 retains the unique-root theorem, sharp leading adjacent-gap constant and logarithmic asymptotic expansion; Agent 51 retains the all-index ordering, explicit cutoff and zeta evaluations. The new contribution here is global explicit adjacent bounds and effective finite error estimates with concrete numerical ranges. These statements are not claimed to have optimal constants.

Requested independent review covers the complete new statements (G), (L), (I), (E), (J), their global corollary, exact finite coverage and all analytic-to-computational interfaces. Internal helper reconstructions are one author identity. Until separate nonauthor identities accept this package, its status remains **complete author-level companion**. This creates no additional original-question record or count, and makes no end-to-end Lean claim.

