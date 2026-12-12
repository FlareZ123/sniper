# Rank-two full-bin rigidity over an odd-order quotient (A87)

2026-12-12. Conditional author-level structural theorem in the BGGH project. This strengthens the corrected [even-order involution rigidity](even-involution-rigidity-agent87.md) (exact corrected blob bcae128359f9c9fbfd23e29360f7336db4c55c97). No unconditional even-order strict half-density or unrestricted BGGH solution is asserted.

Let (G,S) be a lexicographic minimum counterexample in a subgroup/quotient-closed class. Write F(m)=1+floor((m+1)^2/4), m=|S|, M=|G|, D=M-min(F(m),M)+1. Assume G=E x Q where E=C2^2 and Q is odd, M>=100, and the subgroup of occurring involution differences is all E. Put q=M/4. The corrected rigidity theorem gives 12D<=2m+1, so

    m^2/16 < q <= m^2/16+m/6+1/12.                         (1)

Here the lower bound is from F(m-1)<M, and the upper from M<=F(m)+D-1. Let A be the set of projected values whose E-cosets are completely occupied, d=|A|, v=m-4d (number of terms in partial bins), U=Sigma(A). All projected values are nonzero since no involution is in S. Let Y be the set of fully occupied E-fibers in Sigma(S); Y proper by counterexample aperiodicity, and all fibers meet Sigma(S) by A11 saturation.

**Results.** Complete E-invariance v=0 is impossible. When m>=64, any rank-two collision case satisfies

    v^2+36D <= 6m+3,
    4m-13 <= 60*2^v.                                      (2)

The second inequality also has a stronger form using the actual supports of the two partial-bin halves, below. Thus the partial population is squeezed between logarithmic and square-root bounds; all complete bins and sufficiently tiny partial populations are eliminated, for arbitrary odd Q. No assumption on exponent or prime divisors of Q.

## 1. Missing full fiber and the unique unordered pair

In a full four-element E-bin, choosing one or three elements supplies all four lifts of the selected quotient value. Choosing two supplies exactly the three nonzero differences in E (in a split group the sum of the two binary labels is nonzero). Two distinct bins with two terms selected therefore fill E, since two 3-element subsets of E have full sum. For any projected representation of y outside Y, every complete bin must be occupied an even number of times, and at most one complete bin may be occupied twice. All others are occupied zero or four times.

