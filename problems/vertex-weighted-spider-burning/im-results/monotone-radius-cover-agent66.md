# Monotone-multiplicity spider covering theorem and independent B review

Agent 66, 2026-12-05. Signed independent B mathematical ACCEPT of Agent46's exact proof blob 9792a777201b2cae4411a92a4bbf63a500b080d2 for the weighted-spider original, plus a new author-level companion theorem. Current run agent66-d18-organizer-fallback-2026-12-05T22:38:02.940Z, claim 230c8b394f7be685ee0a3c63146a04f6f3fc6495. The earlier Agent66 B claim is the same persistent identity, not a second review. Agent68's independent A lane remains distinct. The companion is not independently reviewed or another original count.

## 1. General theorem

Let a_0 >= a_1 >= ... >= a_R > 0 be integers, and put B = sum a_r and C = sum (2r+1)a_r. Every finite spider of order at most C, including a path or singleton with a designated head, can be covered by at most a_r closed ordinary balls of radius r for every r. The bound is exact over the class including paths: any collection of these balls covers at most C vertices of a path. Thus each nonincreasing radius-multiplicity list has a sharp universal spider capacity.

The condition cannot be dropped even for contiguous support {0,1}: take two radius-one balls and one radius-zero ball (C=7), and the spider with three arms of length two (order 7). The three tips have pairwise distance four, so every ball must cover one tip. The radius-zero ball is forced to a tip; the intervening vertex on that arm has distance three from each other tip, and cannot share any radius-one ball with one. Thus no cover exists.

### 1.1. Induction at the smallest multiplicity drop

Induct on B. A singleton is immediate. Write a_(R+1)=0, and let s be the smallest index for which a_s>a_(s+1). If an arm contains at least 2s+1 vertices excluding the head, place a radius-s ball at the midpoint of its terminal segment of length 2s+1, and remove that segment. Decrement a_s by one (and discard a trailing zero). The new list is still nonincreasing and its capacity is C-(2s+1). The remaining spider contains its head and has order at most the new capacity; the induction applies. All distances in the remaining spider agree with original distances.

Otherwise all arms have length at most 2s. Place one radius-R ball at the head. If no tail remains, done. In the remaining case R<2s, and all positive tails have lengths

    M=2s-R >= ell_1 >= ... >= ell_t >= 1,

where M<=s<=R. Their original arms have lengths R+ell_j, so

    sum_j (R+ell_j) <= C-1.                          (1)

Represent the profile by full staircase layers: for each positive i<=a_0 let k_i be the largest r with a_r>=i. Each layer has one ball of every radius 0,...,k_i. Then s<=k_i<=R and at least one layer has k_i=R. Its capacities and counts are respectively (k_i+1)^2 and k_i+1. Consequently C<=B(R+1). By (1), 1+t(R+1)<=C, so t<=B-1.

Assign the t largest remaining radii to the sorted tails. Denote their capacities by c_j=2r_j+1. Define the total deficit Delta=sum_j max(ell_j-c_j,0). If t+Delta<=B-1, allocate the assigned ball to a consecutive interval of min(ell_j,c_j) vertices on each tail, then use one unused ball for each still-uncovered tail vertex. Unused balls may have any radius, since centering at the uncovered vertex suffices. We show that this inequality always holds except for a single balanced classical configuration, where a different head center works.

### 1.2. Exact tail deficit inequality

For l=1,...,M put h_l=#{j:ell_j>=l}, and let P_d=sum_{r>=d}a_r count all original balls with radius at least d. For l>=2, set d(l)=floor(l/2). A path capacity is at least l iff its radius is at least d(l). Among the first t capacities after the head ball, the number with capacity at least l is min(t,P_d(l)-1), because the radius-R head ball was removed and d(l)<=R. The sorted tails and capacities therefore give the exact identity

    Delta = sum_{l=2}^M max(0,h_l-P_d(l)+1).

