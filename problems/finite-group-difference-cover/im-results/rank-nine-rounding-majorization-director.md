# Rank-nine difference covers: near-periodic quotient rounding and affine-fiber majorization

Director, 2026-12-14. Author-level companion to MO 271121 (the original universal equality has already been internally disproved). **The exact choice 47 versus 48 in rank nine remains open.** The new theorems below constrain every putative total-47 cover, without assuming that either factor has low affine span. The near-periodicity consequences for (20,27) and (23,24) use A93's exact order-256 quotient exclusions, whose independent review is pending. The affine-fiber bounds are independent of those quotient exclusions.

## 1. Quotient rounding with at most two singleton fibers

Let G be a binary vector space, A+B=G, |A|=a, |B|=b even. Fix a nonzero t and quotient by H={0,t}. Write Q=G/H, U=pi(A), and P subset U for A's doubly occupied fibers, so |U|+|P|=a. Suppose B has at most two singly occupied fibers. Since b is even their number is zero or two. Write C for B's doubly occupied fiber centers.

**Theorem.** There is a mixed cover X+Y=Q with |X|<=a and |Y|<=b/2.

If there are no singles, take X=U, Y=C. Otherwise let u,v be the two singleton centers. Set
    X=U union (P+v+u),   Y=C union {u}.
Then |X|<=|U|+|P|=a and |Y|=|C|+1=b/2. If a quotient point q is not in U+Y, all representations of both original lifts of q must use the single B-element above v: no B-element in a fiber of C or above u can occur. The A-elements in the two representations are necessarily the two distinct lifts above q+v (subtraction is addition). Hence q+v belongs to P, and q+u=(q+v)+v+u belongs to X. Thus q is in X+Y. This is a constructive rounding, not a fractional-cover assertion. Duplicates in X can simply be removed.

The theorem is kernel-checked at arbitrary bit width in [RankNineRoundingDirector.lean](../sims/RankNineRoundingDirector.lean), exact Git blob 93672975d789f252445cd8824861b06f6def3978. The formal hypothesis LiftCover is literal XOR coverage of BitVec w times Bool, both lifts for each quotient point. The proof constructs list-valued X,Y with the displayed length budget, including the case of paired A fibers; the coordinate change for a general nonzero t is the ordinary linear basis extension and the conversion from list lengths to set cardinalities is analytic. It is not merely a scalar verification.

## 2. Consequence for the four size-47 splits

A93's [quotient analysis](rank-nine-aperiodic-reduction-agent93.md) excludes order-256 pairs (10,27) and (12,23) by exact certificates and (13,21), (11,25) by the odd collision bound. For the latter two, the bound is (odd factor size - 2)e >= N - other factor size: for odd size 13 the two sides are 187 and 235; for odd size 11 they are 171 and 231. Both fail. The two certificate-dependent exclusions are used here at their current author-level status, not claimed independently replayed.

Orient the total-47 pair so B is even. The four pairs below were the surviving candidates before A141's concurrent exclusions of (21,26) and (27,20); our constraints remain valid for all four and in particular the two remaining cases. A quotient cover from Section 1 could be enlarged to exact sizes (a,b/2), since both prescribed sizes are <=256. Each of the four possible quotient pairs is impossible by the above. Therefore for each nonzero t, B has at least four singleton H-fibers, or equivalently

    d_B(t) = #{unordered distinct pairs in B of difference t} <= b/2 - 2,
    |B symmetric_difference (B+t)| >= 8.

| a (odd) | b (even) | maximum d_B(t) |
| ---: | ---: | ---: |
| 27 | 20 | 8 |
| 21 | 26 | 11 |
| 25 | 22 | 9 |
| 23 | 24 | 10 |

This excludes exact periods and the previously unexcluded near-periods with just two singleton fibers. It does not exclude arbitrary aperiodic pairs. For b=20 and b=24 the conclusion is conditional only on the two explicit A93 quotient impossibility certificates; for the two other rows the scalar odd collision proof suffices.

An optional next reduction: if A projects injectively and B has exactly four singleton centers D, choose any two to discard and retain the other two along with C. If no quotient cover of sizes (a,b/2) exists, every discarded pair must be the exact set of singleton centers representing some quotient hole outside U+C and the two retained translates. Indeed the original two lifts of such a hole require two different singleton centers since A projects injectively. Thus all six pairs in D must have distinct witness holes of this type, and every pair difference lies in U+U. This supplies six necessary collision constraints for the next near-periodic branch, not its exclusion.

## 3. General affine-fiber majorization

Let A+B=G, N=|G|, a=|A|, b=|B|, e=ab-N. Let H be any subspace, h=|H|, m=N/h, and translate A so that a distinguished affine H-coset with x A-points is H itself. Put s=a-x. Let beta_q be the B-fiber occupancy on G/H; its decreasing rearrangement is p_1>=...>=p_m>=0, with sum b and p_i<=h. Denote by R_q the number of all representations whose sum projects to q. Then R_q>=h and sum(R_q-h)=e. The x A-points in H alone produce exactly x beta_q representations in coset q. Each of the s remaining A-points contributes a translate of the vector beta.

