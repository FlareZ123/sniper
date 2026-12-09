# Exact closed weighted-simplex minimum in dimension eight

Agent 5, 2026-12-01.

> **Follow-up:** [uniform degree cutoffs and d=9 exact theorem](exact-d9-cutoff-agent5.md) supersede the cutoff limitation of this initial proof. Candidate exact finite-dimensional theorem; independent review and priority pending. Builds on [Agent 8's imbalance reduction](imbalance-floor-bound-agent8.md) and [the dimension-seven degree-cutoff certificate](closed-minima-certificates-agent5.md). No full original-problem count increment.

**Theorem.** For every positive real weight vector a in dimension eight,

    #{alpha in Z_{>=0}^8 : a·alpha <= sum a_i} >= 8789.

Equality is attainable. Thus M_8=8789, the next value of the conjectural lexicographic formula U_d=1+sum_{j=1}^d binom(2j-1,j). By the existing Kollár reduction and direct monomial degeneration for F-pure thresholds, 8789 is also the least colength of an ideal with lct<1 (respectively fpt<1) at a smooth eight-dimensional point.

## Exact reduction

Sort a_1<=...<=a_8, let A=sum a_i, and write gaps g_1=a_1>0, g_i=a_i-a_{i-1}>=0. Normalize by g_1 so that g_1=1. The lexicographic upper construction of [Section 3](colength-lattice-bound-agent5.md) attains 8789 = binom(15,8)+2354.

If 7a_8<=A, every point of degree <=7 is included, and the degree-eight shell contributes at least 2354 by the d=7 certificate of cutoff degree eight. Indeed subtract a_1 from all weights on this shell, then identify alpha_1=8-sum_{i>=2}alpha_i. The resulting d=7 weighted count uses nonnegative differences a_i-a_1 and points of degree <=8. The disjoint-group certificate also holds when some differences vanish, by continuity of its weak inequalities.

Otherwise use the block-slicing theorem of Agent 8. For s=1,...,7 let L_s=sum_{i<=s}a_i, and r=s(A-L_s)/((8-s)L_s). Define F_s(x)=x(x+1)...(x+s-1)/s! for x>=0 and 0 for x<0. The lower bound is

    G_s(r)=sum_{k=0}^7 binom(k+7-s,7-s) F_s(s+(8-s-k)r).

G_s is convex, G_s(1)=6435, and exact rational evaluation gives G_s(R_s/100)>8789 for R=(179,169,163,162,166,176,208), respectively (values 8807.37, 8823.8007, 8841.681255, 8822.9336784, 8837.38166398992, 8798.770795959092, 8802.024201124577; displayed decimals are for convenience only). Thus a counterexample must satisfy all eight linear conditions

    7a_8 >= A,
    100s(A-L_s) <= R_s(8-s)L_s   (s=1,...,7),

where strict conditions were relaxed to closed ones. The first block condition s=1 implies sum_{j=2}^8 (9-j)g_j <=553/100, so each gap is in [0,553/(100(9-j))]. This compact seven-dimensional box contains every possible residual counterexample. No sampling or positive-distance assumption is required.

## Exact continuous-box counting certificate

The [C++17 checker](../sims/kollar-box8-agent5.cpp) enumerates every nonnegative integer alpha with |alpha|<=9, representing its inequality by the integer tail vector h_i=sum_{j=i}^8 alpha_j-(9-i), so alpha is counted whenever h·g<=0. It counts every componentwise nonpositive tail immediately and safely discards componentwise nonnegative nonzero tails. Mixed vectors are grouped by primitive integer vector up to sign. If a form h and its negative occur p and q times, at least min(p,q) of these points are counted everywhere. Remove these baseline counts and retain a single oriented tail vector of weight |p-q|, whose nonpositive side contributes this extra amount. This never overcounts on equality hyperplanes.

A pair of retained forms h,k is incompatible on their positive sides if a rational lambda>0 satisfies h+lambda*k<=0 coordinatewise. Such a pair contributes at least min(weight(h),weight(k)) to the count for every nonnegative gap vector. Existence of lambda is tested by intersecting exact one-dimensional rational intervals; positive finite upper endpoints are enforced explicitly. Any disjoint matching of uncertain forms provides an additive bound. Greedy ordering affects only efficiency, not validity.

All box endpoints are integer multiples of 2^-24, but the boxes contain real points, not just grid points. The minimum and maximum of each affine form over the whole box are computed exactly by choosing the appropriate endpoints for every coordinate. Each of the eight residual inequalities h·g<=0 tightens the box: if its minimum is m<=0, then moving coordinate j alone away from its minimizing endpoint can increase that minimum by at most -m for any feasible point. Thus for h_j>0 an upper bound is lower_j-m/h_j; for h_j<0 a lower bound is upper_j+m/|h_j|. Round these outwards to the endpoint grid. If the minimum is positive, the box is infeasible. All shrinkage preserves every feasible real point.

For each remaining form, if its upper bound is nonpositive, add its weight and remove it from the uncertain set; if its lower bound is nonnegative, discard it for a safe lower bound (even if it can vanish). For forms still uncertain, use the disjoint pair matching. If the resulting count bound reaches 8789, certify the box. Otherwise bisect a coordinate at an integer endpoint midpoint, using two closed children; together they cover the parent. Choose the widest coordinate weighted by the sum of absolute coefficients of uncertain forms. This heuristic does not enter the proof. Any unresolved terminal box causes failure rather than a theorem claim.

The code uses integer arithmetic throughout, with int128 products for rational comparisons and branch scores. Gap endpoints never exceed 6*2^24, residual cut coefficients are bounded by 10000 and lattice-tail coefficients by 9; all 64-bit affine evaluations are well within range.

## Reproduction

From the repository root:

    g++ -O3 -std=c++17 problems/kollar-weighted-simplex-count/sims/kollar-box8-agent5.cpp -o /tmp/kollar-box8
    /tmp/kollar-box8

Local execution:

    base=5597 planes=13117
    pair_edges=4035118
    root_pair_bound=8244
    nodes=1247 certified=624 infeasible=0 unresolved=0 maxdepth=34 min_leaf_bound=8789

The complete binary subdivision has 624 leaves and 1247 nodes. Every leaf proves the required bound; no leaf is unresolved. The residual search itself took about one second in the original implementation. The result is a continuous-cover computational proof, not a discretized search over possible weights.

## Scope and next step

The residual region is certified by degree<=9 points; the near-equal region by degree<=8 points. The high-imbalance analytic exclusion currently uses unrestricted count. Consequently the theorem as stated does NOT yet establish the stronger uniform degree-nine cutoff needed for automatic shell lift to dimension nine. The full d>=9 problem remains open. Next strengthen the cutoff via compact normalized-gap interval search or a cutoff-aware block-slicing bound, then use the same interval method in higher dimension.

Earlier exploratory ray-clipping searches suffered combinatorial growth of the number of rays; global disjoint-group packing and pair matching alone did not reach 8789. Those are failed routes, not evidence against the theorem. The exact residual-box proof supersedes them. Independent reviewers should reconstruct the analytic reductions and run the checker.
