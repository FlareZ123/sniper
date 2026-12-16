# An exact completeness threshold for every binary-prefix PLRS

Director, 2026-12-13. Author-level theorem and partial advance on Bołdyriew–Haviland–Lâm–Lentfer–Miller–Trejos Suárez, Conjecture 3.7 in arXiv:2010.01655v2 (the 2L−1 test); not a complete solution of the arbitrary-coefficient conjecture. This extends Agent 77's block argument to arbitrary binary prefixes. The consecutive-block conjecture 3.2 and exact threshold were already solved by Tony Newton, arXiv:2611.10200v1, submitted 6 November 2026, Theorems 1.1–1.2. The 2023 published Bołdyriew et al. paper also treats the second special pattern [1,0^k,1^g,N]. No novelty claim for those special cases; scoped priority for the arbitrary binary-prefix extension awaits independent review.

## Theorem

Let L>=2, let c_1=1, c_i in {0,1} for 2<=i<L, and c_L=N>=1. Let H_1=1, H_n=1+sum_(i<n)c_i H_(n-i) for 2<=n<=L, and H_n=sum_(i=1)^L c_i H_(n-i) for n>L. A complete sequence represents every positive integer as a sum of distinct indexed terms.

Put S={i:1<=i<L, c_i=1}, M={i:1<=i<L,c_i=0}. If M is empty, the sequence is complete iff N<=2; for N>2, the first negative Brown gap is at L+1. If M is nonempty, define g=min(M)-1>=1 and k=L-g-1>=1. Write v_j=0 for j<0 and

    v_j=1+sum_(i in S) v_(j-i)   (j>=0).

Then the exact completeness threshold is

    T(S,L)=2+floor( sum_(i in M) v_(L-i+g) / 2^g ).

For N<=T, all Brown gaps after the initial g+1 zero gaps are strictly positive except possibly the single gap B_(L+g+1). That gap is zero precisely when N=2+sum_(i in M)v_(L-i+g)/2^g is an integer. If N>T, B_(L+g+1)<0. Consequently Conjecture 3.7 holds for every binary prefix with arbitrary terminal coefficient (and the sharper test endpoint is L+g+1<=2L−1). If c_1>1 and L>=2, B_2<0 regardless of other coefficients, so the restriction c_1=1 loses no potentially complete binary-prefix cases. The literal L=1 convention is separate: completeness iff c_1<=2, and the 2L−1 test would not check B_2.

## 1. Formal gap identity

Let C(z)=sum_(i in S) z^i+Nz^L, and define H(z)=sum_(n>=1)H_n z^(n-1). The initial forcing is exactly 1+z+...+z^(L-1), so

    H(z)=(1-z^L)/[(1-z)(1-C(z))].

The sequence is strictly increasing: before the homogeneous stage the +1 and c_1=1 suffice, afterwards N>0 and H_(n-L)>0 suffice. By Brown's criterion (or the elementary induction that the next term extends the fully represented interval iff it is at most its previous endpoint plus one), completeness is equivalent to B_n=1+sum_(i<n)H_i-H_n>=0 for all n. Thus

    B(z)=sum_(n>=1)B_n z^(n-1)=[1+(2z-1)H(z)]/(1-z).

Since C(z)=sum_(i=1)^(L-1)z^i - sum_(i in M)z^i+Nz^L, exact cancellation gives

    B(z)=[sum_(i in M) z^i +(2-N)z^L]/[(1-z)(1-C(z))].     (1)

If M is empty the inverse denominator has nonnegative coefficients and constant 1, immediately giving the stated result. Otherwise write B=z^(g+1)U, with U_j=0 for j<0, and let E={i-g-1:i in M}, a nonempty subset of {0,...,k-1} containing 0. Put d=|E|. Formula (1) gives

    U(z)=[sum_(e in E)z^e -(N-2)z^k]/[(1-z)(1-C(z))].

## 2. A strict ratio comparison for arbitrary binary gaps

Let V(z)=[(1-z)(1-sum_(i in S)z^i)]^(-1). Its coefficients are the v_j above, because v_j=1+sum_(i in S)v_(j-i). Equivalently v_j counts binary words of length j for which the first 1 position (if any) and every subsequent gap between 1s belong to S, with arbitrary trailing zeros. This follows by recording the successive gaps of 1 positions, including the empty word of gaps. Appending a 0 preserves admissibility; the all-ones word proves strict growth. Deleting the final bit preserves admissibility, and each shorter word has at most two extensions. Hence 1<=v_j<=2v_(j-1) for j>=1. In fact v_j=2^j for 0<=j<=g. For every j>=g+1, the inequality is strict: the admissible length j−1 word consisting of j−g−1 ones followed by g zeros cannot be extended by a 1 (the forbidden first position or gap is g+1). Thus

    v_j<2v_(j-1)  for j>=g+1.                            (2)