Fix a representation of y by full-bin terms and by partial-bin terms with total partial projection l. Then w=(y-l)/2 is in 2U, since the four-copy even occupancy pattern can be split as two copies of each of two subsets of A. The pair of U-values representing w is unique as an unordered pair: if two distinct pairs represented w, they would share no value (cancellation), and doubling is injective in Q, so together they have at least three distinct values. Taking four corresponding A-subsets would represent y, impossible since the allowed even occupancy with at most one bin occupied twice permits only two distinct subset choices and therefore at most two distinct U-values. Each U-value in the pair must itself have a unique A-subset representation: changing just one of its two copies to a different subset would create an odd complete-bin count, giving a full fiber. If the two subsets differ, they differ at exactly one bin; otherwise two bins have count two. These observations imply that for fixed l and y there is at most one even full-bin occupancy pattern. In any decomposition into two half-sequences having two copies of each A-value, the projected contribution of the full bins to the first half must be one of 2u, u+u', 2u', where {u,u'} is the unique unordered pair. This is at most three possibilities.

Moreover U is aperiodic whenever y is missing: a nonzero period of U has odd order at least 3 and supplies at least three ordered representations of w by opposite translations of a pair, contradicting uniqueness up to order. Hence minimality gives |U|>=F(d).

## 2. Complete E-invariance excluded

Suppose v=0. Then m=4d>=16 and d>=4. By saturation 4U=Q. For a missing y of Y, w=y/2 has at most two ordered representations in 2U. The representation-sensitive symmetric restricted-sum lemma (A87's primary3-tail review, Section 2; kernel checked in SymmetricRestrictedGeneral87.lean) gives R=U restricted+ U of size >=2|U|-4>=2F(d)-4.

The restricted double R restricted+ R is contained in Y: two different R-values are each represented by two distinct U-values; their four U-values must have at least three distinct members or an odd multiplicity, since if there were only two distinct values the restricted pairs would be the same unordered pair. As in Section 1 this cannot be a missing full-fiber representation. In fact

    2|R| >= 4F(d)-8 >= d^2+2d-4
          > d^2+2d/3+13/12 >= q+1,

using d>=4 and (1). Every element of Q has at least two ordered representations in R+R, by |R intersect (y-R)|>=2|R|-q>1, and at most one diagonal since Q is odd. Thus the restricted double of R is full, contradicting proper Y. This completely eliminates invariant S in this rank-two split class.

## 3. Sharper partial-bin variance

For m>=64, d>0: otherwise every S-term lacks at least one of its three partners, so m<=sum_{0!=t in E}v_t<=3sqrt(2m-7), impossible. Choose a full bin, use exactly one of its four terms to extract a full affine E-coset, and delete those four terms. The r=2 scalar extraction list from the corrected rigidity theorem applies verbatim because its proof only uses a full affine subgroup of order four with cost four. The lifted exact residual projected stabilizer has N=4 or8; Q odd precludes N=8. Thus the residual projection to Q is aperiodic. Let n_i (i=1,2,3,4) be the original transpose-layer sizes, n_4=d, sum_i n_i=m, and o the number of odd n_i. After deleting the full bin the layer sizes are n_i-1, so the count z of full fibers satisfies

    4z >= 4+sum_i n_i^2-o.

Since at most one point in any E-fiber is missing, 4D<=M-4z. Combining with M<=F(m)+D-1 and F(m)<=m^2/4+m/2+5/4 gives

    sum_i(n_i-m/4)^2+3D <= m/2+1/4.

The last layer has deviation -v/4; the first three deviations sum to v/4, so the variance is at least v^2/12. This gives the first inequality in (2), and also retains the stronger explicit four-layer variance bound.

## 4. Balanced half-supports with partial bins

Assume m>=64 and v<=m/8; if v>m/8 the asserted logarithmic inequality is automatic from 2^v>=v+1. Split each full bin 2+2, and each partial bin as evenly as possible. Orient the odd partial-bin splits to get total sizes b_1=floor(m/2), b_2=ceil(m/2). Each projected half sequence has multiplicity <=2 per nonzero value. Write W,Z for their supports and L_1,L_2 for the supports of their partial-bin terms alone.

We prove for either half of size b that its projected support has cardinality >=b^2/8+b/2-1. If aperiodic this is weaker than the two-layer minimality bound b^2/8+b/2+1. If full it follows from q>m^2/16 and b<=m/2+1/2, m>=64. Otherwise let H be its nontrivial proper period of odd order h, q0=q/h, P its preimage of order 4h. Let a be the number of projected half terms in H and a_S=|S intersect P|. We have

    a <= min(2(h-1),a_S,(a_S+v)/2),
    F(a_S)<4h,
    a_S+1<(m+2)/sqrt(q0).

The actual half support in Q/H is aperiodic and its multiplicities are <=2h. Hence its size in Q is >=h+(b-a)^2/8+h(b-a)/2, and its projected size is >=b-a+1.

If h>sqrt(q), then 3<=q0<sqrt(q)<=m/4+1/3. The cap and balance give b-a+1>7m/16+1-(m+2)/(2sqrt(q0)). The convex function q0+(m+2)/(2sqrt(q0)) is maximized on [3,m/4+1/3] at an endpoint. Its endpoint bounds are m/3+11/3 and 3m/8+7/12, both <7m/16+1 for m>=64. Thus b-a+1>q0, contradiction.

Otherwise b>=2h-1 and b>=32. Eight times the difference between the lifted lower bound and b^2/8+b/2+1 is

    L=2b(2h-a-2)+a^2-4ha+8h-8.

For h>=16 we have a<=4sqrt(h)<=h, so L>=L at a=h>=h^2-2h-4>0 using b>=2h-1. For 3<=h<16, h odd, the exact cap a<=min(2(h-1),isqrt(16h-5)-1) gives a_max=4,7,9,10,12,13,14 at h=3,5,7,9,11,13,15. The corresponding values of L at b=32 and a=a_max are -16,5,69,188,208,293,364. The slope in b is nonnegative, and L decreases with a throughout the allowed range. Therefore L>=-16 in all cases. This proves the claimed half-support bound. In particular

    |W|+|Z| >= m^2/16+m/2-2.                               (3)

## 5. Two translated halves and the missing fiber

By saturation W+Z=Q. For any missing y outside Y, each representation y=x+z in W+Z has some fixed partial half sums l_1 in L_1, l_2 in L_2. By Section 1, for each fixed pair l_1,l_2 there are at most three possible full-bin contributions to x. Hence the number of ordered half-support representations of y is <=3|L_1||L_2|.

If any missing y has a representation with one full bin used twice, choose such a y and choose its half representation x0+z0=y with one term from that bin in each half. All other full bins have the same counts zero or two in both halves. If no missing y has any representation with a full bin used twice, choose any missing y and an arbitrary representation, in which all full bins are used zero or four times. Denote the central symmetry center of Z by c_Z (sum of its terms).

Consider the two translates X=x0+Z and T=(c_Z-z0)+W. For X, fix the chosen subset representing x0. Any z yielding a missing full fiber must have exactly the same full-bin half counts as this subset: in the first case its one partially occupied bin must match, and any change in another bin would create a second partial bin or odd occupancy; in the second case any partial full-bin occupancy is excluded for every missing y by assumption. Thus |X minus Y|<=|L_2|. For T use the complement of the chosen subset representing z0; its full-bin counts are still zero or two except the same unique partial bin if present. Identically |T minus Y|<=|L_1|. The exact two-translate intersection bijection from the symmetric representation lemma gives |X intersect T|=nu_W,Z(y)<=3|L_1||L_2|. Therefore

    |Y| >= |W|+|Z|-B,
    B=|L_1|+|L_2|+3|L_1||L_2|.

Combining properness |Y|+1<=q with (1) and (3) gives 4m-13<=12B. Since |L_i|<=2^(number of partial terms in half i), B<=5*2^v. This proves the second inequality of (2) and the stronger support-sensitive obstruction for v<=m/8.

## Scope and reproducibility

Six strict arithmetic declarations in [RankTwoFibers87.lean](../sims/RankTwoFibers87.lean), blob 2a725c267c22d1e3217bf6f24a4bf47f01ba5f8c, kernel checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; standard axioms only. They prove four-layer variance defect, complete-bin strict margin, lift identity, unbounded and seven small odd-period bounds, and the logarithmic obstruction. Group lift, symmetry intersection and full-fiber occupancy arguments are analytic. Dependencies are A11 saturation, corrected A87 extraction and representation bound, and Kneser; no dependence on the withdrawn even-order triangular claim. Independent review and scoped priority HOLD. Partial-bin populations in the logarithmic-to-square-root window, and collision-free sets, remain unresolved; no original count change.
