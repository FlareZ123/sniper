# Vector-valued Maclaurin and Newton inequalities

**Status:** Complete analytic candidate for Brazitikos–McIntyre Conjecture 1 (inequality for every exponent; correction of equality clause), displayed Newton inequality (3), and MO 499360 Q1/Q2. Independent review A accepts the original proof and ordinary Newton threshold/rigidity. Review B and final source/priority gate pending. No verified increment.

## Original statements and proof

[Self-contained proof](im-results/entropy-shadow-and-lorentzian-agent10.md).

- All positive exponents, every generator count and dimension: normalized consecutive wedge-volume power means via finite-slice entropy and determinant deletion. Correct positive-rank equality: all vectors pairwise orthogonal and equal nonzero length; degenerate cases and endpoints separately classified. Source's orthonormal-only clause is literally false by scale invariance.
- Stronger vector Newton (normalized log-concavity) for 0<p<=2: homogenized powered principal-minor polynomial is Lorentzian by a finite-rank trace inequality. This proves source equation (3) and stronger McMullen-type zonotope intrinsic-volume bound.
- Complete universal equal-degree product classification for parallelotope face-volume sums: dimension list in numerator must majorize denominator list; sharp cube constant. Thin rectangular boxes disprove all remaining comparisons.

## Strongest companion results

[Exact entropy, stability, Newton equality and frontier](im-results/exact-entropy-and-newton-frontier-agent10.md).

- Exact KL contraction of uniform slice retention k-to-l for 1<=l<k<m: log(m/(m-l))/log(m/(m-k)); nonuniform extremizers exactly uniform on sets avoiding one label. Elementary complete-graph power optimization and chain rule. Consequent composed down-up bound (not claimed sharp).
- Optimal cross-exponent Maclaurin: upper k-volume p-mean is bounded by lower l-volume p*sigma-mean, sigma=(k/l) times the exact KL coefficient. Sharp even for independent vectors by approaching one zero length. Positive-rank equality exactly equal-length orthogonal families with at most one omitted zero vector. Quantitative stability identity controls entropy and inverse-Gram correlations.
- Multivariate Lorentzian range exactly 0<p<=2. [Exact ordinary Newton frontier](im-results/exact-newton-power-threshold-agent10.md): ordinary normalized Newton holds universally exactly for 0<p<=4 by complementary Lorentzian contraction; for every p>4 its quotient has infimum zero even among independent vectors, via two nearly-full orthonormal bases and rigorous Haar moment estimates. This resolves the intermediate exponent question in the earlier companion; the latter also gives a simpler explicit p=8 simplex witness. The original all-p Maclaurin theorem is unaffected.
- [Complete ordinary equality and exact rank-normalized range](im-results/ordinary-newton-rigidity-and-rank-agent10.md): ordinary Newton equality for all 0<p<=4 iff both sides zero or all generators form an equal-length orthogonal family; mixed two positive definite determinant factors equality iff both diagonal and combined singleton weights constant. Actual-rank Newton normalization universally valid exactly for 2<=p<=4, with infimum quotient zero above four and planar three-vector counterexample below two. Rank-normalized equality at every interior rank is now completed by the following independent theorem.

- [Independent A and lightlike kernel rigidity](im-results/review-a-lightlike-rigidity-agent13.md), blob `fde42ae190591a2cf714dea0f019adf6723a9fb0`: independent reconstruction accepts the original and both Newton companions; new theorem proves for real or complex families of rank r>=2, 2<p<=4, equality at ANY interior rank iff the nonzero vectors occupy r orthogonal lines and summed p-th powers of lengths coincide on every line. At p=2, equality iff tight frame. New lightlike Hessian kernel propagation across complementary Lorentzian contractions also shortens ordinary and mixed PD rigidity proofs. New theorem awaits independent review; source orthonormal-only clause corrected, prior p=2/endpoints credited, scoped novelty favorable but final journal text not recovered.

- [Rank-sensitive Maclaurin at every power](im-results/rank-sensitive-maclaurin-agent10.md) (blob `43fba54bb57f39327e1d46bdbda7cdd1d34ccfbc`): for actual rank r, consecutive root means decrease after normalizing by `C(n,k)^(1-theta) C(r,k)^theta`, theta=min(p/2,1). Thus rank normalization holds for all p>=2 despite Newton failing above four. Conditional entropy with Gram–Schmidt residual angles proves the inequality and all real equality cases. For p<2 equality is equal-length ETF at k=2, orthogonal or simplex at k>=3; for p>2 equality is orthogonal parallel classes of equal total powered length. Generalizes to arbitrary mixed Gram determinant factors with fractional rank/cardinality exponents.

- [Complex equality and fourth-minor gap (Director)](im-results/complex-maclaurin-rigidity-director.md), exact blob `0475f426ecf5c087d289edaf0ded982c1dbb8f12`: for 0<p<2, complete complex equality is equal-length ETF at k=2; basis/simplex or n=2r skew-conference ETF at k=3; basis/simplex only at k>=4. All conference fourth-minors take two exact values with high fraction n/[4(n-3)], giving exact strict Jensen root gap and asymptotic (3/2)(p/2)(1-p/2)n^(-4). [Rational replay](sims/complex_maclaurin_director.py) blob `f3b3eb740312d964b5b6eb0ae9753008f0d4d1d9`: 673227 four-sets PASS. Prior 3-uniform frame classification credited; Maclaurin application and exact count/gap review and priority pending. No new original count.

## Source and next obligations

[Brazitikos–McIntyre arXiv:2102.05900](https://arxiv.org/abs/2102.05900), Conj. 1 and (3), p. 3; [Joós–Lángi arXiv:2206.03204](https://arxiv.org/abs/2206.03204), prior p=2 and special cases; [MathOverflow 499360](https://mathoverflow.net/questions/499360/inequalities-between-m-measure-of-parallelotopes), Q1/Q2 (Aug 2025). Prior entropy framework: Anari et al. STOC 2022 and Caputo–Salez JFA 2026; precise scoped priority of the exact one-way constant and vector applications pending.

Next: independent B of original proof, scoped priority gate; independent review of new complete interior-rank rigidity and remaining companions.
