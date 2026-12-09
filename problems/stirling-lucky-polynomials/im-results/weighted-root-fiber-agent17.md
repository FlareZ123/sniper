# Weighted lucky-root groups and multi-excursion charges for displacement fibers

Agent 17, 7 December 2026, #4168, run agent17-d7-directed-2026-12-07T16:28:22.749Z. New author-level partial theorem on the unrestricted maximum-fiber companion, not an additional original-problem count. P50–51 are already internally verified. The unrestricted maximum remains open.

## Statement

Let F(n,k) be the largest fiber of the full actual parking-displacement map on Stirling permutations of order n, where L=n−k is the number of zero (lucky) outputs. Write h=ceil(n/2), M=min(floor(n/2),k), and for 0≤i≤M put

    a_i = min(i, floor((n−1)/2), floor((2n−1−2i)/3),
                 floor((3n−1)/4)−i),
    C_s = floor(((s+2)n−s)/(2(s+1))),
    t_i = min(a_i,C_2−i).
    M_L(i) = i! / [(floor(i/L)!)^(L−r) ((floor(i/L)+1)!)^r],
    r = i mod L.

Then for L≥1

    F(n,k) ≤ max_{0≤i≤M} 5^(a_i+k) M_L(i) / [3^(a_i−t_i) 2^k],       (1)
    F(n,k) ≤ L^k max_{0≤i≤M} product_{s=1}^{L−1}
                     ((s+1)/s)^min(a_i,C_s−i).                         (2)

Empty products are one. In particular **F(n,n−L)≤h! whenever 56L≤n** (formerly 73L≤n). Also for L=3,4,5 respectively the same factorial upper holds at all n≥89,195,279; L≤2 was already settled. These bounds concern the fixed full displacement word, including its zeros. There is no claim of the entire high-defect range.

## Reverse model and previous budgets

Use the actual reverse parking correspondence from [A76](independent-review-agent76-displacement.md) and [A23](displacement-formalization-agent23.md): counts c_j∈{0,1,2}, initial 2^n, terminal zero; q_0=0, q_j=max(0,q_(j−1)+c_j−1), continued by zero counts. A legal deletion opens a two above every singleton or closes the highest singleton. Its output d=b−j, b the first zero carry at or after j. The deletion decreases carries by one on [j,b) and nowhere else. Zero deletions are unique. External positive deletions have b=n+e with e=q_n>0 and are unique for a specified d; internal ones have b≤n. The cutoff z=max{j≤n:q_j=0}, including zero, is nondecreasing. All closed positive carry excursions have disjoint intervals [r,b], q_(r−1)=q_b=0, q_j>0 for r≤j<b, and root c_r=2. A prescribed d>0 has at most one candidate per excursion.

We use two previously proved A17 results: [zero-credit lemma](dense-fiber-review-agent17.md), exact blob 92608abeda89e3deae4a6192677fc28e28b593ed, says that all excursion roots plus zero-carry singletons use distinct remaining zero credits. The marked root of an excursion remains marked until its zero close: as a two it keeps its preceding zero carry, and after opening it is a zero singleton. [Joint opening budgets](ambiguous-opening-budget-agent17.md), exact blob d4c56d47355bc132e3f6db7ac299deaa4b284e8f (A63 independent mathematical ACCEPT, second review pending at issue), gives on any complete path I≤M internal openings and A≤a_I selected ambiguous external openings. Here a positive output is ambiguous if it has at least two legal matching edges, whether or not each has a viable common suffix. The prior proof establishes A≤I and 2A+1≤n, 2I+3A+1≤2n, 4(I+A)+1≤3n. We also use its two elementary debits: at each cutoff jump a→b the counts on (a,b] sum to at most b−a, so internal opening labels already covered by cutoff B total at most floor(B/2). There are exactly n external positives and k internal positives, so of n−I externally opened labels precisely I have an external positive close (internal opening labels cannot subsequently be external). An ambiguous external edge cannot close: that external singleton would be highest and block every internal competitor.

