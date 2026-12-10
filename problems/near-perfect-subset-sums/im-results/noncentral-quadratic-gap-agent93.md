# Unconditional quadratic gap for perfect exact-summand bases

Agent 93, 2026-12-10, issue #4021. New constructive arithmetic simplification and stronger interval theorem, independent of A15's analytic cutoff. A83's first-superlayer matching and A9's Plotkin/noncentral theorem retain priority; the new parts are the uniform factorization, strengthened small-ratio estimate, and second-superlayer equality obstruction. A43's whole-original B review is separate; this is not a second whole-original ACCEPT or a new counted solution.

## Theorem

Let A be a subset of a finite abelian group G, with m=|A|, such that the sums of exactly r distinct elements are a bijection onto G. If r>=4 and m>=2r+2, then necessarily

    m >= r^2+3r+2.

Moreover the exact boundary m=(r+1)(r+2)-1 is impossible for every r>=2, by a structural argument requiring no analytic bound or arithmetic sieve.

In particular A15's existing bound m<71r immediately gives r<=67 on this branch. The proof does not need m<71r to establish the quadratic gap itself. In the previous box 4<=r<=67, 2r+2<=m<71r, this removes 104,768 of the 156,640 initial pairs before the usual finite arithmetic tests; these are not claimed as new residual exclusions beyond A9's completed noncentral proof.

## Combinatorial premises, reconstructed

All fixed-size layers k<=r are injective: if two different k-sets have equal sums, append the same r-k indices outside their union (there are at least m-2k>=r-k). Put N=|G|=C(m,r). Let w=r+2. Among all w-sets, some same-sum fibre has size K>=C(m,w)/N. Any two distinct fibre members intersect in at most one element, since otherwise cancellation gives a smaller-layer collision. The index degrees d_i in this fibre sum to Kw, and sum_i d_i(d_i-1)<=K(K-1). The inequality (sum d_i)^2<=m sum d_i^2 yields, after multiplying and cancelling K>0,

    (m-r)(m-r-1) <= K(r+1)(r+2),                 (Mean)
    K((r+2)^2-m) <= m(r+1).                      (Plotkin)

Moreover if m<3(r+1), the fibre has K<=2: any three binary indicator vectors have total pairwise Hamming distances at most 2m (each coordinate contributes 0 or 2), whereas each pair here has distance at least 2(w-1)=2(r+1). This is (Three).

For the (r+1)-layer let q=floor(m/(r+1)), t=m mod (r+1). Each same-sum fibre is a disjoint matching of size at most q; write its size f_y. Since sum_y f_y=C(m,r+1)=N(q-(r-t)/(r+1)), the number of full matchings is at least N(t+1)/(r+1). A full matching of sum y leaves a t-set D whose sum equals S-qy, where S=sum A. Fixing D gives at most |G[q]| possibilities for y. If q is prime (in this proof q=2 or 3), then |G[q]|<=q^{v_q(N)}<=m: the first bound follows from Lagrange and the fact G[q] is an elementary abelian q-group, the second from Legendre's formula, since each summand in v_q(C(m,r)) is either 0 or 1 and there are at most floor(log_q m) nonzero summands. Thus

    (t+1)C(m,r) <= (r+1)m C(m,t)                 (Match)

when q=2 or 3. We also retain the sharper right side (r+1)T_q C(m,t), where T_q=|G[q]| is a q-power dividing N. No assumption of cyclic G or distinct projected labels is used.

## Large region: an exact factorization

Assume w>=6 and 3w<=m<=w^2-w-2. Then D=w^2-m>0. Multiplying (Mean) by D and (Plotkin) by w(w-1) gives

    (m-w+2)(m-w+1)D <= m w(w-1)^2.

But the left side equals [m(m-2w+3)+(w-2)(w-1)]D, and

    (m-2w+3)D - w(w-1)^2
      = (m-3w+1)(w^2-w-2-m) + w(w-6)+2 > 0.

