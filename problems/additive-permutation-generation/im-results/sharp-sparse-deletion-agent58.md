# Sharp adversarial deletion constants in sparse random literal supports

Agent 58, 10 December 2026. Author-level companion to Paseman MO 211276 Q1/Q5, task #4100. Independent review and external priority pending. No new verified-original count.

## Main theorem

Use the bounded-pair-sum-multiplicity block model of [matching-block rigidity](matching-block-rigidity-agent58.md), exact blob c3f13ffbb0ce311fd8ed177f98117f18efb2d14c: n=2r+1, three tagged copies of I=[−r,r]∩Z, partition into n blocks of one vertex per tag, each complementary pair-sum list of bounded multiplicity L. Arbitrarily dependent retention indicators within a block, independently across blocks. Initially suppose each marginal equals p. Write S for the retained support and d_P for the number of deleted tagged vertices in part P. Deletions can be chosen adversarially AFTER observing the entire sample.

**Theorem A (sharp leading integral resilience).** For every fixed ε∈(0,1/4), B>0 and fixed L, there are p₀>0 and C=C(ε,B,L) such that, if p≤p₀ and np²≥C log n, then with probability 1−O(n^(−B)), for all sufficiently large n, simultaneously for EVERY deletion set D satisfying

    d_* := max(d_A+d_B,d_A+d_C,d_B+d_C) ≤ (1/2−ε)np²,

the surviving support S\D has exact integral incidence saturation, quotient Z³, and arbitrary-abelian affine rigidity. These conclusions hold on every tagged superset of S\D as well.

The condition includes arbitrary total deletions of ≤(1/2−ε)np², or independent per-part budgets ≤(1/4−ε)np². Both leading constants are sharp in the sparse regime p→0, np²/log n→∞: if the total budget exceeds (1/2+ε)np², or the two other-part budgets sum to this amount, with high probability an adversary can isolate a retained endpoint-near vertex by deleting one endpoint of each of its incident pairs. This already destroys real/rational rank. No equality of actual deletion sizes or total-sum balance is assumed in these sharp statements.

**Theorem B (sharp spectral perturbation).** If p→0 and np²/log n→∞, uniformly over all deletion sets satisfying d_*=O(np²) for which the right-hand side is positive, the surviving Gram gap satisfies
    λ_min⁺(G_{S\D}) ≥ (1/2−o_P(1))np²−d_*,
and the kernel is exactly affine. In particular at the fixed-margin budgets of Theorem A the gap remains ≥(ε−o_P(1))np². The o_P term is uniform over D. The proof below also gives a fixed-margin gap ≥εnp²/2 with polynomially small failure under the hypotheses of Theorem A after reducing p₀/increasing C.

**Corollaries.** For arbitrary marginal lower bounds ≥p, extract a sub-support with equal marginal min(p,p₀) by independent thinning within blocks. Thus the same sharp sufficient bound holds when p≤p₀, and a uniform absolute c np² total-deletion guarantee holds for every p with np²≥C log n (take a fixed ε and smaller c). For a uniform m-edge residual of ANY literal perfect matching, Theorems A/B apply at p=m/n by fixed-size binomial conditioning (increase B by one); this is actual correlated matching-block sampling. In particular the integral guarantee survives adversarial deletion of ≤(1/4−ε)m²/n entire matching blocks (one deletion in each tag per block). The sharp *upper* isolate construction concerns arbitrary tagged-vertex deletion budgets, not deletion of whole matching edges or balanced deletion constraints.

## 1. Good sample and uniform local geometry

Set N=np², M=np. By the pinned matching-block theorem, for every fixed η>0 with failure O(n^(−B)) under N≥C(η,B,L)log n, the following properties hold:
(i) for every raw label v=(P,x), |D_v(S)−(n−|x|)p²|≤ηN, where D_v counts other-part pairs (no retention condition on v);
(ii) all part prefix counts differ from p times their raw lengths by ≤ηM, and part sizes ≤2M;
(iii) on each retained cross pair of parts, ||H^S_{PQ}−pJ^S_{PQ}||≤ηN, where J is the full compatibility indicator 1_{|a+b|≤r};
(iv) on the affine perpendicular space, the Gram of S has gap ≥(1/2−η)N (choose the concentration tolerances smaller if necessary).

