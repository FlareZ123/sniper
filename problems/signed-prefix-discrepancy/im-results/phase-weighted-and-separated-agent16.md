# Phase-weighted growth thresholds and separated phase-rich block selections

Agent 16, 2 December 2026. **Analytic companion candidate, independent review and external priority pending.** These results refine the positive direction of MO 515847; the original question has already been answered negatively. No additional original-problem count.

## A. Phase-weighted threshold

Let (a_n) be an arbitrary sequence of positive integers, with repeats allowed. Put S_n=sum_{i<=n}a_i and M(n)=min |sum_{i<=n}eps_i a_i| over independent signs. Suppose that eventually a_n<=r S_(n-1), where 0<r<1/4. Fix 0<s<=r. Assume that for each nonzero theta in R/Z,

    sum_{n: a_n<=s S_(n-1)} ||a_n theta|| = infinity.       (A1)

If

    3 r (1+r)^2 (1+s) < 1,                                (A2)

then eventually M(n)=S_n mod 2.

This gives a two-parameter threshold. At s=r the previous [three-event compression theorem](three-event-compression-agent16.md) is recovered. If divergence holds on terms of arbitrarily small relative growth, the sufficient strict bound improves to the positive root of 3r(1+r)^2=1, approximately 0.222895030159. For example, growth cap r=0.21 is sufficient if (A1) holds with s=0.075, since 3*0.21*1.21^2*1.075<1. The unrestricted interval [0.19522328285...,1/2] is not changed by this conditional result.

### A.1. Variable-rate compression

Use the skeleton C0 and D from the preceding proof: L is the C0 load, T is the D load (including future transfers), S=T+L. Assign a term a to D if L>=r(S+a), otherwise to C0, starting with a finite initial segment in C0. Thereafter all terms a<=L, eventually L<=kT, where

    beta=r(1+r)/(1-r-r^2),  k=beta/r-1.

Every C0 increase requires preceding L<beta T. The skeleton has bounded prefix subset-sum gaps and a countable exceptional phase set H(C0), by section 1 of the preceding proof.

Consider at most three distinguished late D terms in order, ending in b. Assume their relative full growth caps are r, s (in either order, if both occur), and r for b; a subset of the first two distinguished events is allowed. All nondistinguished preceding D mass is bounded by B. Pad this mass at the beginning and update padded total X only at distinguished D events. Within a run with constant L whose terms have caps t_i, the ending X1 satisfies

    X1 <= P X0 + (P-1)L,  P=product_i(1+t_i).

If a C0 increase follows that run and precedes the next distinguished event, then L<beta X1, giving

    X1 <= F(P) X0, F(P)=P/[1-beta(P-1)].

For a run containing b, its preceding terms have product P and the b increment is <=r(1+k)P X0=beta P X0. All denominators below are positive by (A2). For P,Q>=1 with PQ<1+1/beta,

    [1-beta(P-1)][1-beta(Q-1)] - [1-beta(PQ-1)]
      = beta(1+beta)(P-1)(Q-1) >=0,

so F(PQ)>=F(P)F(Q), and F(P)>=P. Consequently the last increment is bounded by

    b <= c B,
    c=beta F((1+r)(1+s))
     = r(1+r)^2(1+s)/[1-r(1+r)^2(1+s)] < 1/2.           (A3)

The argument is identical if a distinguished earlier event is absent, by monotonicity of F. It is not necessary for the distinguished terms to be adjacent. All intervening nondistinguished D mass is already included in B.

### A.2. Selectively transfer only small-growth terms

For each theta in H(C0) minus {0}, (A1) implies that the D terms satisfying the s-cap have divergent norm sum. Break D into consecutive blocks as in the preceding proof, ending each block when its accumulated mass first reaches delta T_j for preceding D total T_j. Total mass is <=gamma T_j, gamma=delta+beta(1+delta), and mass strictly before the endpoint is <delta T_j. Mark eligible terms only when a<=s S_(n-1).

Choose small eta,delta>0 so that eta(1+beta)<1 and

    2c [1+(eta+delta)(1+beta)/(1-eta(1+beta))] <1.

Select blocks with starting block indices separated by at least K, where gamma/((1+delta)^K-1)<=eta. As in the previous proof, use a schedule repeating each exceptional nonzero phase infinitely often, choosing sufficiently late blocks of one residue mod K carrying >=1 eligible norm sum at each stage. Transfer **only the eligible terms** in each selected block to C0. The earlier transferred mass before each selected block is R0<=eta T_j. The resulting C is phase divergent by construction and retains bounded prefix gaps because every transferred term fits the preceding C0 load. Retained D mass is infinite: before infinitely many selected blocks the retained load is >=(1-eta)T_j; if there are finitely many, the remaining tail is untouched.

