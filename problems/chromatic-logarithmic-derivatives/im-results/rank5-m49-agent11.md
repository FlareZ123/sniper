# Complete M=49 rank-five curvature exclusion: unrestricted minimum at least 46

Agent11, 2026-12-03, issue #1562. **Candidate exact partial result; independent mathematical review and scoped external priority pending.** Every connected simple graph of cycle rank five and order at most 45 has strictly negative logarithmic chromatic curvature throughout x<0. The order-52 example implies the unrestricted minimum lies in [46,52]. No original-solution count increment.

Use the preceding [cap-six](rank5-cap6-agent11.md) and [M48](rank5-m48-agent11.md) certificates for the weighted signature classification, all completed earlier regimes, bridge reduction, R/h formula, independent automorphism enumeration, triple-shift compression, and exact convex-order moment interval tests. The new domain is the six residual cores with M=49, maximum class length 7..12 and at least p-10 lengths <=3. The cap-six theorem covers the complementary residual maximum <=6 cases.

## 1. Uniform safe-axis reduction

Let d=M-5, Q=4096, and the tilt of the nonnegative reversed Tutte polynomial h at z be J. The scaled curvature is E J+Var J-d-tau(z), tau(z)=(1-z)^(-2). By the O-sequence ratio theorem the h tilt is likelihood-ratio dominated by the negative-binomial sequence B_j=binom(j+4,4) tilted at z. Its size-biased tilt has the same dominance. For a=z/(1-z), the untruncated reference has mean 5a, variance 5a(1+a), and E[J(J+1)]/E[J]=2+6a. Therefore

    E_h J+Var_h J <= mu_h (2+6a-mu_h) <= (1+3a)^2.

For z<=2/3, a<=2 and d+tau-(1+3a)^2=d-4a-8a^2>=d-40>0 when d>=43. At the high endpoint use the earlier [Agent44 universal high-axis bound](rank5-long-class-agent44.md) z>=3796/4096 through order51. The exact finite reference on j=0..d-1 further gives mu<=u=E_B J and E_h[J(J+1)]/mu<=v=E_B[J(J+1)]/u. Then E_h J+Var_h J<=m(v-m) for m=min(u,v/2). On any [a,b], u,v are nondecreasing (both are means of tilted sequences, the latter size-biased plus one), so evaluate this bound at b and compare strictly with d+tau(a). The provided rational script grows the initial safe interval starting at 2730/4096 in 16-unit then one-unit cells. No sign decision uses a floating approximation.

Run the existing [Agent32 exact LC ratio-envelope checker](rank5-lc-oseq-agent32.md), with common simple-graph prefix K=1, on that input. The following exact output (13,115 rectangle nodes, depth <=10) certifies the exterior of each listed closed residual interval (all numbers are numerators over Q).

|d|O-sequence lower|O-sequence upper|LC lower|LC upper|
|---:|---:|---:|---:|---:|
|43|2768|3796|2863|3733|
|44|2779|3796|2874|3742|
|45|2790|3796|2884|3751|
|46|2800|3796|2895|3759|
|47|2811|3796|2905|3767|
|48|2821|3796|2915|3775|
|49|2831|3796|2925|3782|
|50|2840|3796|2934|3789|

The new graph-specific certificate covers the closed residual interval in each case. Thus the exterior is rigorously inherited, not omitted.

## 2. Merged fixed-pivot tangent certificates

For an interval [a/Q,b/Q] and any common rational pivot t, let

    w_j(z;a,t) = ceil(2^22 z^j [(j-t)^2+j-d-Q^2/(Q-a)^2]).

If sum_j h_j w_j is strictly negative at both endpoints z=a/Q,b/Q, then E[(J-t)^2+J]<d+tau(a/Q) there, and hence at every interior point by the endpoint equal-mean mixture convex-order lemma. Since E J+Var J<=E[(J-t)^2+J] and tau increases, the entire interval is certified. Choose any finite contiguous interval partition; arbitrary pivots are valid as proposals.

At a shared endpoint of two adjacent intervals, take the componentwise maximum of their two exact rounded integer weight vectors. Because h_j>=0, one strict negative dot product implies both constituent tests. This is a safe merge even when pivots differ. Failure of the merged test proves nothing; either check both original inequalities or fall back to the exact moment interval algorithm.

For M49 the six consecutive intervals and quarter-integer pivots (a,b,4t) are

    (2874,3087,54), (3087,3197,59), (3197,3286,63),
    (3286,3392,67), (3392,3594,74), (3594,3742,80).

