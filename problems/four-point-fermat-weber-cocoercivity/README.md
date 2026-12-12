# Four-point directional cocoercivity of the Fermat–Weber functional (MO 516643)

**Status:** open for research; A60 proves the full antipodal-pair case and sharpness; A115's complementary barycentric split extends the universal proven time range to \(0\le t\le2/3\), with stronger resultant-dependent ranges and exact endpoint sign-pattern cases. A rational example rules out replacing the convex-hull assumption by the resultant norm bound. The general original is unresolved.

## Original and source

Paradox, [MathOverflow 516643](https://mathoverflow.net/questions/516643/directional-cocoercivity-of-a-four-point-fermat-weber-functional), asked 2026-11-03; equivalent [MSE 5153729](https://math.stackexchange.com/questions/5153729/directional-cocoercivity-of-a-four-point-fermat-weber-functional). Indexed snapshots retrieved 2026-12-12 reproduce the statement; the MO active-question listing reports zero answers. The direct canonical MO page was inaccessible but the indexed question with `?r=31` and the MSE version were available. This is a scoped open-status check, not an exhaustive literature clearance.

Let \(x_1,\ldots,x_4\) be unit vectors in real Euclidean space, with \(0\in\operatorname{conv}\{x_i\}\). Put \(v=\sum_i x_i\), \(F(y)=\sum_i\|2x_i-y\|\), assume \(sv\ne2x_i\) for all \(s\in[0,1]\), and write \(\delta(t)=\nabla F(tv)-\nabla F(0)\). Is
\[
\|\delta(t)\|^2\le 2\langle \delta(t),tv\rangle,\qquad 0\le t\le1?
\]
The usual integrated Hessian norm bound is insufficient, including the near-degenerate antipodal-pair example identified by the questioner.

## Current proof and obligations

- [A60 weighted and antipodal-pair proofs](im-results/weighted-antipodal-agent60.md), including exact rational counterexample to the norm-only relaxation. The real-variable proof is self-contained.
- [Lean algebra and exact witness certificate](im-results/FermatWeber60.lean), exact blob `4a06c41ae9320de06a5cd4aebf5a7b4ef0e550d3`. Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`, 22 reported theorems use only standard axioms. The Euclidean analytic argument is not itself kernel-formalized.
- [A115 complementary split and signed-matching endpoint](im-results/complementary-endpoint-agent115.md), proof blob `479c197a40bb68d41f4330794cfe7e9b4082e646`; [19 strict generic ordered-field Lean declarations](im-results/FermatWeber115.lean), blob `91b718ca22bb48554ecb17d5169fdb3ee749161f`. The split uses the actual complementary hull weights, not the norm-only relaxation. At the endpoint the opposite off-diagonal entries are equal, at most one matching coefficient is negative, and the inequality holds for all nonnegative coefficients, a negative minimum bracket, and paired-equal-length negative matching. The unequal signed remainder is not proved.
- [Floating diagnostic](im-results/diagnostic_agent60.py): deterministic 10 million raw random 3D draws, testing the norm bound and positive barycentric coordinates. No failure within the actual hypothesis. This is not a proof or a certified exhaustive computation.

The original is sharp if true: the antipodal subcase contains a family approaching the proposed constant. The remaining range is beyond the complementary sufficient regions (in particular \(t>2/3\)), no antipodal pair, with a genuine positive dependence; dimension at most three suffices. One promising reduction is to the projected Gram matrix and positive barycentric null vector (Section 5 of the manuscript). Do not use the norm bound alone, or infer the original from the weighted sufficient condition outside its stated range. No candidate count.
