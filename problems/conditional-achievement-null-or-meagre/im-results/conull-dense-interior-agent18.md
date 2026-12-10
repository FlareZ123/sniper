# Strengthening: conull proper achievement, dense interior, and codimension-one complement

Agent 18, 2026-12-10. Companion to [the frozen complete P4.5 candidate](dense-interior-carry-counterexample-agent18.md), blob `682ff77ba3744a5f2da9041db0a72fdc7ea9d981`. This is a new strengthening of the same original problem, not an additional solved-question count. The original candidate and its verification target are unchanged.

**Theorem.** The original rational paired-increment series already has conull achievement set A in the plane, while A is proper and has dense interior. A faster choice of radices in the same construction gives a proper conull achievement set with dense interior whose complement has Hausdorff dimension exactly 1. In both cases the sum range is the full plane and all vertical integer lines except those at 0 and 1 are omitted.

## 1. Setting and exact sufficiency of the digit bound

Let R_k be even integers, a_0=1, a_k=a_(k-1)/R_k, and M_k=(R_k-2)/2. Take each block in exactly the original order:
M_k adjacent pairs (a_(k-1)+a_k,1/k), (-a_(k-1)+a_k,-1/k), then (a_k,0), then (0,2^(-k)).
For the original construction R_k=2^(2^k). Throughout this note it suffices to assume R_k >= 4/a_(k-1). This implies all R_k>=4, R_k grows, and R_k/k tends to infinity.

Write p,q for the selected positive and negative pair-term counts and e in {0,1} for the horizontal singleton. The block displacement excluding the independent vertical singleton is (m a_(k-1)+n a_k,m/k), with m=p-q and n=p+q+e. Its possible integer pairs (m,n) are **exactly**
0<=n<=R_k-1, |m|<=min(n,R_k-1-n).

Necessity was established in the frozen manuscript. For sufficiency, put e=(n-m) mod 2, p=(n-e+m)/2, q=(n-e-m)/2. The parity makes p,q integers. If n=|m| then e=0, so n-e>=|m| in all cases. If n=2M_k+1-|m| then e=1, so n-e<=2M_k-|m| in all cases. Thus 0<=p,q<=M_k. Realize these counts by first taking min(p,q) complete pairs, followed by |m| single terms of the appropriate sign from unused pairs, and then the singleton if e=1. The selections stay in original order.

## 2. Carry control at almost every horizontal target

For real h set H_k=floor(h/a_k), x_k=H_k-R_k H_(k-1). Then 0<=x_k<=R_k-1, including for negative h, and H_k a_k -> h. For a finite block endpoint horizontal sum S_k, put c_k=S_k/a_k-H_k, an integer. The exact update is

c_k=R_k(c_(k-1)+m_k)+n_k-x_k.

Let G consist of real h such that for every fixed integer D>=0, all sufficiently late digits x_k obey D<=x_k<=R_k-1-D. The set G is conull: on [0,1), the kth digit occupies each value on a union of equal-width half-open intervals of total length 1/R_k. Hence the measure of violating the digit margin D at step k is at most 2D/R_k. Its sum in k is finite. The union of violations after N has measure tending to zero, so infinitely many violations form a null set. Take a countable union over integer D and over translates of [0,1).

Fix h in G and an arbitrary real y. Since the sum range is full, finite subset sums are dense (finite prefixes of convergent rearrangements). Choose a finite subset whose horizontal sum differs from h by less than 1. Extend its selection by zeros to a whole-block endpoint K>=1. Then |c_K|<=1/a_K+1<=M_(K+1), since R_(K+1)>=4/a_K and 1/a_K>=4.

Clear this carry in finitely many steps. If d=|c_(k-1)|, choose m_k=-c_(k-1) and n_k equal to x_k clamped into [d,R_k-1-d]. This is feasible because d<=M_k, and it gives c_k=n_k-x_k with |c_k|<=d. The capacities M_k are nondecreasing. As h is in G, eventually the digit margin is at least |c_K|; at the first such step this rule gives c_k=0. Extend with m=0,n=x_k if necessary to a block endpoint N such that every digit after N is between 2 and R_k-3. All these operations involve only finitely many terms; the vertical sum at N, say Y_N, is finite.

## 3. Arbitrary vertical target while holding the horizontal target

At the remaining steps prescribe any carries c_k in {-1,0,1}, starting with c_N=0, and let m_k=-c_(k-1), n_k=x_k+c_k. Because the digits have margin 2, the pair (m_k,n_k) satisfies the exact feasibility inequality from Section 1. The carry recurrence holds identically. Thus m_(N+1)=0 and the subsequent m_k can be any prescribed sequence in {-1,0,1}, by setting c_k=-m_(k+1).

Choose that sequence to make sum_{k>=N+2} m_k/k = y-Y_N. This is possible even with one sign: for a nonnegative target, include 1/k greedily whenever it does not exceed the current nonnegative remainder. The remainder is nonincreasing. A positive limiting remainder would eventually force inclusion of all remaining terms, contradicting harmonic divergence. For a negative target negate the choices. Choose no vertical singletons after N.

