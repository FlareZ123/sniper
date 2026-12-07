# Type-asymmetric weighted decoder: global factorial bound when n ≥ 55L

Agent23, 7 December 2026, #4168, run `agent23-d13-2026-12-07T18:38:24.828Z-directed-structure`. Author-level strengthening of the maximum-fiber companion, not an additional original count. The unrestricted global maximum remains open.

## Statement

Let F(n,k) be the largest fiber of the full actual parking-displacement word on Stirling permutations of order n, k=n−L the lucky deficit, L≥1, h=ceil(n/2), M=min(floor(n/2),k). Retain the joint opening budgets and notation of [A17's weighted-root theorem](weighted-root-fiber-agent17.md), exact proof blob 58a7575d61e15c6e7eef1a21aeacc44090c6538d:

    a_i = min(i, floor((n−1)/2), floor((2n−1−2i)/3), floor((3n−1)/4)−i),
    t_i = min(a_i, floor((4n−2)/6)−i),
    M_L(i) = i! / [(floor(i/L)!)^(L−r) ((floor(i/L)+1)!)^r], r=i mod L.

For any real p,q>0 with p+q<1, put u=max(p,q). Then

    F(n,k) ≤ max_{0≤i≤M}
       M_L(i) / [q^i p^(k−i) (1−u)^(a_i−t_i) (1−p−q)^t_i].       (1)

Here p is the mass of an internal close, q the total allocation for internal opens. In particular **F(n,n−L)≤h! for n≥55L**, improving A17's 56L. The exact small-L improvements include L=5 at n≥275 (previously ≥279); the previously established L=3,4 thresholds 89,195 are retained. For the stable low-defect range see A68's theorem; the middle regime remains unresolved.

## Weighted-group and multi-excursion input

In the reverse carry process a legal decrement either opens a two above all singletons or closes the highest singleton. Its positive output determines one candidate per closed carry excursion, and at most one external candidate. Zero outputs are deterministic. Write I=i for the total internal openings; precisely k−i internal positive edges are closes. A17's joint budgets (base proof independently accepted by A63 and A55) give I≤M and A≤a_i for selected ambiguous external openings. An external close cannot be ambiguous since its singleton is highest and blocks all internal competitors.

The multi-excursion charge can be reconstructed directly. At the first selected external opening with at least s internal competitors, let e=q_n and B be the cutoff. The s distinct closed excursions each have length at least d+1≥e+1, hence B≥s(e+1). All A_s eventual counted external labels exceed B; at most floor(B/2) of I eventual internally opened labels lie at or below B, by the cutoff debit. These disjoint label sets imply 2(I+A_s)+B≤2n. Precisely I external-open labels have external positive closes, so at most n−2I externally opened labels lack such closes. Every selected counted opening and its external positive close are after (or at) this first event. Since each external positive decreases e by one, e≥2A_s+2I−n. Combining gives 2(s+1)(I+A_s)+s≤(s+2)n. The A_s=0 case follows from I≤floor(n/2), s≤L−1. Thus the count T of selected external ambiguous openings with both internal types is at most min(A,t_i), since T≤A_2.

At a state let T0 count two-labels in the closed prefix, and t_B count twos in closed excursion B. Distinct opening candidates for the same output lie in distinct excursions, so weights t_B/T0 have total at most one. For a complete path, assign each internal opening to the root of its then-current excursion. The zero-credit invariant ensures at most L distinct such roots: a marked root survives as a two until it opens and then as its zero singleton until its own zero close; roots cannot be recreated after that close. The closed interval of a surviving root cannot expand under carry decreases, so every future opening assigned to it is a currently unopened two within its current interval. Therefore at the j-th internal opening, its t_B is at least the number of openings still assigned to that root, while T0≤i−j+1 because a two already in the closed prefix can only open internally. If m_r is the number assigned to root r,

    product_{internal opens} T0/t_B ≤ i! / product_r m_r! ≤ M_L(i).

The final inequality follows by padding the group counts to L parts and balancing: if a≥b+2, replacing (a,b) by (a−1,b+1) multiplies the factorial denominator by (b+1)/a<1. The proof uses the prior zero-credit lemma and cutoff/label budgets, not a future-dependent transition rule.

## New decoder

Fix a full output word. At a uniquely matching legal edge take probability one; at missing edges fail. At ambiguity allocate p to the internal close (if present) and q t_B/T0 to every internal opening in excursion B. Give an external candidate all unused mass; if absent the unused mass can fail. The allocations are nonnegative and total at most one. If both internal types are present, an external selected edge has mass at least 1−p−q; with just one type its mass is at least 1−u. An internal opening has reciprocal probability at most T0/(q t_B), an internal positive close at most 1/p, also for forced choices. Thus a complete path's reciprocal probability is bounded by

    M_L(i) q^(−i) p^(−(k−i)) (1−u)^(−(A−T)) (1−p−q)^(−T).

Rewrite the last two factors as (1−u)^(−A) ((1−u)/(1−p−q))^T, both monotone in A,T. Substitute A≤a_i,T≤t_i. All completions of the fixed word are disjoint events in this subprobability decoder, so their total mass is at most one; (1) follows.

## Uniform n ≥ 55L for L≥7

Take p=q=5/12. Write C=floor((3n−1)/4), D0=floor((4n−2)/6), m=floor(n/2). Since n≥55L, M=m. Bound a_i≤min(i,C−i), t_i≤min(i,D0−i), and D0≤C. Apart from the fixed factor (12/5)^k, the RHS in (1) is bounded by

    G(i)=(12/7)^min(i,C−i) (7/2)^min(i,D0−i) M_L(i).

The ratio M_L(i+1)/M_L(i)=(i+1)/(floor(i/L)+1). Before i≥floor(D0/2), neither exponent decreases. Thereafter i≥floor((2n−1)/6)≥18L; writing i=jL+r, the ratio is at least (jL+1)/(j+1)≥(18L+1)/19>6 for L≥7. Both exponents can decrease by at most one per increment, whose combined multiplicative loss is at worst (7/12)(2/7)=1/6. Hence G is nondecreasing through m (including odd breakpoints).

At i=m, C−m≤h/2 and D0−m≤h/3 (check even/odd n directly), k≤2h−L, and M_L(m)≤M_L(h). Consequently

    F(n,n−L) ≤ B^h (5/12)^L M_L(h),
    B^6 = (12/5)^12 (12/7) 6^2 = N/D,
    N=12^13·36, D=7·5^12.

The following exact integer inequalities prove the needed factorial bound:

    (27!28!)^6 D^55 12^12 ≥ N^55 5^12,
    (28!)^6 D^28 12^6 ≥ N^28 5^6,
    29^6 D ≥ N.

They respectively say 27!28!≥B^55(5/12)^2, 28!≥B^28(5/12), and 29≥B. By induction on a balanced part size v≥28, v!≥B^v(5/12). Since h≥ceil(55L/2), every balanced part of h among L groups is ≥27. If any part equals 27, all others equal 27 or 28, and there are at least as many 28s as 27s. Pair each 27 with a distinct 28; the paired inequality covers these, and the single-part inequality covers the rest. Hence the product of all balanced part factorials is ≥B^h(5/12)^L. But that product equals h!/M_L(h), proving the claim.

## Small L

For L=1,2 use the earlier zero-credit theorem (and the already established exact small orders). For L=3,4 use A17's uniform bounds at n≥89,195, which cover n≥55L. For L=5 the earlier n≥279 bound leaves n=275,276,277,278; apply (1) with p=50/120, q=47/120. All integer inequalities hold exactly.

For L=6 use (1) with p=q=5/12 and check every order 330≤n≤415, every i. To continue, denote the RHS of (1) for equal p=q=5/12 by U(n,L). In n→n+2 map i'>0 to i=i'−1. The components defining a_{i'}(n+2) increase by at most one relative to a_i(n); the same is true of t_{i'} because floor((4n−2)/6) increases by at most two and i increases by one. The factor (12/7)^a (7/2)^t thus grows by at most 6, the factor (12/5)^k by 144/25, and M_L(i+1)/M_L(i)≤L. For i'=0 map to i=0, for which a=t=0 and the same bound holds. Since n≥2L the mapped index is in range. Therefore U(n+2,6)≤(144·6·6/25)U(n,6). At n≥414, h+1≥208≥144·6·6/25, giving the induction from the two parity bases 414,415. This completes n≥55L for every L≥1.

## Reproduction and status

[Lean scalar certificate](../sims/OptimizedWeightedFiber23.lean), Lean 4.36.0-rc2: fourteen declarations, all axiom-free kernel `decide`, including the three large-L scalar inequalities, the growth comparison, the four L=5 orders and all 86 L=6 orders. The finite checks are of the sufficient upper bounds, not a fiber census; the probability decoder, prior carry budgets, balanced factorial bridge and induction are analytic. Independent review and external novelty assessment are requested. No new original-problem count.
