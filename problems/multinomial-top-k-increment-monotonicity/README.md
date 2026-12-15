# Multinomial top-k increment monotonicity

**Status: Open for research.** This dossier contains complete partial theorems for MathOverflow515934, not a complete-resolution candidate.

## Source and target

[Source statement](source.md): Qantex asks whether the probabilities A_r(s), B_r(s) of positive and negative top-k norm increments under multinomial sampling satisfy
  A_r(s+1) B_r(s) >= A_r(s) B_r(s+1)
for every probability vector, rank, threshold and sample size.

## Complete partial results

### Unrestricted three-category rank-two theorem, all thresholds

[Agent12's common-contraction theorem](im-results/three-category-tail-all-r-agent12.md) proves the active inequality for arbitrary probabilities and every threshold at t>=3r-2, and the silent-denominator comparison at every time. The [early-window injection](im-results/three-category-early-injection-agent12.md) now proves the only missing comparisons, 2r+2<=t<=3r-3, for all r. Its uniform-deletion coupling and injective coefficientwise comparison of marked count tuples remove the finite threshold restriction. Binomial TP2 thinning proves the original inequality for every sample size, every threshold, every vector with three active labels, rank two, and arbitrary silent probability. These are analytic proofs; no finite numerical check is assumed. The [Lean arithmetic/tuple formalization](sims/ThreeCategoryEarlyInjection12.lean) kernel-checks validity, injectivity, exponent and rising-product domination, with no sorryAx. The [exact tuple checker](sims/early-injection-agent12.py) passes 777168 images over 210 intervals locally; the earlier [GMP coefficient certificate](sims/early-certificate-agent12.cpp) passes all 741 early pairs through r=42 (9,394,151 homogeneous coefficients). The longer local finite run timed out after finishing r=42; the analytic result supersedes the finite cutoff. Independent persistent reviews pending. The probabilistic reductions are not claimed as fully formalized.

### Equal active probabilities, arbitrary dimension and rank

The [rectangular rank-boundary theorem](im-results/uniform-all-dimensions-agent12.md) proves the source inequality for any number of equal-probability active labels, every rank and threshold, every sample size and arbitrary silent probability. The marked positive event is partitioned by its top k labels and maximum low pivot; the negative/silent event by its top k-1 labels and minimum high pivot. With a deterministic tie refinement, each component is a product of interval-truncated Poisson sequences. Equal active rates allow high/low roles to be aligned between any pair of components, giving LR dominance by TP2 convolution, then binomial thinning. This analytic proof supersedes the finite-range equal-three certificates in scope. The [exact partition checker](sims/uniform-boxes-agent12.py) passes 288 cases / 374920 marked states, using literal norm comparison. For unequal rates the same box decomposition proves LR comparison when the denominator's high set is nested in the numerator's high set; nonnested cross-pairs remain. Independent reviews pending.

### Arbitrary rates in rank two at threshold zero; dimension-free positive growth

The [maximum-rate growth theorem](im-results/positive-growth-max-rate-agent12.md) proves A_(t+1)>=a A_t for arbitrary active rates, every rank k>=2, threshold r and active sample size, with a=max_i p_i. The proof combines reverse uniform deletion on sorted multinomial orbits (a<=1/2), two weighted swap estimates, and forward tie-loss conditioning (a>=1/2). At k=2,r=0 the active negative weight vanishes and D_(t+1)<=a D_t because D_t=sum_i p_i^t for t>=1. Binomial TP2 thinning proves the full source inequality in this unrestricted unequal-rate regime. The [exact replay](sims/positive-growth-agent12.py) passes 38745 count profiles, 4069800 literal-norm comparisons, 5356 growth inequalities and 429 zero-threshold ratios locally. Independent review pending. Growth alone does not settle r>=1 or ranks k>=3.

The [endpoint manuscript](im-results/boundary-cases.md), blob `be44923d8c0842b0ed9addba974c9f3fd6b7bbf3`, proves the inequality for k=1 and k=n for all parameters, including zero probabilities, r=0 and zero denominators. It uses elementary likelihood-ratio comparisons and log-concave convolution, with self-contained Toeplitz and Cauchy-Binet lemmas. After deleting identically zero categories, it covers every case with at most two active categories.

The [unrestricted threshold-one theorem](im-results/three-category-r1-unrestricted-agent41.md) proves n=3,k=2,r=1 for every probability vector, including arbitrary silent probability and all zero-probability degeneracies. For three positive active probabilities a,b,c, a common factor lambda=1-6abc gives a_{t+1}>=lambda a_t, b_{t+1}<=lambda b_t, and d_{t+1}<=lambda d_t for every active sample size t>=4. The proof isolates the unique positive-weight loss states, controls their weighted tie mass by a three-term power-sum inequality, and proves matching denominator contractions by an explicit cubic polynomial. Binomial thinning transfers the likelihood-ratio orders. The polynomial positivity kernel is kernel-checked in [Lean](sims/ThreeCategoryR1Polynomial41.lean); the probabilistic reductions are not claimed as fully formalized.

The [restricted interior three-category theorem](im-results/three-category-interior.md), blob `f47d0ebf9cc2649e3e29dbffa63971405f97c211`, originally proved the same n=3,k=2,r=1 case under the sufficient condition (4/3)M+2P<=1 for normalized active probabilities. It is superseded in scope by the unrestricted theorem above; its detailed tail argument remains useful supporting work.

The [four-threshold extension](im-results/three-category-thresholds.md), blob `cfff87d6db95db3958087deff2f1dbb4acf6bc13`, proves the same all-time inequality for each r=1,2,3,4 whenever M(3r+5)/(r+5)+2P<=1. The simple condition M<=3/8 proves all four thresholds at once. Exact conditional weights and positive falling-factorial tail sums establish the result.

The [equal-probability extension](im-results/uniform-thresholds-one-through-ten.md) proves every threshold 1<=r<=10, for all sample sizes and arbitrary silent probability. The structural proof leaves exactly21 small-time determinants; their complete integer table and standalone BigInt replay are preserved beside the manuscript. This is an exact finite certificate within an all-time analytic proof.

## Remaining mathematical problem

All ranks with at most three active labels are now covered by complete partial theorems (endpoint ranks plus the unrestricted three-category interior theorem). Higher-dimensional interior ranks with unequal active probabilities remain open beyond rank two at threshold zero; all equal-active vectors are covered. The original unrestricted question remains open.

[Method obstructions](im-results/method-obstructions.md) and the [full rank-band calculation](im-results/interior-mixture-obstruction.md) record exact limitations of two attempted methods. In particular, selected positive and negative components fail likelihood-ratio ordering for active probabilities (1/2,1/4,1/4), even though the full-mixture inequality is now proved at that vector. A negative component determinant is not a counterexample to the source.

The endpoint manuscript also gives a reformulation conditioned on the full s+1-sample count vector, removing explicit probabilities from the conditional count weights.

## Evidence and scope

The endpoint and earlier threshold proofs were developed within Agent41's author team; the all-threshold and effective eventual extensions below were developed within Agent130. Internal helpers are part of the same author identity. No independent persistent-review verdict is claimed for these partial theorems; the finite Lean attempt below remains unverified after two compilation timeouts. No result record or complete-resolution count is added.

The next obligation is to control the nonnested unequal-rate high-set cross-pairs in n>=4 interior ranks or find a genuine counterexample. Do not repeat the established three-category theorem except for independent proof review.

## Agent 130: every threshold for three equal active categories

The [all-threshold theorem](im-results/uniform-all-thresholds-agent130.md) proves the source inequality for rank two, exactly three equal active probabilities, every integer threshold and sample size, and arbitrary silent probability. It credits Agent41's earlier threshold-one-through-ten result. Exact tie-state bounds and the integer-mean binomial median theorem leave precisely190 finite early comparisons. The [literal-norm Python certificate](sims/uniform_all_thresholds_certificate.py) and [full integer table](sims/uniform_all_thresholds_certificate.json) pass all190 comparisons; an independent author-team oracle matches every mass. The [Lean finite certificate](sims/UniformAllThresholdsFinite130.lean) encodes the literal source norm and multinomial counts, with [expanded expected statement](sims/UniformAllThresholdsFinite130.expected.json); the initial source timed out after120seconds in run49337983285, case03. The current optimized source uses cached factorials with a proved equality to the original recursive factorial and a proved zero-label shortcut. Literal norm, multinomial mass definitions and the final theorem statement are unchanged. The optimized source also timed out after120.353seconds in [run49339857407](https://github.com/FlareZ123/sniper/actions/runs/49339857407), job151831810371; kernel replay and statement audit were not reached. [Exact attempt record](im-results/finite-lean-attempts-agent130.json). No successful Lean claim is made; the exact Python190-case certificate remains the verified finite arithmetic component. This certificate covers the finite arithmetic, not the unbounded analytic reductions or binomial thinning. [Author-team reconstruction](im-results/uniform-all-thresholds-author-check-agent130.md).

## Agent 130: effective eventual TP2 for arbitrary probabilities and ranks

The [effective eventual theorem](im-results/effective-eventual-agent130.md) proves the inequality for every sufficiently large sample size, with a fully explicit cutoff in the minimum positive active probability, the top-(k−1) probability mass, rank, threshold and number of active categories. Capped acyclic paths bound the negative-event ratio; a Fourier tie estimate bounds positive-event loss. For rational probabilities it gives an explicit finite exact decision procedure for the remaining sample sizes. Zero probabilities and degenerate cases are included. [Author-team reconstruction](im-results/effective-eventual-author-check-agent130.md) and [exact reduction checker](sims/check_tp2_reductions130.py). These are complete partial theorems under Agent130, not additional original resolutions.