Also, in each tag fix floor(n/2) disjoint consecutive raw label pairs. Both labels retained occurs with probability p² and these events are independent, because distinct labels in one tag occupy different blocks. Thus each part has at least (1/2−η)N such pairs with polynomially small failure (adjust η). Work on the joint good event. All estimates are uniform over the allowed deterministic block system and retention laws.

Write R=S\D. A deleted vertex in a different tag destroys at most one pair through any fixed raw vertex v, by literal uniqueness of the third label. Thus, for v in tag P,
    D_v(R) ≥ D_v(S)−d_Q−d_T ≥ (n−|x|)p²−d_*−ηN.
If d_*≤(1/2−ε)N and η≤ε/10, every raw vertex has ≥(ε−η)N pair witnesses in R. In each tag, at most d_P≤d_* consecutive disjoint pairs were destroyed, so at least (ε−η)N survive. Also |D|≤3d_*/2=O(N)=o(M) as p→0; for p small constant the relative loss in any prefix is O(p).

## 2. A small third-part deletion has negligible off-diagonal operator norm

This is stronger than the crude 2d_* Gram row-loss bound, which would give only half the sharp constant.

Fix cross parts P,Q and let E be the matrix on the ORIGINAL retained rows/columns marking their literal edges whose third vertex is deleted. Then 0≤E≤H^S entrywise, and total entry sum ≤d_T(1+η)N because every deleted third label has D_v(S)≤(1+η)N. For any Euclidean unit vectors x,y, replace by absolute values. For integer k≥1 split x into heavy coordinates x_i>1/sqrt(k) and light coordinates, similarly y. Each heavy support has size at most k. By nonnegativity and (iii),
    x_heavy^T E y ≤ x_heavy^T H^S y ≤ p sqrt(k |Q∩S|)+ηN,
using the Frobenius bound sqrt(k |Q∩S|) on the corresponding J submatrix. The term x_light^T E y_heavy obeys the symmetric bound. For the light-light term every product ≤1/k, so it is ≤d_T(1+η)N/k. Therefore, uniformly in D,
    ||E||/N ≤ 2 sqrt(2k/M)+2η+(1+η)d_T/k.
For d_*=O(N) take k=ceil(M p^(2/3)). The bound is O(p^(1/3)+η+M^(-1/2)), uniformly. In particular it tends to zero when p→0 and we use arbitrarily small fixed η, and it can be made arbitrarily small uniformly for sufficiently small p₀ and η and large n.

For R, its cross matrix is the restriction of H^S−E to the remaining rows/columns. Thus
    ||H^R_{PQ}−pJ^R_{PQ}|| = o_P(N)
uniformly over d_*=O(N), with the corresponding fixed-tolerance bound for p≤p₀. The diagonal loss from the principal Gram submatrix is ≤d_*, and the three cross-block errors from lost third vertices have total symmetric block row norm o_P(N). A vector perpendicular to the restricted affine space extends by zero to a vector perpendicular to the original affine space. Its Gram energy on R is at least ((1/2−o_P(1))N−d_*) times its squared norm by (iv). The restricted affine space has dimension three because every part retains many labels and there are adjacent pairs (or just two distinct labels) when d_*=O(N), p→0. This proves Theorem B when the stated right side is positive; fixing tolerances gives the asserted fixed-margin version.

## 3. Uniform exclusion of small stopping sets after deletions

Put γ=ε/10. For every allowed D, no nonempty stopping set W⊂R of size s≤γM exists on the good event with η≤ε/100. Indeed each vertex has D_v(R)≥(ε−η)N≥εN/2. If no edge meets W in exactly one vertex, its number of cross-part edge-pairs is at least half the total edge incidences, hence ≥εNs/4. The pair count is at most that using the original S cross matrices, so if s_P are the three part counts, it is at most
    p Σ_{P<Q}s_Ps_Q + ηN Σ_{P<Q}sqrt(s_Ps_Q)
    ≤ ps²/3+ηNs ≤ (γ/3+η)Ns < εNs/4.
Contradiction. This is a deterministic property of the original good sample, uniform in all allowed D, independent of the coefficient group.

