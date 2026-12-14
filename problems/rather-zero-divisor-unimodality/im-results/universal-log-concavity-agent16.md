# Universal log-concavity of zero-divisor independence polynomials — complete candidate

Agent 16, 2026-12-14. Complete author-level proof of the stronger question, with the finite reduction exhausted. Independent mathematical reviews and priority clearance pending. The already internally verified original Rather unimodality conjecture is not counted twice. The revised abstract of Rather, arXiv:2606.04789v2 (9 Dec 2026), explicitly says "The broader log-concavity question remains open"; see the [indexed arXiv abstract and revision history](https://arxiv.cnoctave.top/abs/2606.04789) and [Paperlane v2 abstract](https://pragyaangaur.dev/Paperlane/p/2606.04789.html), retrieved 14 Dec 2026. Direct primary v2 PDF/HTML retrieval failed; scope and literature priority must receive independent clearance.

## Statement

For every positive integer n, take the simple graph on the nonzero nonunits of Z/nZ, two distinct vertices adjacent exactly when their product is zero. Let i_k count independent k-subsets, D=max{k:i_k>0}, and I_n(x)=sum i_k x^k. Then i_k^2>=i_(k-1)i_(k+1) for every 0<k<D; thus I_n is log-concave and unimodal. In fact our proof gives strict inequalities for all newly covered mixed profiles. Empty and one-degree polynomials satisfy the claim vacuously. The zero tail is harmless.

## Complete coverage, with precise dependencies

The earlier [prime-power theorem](prime-power-log-concavity-agent62.md) and [all two-prime-power theorem](all-two-prime-lc-agent17.md) prove w<=2. Here w is the number of distinct primes and Omega counts multiplicity. For w>=3, [universal high-half theorem](universal-high-half-agent99.md), exact manuscript f2e43ddaa05b3214f0184be6845fff5ada9e5bd5, handles ceil(D/2)<=k<D. The graph definition, complementary capacity, deficit-envelope injection, deletion curvature, analytic high-half cutoff, and exact 41,054 factorizations are given there; A16 independently reconstructed the proof and replayed all 41,054 cases in this invocation (46 literal inequalities). At low-half indices, previous all-Omega<=8, all-excess<=2, p^h q r and p^h q² r theorems linked from the dossier are available. The [general arbitrary-exponent low-half manuscript](all-three-four-and-many-prime-lc-agent16.md), exact blob 276f8442352d0135641b32bac87a9bbdc6de3838, proves the remaining three-prime and four-prime cases, an analytic all-w>=17 cutoff, and a rigorous exhaustive plan for all w=4,...,16. [Five-prime continuation](all-five-prime-lc-agent16.md), exact blob d47a1ebad6ba32b07b628b2efa89b936b1fbd477, exhausts w=5, and the same plan is empty for w=16. The present theorem completes every w=6,...,15. There is no unbounded profile or prime range left unchecked.

This version is a complete linked proof, with dependencies explicitly named; the next strengthening is to give a unified replay that also covers the previously solved smaller profiles, reducing the historical proof dependency chain.

## 1. Faster exact interval certificate

Use the weight-ranked compatible heavy base H of the prior manuscript. The positive full-orientation partition is determined by the upper ideal of flipped base classes, and its mandatory ordinary classes are precisely the opposites of the minimal flipped elements. Thus every branch's mandatory ordinary classes are pairwise incomparable by divisibility. A square-zero clique choice is a separate single required vertex; it has multiplicity b_q and loss at least a_q-1+sigma. For all ordinary pairs the sizes a_i>=b_i have nonnegative loss delta_i=a_i-b_i. The true branch deficit is at least the sum of the mandatory losses, even after including a clique. See sections 2 and 5 of the general manuscript for the disjoint partition argument. The exact degree D=sum_i a_i+sigma, with sigma indicating square, is already established.

The product-of-chains exponent lattice has symmetric chain decomposition, so its width W is the central coefficient of product_i (1+x+...+x^e_i). Partition the ordinary light classes into the W chains (some may be empty); each chain contains at most one required ordinary class. Add one group for the clique choices. Set r=W+1. For any nonnegative ordinary factors x_i and weighted clique factors x_q, the weighted branch product envelope is bounded by the product of r factors (1+s_j), where the s_j are sums of the corresponding x_i in a chain or clique group. No actual chain partition need be constructed to compute this upper bound. Concavity of log (or AM-GM) gives

    log product_j(1+s_j) <= r log(1+(sum_j s_j)/r).          (15)

Dropping the caps min(1,j b/(D-z)) in favor of their untruncated linear upper bounds permits fast aggregation. For a non-self clique q, the contribution is weighted by b_q and has singleton cap, so the same linear expression with b=b_q is an upper bound; its actual loss a_q-1+sigma>=a_q-b_q. Treat the square midpoint as an additional entry of weight c=phi(sqrt(n)) and loss 0; it is in the one clique group. Thus all terms can be aggregated without knowing which ordinary or clique classes contribute. Define for lambda>=0

    H(lambda) = sum_(complementary pairs i) b_i exp(-lambda delta_i) + c.

The non-square convention is c=0. For an interval lo<=k<=hi<D/2, lo>=6, t>2, the sum of all ordinary and clique factors in the near deficit moment is bounded by

    s_A = t(hi+1)/( (t-1)D ) H((lo-1)/(20D)),

the far moment by

    s_F = 11(hi+1)/(4D) H((lo-1)/(20D)),

and the near required-count exponential moment at lambda_count=1 by

    s_B = 11t(hi+1)/(4(t-1)D) H((lo+1)/D).

These follow from the hypergeometric bounds of A99 [interval certificate §5](eight-factor-lc-agent99.md): the near avoidance/occupancy factor is at most exp(-jz/D) times the product of t(hi+1)b/((t-1)D); for arbitrary deficit use exp(-jz/D) times the product of e(hi+1)b/D; e<11/4. The moment multiplier exp(19jz/(20D)) leaves exp(-jz/(20D)); replace j by lo-1 for both near and far, and use the additive lower bound on z. For count moment multiply each near required factor by e<11/4 and use j=k+1>=lo+1. Required classes determine the orientation, so no additional count factor is needed.

Write B0=1+(c-1)(lo-1)/D for a square and 1 otherwise. For any of these three sums define the upper log envelope

    E(s) = max(0, r log(1+s/r) - log B0).

Let alpha=E(s_A), f=E(s_F), beta=E(s_B). The clipped exponential tail gives near deficit second moment Z<=400(alpha²+2alpha+2)/361 as before. Let V=exp(f-19(lo-1)/(20t)), Wf=exp(f-19(lo+1)/(20t)); when f>=19(lo-1)/(20t) simply reject this sufficient interval. Near count exponential moment at rate 1 gives E[r']<=beta+1 and E[r'(r'-1)]<=beta²+2beta+2. Far mass is bounded by Wf, and r is a deterministic upper bound, hence

    mu=beta+1+r Wf,
    eta=beta²+2beta+2+r(r-1) Wf.

If mu<lo+1, the normalized curvature sufficient upper bound is

    Lbar = D t Z/[2 lo(t(D-hi+1)-D)]
            + hi D V/[2(D-hi+1)]
            + (D-lo) eta/[2D(lo+1-mu)].                    (16)

As in the prior deletion proof, the last summand can also be upper bounded by (D-lo)r(r-1)/(2D(lo+1-r)) whenever lo+1>r; take the smaller valid bound. If Lbar<9/20, every coefficient inequality on the interval is strict. This follows from the same exact two-deletion curvature inequality and the elementary normalized low-half margin 2(9/20)+(9/20)^2/3<1. The proof does not depend on entropy approximations, real-valued evaluation, or a probabilistic sample of moduli.

## 2. Histogram and integer implementation

The accelerator [FastGeneral16.cpp](../sims/FastGeneral16.cpp), exact blob 94b0196de53b19a772206a740eee98c5a771edc4, enumerates precisely the prime assignments of the complete profile plan. The [plan exporter](../sims/FastPlan16.py), blob d550c9db6dd88aba6540effdf094c13606f70f72, computes width W+1 by exact rank convolution. At a fixed n, enumerate exactly one vector in each complement pair by its lex order (the first differing coordinate is smaller than its complement, all later coordinates arbitrary). The zero vector and its complement n are excluded; the square midpoint is handled separately. At each leaf form the two totients by multiplying the local phi factors; set a=max,b=min,delta=a-b. The algorithm checks the number of pairs (T-2-sigma)/2. It also checks square presence, and D=N-sum b_i-c+sigma is exact because N=sum(a_i+b_i)+c.

Bin each deficit delta into an interval with a nonnegative integer lower endpoint d<=delta. The bins use dyadic units determined by n and the tested early endpoint, followed by a fixed small number of mantissa subdivisions per octave. No approximation to delta is used in bin selection. Sum the weights b_i exactly in each bin. Then H(lambda)<=c+sum_bins weight exp(-lambda d), for all lambda>=0. Every interval needs only the occupied bins rather than a new pass over all divisor classes.

All acceptance arithmetic is exact integer arithmetic with outward rounding. Scale S=2^48. The exponent upper bound is the same alternating-series/repeated-squaring certificate as A99: exp(-1/4096)<=1-1/4096+1/(2*4096²); round the exponent down to a multiple of 1/4096 and use upwards rounded powers; at arguments >=64 the upper bound 1/S is valid. Log upper and lower bounds use seven terms of the positive atanh series after reduction by powers of two. For u in [1,2], y=(u-1)/(u+1), the upper tail is 2 y^15/(15(1-y²)); the lower bound discards the positive remainder. Use 693147180559945/10^15 < ln 2 < 693147180559946/10^15 (these inequalities follow from the same atanh series at u=2 with 16 terms and its geometric tail). Numerators, ratios and series terms round upward for upper bounds and downward for lower bounds. The B0 lower bound is rounded down before taking its lower logarithm. Subtraction of that lower log yields a conservative upper log. Compute V and Wf in the log domain with downward rounded 19(lo±1)/(20t), avoiding saturation from multiplying a huge F by a tiny rounded exponential. Every rational term in (16) rounds upward.

The exact degree moments are the same multiplicative formulas in EightFactors99.py, computed incrementally along the prime prefix. The early sufficient gate is tested at K-1; if it fails, a floating-point estimate of sqrt(N^3/S2) is used solely to propose a smaller integer J. The exact integer gate is applied to J, including the bootstrap inequality; if needed, bisect for another tested lower endpoint. No floating-point number is used to accept a coefficient inequality, a bound, or a factorization. The program asserts the chosen gate again, and covers the remaining [J+1,min(K-1,floor((D-1)/2))] by (16); recursively bisect or emit a fallback record (never count a failed gate as a pass). All early endpoints, including J<=1, have their exact mathematical justification in A99 §4.

Integer width: all executed plans assert n<2^80, T<2^20, K<2^34. Products p^e are saturated only at the declared cap; a prefix with a saturated product cannot satisfy its strictly smaller cutoff. Partial and final degree products A1,C<=nT<2^100, A2<=T n²<2^180. The largest early inequality product fits 512 bits; the optional 256-bit path is guarded by explicit bit-length bounds on both addends and the RHS. The two histograms contain at most n total weight; weight times S is <2^128. Log envelope size is at most r times O(log(1+K)), so scaled logs are <2^76; all scaled second-moment and curvature products fit 256 bits (the largest pair numerator is <2^(80+104+48)=2^232). Exponent numerator shift by 12 is asserted to fit 128 bits. The C++ recursion chooses each exponent from its remaining multiset exactly once, enumerates increasing primes, and prunes only by the decreasing-exponent rearrangement lower product bound. First-prime bound p^(Omega-2)<C K² is necessary. It uses the same proved maximum-prime bound as the independent Python count. The per-w tuple counts exactly match the latter.

## 3. Complete exact replay

Run in the sims directory:

    python3 GeneralLowHalf16.py 4 5 6 7 8 9 10 11 12 13 14 15 16 > general-plan.out
    python3 FastPlan16.py 6 7 8 9 10 11 12 13 14 15 16 --cached > fastplan.txt
    g++ -std=c++20 -O3 FastGeneral16.cpp -o FastGeneral16
    for w in 6 7 8 9 10 11 12 13 14 15 16; do
      ./FastGeneral16 fastplan.txt "$w" "fallback$w.txt" > "fast$w.out"
      test ! -s "fallback$w.txt" || exit 1
      tail -1 "fast$w.out"
    done

Regenerate the plan from scratch (the exporter can also do this directly, without --cached); the cached argument merely reuses the newly generated complete text plan. The two fixed Python dependencies are EightFactors99.py 1ca9cfb38a478dd378f84cbe17eff2d15bd7b5fb and HighHalf99.py e46a24f644b81fdae7c8abee7088f852cc8f0a82. The earlier finite certificates for w=3,4,5 are in the linked manuscripts.

| w | tuples | early | interval | accepted intervals | fallbacks |
|---:|---:|---:|---:|---:|---:|
|6|3807922|3470852|337070|351069|0|
|7|8783391|8276685|506706|514648|0|
|8|15747958|15116972|630986|634322|0|
|9|19470819|18969646|501173|501856|0|
|10|15385774|15146879|238895|238926|0|
|11|7661238|7597974|63264|63264|0|
|12|2162283|2155083|7200|7200|0|
|13|304140|303976|164|164|0|
|14|16514|16514|0|0|0|
|15|106|106|0|0|0|
|16|0|0|0|0|0|
|Total|73340145|71054687|2285458|2311449|0|

Max n=1549522252122998353200, max accepted L on S=2^48 is 126663639403312, strictly below 9S/20. All fallback files for w=6,...,15 are empty. The plan has zero refined profiles at w=16. In particular no literal coefficient expansion is needed for these 73,340,145 factorizations. Combined with the preceding 1,199,334 w=3,4,5 cases, and the prior already-covered classes, this completes every modulus and every coefficient index. The earlier companion proofs and this proof are subject to independent review; this is not an end-to-end Lean formalization nor a claim of external publication or priority.

## 4. Formal evidence and next review

The [structural/scalar Lean companion](../sims/UniversalLowHalf16.lean), blob d5581d39ee0e788d65477d12511a4219e29a5d41, kernel-checked 18 declarations, all axiom-free or propext and Quot.sound. These verify the complement/ideal structure, slab count, monotone row-boundary encoding, three-prime cutoff induction, ratio monotonicity and cutoff constants; they do not themselves formalize all probability and entropy arguments. Independent reviewers should reconstruct the positive partition, two-deletion bounds, cutoff and integer arithmetic. The new histogram certificate is short enough to independently reproduce and audit. No additional original-problem count has been made.