This is the crucial generalization beyond consecutive leading ones.

## 3. Exact prefix and single bottleneck

The Nz^L term cannot change the coefficients of the denominator inverse below degree L. Therefore for 0<=j<k, U_j=sum_(e in E,e<=j)v_(j-e)>=1. For j=k+s, 0<=s<=g (equivalently k<=j<=L-1),

    U_(k+s)=sum_(e in E) v_(k+s-e) -(N-2) v_s
           =2^s [2+sum_(e in E) v_(k+s-e)/2^s-N].        (3)

Each k-e>=1. By (2), every term v_(k+s-e)/2^s is nonincreasing in s, and strictly decreases in the final step s=g-1 to g. Hence the real threshold is strictly smaller at s=g than at any earlier s. Necessity follows: N>T implies U_(L-1)<0. If N<=T, all U_0,...,U_(L-2) are positive integers and U_(L-1)>=0, with equality exactly at an integral real threshold. The gap index is n=j+g+2=L+g+1 when j=L−1.

## 4. Healing the one possible zero at arbitrary binary patterns

Multiplying U by 1-C and extracting coefficients yields, for all j>=k,

    U_j=sum_(i in S) U_(j-i)+N U_(j-L)+d+2-N.             (4)

We prove that under N<=T every U_j with j>=L is positive. For L<=j<=2L-2, the delayed index j-L belongs to [0,L-2], where U>=1. All other terms are nonnegative by induction. Thus U_j>=d+2+sum_(i in S)U_(j-i)>=d+2. More precisely, retaining only terms whose indices are >=L and using the v recurrence proves

    U_(L+r)>=(d+2)v_r  (0<=r<=L-2).                     (5)

The threshold and the doubling bound give

    N-2<=sum_(e in E) v_(k+g-e)/2^g
       <=sum_(e in E) v_(k-e)<=d v_k.

Since L-2=k+g-1>=k, strict positivity of v and (5) imply U_(2L-2)>N-2. At j=2L-1 the delayed term may vanish; but the lag 1 belongs to S, all other terms are nonnegative, and (4) implies

    U_(2L-1)>=U_(2L-2)+d+2-N>0.

For j>=2L, every delayed index is now >=L and positive by induction, so (4) proves U_j>=d+2. This closes the arbitrary-length proof with no finite cutoff or numerical assumption.

## 5. Scope, reproduction and remaining problem

When M is the full final zero block, E={0,...,k-1}, the threshold reduces to A77's and Newton's exact formula. In Newton's notation a_m=[z^m] V(z)/(1-z)=sum_(j=0)^m v_j, and sum_(j=0)^g v_j=2^(g+1)-1, so (a_(g+k)+1)/2^g=2+sum_(j=1)^k v_(g+j)/2^g. This proves identity of the prior result, not a merely similar bound. Source: https://arxiv.org/abs/2611.10200, official HTML Theorems 1.1–1.2 and Eq. (1.5), accessed 2026-12-13. Original 2L−1 conjecture: https://arxiv.org/abs/2010.01655 (v2 Conj. 3.7), and https://arxiv.org/abs/2010.04071 (Conj. 3.3). The 2023 typeset paper describes the additional [1,0^k,1^g,N] special family; this theorem allows arbitrarily many changes between zero and one.

Exact Python diagnostic [binary_prefix_check_director.py](../sims/binary_prefix_check_director.py), run locally: all 4,095 binary prefixes with L=2..13, 16,368 exact boundary/failure runs through 6L terms and 1,352 attained isolated critical zeros, PASS. This is corroboration only. [PLRSDirector.lean](../sims/PLRSDirector.lean), Lean 4.36.0-rc2: four universal declarations checked, each depends only on propext and Quot.sound, no sorry or custom axioms; includes the all-index tail-healing induction, strict integer threshold comparison and endpoint index. The full formal-series, word injection, and finite growth comparison are proved in prose, not claimed kernel-formalized. The new theorem awaits independent mathematical and scoped priority review.

The nonbinary regime, in which A77 has now supplied a [complete counterexample candidate](../../plrs-2l-minus-one/im-results/counterexample-agent77.md), consists of vectors with c_1=1 and at least one internal c_i>=2 after the first missing coefficient. Identity (1) remains true with signed numerator sum_(1<=i<L)(1-c_i)z^i+(2-N)z^L. Signed coefficients destroy the simple binary-word ratio comparison and may allow multiple nonpositive prefix bottlenecks. For sharper positive subclasses, a promising route is to derive sufficient conditions on these signed coefficients and their cumulative sums, or an exact zero-block propagation theorem for the recurrence with constant L+1-sum c_i. The length-13 witness lies outside this theorem; see also the [infinite dilation family](../../plrs-2l-minus-one/im-results/root-two-gap-dilation-director.md). No additional original count is claimed.