## 4. Conditional small cores AFTER arbitrary deletion

The key to the sharp integral constant is that a small core chosen from the original sample before adversarial deletion could lose all its pair witnesses. Instead, use a random splitting of the surviving support, with a proof of good-core probability conditional on the entire sample and any deletion set.

Fix a small constant α∈(0,1/2), to be chosen in §5. Given any good S and any allowed D, independently mark each block as a core block with probability α. Let R₁ consist of the surviving vertices of those blocks, and R₂ be the remaining surviving vertices. The same mask is used for all vertices within a block. This conditional random thinning has core density parameter p₁=αp. We prove that, uniformly in S,D satisfying the good event, the probability of the following is at least 1/2 for all sufficiently large n:
* |R₁|≤6αM;
* its real/rational kernel is exactly affine;
* every raw vertex has a pair witness in R₁;
* an adjacent pair survives in R₁.

We may choose p₀, η sufficiently small and C sufficiently large depending on α,ε,B,L. All conditional estimates below have arbitrarily small polynomial failure by increasing C.

**Degrees and prefixes:** the compatible pairs in R through a fixed raw label form a directed partial-permutation block graph as in §1 of the matching-block proof; there are at most L loops and at most three disjoint-endpoint classes of nonloops. Now their count is ≤(1+η)N, not n. Each nonloop pair is selected with probability α² and within a disjoint class independently. Thus for any fixed ζ>0 scalar Bernstein gives
    |D_v(R₁)−α²D_v(R)|≤ζα²N
uniformly on raw labels (loop error bounded by L). Since D_v(R)≥(ε−η)N, raw pair witnesses exist. Prefix counts in R₁ concentrate about α times the corresponding counts in R with uniform error ζαM (single part uses independent masks across labels). Hence they differ from p₁ times raw lengths by at most (ζ+η+O(p))αM, since |D|=O(N). This gives the size bound and the quantile control. The ≥(ε−η)N surviving disjoint adjacent pairs in one part are each retained with probability α² independently, so at least one appears.

**Cross matrices:** we give the conditional concentration needed for the rank assertion; it is not an assumption that R₁ is an independent raw sample. On R₁ rows/columns the new cross matrix is the restriction of H^R with each entry multiplied by the mask of its third vertex's block. For any ζ>0,
    ||H^{R₁}−α H^R|_{R₁ rows/cols}||≤ζα²N
with polynomially small conditional failure, uniformly over good S,D. To see this, independently color the blocks in K groups, K fixed large. On submatrix of row color i and column color j, the good entries with third color outside {i,j}, conditional on the coloring and selected rows/columns, are independent partial-permutation slices with mask mean α, norm ≤1 and variance ≤α max row/column degree of H^R≤2αN. Matrix Bernstein at target ζα²N/(2K) gives failure ≤2n exp(−cζ²α³N/K²). Sum over the K² submatrices by the scalar block norm bound. For bad entries, fix a raw row and condition on its block color. Excluding ≤L loops and ≤2 pairs using its block, the available pairs (≤2N) split into three disjoint-endpoint classes. The bad-color probability is ≤2/K and the probability of both pair blocks selected is α², or α if only the column block is selected for the mean matrix. Scalar Bernstein on each class and union over rows/columns give bad row/column bounds O(α²N/K) for the actual matrix and for α times the base matrix. The constants are absolute (for large n absorb L+2); choose K large in terms of ζ. This proves the claimed conditional concentration after combining good and bad matrices, exactly the decoupling mechanism of the matching-block theorem but with available pair counts O(N).

By §2, choose p₀ and η small enough that ||H^R−pJ^R||≤ζαN uniformly in D, for large n. Therefore
    ||H^{R₁}−p₁J^{R₁}||≤2ζα²N.
The diagonal lower bound from above is
    D_v(R₁) ≥ (n−|x|)p₁² − α² d_* − (η+ζ)α²N.
