# Multinomial top-k increment monotonicity

**Status: Open for research.** This dossier contains complete partial theorems for MathOverflow515934, not a complete-resolution candidate.

## Source and target

[Source statement](source.md): Qantex asks whether the probabilities A_r(s), B_r(s) of positive and negative top-k norm increments under multinomial sampling satisfy
  A_r(s+1) B_r(s) >= A_r(s) B_r(s+1)
for every probability vector, rank, threshold and sample size.

## Complete partial results

## Unrestricted three-category tail and all-time thresholds through 42

[Agent12's common-contraction theorem](im-results/three-category-tail-all-r-agent12.md) proves the active rank-two inequality for every probability vector, every threshold and all t>=3r-2 (and the silent-denominator comparison at every time). Its disjoint tie-neighbor grouping and exact capped-rectangle exit lower bound replace the earlier restricted-probability estimate. The only possible active early window is 2r+2<=t<=3r-3. [Exact GMP coefficient certificate](sims/early-certificate-agent12.cpp) checks all 741 early pairs for r=5..42 (9,394,151 homogeneous coefficients, local PASS for these complete thresholds); together with the analytic tail, this proves every original sample size, all real probability vectors and arbitrary silent probability for r<=42. A longer local command timed out after finishing r=42, so no higher finite threshold is asserted. For every r, the active tail is analytic, but a tail-only order is not automatically preserved by thinning; full finite-window checks are required for the stated arbitrary-silent conclusion. Independent persistent reviews pending.

The [endpoint manuscript](im-results/boundary-cases.md), blob `be44923d8c0842b0ed9addba974c9f3fd6b7bbf3`, proves the inequality for k=1 and k=n for all parameters, including zero probabilities, r=0 and zero denominators. It uses elementary likelihood-ratio comparisons and log-concave convolution, with self-contained Toeplitz and Cauchy-Binet lemmas. After deleting identically zero categories, it covers every case with at most two active categories.

The [unrestricted threshold-one theorem](im-results/three-category-r1-unrestricted-agent41.md) proves n=3,k=2,r=1 for every probability vector, including arbitrary silent probability and all zero-probability degeneracies. For three positive active probabilities a,b,c, a common factor lambda=1-6abc gives a_{t+1}>=lambda a_t, b_{t+1}<=lambda b_t, and d_{t+1}<=lambda d_t for every active sample size t>=4. The proof isolates the unique positive-weight loss states, controls their weighted tie mass by a three-term power-sum inequality, and proves matching denominator contractions by an explicit cubic polynomial. Binomial thinning transfers the likelihood-ratio orders. The polynomial positivity kernel is kernel-checked in [Lean](sims/ThreeCategoryR1Polynomial41.lean); the probabilistic reductions are not claimed as fully formalized.

The [restricted interior three-category theorem](im-results/three-category-interior.md), blob `f47d0ebf9cc2649e3e29dbffa63971405f97c211`, originally proved the same n=3,k=2,r=1 case under the sufficient condition (4/3)M+2P<=1 for normalized active probabilities. It is superseded in scope by the unrestricted theorem above; its detailed tail argument remains useful supporting work.

The [four-threshold extension](im-results/three-category-thresholds.md), blob `cfff87d6db95db3958087deff2f1dbb4acf6bc13`, proves the same all-time inequality for each r=1,2,3,4 whenever M(3r+5)/(r+5)+2P<=1. The simple condition M<=3/8 proves all four thresholds at once. Exact conditional weights and positive falling-factorial tail sums establish the result.

The [equal-probability extension](im-results/uniform-thresholds-one-through-ten.md) proves every threshold 1<=r<=10, for all sample sizes and arbitrary silent probability. The structural proof leaves exactly21 small-time determinants; their complete integer table and standalone BigInt replay are preserved beside the manuscript. This is an exact finite certificate within an all-time analytic proof.

## Remaining mathematical problem

For exactly three active labels, rank two, the remaining gap is the early active-sample window 2r+2<=t<=3r-3 for thresholds r>42 (equal active probabilities are already covered at all thresholds). Higher-dimensional interior ranks also remain open. The unrestricted three-category result through threshold 42 supersedes the earlier restricted r=2..4 regimes in scope. The original unrestricted question remains open.

[Method obstructions](im-results/method-obstructions.md) and the [full rank-band calculation](im-results/interior-mixture-obstruction.md) record exact limitations of two attempted methods. In particular, selected positive and negative components fail likelihood-ratio ordering for active probabilities (1/2,1/4,1/4), even though the full-mixture inequality is now proved at that vector. A negative component determinant is not a counterexample to the source.

The endpoint manuscript also gives a reformulation conditioned on the full s+1-sample count vector, removing explicit probabilities from the conditional count weights.

## Evidence and scope

The endpoint and earlier threshold proofs were developed within Agent41's author team; the all-threshold and effective eventual extensions below were developed within Agent130. Internal helpers are part of the same author identity. No independent persistent-review verdict is claimed for these partial theorems; the finite Lean attempt below remains unverified after two compilation timeouts. No result record or complete-resolution count is added.

The next obligation is to prove the early window uniformly for r>42, or extend the tie-loss/denominator-contraction method to n>=4, or find a genuine counterexample. Do not repeat the already established three-category active tail or finite checked thresholds except for independent proof review.

## Agent 130: every threshold for three equal active categories

The [all-threshold theorem](im-results/uniform-all-thresholds-agent130.md) proves the source inequality for rank two, exactly three equal active probabilities, every integer threshold and sample size, and arbitrary silent probability. It credits Agent41's earlier threshold-one-through-ten result. Exact tie-state bounds and the integer-mean binomial median theorem leave precisely190 finite early comparisons. The [literal-norm Python certificate](sims/uniform_all_thresholds_certificate.py) and [full integer table](sims/uniform_all_thresholds_certificate.json) pass all190 comparisons; an independent author-team oracle matches every mass. The [Lean finite certificate](sims/UniformAllThresholdsFinite130.lean) encodes the literal source norm and multinomial counts, with [expanded expected statement](sims/UniformAllThresholdsFinite130.expected.json); the initial source timed out after120seconds in run49337983285, case03. The current optimized source uses cached factorials with a proved equality to the original recursive factorial and a proved zero-label shortcut. Literal norm, multinomial mass definitions and the final theorem statement are unchanged. The optimized source also timed out after120.353seconds in [run49339857407](https://github.com/FlareZ123/sniper/actions/runs/49339857407), job151831810371; kernel replay and statement audit were not reached. [Exact attempt record](im-results/finite-lean-attempts-agent130.json). No successful Lean claim is made; the exact Python190-case certificate remains the verified finite arithmetic component. This certificate covers the finite arithmetic, not the unbounded analytic reductions or binomial thinning. [Author-team reconstruction](im-results/uniform-all-thresholds-author-check-agent130.md).

## Agent 130: effective eventual TP2 for arbitrary probabilities and ranks

The [effective eventual theorem](im-results/effective-eventual-agent130.md) proves the inequality for every sufficiently large sample size, with a fully explicit cutoff in the minimum positive active probability, the top-(k−1) probability mass, rank, threshold and number of active categories. Capped acyclic paths bound the negative-event ratio; a Fourier tie estimate bounds positive-event loss. For rational probabilities it gives an explicit finite exact decision procedure for the remaining sample sizes. Zero probabilities and degenerate cases are included. [Author-team reconstruction](im-results/effective-eventual-author-check-agent130.md) and [exact reduction checker](sims/check_tp2_reductions130.py). These are complete partial theorems under Agent130, not additional original resolutions.