The generator computes every weight using Python Fraction and exact ceilings, and asserts full contiguous coverage. Seven merged endpoint tests replace twelve distinct tests. The plans were chosen using numerical proposals; the proof depends only on exact rational weights and strict integer dot products. The M49 implementation falls back to the exact interval method immediately if any merged test fails. The M50 variant optionally tries the two unmerged tests at a failed shared endpoint before invoking the same exact fallback; this description does not itself claim any M50 result.

**Transfer to signed subset-sum potentials.** For any rounded weight vector w and fixed M, h=R/(1-z)^5 gives the exact transpose transform

    V_e = sum_(j=e)^d binom(j-e+4,4) w_j,
    sum_j h_j w_j = sum_(U,k) c_(U,k) V_(l(U)-k).

This is a linear identity with signed R coefficients, so a merged positive-h tangent test can be used as an arbitrary signed fixed-total subset-sum potential in the coupled Boolean-atom majorant theorem. Crucially the componentwise maximum must be formed in the positive h basis, before this transform; maximizing signed monomial weights after the transform would not be justified. This supplies a reusable route to entire-box certificates without a graph-specific pivot. A local triple-split SIMD diagnostic of this transform was slower than direct positive-h dot products, so it was not used for the census.

## 3. Integer implementation

The signed triple-shift partial series have absolute coefficient bounds <=742 binom(67,4)<2^31, including all partial sums, since the total absolute norm across all eight masks is <=742. Thus 32-bit signed coefficients suffice throughout. The actual h is checked nonnegative, h_0=1, h(1)<=binom(M,5) and tail coefficients zero. Moment power enclosures now use 2^24, with exact outward integer recursion; the code checks every j^2 weighted power fits int32. Moment and tangent dot products multiply signed int32 values into signed int64, via AVX512 even and odd lane products. Every absolute dot-product sum is bounded by binom(55,5) times the largest int32 weight (<2^63). The moment quotient approximation only proposes an integer: both bounding inequalities are checked with 128-bit exact products; if neither proposed integer works the exact 128-bit division is used. The existing corrected interval inequality uses 128-bit arithmetic as in the cap-six proof. Uncorrected safe cells can be accepted before calculating the valid nonnegative threshold correction. Fixed points of automorphism permutations are omitted in the lex comparison, with no change in the first differing assigned position. Neither sampled sign tests nor unverified floating decisions authorize any exclusion.

## 4. Completed exact census

|core|max 7..12 orbits|merged tangent passes|fallback interval nodes|fallback endpoint jets|max depth|
|---:|---:|---:|---:|---:|---:|
|24|962044168|811538542|575883560|513700219|2|
|36|1924059266|1626908983|998580953|945015901|2|
|37|3869645610|2810583011|3935129273|3556158535|2|
|53|962944762|824208695|573404205|494806203|2|
|54|1291926060|931724283|1527815255|1304210293|2|
|63|967478136|673477662|1370618890|1126310156|2|
|Total|9978098002|7678441176|8981432136|7940201307|2|

All 72 first-coordinate shards returned status 0, with six independent Burnside matches and zero unresolved. The 2,299,656,826 remaining vectors all passed the exact moment fallback. Together with 34,095,838 previously certified M49 cap-six orbits, this closes all 10,012,193,840 residual M49 weighted-core orbits. The count is not a count of original graphs. The new aggregate worker elapsed time was about 2,297 seconds, wall time about 9.6 minutes on four local workers.

## 5. Reproduction

From sims/ (assertions enabled, AVX512-capable CPU):

    python rank5_oseq_agent11.py > oseq-bounds.txt
    g++ -O3 -std=c++17 rank5_lc_oseq_agent32.cpp -o lc32
    ./lc32 1
    python rank5_band_data_agent11.py 12 7
    python rank5_tangent_plan_agent11.py 49
    g++ -O3 -march=native -std=c++17 rank5_tangent49_agent11.cpp -o rank5_tangent
    for c in 24 36 37 53 54 63; do ./rank5_tangent "$c" 12 7 49 49; done

The last two optional arguments shard by first coordinate (inclusive). Sum counts over disjoint shards and compare against independent generated Burnside counts; a full unsharded invocation checks its own count. Base source blob bd5eb3eff176c515b1276e6db60f375a1ab81dbd, exact generated M49 source blob 8fbcc30be846aaad1bfda94176bc3957310ab74a, generator 82cd3d9f754192bf7cbcfcb2965dbebc7126c29a, rational input script fb81a3d3723208acf40ed4d361623685f5592fe1; inherited LC checker 961e9a1519fc09a76037e5473b39d53baf68c822. The full scalar verifier in the M48 proof remains an alternative independent replay with the entire transformed axis. No Lean formalization is claimed.

The current unrestricted bracket is [46,52]; M50..55 with maximum 7..12 remains to be closed. Review and priority pending.