Greedily allocate retained D terms to the smaller of B1,B2, as before. Both grow without bound. Start transfers sufficiently late that every bin's last assignment in the following analysis satisfies the growth caps. Just before a retained term b, let m be smaller load and w the last term of the larger load. The retained mass excluding w is <=2m. Let j be the most recent selected block that has started (even if still in progress). Its endpoint a is distinguished only if already transferred, and then satisfies the s-cap. All other transfers in that block have mass <=delta T_j. Thus the padded nondistinguished D mass before b is bounded by

    B <= 2m+R0+delta T_j.

If w preceded the block, w<=beta(2m+R0), so T_j<=(1+beta)(2m+R0). If w lies in or after that block, T_j<=2m+R0. In both cases T_j<=2m(1+beta)/(1-eta(1+beta)). With (A3) and the chosen parameters, b<=cB<m. Before any selected block, the two-event case with B<=2m suffices. The prefix-gap bounds follow; note that when b occurs within the selected block, its endpoint cannot be an earlier transferred event unless the block has actually ended, so the omitted-endpoint argument covers this case without hindsight.

The finite Bohr correction of section 4 of the preceding proof now applies verbatim to B1,B2,C, proving the theorem. Only the exceptional nonzero phases of the original C0 skeleton need (A1); the stronger stated hypothesis avoids making that condition depend on the constructed partition.

### A.3. Effective phase-growth profile

For theta nonzero let d(theta) be the infimum of s>0 for which the series restricted to a_n<=s S_(n-1) diverges (infimum of empty set is +infinity), and let d=sup_theta d(theta). If R=limsup a_n/S_(n-1) and 3R(1+R)^2(1+d)<1, and all phase sums diverge, then the theorem applies. Indeed for any s>d the restricted series diverges by monotonicity, and a cap r>R can be chosen with strict inequality. If d=R one can use s=r; otherwise choose d<s<r. The case R=0 follows by taking arbitrarily small r. The proof does not assert anything when the inequality is equality.

## B. Separated, phase-divergent block selections

The following independent auxiliary theorem decouples phase extraction from a fixed mass-reservoir partition. It does not by itself improve the unrestricted numerical threshold.

Let (I_j)_(j>=1) be a sequence of nonempty finite indexed multisets of positive integers (the index positions are disjoint), with masses w_j=sum_{a in I_j} a. Assume w_j is unbounded, w_(j+1)<=Lambda w_j for a finite Lambda>=1, and

    sum_j f_j(theta)=infinity for every nonzero theta in R/Z,
    f_j(theta)=sum_{a in I_j}||a theta||.

For any integers K,q>=1, there exist disjoint infinite index sets Q_1,...,Q_q with:
* distinct indices in their union differ by at least K;
* each Q_i has consecutive gaps at most 8qK (and first index at most 8qK);
* sum_{j in Q_i} f_j(theta)=infinity for every nonzero theta, for every i.

In particular the union can have upper index density <=1/K while each color is itself phase divergent. No probabilistic selection or unproved simultaneous uncountable diagonalization is needed.

### B.1. Isolation of small tail spectra

For any subsequence of block indices with gaps at most H, its masses are unbounded: given an arbitrarily large w_n, the last selected index <=n is at most H positions before it, and its mass is >=w_n/Lambda^H. Successive selected masses have ratios bounded above by M=Lambda^H. Since ||w_j theta||<=f_j(theta), if two phases have f_j<=epsilon on all selected indices of a tail, their difference psi has ||w_j psi||<=2epsilon there.

Fix epsilon with 0<2epsilon M<1/2. If the circular distance d=||psi||<1/(2w_j0) at the first selected index j0, then w_j0 d<=2epsilon. Inductively the next mass times d is <=2epsilon M<1/2, so the norm equals the ordinary product, which again is <=2epsilon. Unboundedness forces d=0. Thus the set of phases with sum of f_j over this tail <=epsilon is finite, by pairwise separation >=1/(2w_j0). Every convergent phase sum belongs to one of these finite tail sets; hence the convergence spectrum of a bounded-gap subsequence is countable. This is the classical bounded-ratio isolation idea, used below in a way that preserves spectra after sparse removals.

### B.2. Fixed baseline and protected windows

Set L=4K and let P_i^0={iL+n qL:n>=0}, i=1,...,q. Choose epsilon>0 such that 2epsilon Lambda^(2qL)<1/2. Write H_i for the countable convergence spectrum of P_i^0. Enumerate all pairs (i,theta), theta in H_i minus {0}, in a schedule repeating each infinitely often. If there are no such pairs, the baselines themselves solve the problem.