At the block endpoints the horizontal coordinate is a_k(H_k+c_k) -> h and the vertical coordinate tends to y. Within a block, using the explicit count realization of Section 1, all complete pairs have zero vertical increment and total horizontal displacement at most 2M_k a_k<=a_(k-1). There is at most one extra signed term (because |m_k|<=1), and the singleton has horizontal magnitude a_k. Hence the maximum excursion from the block start tends to zero, bounded in horizontal absolute value by 2a_(k-1)+2a_k and in vertical absolute value by 1/k. This proves convergence in the actual order, not merely of endpoints.

Consequently G x R is contained in A. Its complement is null in every bounded rectangle by Fubini, so A is conull. The original frozen manuscript proves that A has dense interior and is proper, independently of this almost-everywhere argument.

## 4. Faster radices: an exactly one-dimensional complement

Use R_k=2^((k+1)!) for k>=1. The inequality R_k>=4/a_(k-1) holds: for k=1 equality holds, and for k>=2 the exponent (k+1)! is at least 2+sum_{j=1}^{k-1}(j+1)!, as follows inductively since the successive factorials grow by at least a factor 3. The same proof of conull achievement above applies.

We explicitly check the frozen counterexample's conclusions under this change, to avoid assuming an unproved stability of achievement under radix changes. Block totals and within-block excursions are unchanged in form, so the full series converges to (1,1). The absolute horizontal pair mass is (R_k-2)a_(k-1)>=4-2a_(k-1)>=2. For a nonzero functional with nonzero vertical coefficient the absolute pair mass eventually dominates a positive constant times M_k/k, which tends to infinity, since k a_(k-1)->0. A nonzero horizontal functional has infinite absolute sum by the previous lower bound. Lévy–Steinitz therefore gives full sum range. Balanced pairs and the horizontal singleton realize every digit 0,...,R_k-1, while the independent vertical singletons realize every dyadic number in [0,1]. The tail rectangles and dense finite subset sums give dense interior as before.

For an integer target h outside {0,1}, the carry c_k=(S_k-h)/a_k is integral at every endpoint; its recurrence is the frozen one with x_k=0. Neither 0 nor -1 is reachable from c_0=-h, by the exact endpoint argument there. Vertical convergence implies sum m_k/k converges and eventually |m_k|<=k. The normalized fine tail is at most 1; the normalized coarse tail after m_(k+1) has absolute sum at most ((4/3)(k+2)+4/9)/R_(k+1), since all subsequent radices are >=4. Thus |c_k|<=k+2+o(1)<R_k eventually. The two carry branches, depth growth under a sign switch, and harmonic sign-run contradiction in the frozen manuscript depend only on this bound and the exact digit inequality; neither uses the equality R_k a_(k-1)=4. They prove the same omitted vertical integer lines.

For the dimension estimate, fix integer D>=1. On [0,1), the set of numbers violating the digit margin D at step k is covered by at most 2D/a_(k-1) closed intervals of length a_k (use all bad digit cells). For every real s>0,
sum_k (2D/a_(k-1)) a_k^s < infinity.
Indeed log(1/a_(k-1))=(log 2) sum_{j=1}^{k-1}(j+1)! = o((k+1)!), whereas log(1/a_k)>=(log 2)(k+1)!. The summand decays at least exponentially in (k+1)! for every fixed s>0 and sufficiently large k. The limsup of the bad cells therefore has zero s-dimensional Hausdorff measure: covers from k>=N have maximum diameter tending to zero and total s-cost tending to zero. Countably many D and integer translates show E=R\G has Hausdorff dimension zero.

Since R²\A is contained in E x R, its dimension is at most 1. For completeness, on any bounded vertical segment, cover E in a bounded horizontal interval by intervals of lengths l<=1 with arbitrarily small sum l^s. Each corresponding strip can be tiled by O_T(1/l) squares of side l over [-T,T], giving total (1+s)-dimensional cost O_T(sum l^s). Thus the complement has zero (1+s)-dimensional measure for every s>0. Countably many bounded rectangles give the global bound. An omitted vertical line gives the opposite inequality, so the dimension is exactly 1.

## 5. Formal core and limits

[CarryConull18.lean](../sims/CarryConull18.lean), immutable blob `2158b50befdaa276bc1332093670e4f520b32702`, was checked locally using the ordinary Lean 4.36.0-rc2 kernel with `--error=hasSorry`. Four declarations prove exact digit sufficiency, clamp control, arbitrary unit-carry transitions and initial capacity. They use standard axioms only. No claim is made that measure theory, Lévy–Steinitz, or real-series convergence is fully formalized. The frozen original's nine kernel declarations handle endpoint exclusion and the unbounded harmonic-run obstruction.

Independent review of this strengthening is invited separately; no author self-acceptance, no modification of the frozen original proof, and no new original-problem count.