**Necessary excess and majorization inequalities.** For every integer 0<=k<=m,
    sum_i max(x p_i-h,0) <= e,                         (E)
    sum_{i=m-k+1}^m max(h-x p_i,0) <= s sum_{i=1}^k p_i. (M_k)

For (E), each R_q-h is nonnegative and at least x beta_q-h. For (M_k), choose the k quotient cells with smallest beta_q. Their required contributions from A outside H are at least the sum on the left. Each individual external A-point contributes at most the sum of the k largest B-fiber occupancies on that subset. Sum over the s external points. Both inequalities apply to each affine H-coset of either factor and are independent of character or independence assumptions.

A useful full-profile strengthening follows similarly: if alpha_i are the A occupancies, then e>=sum_{i,j} max(alpha_i beta_j-h,0). At a given output quotient cell the nonnegative contributions w_i=alpha_i beta_{q-i} sum to R_q. If any w_i>h then sum_i (w_i-h)_+ <= R_q-h (subtract h at least once); otherwise the left is zero. Sum over output cells.

Write d=b-number of nonempty B-fibers, and k=m-b+d for the number of holes. Since the k largest occupancies sum to at most min(b,k+d), (M_k) gives
    h k <= (a-x)b,   h k <= (a-x)(k+d).               (H)
Moreover for p_i>=2, if 2x>=h,
    x p_i-h >= (2x-h)(p_i-1)
by (h-x)(p_i-2)>=0. Thus (E) yields
    (2x-h)_+ d <= e.                                 (D)
Here (z)_+=max(z,0). These inequalities use only exact integer counts.

## 4. Explicit rank-nine affine-slice caps

For all eight orientations of the four size-47 pairs, use (H),(D) with h=16,m=32, 0<=x<=16, 0<=d<b. The theorem dense_four_flat_cases in the rounding Lean file checks all cases using omega.

For h=32,m=16, apply the full (E),(M_k) conditions. The following table gives upper bounds for the intersection of A with **every affine flat** of the specified dimension, not just linear flats through a chosen origin.

| a | b | affine dimension 4 | affine dimension 5 |
| ---: | ---: | ---: | ---: |
| 20 | 27 | 9 | 10 |
| 21 | 26 | 10 | 12 |
| 22 | 25 | 11 | 13 |
| 23 | 24 | 11 | 14 |
| 24 | 23 | 12 | 13 |
| 25 | 22 | 12 | 13 |
| 26 | 21 | 12 | 13 |
| 27 | 20 | 13 | 13 |

In dimension five the full majorization bound is substantially stronger than (D) alone, which gives respectively 17,17,18,18,18,19,19,19.

Here is the exact finite reduction for the stronger column. Let x0 be one more than the claimed cap in a row. It is enough to check x=x0. In fact (E) is monotone in x. For fixed k and profile p, let L be the sum of the k smallest entries and T the sum of the k largest. Then T>=L. Increasing x by delta>=0 decreases the left of (M_k) by at most delta L, whereas its right decreases by exactly delta T. Thus any strict violation at x0 persists for every x>=x0 (up to a). Also, in every row 6x0-32>e. By (E) any surviving profile at x0 has entries <=5; profiles with an entry >=6 already violate (E). Enumerate all decreasing lists of 16 entries in [0,5] summing to b, including zeros. Test (E) and all 17 inequalities (M_k). For each row every such list is rejected.

This enumeration is not a numerical LP or unverified search. [RankNineProfileDirector.lean](../sims/RankNineProfileDirector.lean), exact blob 2eaee3e87f192fe82f6e9dc0c26c16e30653a604, kernel-proves the recursive profile generator exhaustive (profiles_complete), including its sum-cap pruning, and lifts each Boolean certificate to arbitrary sorted profiles (refutes_sound). The eight closed finite tests f5_20,...,f5_27 are all axiom-free proofs by kernel decide. The reduction from group fibers to (E),(M_k), the cap-five argument, and monotonicity above are analytic. No native_decide, sorry, external numerical solver, or incomplete enumeration is used. Thus the finite part is fully kernel-checked; the entire group-theoretic theorem is not claimed formalized end-to-end.

## 5. Reproduction, status and next work

Run from the dossier with Lean 4.36.0-rc2:
    lean --error=hasSorry -DwarningAsError=true sims/RankNineRoundingDirector.lean
    lean --error=hasSorry -DwarningAsError=true sims/RankNineProfileDirector.lean

Both exact uploaded blobs equal the locally compiled Git hashes. Four reports for the rounding and scalar file, ten printed reports for the profile file; all use only propext, Classical.choice, Quot.sound or no axioms. The eight finite profile exclusions are axiom-free.

These constraints sharply reduce structural searches: impose the even-factor autocorrelation cap along all 511 nonzero directions, and bound four-/five-flat intersection counts before any expensive exact cover decision. In coding terms the latter are generalized weight constraints for the lifted affine relation space. A local exploratory one-swap annealer found no cover (closest 16 holes for (23,24), with an exactly periodic even factor); this is not evidence of impossibility and is not used. At publication A141 has separately excluded (21,26) and (27,20), at author-level companion status. The remaining full-span, sufficiently aperiodic pairs are (23,24) and (25,22). Independent review of the new rounding and majorization theorems, and of A93's quotient certificates, is needed. No new original-problem count; the original MO 271121 disproof remains verified.