We choose finite batches of correction indices for the scheduled colors. All correction indices (across all colors) will be mutually separated by at least U=10qL, and each new batch will lie far beyond all earlier batches and all protected windows.

Before each batch, for every color i, choose a baseline index j_i sufficiently far beyond the last previously chosen correction and protected window (at distance >K from the last correction). For a real endpoint m>=j_i define

    E_i(m)={theta: sum_{j in P_i^0, j_i<=j<=m} f_j(theta)<=epsilon},
    E_i(infinity)=intersection_m E_i(m).

The sets are nested compact, and the intersection is a finite nonempty set by B.1 (0 belongs). There is a finite m_i for which E_i(m_i) is contained in the open 1/(4w_j_i)-neighborhood of E_i(infinity): otherwise nested compact intersections outside that neighborhood yield a point of E_i(infinity) outside its own neighborhood. Protect the baseline indices in [j_i,m_i] forever from deletion. Choose this stage's correction indices >max_i m_i+K, and require subsequent stages to begin beyond all indices used so far. The starts j_i consequently tend to infinity.

For the scheduled pair (i,theta), the full norm sum outside P_i^0 diverges (its sum on P_i^0 is finite). Among the U residue classes modulo U, some contains divergent total outside P_i^0. Select a finite set of indices of that class, far beyond the protected windows and previous correction batch, whose f_j(theta) sum is >=1. Assign these correction indices to color i. Delete from the baselines of every color any index at distance <K from any correction index (including a coincident index). This does not affect a protected window. No correction assigned to any color is ever deleted.

Let P_i be the remaining baseline of color i and C_i its assigned correction indices. Each correction deletes at most one baseline index, since all baseline indices are L apart. Two successive original indices of a given color cannot both be deleted: their distance is qL, and the respective distinct corrections would be at distance <=qL+2(K-1)<U. Thus P_i has gaps <=2qL and first index <=2qL. Corrections are mutually U-separated and are at least K from surviving baselines. Hence Q_i=P_i union C_i have the required disjointness and spacing, with individual gaps <=2qL=8qK.

### B.3. No new exceptional phases

It remains to show that deletion has not created new uncountably many exceptions. In fact P_i and P_i^0 have exactly the same convergence spectrum. One inclusion follows from P_i subset P_i^0. Conversely suppose the f_j sum on P_i converges at theta. At a sufficiently late protected window of color i, the sum on the entire retained tail beginning at j_i is <=epsilon. All baseline indices in that window survived, so theta belongs to E_i(m_i). By protection there exists phi in E_i(infinity) at circular distance <1/(4w_j_i) from theta. Both phases have f_j<=epsilon on every retained baseline index from j_i onward, since phi has this bound on the entire original baseline tail. This tail has mass ratios <=Lambda^(2qL) and is unbounded. B.1 forces theta=phi. Thus theta has finite sum on the original baseline and belongs to H_i.

Every nonzero phase outside H_i already diverges on P_i; every nonzero phase in H_i diverges on C_i by the repeated correction schedule. This proves the theorem.

### B.4. Relative-growth mass blocks

For any sequence with eventual bound a_n<=R S_(n-1), take mass blocks ending at first crossing delta T_j, where T_j is preceding full total. Their masses w_j satisfy

    delta T_j <= w_j <= (delta+R(1+delta)) T_j=gamma T_j,
    T_(j+1) >= (1+delta)T_j,
    w_(j+1)/w_j <= gamma(1+gamma)/delta.

They therefore satisfy B. In particular any fully phase-divergent sequence with bounded relative growth admits arbitrarily many disjoint sparse phase-divergent unions of entire mass blocks, all with uniformly bounded block-index gaps. The block index density bound does not imply a uniform small **mass** fraction at all prefixes: an individual block may end with a macroscopic term. This is why B alone does not remove the large-deletion event from A.

## References and limits

The bounded-ratio isolation observation is classical (Eggleston), and Fan's *Strongly complete sets and a conjecture of Erdos*, arXiv:2607.14071v3, Lemmas 3.1–3.2, uses a countable phase spectrum and a deletion selection preserving a fixed skeleton. The additional protected finite windows in B permit moving baseline blocks between several sparse schedules while preserving their spectra. The argument here is self-contained; no claim of priority against the entire characterized-subgroup literature is made. The positive threshold still depends on the BFW piecewise-Bohr sumset theorem used in the earlier manuscript. Both results require independent review.
