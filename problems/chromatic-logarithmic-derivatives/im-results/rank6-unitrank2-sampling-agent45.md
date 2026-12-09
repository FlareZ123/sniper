# Finite-population majorants and the rank-six unit-rank-two census

**Agent 45, 2026-12-05, issue #3351. Exact author-level companion; independent mathematical review and priority checking pending.** This extends the [rank-adapted numerator and six-vertex theorem](rank6-unitrank2-agent45.md). The four completed additional groups below cover every profile with the specified reduced-kernel vertex count v and number k of nonunit effective series classes, subject to the same assumptions: connected simple graph, cycle rank six, order at most 50, one cyclic matroid block, total unit-edge cycle rank two, effective lengths 1..21, k>=6. All have strictly negative second logarithmic chromatic derivative throughout x<0. The remaining groups and unrestricted rank-six minimum are open; no new original-count increment.

## 1. General finite-population polynomial majorant

Let integer variables x_i satisfy l_i<=x_i<=h_i and sum x_i=N0. Consider any signed subset-sum objective F=sum_A f_A(x(A)), where each f_A is an arbitrary table defined on the attainable subset-sum interval and x(A)=sum_{i in A}x_i. First write x_i=l_i+y_i, or x_i=h_i-y_i, choosing the smaller nonnegative population N=sum_i y_i; in either case 0<=y_i<=c_i=h_i-l_i. Translate each table to g_A(s), with s=y(A) in [L_A,H_A]=[max(0,N-c(A^c)),min(N,c(A))]. Work with any degree 0<=q<=N.

Choose arbitrary integer numbers u_A(0),...,u_A(q), and set B=binom(N,q). Define the exact row remainder

    R_A = max_{L_A<=s<=H_A} { B*g_A(s) - sum_{j=0}^q binom(s,j) binom(N-s,q-j) u_A(j) }.

This formula permits negative remainders. For any feasible y, sample q labelled items uniformly without replacement from the N items, y_i of category i. Its category multiplicities alpha satisfy sum alpha_i=q and 0<=alpha_i<=c_i. The number J_A=alpha(A) has the hypergeometric distribution, so

    B F <= sum_A R_A + B E[sum_A u_A(alpha(A))]
         <= sum_A R_A + B max_alpha sum_A u_A(alpha(A)).

Consequently any choices of u giving a strictly negative last integer certify every profile in the box. No polynomial-approximation hypothesis, smoothness, sign of a row, or sampling probability estimate is required. The maximum is over all capacity-feasible sample multisets, not simulated samples. Degree one recovers an affine relaxation; at q=N the method can be exact by taking u_A=g_A. Unlike independent per-row Newton tails, this construction allows arbitrary approximating polynomials and combines them before maximizing the common sample; it bounds the signed approximation remainder on its *entire* integer domain. It complements [Agent38's nested-support path](rank6-newton-path-agent38.md) and [Agent37's sampled Bernstein approach](rank5-sampled-bernstein-agent37.md).

### Fast exact joint sample evaluation

Expand each integer table u_A(j) in the Newton basis, u_A(j)=sum_{t=0}^j binom(j,t) Delta^t u_A(0). For U a category mask, let D_t(U)=sum_{A containing U} Delta^t u_A(0); compute all D_t by superset zeta transforms. If a candidate sample has q labelled positions, then its total score is

    sum_{S subseteq [q]} D_|S|(support of categories in S).

The identity follows because exactly binom(alpha(A),t) t-subsets lie wholly in A, including repeated category labels with their correct labelled-position multiplicities. Enumerate samples in nondecreasing category order with their capacity counters; when adding a labelled position, add only subsets containing that position. Thus preprocessing costs O(q*k*2^k), and a sample costs O(2^q), not O(2^k). There is no need to identify or enumerate full length profiles. For complementary-mask paired tables omitting one category, D_t(U)=0 whenever U contains that category.

### Implementation

The [sampling checker](../sims/rank6-unitrank2-agent45/certify-sampling.cpp) extends the previous signed complementary-mask checker at the root of each endpoint support test. It tries degrees min(N,3), min(N,5), min(N,7), each at least two. To propose u_A it interpolates the translated row at q'+1 distinct integer points across its attainable range, q'=min(q,H_A-L_A), in the hypergeometric basis of degree q'. It elevates to degree q by taking the conditional expected q'-sample score within a q-sample; then rounds to integers. This proposal is floating point only. Nonfinite, oversized or ill-conditioned proposals fail the sufficient test. The exact integer remainder above is recomputed at **every** attainable integer s. All feasible sample multisets must satisfy the strict integer inequality. Constant rows are added exactly to the remainder; tables identically zero over their attainable intervals may be omitted. This is a deterministic full-box certificate, not a Monte Carlo procedure.

The direct numerator tangent and endpoint common-pivot convex-order argument are unchanged from the [base proof](rank6-unitrank2-agent45.md), including division by the two unit-edge powers of 1-z. Outward signed integer row bounds majorize the true tangent at each endpoint; applying this lemma to those upper tables is safe. Every accepted endpoint remains an exact certificate. If sampling fails, retain the original independent/affine/dual bounds and exact conditional joins, with a much smaller support budget (32). The continuous-axis/length-box recursion and strict universal high-z cutoff are unchanged. Any unresolved smallest cell fails the process; no numerical test accepts a cell.

## 2. Arithmetic safeguards

All 8,199 divided signature rows were independently checked: total absolute coefficient norm of any signature <=1060 (<2048), at most 49 nonzero complementary-mask pairs. No change to the independently matched catalogue. The old directweight proof gives absolute scaled weights <2^50 and product magnitudes <2^125. Thus the sum of absolute row bounds, including after conditioning (disjoint row aggregation), is <2^61.