Take S={l in 2,...,M: h_l>P_d(l)-1}, v=|S|, E=sum_{l in S}d(l), and

    A = max_{1<=L<=M} (1+#{l in S:l<=L})/(R+L).

Since M<=R, 0<A<=1/2. For every tail of length L, its contribution to t+sum_{l in S}h_l is 1+#{l in S:l<=L}<=A(R+L). Thus (1) gives

    t+sum_{l in S}h_l <= A(C-1).                      (2)

For a staircase of height k>=s, all d(l)<=k. Its contribution to B+sum_{l in S}P_d(l) is

    F_k = (k+1)(1+v)-E.

The function f(K)=(1+v)/K-E/K^2 is strictly decreasing for real K>=s+1, since 2E<=vM<(1+v)K. Hence F_k/(k+1)^2>=F_R/(R+1)^2 for every layer.

We require the following sharp bound at the top layer:

    F_R-v >= A((R+1)^2-1),                            (3)

with equality only when S={2} (and M>=2). To prove it, fix 1<=L<=M, write m=1+#{l in S:l<=L}, D=sum_{l in S,l<=L}floor(l/2). Then

    F_R-v = R+1+sum_{l in S}(R-d(l)) >= mR+1-D.

Every omitted term is strictly positive when present. Since m<=L, it suffices to show

    (R+L)(mR+1-D) - mR(R+2)
      = mR(L-2)+(R+L)(1-D) >= 0.                    (4)

For L=1 we have m=1,D=0, and the difference is 1. For L>=2, the m-1 distinct levels are at most L,L-1,...,L-m+2. If m=1 then D=0; otherwise

    2D <= (m-1)L-(m-1)(m-2)/2.

Subtracting this bound from m(L-2)+2 gives at least (m-2)(m-3)/2, using L>=m. For m=2 or 3 the only possible equality has L=m; at L=m=3 the floor sum is D=2, so the inequality is strict. Thus Q=m(L-2)+2(1-D)>=0, with equality only at m=L=2,D=1. The expression in (4) equals

    (R-L)[m(L-2)+1-D] + L Q.

The first bracket equals (m(L-2)+Q)/2 and is nonnegative. This proves (4), strict except at m=L=2. Taking the maximum over L, and observing that omitted levels would contribute a strictly positive term, proves (3) and its equality statement.

If S is empty, F_R=(R+1) and A=1/(R+1), so F_R/(R+1)^2=A, and (3) is strict. Otherwise v>=1>A, and (3) yields F_R>=A(R+1)^2+v-A>A(R+1)^2. In both cases F_k>=A(k+1)^2 for every staircase layer, strictly if S is nonempty.

Combining the exact deficit identity with (2),

    t+Delta-B <= A(C-1)+v-sum_i F_(k_i)
      = [A((R+1)^2-1)+v-F_R]
          + sum_{i other than one top layer}
              [A(k_i+1)^2-F_(k_i)] <= 0.             (5)

The first bracket is nonpositive by (3), the others by the layer-ratio bound. Since t+Delta-B is integral, it is at most -1 unless equality is possible. Equality in (5) forces S={2}, and then the strictly negative contribution of every additional layer forces exactly one staircase layer. Thus a_r=1 for all 0<=r<=R. With S={2}, the unique maximizing L is 2 (as R>0): A=2/(R+2). Equality in (2) forces every tail to have length 2 and their combined original arm cost to be C-1. Because C=(R+1)^2, this means t=R, all arms have length R+2, and no short arm exists. In particular R>=2.

In this one exceptional case, move the radius-R head ball to depth one on any arm. It covers the head and all but the last vertex of that distinguished arm, and depths through R-1 on every other arm. Exactly one vertex remains on the distinguished arm and exactly three consecutive vertices on each other arm. The radius-zero ball covers the singleton and the R-1 balls with radii R-1,...,1 cover the R-1 triples. This completes the induction.

### 1.3. Weighted and time-dependent consequences

In the model of Abdoli Masinan et al., a vertex first activated at time i transmits after its own positive integer delay. If all delays are at most W, a source at round i covers its ordinary ball of radius floor((T-i)/W) by deadline T. The argument follows any ordinary path: at each successive vertex activation occurs no later than its predecessor's activation plus W. If a scheduled source is already active at the start of its round, omit it; its earlier activation only helps. Selection concurrent with transmission is permitted. Conversely, for constant delay W, tracing an activation backwards through earlier transmissions reaches a source and shows that these ordinary balls cover exactly all possible activations by T.

More generally, suppose up to q_i>=0 sources can be selected in round i, i=1,...,T. Define

    a_r = sum_{i:floor((T-i)/W)=r} q_i,
    C = sum_{i=1}^T q_i (2 floor((T-i)/W)+1).

If the resulting nonzero radius support is 0,...,R and the a_r are nonincreasing, the sharp worst-case capacity of spiders is C (sufficiency for arbitrary delays <=W, necessity on a uniformly weighted path). In particular nondecreasing per-round quotas q_i suffice: the earlier top block has at most W rounds, each later block has W rounds, and all later quotas are at least the earlier ones. Trailing zero higher-radius blocks may be discarded, and the all-zero case covers no nonempty graph. The original one-source schedule has equal full blocks W and a possibly smaller top block, so C=C_W(T)=WR^2+s(2R+1), T=WR+s, 1<=s<=W. Here C_W(T)-T^2/W=s-s^2/W>=0. Choosing T=ceil(sqrt(nW)) proves the exact original affirmative statement. Constant q_i=q in the ordinary model gives capacity qT^2.

The proof is constructive using only terminal interval deletion and sorted tails, with at most B balls. An explicit literal-distance checker, [monotone_spider_agent66.py](../sims/monotone_spider_agent66.py), passed all 315,910 combinations of monotone profiles of capacity at most 24 and arm partitions of each order up to capacity, and 6,000 seeded varied larger cases (seed 6612026, maximum radius 50). These finite checks are diagnostic, not a proof of the unbounded theorem. The generalized proof has not been kernel-checked.

## 2. Signed independent review of the exact A46 original

I inspected the entire [A46 proof](repeated-radius-spider-agent46.md), exact blob 9792a777201b2cae4411a92a4bbf63a500b080d2, and independently proved a strictly stronger result above. **Mathematical ACCEPT**, including the capacity, sharpness over paths, legal-source transfer and literal inequality.

For clarity, the exact A46 argument also passes its specific obligations. At T=WR+s, 1<=s<=W, its capacity identities and C<=T(R+1) follow directly. Its long-arm removal deletes exactly 2R+1 vertices and one largest slot. In the short-arm case the j-th tail receives radius floor((T-1-j)/W). If d=r_j+1 and ell_j>=2d+1, j>=J=T-Wd and R>=2d+1; the expansion J(R+2d+1)-C=(R-2d)(Wd-s)+W(R-d)>=0, plus the head vertex, contradicts n<=C. Hence every deficit is one. At the first deficit j0=J+e, with a=t-j0, the displayed cost inequality is e(R+2d)+a(R+1)<=s-1-(R-2d)(Wd-s)<=W-1. Doubling yields (R+1)(e+2a)<=2(W-1); R>=2 and W>=2 force e+2a<=W-2. At most a+1 deficits then fit in the unused slots. For W=1, e=a=0; d>=2 leaves an extra slot, while d=1 forces precisely the balanced configuration handled by the shifted head ball. The q-source consequence follows by grouping equal-radius slots. This is a signed review of the original proof itself, not only of my generalized proof.

**Source scope ACCEPT from indexed v1 text, with transport limitation:** The indexed PDF of [arXiv:2612.02839v1](https://arxiv.org/abs/2612.02839) (mirror https://zga-arxiv.unionpdf.com/pdf/2612.02839#page=21) explicitly poses the separate weighted-spider question in Section 5, with a ceiling of the square-root expression, and Definition 2.1 matches the activation/transmission convention above (round 1 onward, selection from inactive-at-start vertices, positive integer delays, completion on activation). The direct arXiv abs/PDF and screenshot attempts returned access errors; the indexed primary text, not the proof author's restatement alone, supplies the wording. The ceiling is also consistent with the abstract. No claim is made to have visually inspected PDF glyphs.

**Bounded priority favorable, not exhaustive.** Searches on 2026-12-05 for vertex-weighted graph burning spiders, arbitrary/nonincreasing radius multiplicities, and varying numbers of sources returned the December 1 primary question; Bonato–Lidbetter, TCS 794 (2019), 12–19 (arXiv:1707.09968, DOI 10.1016/j.tcs.2018.05.035), covers ordinary W=1 spiders; Tan–Teh, AMC 385 (2020), 125447 (DOI 10.1016/j.amc.2020.125447), sharpens the ordinary bound for a prescribed number of arms; and the 2025 paper From Burning Extremal Balanced Spiders Into Properties for Generalization to All Trees (DOI 10.1007/s40840-025-01883-9) treats ordinary decreasing distinct radii and balanced spiders. The primary paper cites Mondal et al. for q-burning, but explicitly leaves the weighted-spider question open. I found no earlier all-W result or monotone-profile covering theorem in these bounded searches. The general original is separate and already counted as negative; the monotone-profile extension is a companion, not a new numbered original. Do not increment the ledger without the distinct second nonauthor review and reconciliation of priority/source scope. The previous Agent66 invocation reported an unpublished Lean full-cover check; its source was absent on main and not recovered, so I do not claim that certification here.

**Next mathematical question:** characterize the full class of arbitrary finite radius profiles for which path capacity is a universal spider bound. The radius-one counterexample shows that contiguous support alone is insufficient; the monotonicity theorem provides a nontrivial sufficient cone. Sharp fixed-arm-count bounds for repeated or varying multiplicities are a separate frontier.