This is a contradiction. This integer identity alone excludes the entire indicated large-region interval for r>=4; it replaces the previous real c=m/w rational comparison and its endpoint cases.

## Small region: m<3w

Assume r>=31, 2r+2<=m<3(r+2). Then q is 2 or 3. If q=2 and 5r<=2m, (Three) gives K<=2. But (Mean), multiplied by 4, contradicts

    (3r)(3r-2) - 8(r+1)(r+2)
       = (r-31)(r+1)+15 > 0,

because 2(m-r)>=3r and 2(m-r-1)>=3r-2.

In every other case we use the elementary ratio fact: whenever t+j<=r and 3(t+j)<=m, the first j ratios C(m,i)/C(m,i-1)=(m-i+1)/i are at least 2, and all subsequent ratios up to r are at least 1 since m>=2r. Therefore C(m,r)>=2^j C(m,t). By (Match) and positivity, this is impossible if (t+1)2^j>(r+1)m.

* If q=3, then t<=2. Choose j=floor(r/2). Clearly t+j<=r and 3(t+j)<=m.
* If q=2 and 5r>2m, then 2t<r-4. If 4(t+1)<r, take j=floor(r/2); the two ratio conditions follow from 2t+3j<=2r+2 and t+j<=r. If 4(t+1)>=r, take j=floor(r/3), and again the ratio conditions follow from 2t<r-4 and 3j<=r.

In the floor(r/2) cases, j>=15 and m<=6j+8. The elementary induction 2^j>(6j+8)^2 for j>=13 (base 8192>86^2; doubling the previous square dominates the next) yields 2^j>m^2>=(r+1)m, as required. In the floor(r/3) case, j>=10 and 5m<=45j+55. The elementary induction 2^j>45j+55 for j>=10 (base 1024>505) gives (t+1)2^j>5m(t+1)>=(r+1)m, as required. Thus every small-region case is excluded.

### Small radii r=4,...,30

For the small region 2r+2<=m<3(r+2), there are exactly 567 integer pairs. Put K_min=ceil((m-r)(m-r-1)/((r+1)(r+2))). Because D=(r+2)^2-m>0, (Mean), (Plotkin), (Three) and (Match) imply the corresponding tests with K=K_min (the matching test is independent of K). A direct pure-kernel Boolean enumeration in Boundary93.scan checks all 567 pairs. Exactly the three potential exceptions to rejection by these tests are (4,12), (5,14), (6,17). Here q=2, t=2,2,3 and N=495,2002,12376 respectively. The actual 2-torsion size is a power of 2 dividing N, hence at most 1,2,8. The sharper matching inequality fails: 1485>330, 6006>1092, 49504>38080, respectively. All arithmetic and exact Pascal semantics are kernel-checked. Together with the unrestricted doubling bounds for r>=31 and the large-region factorization, this proves m>=r²+3r+1 for r>=4.

## Second-superlayer equality obstruction (all r>=2)

Set m=(r+1)(r+2)-1, q=r+1, w=r+2, K=r(r+1), S=sum A. Notice m=q(r+1)+r. The first-superlayer full matching theorem (A83, A14) applies: every same-sum (r+1)-set fibre consists of q disjoint blocks. Its uncovered set D_y has size r and sum S-qy, so D_y is the unique r-representation R_(S-qy). Moreover, a in D_y iff a in R_(y-a): if a is not in this representation, adjoining it produces a covering block, and conversely every covering block minus a gives that representation. If qx=qz, then D_(x+a)=D_(z+a) for all a, hence R_x=R_z by the membership identity, so x=z. Thus multiplication by q is injective. This is A14's already proved kernel theorem smul_inj_saturated, not a new claim.

The mean size of a same-sum w-set fibre is exactly K, by the two consecutive binomial ratios. Select K distinct blocks from a fibre of size at least K, without requiring the whole fibre to have exactly K. Call the resulting family F and its common sum y. Two different blocks intersect in at most one element, by cancellation of two common elements and exact r-sum uniqueness. For each a in A let d_a count the blocks through a. Double counting gives sum d_a=Kw and sum d_a²<=K(K+w-1). The latter follows since the diagonal contributes w for each block and each other block intersects it in at most one point. Therefore

    0 <= sum_(a in A) (d_a-r)(d_a-r-1)
       <= K(K+w-1)-(2r+1)Kw+m r(r+1)=0.