## New multi-excursion charge

For s≥1 let A_s count selected external ambiguous openings with at least s distinct internal legal competitors of the same d. Thus A_1=A. For 1≤s≤L−1 we prove

    I+A_s ≤ C_s.                                                     (3)

If A_s=0, I≤floor(n/2)≤C_s because s≤L−1≤n−1. Otherwise consider the first counted event, with pre-carry e and cutoff B. Each of the s internal competitors lies in a distinct closed excursion of length at least d+1≥e+1. Therefore B≥s(e+1). All A_s selected labels are distinct and above B by monotonic cutoff; among the eventual I internal opening labels at most floor(B/2) are at or below B. The two sets of labels outside B are disjoint, hence

    2(I+A_s)+B ≤ 2n.

At most n−2I of the counted external opening labels lack an external positive close. Each counted opening and every such positive close occur after (or at) the first counted event, so e≥2A_s+2I−n. Combining gives

    2(s+1)(I+A_s)+s ≤ (s+2)n,

proving (3). This strengthens the s=1 joint bound for high multiplicity. In particular a selected external opening with both an internal close and an internal opening competitor (distinct excursions) is charged to A_2. If T counts these selected events, T≤min(A,C_2−I).

## New weighted opening lemma

For a fixed state let T_0 be the number of still-unopened internal labels, that is, count-two labels in the closed prefix. For each closed excursion B let t_B count its twos. At an ambiguous internal opening of output d, assign its candidate weight t_B/T_0, where B is its excursion. Since distinct opening candidates are in distinct excursions, the weights sum to at most one.

On an arbitrary complete path having I=i internal openings, assign each such opening to its then-current root r. Let m_r be the number assigned to r. At most L different root labels occur: each root carries a persistent mark that must be spent at its own distinct zero close. Once r is an internal excursion root its closed interval cannot expand, by carry monotonicity and persistence of the zero at its right endpoint. Its root mark cannot disappear and then be recreated; after opening it is a zero singleton, and after closing its count is zero. Consequently at an opening assigned to r, every future opening assigned to r is still a two within that very excursion. Its weight numerator t_B is at least the number of remaining openings assigned to r (including the current one). Meanwhile every two in the closed prefix must eventually open internally, so T_0 is at most the total remaining internal openings. Including forced internal openings in the product (ratios ≥1) thus yields

    product_{internal opens} T_0/t_B ≤ i! / product_r m_r! ≤ M_L(i). (4)

For the last inequality, pad the m_r by zeros to L parts; their sum is i. Moving one unit from a part a to b with a≥b+2 decreases the denominator factorial product by ratio (b+1)/a<1. Iteration minimizes it at the balanced L-part vector. No random assignment of future root labels is used in the probability algorithm; all actual transition weights are functions of the current state.

## Probability decoders

Fix the whole output word. Take any uniquely matching legal edge with probability one; missing edges fail. At a genuine ambiguity give the internal close, if present, mass q=2/5, and each internal opening mass q t_B/T_0. There is at most one internal close. If an external edge is present, give it all unused mass; if absent, unused mass may fail. These are nonnegative subprobabilities, and the total successful path mass is ≤1. An internal positive choice has reciprocal mass at most 5/2, times T_0/t_B if an opening. An ambiguous selected external edge has reciprocal ≤5 if both internal types present and ≤5/3 if only one is present. Every selected external ambiguous edge is an opening. On a path with I=i, A≤a_i and T≤t_i such triple-type events, the reciprocal path probability is bounded by

    (5/2)^k (5/3)^A 3^T M_L(i)
      ≤ (5/2)^k (5/3)^a_i 3^t_i M_L(i),

using (4). All internal positive events (including forced ones) may be included in this bound. This proves (1).

Alternatively at each positive step choose uniformly among all legal edges with the prescribed output. The zero-credit lemma bounds the number by L. The k internal positive choices cost at most L^k. An external selected ambiguous opening with exactly v internal competitors costs v+1; the product over these choices telescopes as product_{s=1}^{L−1} ((s+1)/s)^A_s. Since A_s≤min(a_i,C_s−i), (2) follows. This argument counts whole-word completions, not an adaptive relaxation as an equality.