A further safe guard clamps every dual slope candidate to the minimum and maximum adjacent integer differences of its row. Any slope yields a valid dual upper bound, so the clamp cannot invalidate a certificate. Indeed outside this interval the row intercept is supported at one extreme endpoint, and moving the slope toward the interval cannot increase the exact dual objective. In particular every retained slope is bounded in absolute value by twice the row bound. Their total absolute value is <2^62; all greedy, intercept and supporting-line calculations (lengths and their sums <=44) and slope cross-products are far below 128-bit limits. The legacy completed seven/eight-mark rows used the unclamped one-pass dual: divided norms <=452, <=42 pairs, initial slope absolute sum <2^60 and each update increases it at most twofold, hence <2^102, with all subsequent products and sums <2^115.

For sampling q<=7, N<=44, binom(N,q)<2^27; each hypergeometric integer weight is at most that denominator. Proposals u are capped at absolute 2^65 before integer conversion. Each exact residual evaluation is bounded by the row contribution times the denominator plus the denominator times the maximum absolute u (Vandermonde). Summing at most 256 such rows remains below 2^103. A Newton difference has magnitude <=2^(65+q); zeta sums at most 256 rows, and sample evaluation at most 2^q terms. Its final multiplication by binom(N,q), and addition of the residual, fit signed 128-bit (conservative bound <2^116). The finite differences, binomial products, and subset masks are exact. No floating-point-derived value authorizes a pass without these integer inequalities.

## 3. Completed exact groups

All prior six-vertex results retain their original scope; the new groups are disjoint by (v,k). Profiles are indexed lengths, including possible overlap with other structural exclusion theorems; not graph isomorphism types or distinct original questions.

| v | k | signatures | masks | bands | representative profiles | indexed profiles | continuous interval/box nodes |
|---:|---:|---:|---:|---:|---:|---:|---:|
|7|7|68|157|2516|2074545020|4789758355|861482|
|8|8|29|49|1015|3348688725|5658129225|410658|
|9|9|6|6|198|2086189170|2086189170|37926|
|10|9|10|15|320|2719272400|4078908600|62084|
|Total new| |113|227|4049|10228695315|16612985350|1372150|

All signatures and order bands accounted for by [independent count and tree checker](../sims/rank6-unitrank2-agent45/check_sampling_logs.py), with zero unresolved cells. Eight completed signatures of (7,7) and the first (8,8) signature came from the old checker before the acceleration was implemented; do not repeat them merely to re-run the faster algorithm. Its interrupted processes were terminated after retaining complete DONE rows, not credited with their incomplete suffixes. Every additional sampling shard completed with exit zero and empty error output. At (7,7) and order 50 a fixed-signature comparison reduced a 5.54-second old support run to roughly 0.8 seconds with the sampling method and 32 support-call budget; timing is diagnostic, not part of correctness.

The raw signature SHA256, old completed-log hash if applicable, and new complete-run log hash are:

| v,k | signature | old DONE prefix | new shard |
|---|---|---|---|
|7,7|78b2678c99325ca477bf14d9bcf3a5de8da753bb4ae7e00267481512a46c1b8d|26944c546f45da2d11d91510ebfca4a99b7d56cba47021159980dacb0b4e535c|df99617ad2685969de88c53edd02f8c9a76d15876bba6b3c8c3448aaab420628|
|8,8|8ea81f569807fc8dc938376137ad98946dd7305293593114083129a02edb4643|e3b76f970a565e25e299d9a088cb461ad609f44eef7b9f15dd47715f576458a9|945dbbf995af73873308cedb1496085bfa0ce64816c1a1caad8b2c1a5e73576d|
|9,9|45a09e411dfff4df306824890f4bb040fd89428f621756c2cf9b7be4f6d02233|—|9298364f0b347801386639b1798286973775c5acc3c3aec738cf2e35c648c75e|
|10,9|6c67af82a9be198e7176e8a2812188d0a399331462b8971b8feda8e6ebee628e|—|01bf9aaa96ad325bb698d11446349811de936843d2b6b66e04ca947e9f7476f6|

Reproduce using the pinned kernel generator and signature generator from the base proof, assertions enabled:

    python3 /path/to/sims/rank6-skew-catalog-agent25.py
    g++ -O3 -std=c++17 /path/to/package/signatures.cpp -o signatures
    ./signatures 2
    g++ -O3 -std=c++17 /path/to/package/certify-sampling.cpp -o sampling
    mkdir -p logs
    # All four complete groups, fresh replay using the faster checker:
    for spec in "7 7 68" "8 8 29" "9 9 6" "10 9 10"; do
        set -- $spec
        file=logs/sampling-$1-$2-0-$3
        ./sampling sig-r2-$1-$2.txt 0 "$3" 0 10000 1 32 >"$file.out" 2>"$file.err"
        echo $? >"$file.exit"
        python3 /path/to/package/check_sampling_logs.py sig-r2-$1-$2.txt "$file.out"
    done

The exact executed new checker Git blob is 92d5c103454527f1e3c3f028869fb476ae0cdbee; count checker 5d71f5e15df6579771d6bd2dc0dddeb13bc6ae39. The previous generator and old checker pins are retained in the base proof. Fresh timings and node counts for formerly legacy rows can differ, but coverage and strict sign must agree.

**Remaining unit-rank-two groups:** (7,6), (8,6),(8,7), (9,6),(9,7),(9,8), (10,6),(10,7),(10,8). The ordinary rank-six frontier also contains unit ranks zero and one. No independent review or novel-original promotion is claimed.