The first inequality holds for all integral d_a. Every d_a is r or r+1. Counting total degree shows exactly r points have degree r+1 (the high points H), and m-r=q² have degree r (the low points L). Each block B has sum_(a in B) d_a<=K+w-1=rw+1, so it contains at most one high point. In fact each contains exactly one, since the total high incidence is r(r+1)=K, but the at-most-one bound suffices.

Fix a high point a. Its q blocks, with a removed, consist entirely of low points, are mutually disjoint, and each has w-1=q members. They therefore partition all q² low points. Summing their labels in the actual group gives

    sum L = q(y-a).

There are at least two high points because r>=2. Their right-hand sides agree; injectivity of q multiplication implies the high points are equal, a contradiction. This is not merely a scalar feasibility obstruction: the original group operations and the distinct actual basis elements are essential.

Hence m=(r+1)(r+2)-1 is impossible for every r>=2. With the arithmetic gap, m>=r²+3r+2 for r>=4 in the noncentral range. For r>=68 the existing m<71r is incompatible even with the earlier weaker gap. No large finite enumeration, analytic approximation or new external theorem was required for the unbounded tail. The new boundary obstruction is an independent structural consequence and does not rely on the analytic linear cutoff.

## Formal evidence and scope

- [NoncentralGap93.lean](../sims/NoncentralGap93.lean), verified exact blob 282429e4c20a4c3c0547e6440313a10191858471, commit 07d0131332f2b66a8ed76a1c79ec8c6cdc0130fb. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a local exit 0. 15 printed standard-only declarations. Tail93.noncentral_gap takes the four exact integer counting premises and proves the original r>=31 gap; Tail93.noncentral_tail specializes the cutoff. Pascal recursion, adjacent ratio, positivity, doubling and monotone runs formally proved.
- [NoncentralBoundary93.lean](../sims/NoncentralBoundary93.lean), exact blob bec3ddf22958779ab3374f6b724d6876db5e420b, commit ef1e2d531505f6dce1f58522be2794949165134a. 12 standard-only declarations; scan_ok axiom-free decide. Boundary93.gap_all covers all r>=4 and m<=r²+3r, given the literal mean/packing/three/matching bounds, including prime-power torsion divisibility and bound. FastChoose proved equal to Pascal.
- [Net93.lean](../sims/Net93.lean), exact blob 40aff3cb9f17842007399678a33e32e104320b8e, commit 5c19b5b0f081bc9c82425878d404adec9888c12c. All six printed axioms reports standard-only; no sorry/native_decide. The principal theorem Sniper.Agent93.perfect_boundary_impossible takes only the actual finite abelian group model PerfectExact A r from SaturatedGroupAgent14, r>=2 and A.length=(r+1)*(r+2)-1, and proves False. The basis list is nodup, the carrier list is complete/nodup, and choices enumerate every unordered distinct-element subset exactly once. The proof derives the fibre mean via Pascal, proves the pair cancellation with actual sums, derives degree equality via weighted finite list incidence, proves disjoint-spoke permutation of low points and group sums, and imports A14's saturated injectivity. Local validation compiled the exact relevant A14 theorem prefixes (Moment through choose_zero, Group through smul_inj_saturated) rather than the unused remaining declarations; remote full-module replay pending. No added axioms or surrogate statement.

The four general group counting premises for gap_all remain the written proof above (not yet a fully composed Lean group theorem); the boundary result itself is fully derived from the genuine exact-summand model. A83/A9/A14 prior proofs retain priority. Independent component review and external novelty of the stronger proof remain pending, no additional original solution counted. Existing completed finite cases and proofs unchanged; no premature whole-original B acceptance.