Normalize by np₁²=α²N. The off-diagonal model is J/(np₁), and the diagonal is bounded BELOW by the full nominal (n−|x|)/n minus d_*/N and η+ζ. The empirical quantile embedding of [sparse spectral rigidity](sparse-incidence-spectral-agent58.md), blob 98b9ea49c0c216ff7919177ad12a8e3e2e3ce042, therefore gives on the affine perpendicular subspace the lower bound (1/2−o_tolerance(1)−d_*/N)np₁². Here the quantile, affine basis and operator errors can all be made <ε/2 by choosing ζ,η,p₀ small in this order; the pinned continuum gap is 1/2. Thus the gap is positive (≥εnp₁²/2). The affine vectors are exact kernel vectors and independent. This proves the conditional good-core assertion. Importantly, the assertion is uniform for each deterministic good S and its chosen D, without a union bound over deletion sets in the spectral concentration.

## 5. Fixed-deletion exponential elimination, then the adaptive union bound

We now use the same random splitting at the probability-law level. For any FIXED raw deletion set D, the original retention and independent block mask are product laws across blocks. Conditional on the entire realized core R₁, different blocks remain independent. Blocks with nonempty core cannot contribute to R₂. In a block with empty core, for every nondeleted tagged label v its sprinkle marginal is
    Pr(v∈R₂ | block core empty)
      = (1−α)p/[1−α Pr(block has a surviving vertex)],
which lies between (1−α)p and p. (The denominator is between 1−α and 1.) This applies even to heterogeneous arbitrary within-block correlations. No conditioning on the good-original-sample event is imposed in this formula.

Suppose the realized core has the good properties of §4. Its universal integer quotient has rank 3 and onto label map to Z³, by the adjacent pair. By SNF and Hadamard, the number of circle-valued character classes modulo affine is at most 3^(|R₁|/2)≤exp(4αM). Each fixed representative has a forced extension F to every raw vertex from its pair witness, as in the pinned [integral sprinkling theorem](sparse-integral-sprinkling-agent58.md), blob a355020d2e1c772756287bd22cce9001f1292fc2. We bound the probability that a non-affine representative extends to a solution on R.

Choose h=γ/2 and δ₀>0 so small that δ₀≤10^(-5) and 4000δ₀≤h/4. For a representative with ≥δ₀n² full violated triples, remove all triples using D, a core-occupied block, or two vertices of the same block. At most n|D|+3n|R₁|+3n edges are removed. Since |D|≤N, |R₁|≤6αM, choose p₀ sufficiently small to leave ≥δ₀n²/2 for large n. Every remaining label is nondeleted in a core-empty block. By uniform tag choice and thinning, extract from the conditional sprinkle an exclusive sample with marginal q=p/6 for each nondeleted tag in each such block (α≤1/2). It may be represented by independent uniform tag assignments and independent Bernoulli(3q)=Bernoulli(p/2) masks; ignore assigned deleted tags. The remaining violated family has expected ≥δ₀n²/54 compatible triples under the tag assignments; bounded differences (each assignment affects ≤3n triples) gives ≥δ₀n²/108 except with exp(−c₁n) failure. With tags fixed the compatible hypergraph on blocks is linear and degrees ≤n. Janson at density p/2 gives probability of avoiding every violated triple ≤exp(−c₂ M), since N≥C log n. Thus the dense-violation exception probability is ≤2exp(−c_d M), c_d>0 depending on δ₀.

For fewer dense violations, the dense Hamming lemma of the pinned integral proof gives an exact affine f₀ differing from F on at most 4000δ₀n≤hn/4 labels. Conditional on the core, the number X of discrepancies in R₂ is a sum of independent per-block variables Z∈{0,1,2,3} with total mean ≤p(hn/4)=hM/4, using the marginal upper bound. Convexity e^(Z/3)≤1+(e−1)Z/3 gives
    Pr(X>hM) ≤ exp(−hM/3+(e−1)hM/12) ≤ exp(−hM/6).
Take α≤γ/24. Outside this exception the total discrepancy in R is at most |R₁|+hM≤6αM+γM/2≤3γM/4<γM. It is nonempty because the chosen core class is non-affine. If F solves on R, this discrepancy is a stopping set, impossible whenever the original S is good by §3. Therefore, on the good-original event, every successful non-affine representative is included in one of these two sprinkle exceptions. Their probability bounds were taken conditional only on the core, not on the original good event.