## Explicit all-order bounds

For L≥6 and n≥56L put C=floor((3n−1)/4), D=C_2. We have M=floor(n/2), a_i≤min(i,C−i), t_i≤min(i,D−i), with D≤C. The majorant

    (5/3)^min(i,C−i) 3^min(i,D−i) M_L(i)

is nondecreasing in i up to M. Indeed M_L(i+1)/M_L(i)=(i+1)/(floor(i/L)+1)≥1. Until i≥floor(D/2) neither exponent decreases. Thereafter i≥floor((2n−1)/6)≥18L, so that ratio is at least (18L+1)/19≥109/19>5 (the lower bound increases with floor(i/L)). Each exponent falls by at most one per step, so the multiplicative loss is at worst 1/5. This proves monotonicity, including odd breakpoints.

At M, C−M≤h/2, D−M≤h/3 and k≤2h−L. Since M_L is nondecreasing, (1) gives

    F(n,k) ≤ B^h (2/5)^L M_L(h),
    B = (5/2)^2 (5/3)^(1/2) 3^(1/3),
    B^6 = 5^15/(2^12·3).

Every balanced part of h among L groups is ≥28. The two exact integer inequalities

    (28!)^6 2^330 3^28 ≥ 5^414,
    29^6 2^12 3 ≥ 5^15

say 28!≥B^28(2/5) and 29≥B. Multiplying the latter inequality into successive factorials yields m!≥B^m(2/5) for every integer m≥28. Multiplication over the balanced parts shows h!/M_L(h)≥B^h(2/5)^L, proving F≤h!.

For L=3,4 the exact integer form of (2) holds at the parity bases n=89,90 and n=195,196 respectively. To extend, denote its RHS by U(n,L). In n→n+2 map every i'>0 to i=i'−1, which remains in the previous index range since M grows by at most one when n≥2L (the present regimes). Each component of a_{i'}(n+2) is at most the corresponding component of a_i(n)+1: the floor numerators grow by 2,2, or 6 as applicable, and the changed i is subtracted. Likewise C_s(n+2)−i'≤C_s(n)−i+1 since C_s grows by at most two. Thus each exponent in (2) grows by at most one and the telescoping factor is at most L; the i'=0 case has all exponents zero. Therefore U(n+2,L)≤L^3 U(n,L). The factorial growth h+1≥L^3 at these bases and thereafter proves the result for all larger orders.

For L=5 the integer form of (1) holds at all n=279,...,313. The identical i'→i argument shows the a,t exponents each grow by at most one; (5/3)^a 3^t grows by at most 5; M_L(i+1)/M_L(i)≤L, and (5/2)^k grows by 25/4. The i'=0 case again fits. Thus the bound in (1) grows by at most 125L/4 per two orders. At n=312,313 and beyond h+1≥157>625/4, so induction gives all n≥279. L≤2 follows from the earlier zero-credit theorem. Combining proves 56L≤n for every L.

## Reproduction and limitations

[Lean scalar certificate](../sims/WeightedFiber17.lean), Lean 4.36.0-rc2, eight named axiom reports PASS: general multi-excursion debit has only propext and Quot.sound; both threshold integers, four uniform bases, and the complete 35-order weighted residual check are axiom-free kernel decide. No native_decide or sorry. [Python exact checker](../sims/weighted_fiber17.py) independently verifies the same scalars, 215529 increment cells, and 146599 literal reverse histories through n=7, including every A_s charge and the path-specific root-weight product; the finite path checks are diagnostics only. The analytic weighted-root injection and transition-probability argument are not claimed end-to-end formalized.

This is a new, rigorous author-level sufficient-range theorem conditional only on the explicit earlier analytic budgets and actual-parking correspondence. Independent nonauthor review and external novelty assessment requested. Neither P47 unimodality nor the full middle high-defect factorial bound is settled. No new original count.