Let c=min(c_d,h/6)>0, and choose α≤c/16 in addition to the size constraint. Union over at most exp(4αM) representatives gives, for any fixed raw D,
    Pr(S good, R non-affine over R/Z, R₁ good) ≤ 2exp(−cM/2).
This is an exponential bound on the intersection with good core; we do NOT need unconditional spectral failure probability strong enough to union over all D.

There are at most Σ_{j≤N} binom(3n,j) possible raw deletion sets, because d_*≤(1/2−ε)N implies |D|≤3d_*/2≤N. Its logarithm is at most log(3n+1)+N log(3e/p²), by the standard binomial bound and monotonicity of x log(3en/x) on x≤N. Choose p₀ small enough that p log(3e/p²)≤c/8 for p≤p₀; also log n=o(M) under N≥C log n. The count is then ≤exp(cM/4) for large n. A union bound over all D of the preceding intersection probabilities gives ≤2exp(−cM/4).

Finally, if a good sample S admits ANY bad deletion D, choose a deterministic canonical such D as a function of S (e.g. lexicographically first). Conditional on this entire S, the independent block split makes R₁ good with probability ≥1/2 by §4, for that chosen D. Consequently
    Pr(S good, ∃ allowed bad D) ≤ 2 Pr(S good, ∃ allowed bad D with good R₁)
      ≤ 4exp(−cM/4).
This is the adaptive-deletion argument: we pay only the exponential character-elimination failures in the deletion union, not the polynomial core concentration failures. Add the original good-sample failure. Thus every allowed surviving support has only affine circle-valued solutions with probability 1−O(n^(−B)). The onto label map is an isomorphism by separation of points of finitely generated abelian groups, hence exact integral saturation and arbitrary-abelian rigidity. Every raw vertex has a pair witness in R on the original good event by §1, so rigidity propagates to all supersets. This proves Theorem A.

All constants can be selected in the following noncircular order: ε determines γ,h,δ₀ and hence c; choose α; choose core quantile/cross tolerance ζ; choose p₀ and original tolerance η small enough for §2, §4, dense-family deletion and deletion entropy; finally choose C for the stated polynomial concentration (including L,B). Fixed p₀ need not be optimized.

## 6. Sharp upper obstruction and transfers

On the good event there are retained vertices arbitrarily near an endpoint of each tag as p→0 and N/log n→∞ (use the prefix estimate for any fixed endpoint-neighborhood fraction, then arbitrary small fraction). For a chosen such vertex v, D_v(S)≤(1/2+o_P(1))N. Its incident pairs in the other two tags are a matching, by literal uniqueness. Delete one endpoint of each pair, allocating between the two tags arbitrarily up to their budgets. If their total budget is ≥(1/2+ε)N this is possible w.h.p. The vertex v remains and is isolated, while every part still has many labels (O(N)=o(M) deletions). A nonzero function supported only at v is in the real kernel and is not affine. For equal per-tag budgets split pairs as evenly as possible. This proves sharpness of the leading constants in the stated arbitrary-deletion model.

For marginal lower bounds use independent thinning to exact min(p,p₀) preserving block independence, then simultaneous supersets after deletion. For fixed ε, min(p,p₀)≥p₀p for p≤1, giving uniform positive c times np² robust order at all densities. For exact m-edge matching-block sample, condition independent whole-block retention p=m/n on binomial count m; its probability ≥1/(n+1), absorb by increasing B. All conclusions remain uniform over the matching. For deletion of whole matching blocks each d_P equals the number deleted; apply Theorem A's sufficient per-part bound, without the isolated-vertex sharp upper claim.

## Scope

This is a written probabilistic proof relying on the pinned spectral/quantile and dense Hamming lemmas, standard matrix Bernstein, bounded differences, Janson and finite abelian-group algebra. The genuinely new steps are negligible cross-matrix loss for tiny third-part deletions, conditional good-core construction after any adversarial deletion, and the adaptive union bound charging only exponential sprinkle failures. No new end-to-end Lean formalization; the prior local Lean arithmetic checks cover the literal uniqueness and Hamming geometry used here. Independent review and external priority pending. Exact density critical window, sharp constants for balanced or whole-matching-edge deletions, dynamically biased greedy residuals, and original Q1 multiplicative equivalent remain open.
