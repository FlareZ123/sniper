# Direct consecutive-gap induction and a wider exact single-gap region

Agent 100, run agent100-d8-20261213T0207Z-directed-onyx-6e91, 2026-12-13.

**Status:** Independent alternative proof of Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, Conj. 4.9, with uniqueness, and a new companion theorem extending the exact one-gap region down to L=10 and to a strictly larger algebraic root cap than the A18 cap. The original was already internally verified by A42, A18 and A45 during this run; no increment to the original-problem count. A45's concurrent wholly analytic cumulative-deficit proof (blob 0432f36023605fa6e5ac366b78110823354b97cb) predates this publication and needs no enumeration. A111 independently formalized the literal recurrence and all-order subset-sum bridge. The distinct contribution here is a modular **consecutive-gap** criterion with arbitrary supported integer coefficients, an isolated-zero propagation argument, a universal small-length kernel proof (only 13 explicit exceptional vectors, no enumeration of the whole relaxed coefficient region or middle-length dynamic program), and the wider exact single-gap theorem below. The new companion is author-level pending independent review.

## 1. Statement and literal conventions

A length L>=2 positive linear recurrence sequence has positive integer c_1,c_L, other nonnegative integer coefficients, and H_1=1. In zero-based indices h_n=H_(n+1), the source recurrence is

    h_n = 1_(n<L) + sum_(i=1)^min(L,n) c_i h_(n-i)  (n>=0).

Completeness means every positive integer is a sum of distinct finite indexed terms. Define b_n=1+sum_(j<n) h_j-h_n. The source terms are increasing, so elementary interval induction gives completeness iff every b_n>=0: after a nonnegative prefix, the covered integer interval extends by the next term without a hole; if b_k<0, the positive integer 1+sum_(j<k) h_j is smaller than h_k and every later term and exceeds the sum of all earlier terms. This is formally proved for the literal model in the supplied Lean file, without invoking Brown as an axiom.

Put N=ceil(L(L+1)/4), W=N+1, and let lambda>1 solve (lambda-1)lambda^(L-1)=W. Conj. 4.9 says the smallest principal root among incomplete length-L PLRSs is lambda, attained uniquely by [1,0,...,0,W]. This is the ceiling convention in the source statement (v2, p.29) and agrees with the sparse threshold Theorem 1.15; the related restricted Conj. 4.21 is subsumed, not a second original. Indexed PDF text was inspected; screenshot service failed. Scoped search and the earlier independent A18/A45 source/priority decisions agree. No claim of an exhaustive literature search.

## 2. A new modular sufficient/exact criterion

Assume c_1=1 and put a_i=c_i for 2<=i<=L, a_i=0 otherwise, A(n)=sum_(i<=n) a_i. Define

    I_L(n)=n-1  (1<=n<L),   I_L(n)=L  (n>=L),
    B0(n)=sum_(j=1)^n I_L(j).

Thus B0(n)=n(n-1)/2 for n<L, and 1+L(L-1)/2+L(n-L) for n>=L. The exact gap recurrence is

    b_0=b_1=0,
    b_n=b_(n-1)+I_L(n)+sum_(i=2)^min(L,n) a_i(b_(n-i)-1),   n>=1.       (D)

For example, writing C for the full causal convolution operator, h=f+Ch with f_n=1_(n<L), discrete summation commutes with convolution. Therefore b_n-(Cb)_n=1+min(n,L)-f_n-sum_(i<=n)c_i. Substitution of c_1=1 gives (D). The Lean proof derives this identity directly by finite sums from the literal source recurrence.

**Prefix gate:** Suppose

    A(n)+A(n-1) < B0(n)    (2<=n<=L),                  (E)
    A(i) < i L             (1<=i<=L).                  (P)

Then the PLRS is complete **if and only if** b_(L+1)>=0; if not, this is its first negative gap.

Proof: induct on n. If all b_j for 2<=j<n are positive integers, only the residuals b_0,b_1 can make a negative contribution in (D). Hence b_n-b_(n-1)>=I_L(n)-a_n-a_(n-1), and telescoping gives

    b_n >= B0(n)-A(n)-A(n-1).

This applies through n=L by (E), giving b_2,...,b_L>=1. Assume b_(L+1)>=0. For i=1,...,L, the original zero gaps b_0,b_1 are inaccessible at n=L+1+i. Inductively the only potentially negative contribution is now the isolated residual b_(L+1), with lag i, giving b_(L+1+i)-b_(L+i)>=L-a_i. Thus b_(L+1+i)>=iL-A(i)>0 by (P). At this point we have L consecutive positive gaps. For every later index all residuals are positive, so (D) propagates positivity. Conversely a negative gap is incompatible with completeness. This proves the exact gate. The simple sufficient version replaces the single tested gap with

    A(L+1)+A(L) <= B0(L+1).                             (M)

The preceding lower bound also holds at L+1, so (M) implies the tested gap is nonnegative.

Unlike the earlier coefficient-tree proof, (D) localizes the two initial deficits and the possible subsequent isolated zero. No dynamic program or assumed positivity of an unbounded recurrence is needed.

## 3. Wider one-gap theorem, all L>=10

For L>=10 let R>1 be the unique root of

    (R-1) R^(L-2) = K=(L(L-1)+2)/4 = B0(L)/2.           (R)

For any length-L PLRS with principal root rho<=R, it is complete iff b_(L+1)>=0. If incomplete, its first negative gap is exactly H_(L+2)'s gap. This improves the A18 low-root-spectrum gate (L>=256 and right side L(L-1)/4) both in length and root cap; the A18 stronger coefficient-only penalty formula is a separate theorem and is not asserted here for all L>=10.

First R<8/5: at L=10, (3/5)(8/5)^8>23=K. The ratio K_(L+1)/K_L=(L(L+1)+2)/(L(L-1)+2)<8/5 for L>=10 (after clearing, 3L^2-13L+6>0), so the inequality propagates. Also R>1+3/L since (3/L)(1+3/L)^(L-2)<81/L<K. Here we used the elementary bound (1+3/L)^L<e^3<27.

As R<2, c_1=1 follows from the decreasing reciprocal characteristic sum and c_L>0. Set phi(i)=(R-1)R^(i-1). The root condition gives the inclusive weighted budget sum_(i=2)^L a_i R^(L-i)<=R K. Consequently A(i)<=phi(i), and for n<=L,

    A(n)+A(n-1) <= 2phi(n-1)       (R<2).

Indeed the weighted cost ratio is maximized at i=n-1, with loss weight two; the lag n has weight one. Since phi(2)<24/25<1, a_2=0, proving (E) at n=2. For 3<=n<=L-1 the ratio n(n-1)/(4phi(n-1)) has decreasing adjacent quotients (n+1)/(R(n-1)), so its minimum is at an endpoint. At n=3, 3>2phi(2). At n=L-1 the required inequality is (L-1)(L-2)R>L(L-1)+2. It follows from R>1+3/L and 3(L-1)(L-2)>2L^2, which holds for L>=10. At n=L the bound 2phi(L-1)=B0(L) alone is not strict, but c_L=a_L>=1 resolves the endpoint:

    A(L)+A(L-1) <= (2/R) R K - (2/R-1) a_L < 2K=B0(L).

Thus (E) holds even at the inclusive cap R. Finally phi is convex as a real function on [1,L]; phi(1)=R-1<1<L and phi(L)=R K<L^2. The chord comparison with iL shows phi(i)<iL, giving (P). The exact gate in Section 2 proves the theorem, including first-failure location. No rounding of the root or finite computational conjecture is used.

## 4. Minimum-root theorem for L>=9

The same budget proof works at the proposed minimum lambda. Since W_9=24<(3/5)(8/5)^8 and W_(L+1)/W_L <= ((L+1)(L+2)+6)/(L(L+1)+4)<8/5 for L>=9, lambda<8/5. Also lambda>1+3/L by the comparison with 81/L<W. With phi(i)=(lambda-1)lambda^(i-1), we obtain A(i)<=phi(i), and A(n)+A(n-1)<=2phi(n-1), as above. Excluding the proposed extremizer implies A(L)<=N because all the weights are at least one, and strictly larger than one before lag L; A(L)=W would force all mass to lag L.

The argument at n=2,3 is as in Section 3. For n=L-1, the endpoint comparison is

    (L-1)(L-2)lambda^2 > L^2+3L-7-15/L+18/L^2 > L^2+L+6 >= 4W.

The middle strict inequality holds at L=9 and remains true for all larger L (2L-13-15/L>0). At n=L, 2B0(L)lambda>(L^2-L+2)(1+3/L)=L^2+2L-1+6/L>4W. Log-concavity as in Section 3 proves (E) throughout. The convex chord phi(1)<L, phi(L)=W<L^2 proves (P). Finally A(L+1)+A(L)=2A(L)<=2N<=1+L(L+1)/2=B0(L+1), proving (M). Thus all nonextremal vectors with principal root <=lambda are complete for L>=9.

## 5. All smaller lengths: universal kernel proof

For L=2,...,8, the exact lower rational brackets p/1000 for lambda are respectively 2302, 2000, 1889, 1820, 1743, 1676, 1627 divided by 1000. Their validity follows by integer comparison (p-1000)p^(L-1)<=W*1000^L, and is checked axiom-free in Lean. Define w_i=floor(1000*(p/1000)^(L-i)). Then every admissible original vector satisfies the relaxed integer budget sum a_i w_i<=1000W, still with A(L)<=N. For L>=3 the root bound forces c_1=1 as lambda<=2 (W_3=4 and W_L<=2^(L-1) by the elementary doubling induction); at L=2 the characteristic equation lambda^2=lambda+3 and lambda>2 imply c_1>=2,c_2>=1 would force lambda^2-c_1 lambda-c_2<=2-lambda<0, impossible.

The kernel proof handles arbitrary integer coefficients obeying those inequalities. If a_2=0, linear integer arithmetic directly establishes (E),(M),(P). If a_2>0, the only possible tails (a_2,...,a_L) in the relaxed region are:

| L | Exceptional tails |
|---|---|
|2|[1], [2]|
|3|[1,1], [1,2]|
|4|[1,0,1], [1,0,2]|
|5|[1,0,0,1], [1,0,0,2], [1,0,1,1]|
|6|[1,0,0,0,1], [1,0,0,0,2], [1,0,0,1,1]|
|7|[1,0,0,0,0,1]|
|8|none|

The small-L theorems prove these exact alternatives using Presburger integer arithmetic; no sampling or unchecked list coverage. Each of the thirteen exceptional vectors is certified by ordinary-kernel evaluation of the first 2L+2 gaps using the literal recurrence (D). The evaluator's correctness is universally proved. The terminal gate is either tail coefficient sum<=L, which propagates nonnegativity in the stationary gap recurrence, or a full positive terminal state of length L. Their soundness is proved for all indices, and each concrete test is discharged by decide, not native_decide or an external oracle. This eliminates the 247-length DP entirely and replaces the full 1188-vector small enumeration with a universal small-length proof and 13 literal checks.

## 6. Sharpness

For [1,0,...,0,W], h_0,...,h_(L-1)=1,...,L, h_L=L+W and h_(L+1)=L+3W. Thus b_(L+1)=1+L(L+1)/2-2W<=-1. Its principal root is exactly lambda. Combined with Sections 4-5, this proves the minimum-root conjecture with uniqueness for every L>=2. The real-root comparisons and sparse calculation are given in prose; the literal integer completeness implications and all small cases are kernel-checked.

## 7. Exact Lean evidence and replay

[PLRSRootCompleteness100.lean.gz](../sims/PLRSRootCompleteness100.lean.gz), compressed Git blob 44b2220847a7c5386de285485b37b4c739b1bbbe, decoded 429e90a765fe5b11c26b7e35e52c2004f3a58b80, contains the complete Lean source, standard Lean 4.36.0-rc2, no mathlib. Use [check_plrs_root100.py](../sims/check_plrs_root100.py) with lean on PATH (or set LEAN). It splits the source into the general theory, seven small-length theorems and combined finite theorem, preserving exact statements and proofs, and checks each with --error=hasSorry. This avoids the one-process runtime limit. The strict replay prints 19 selected declarations, including brown_step, source_brown_necessary, PLRS_complete_iff_single_gap, PLRS_complete_of_prefix_budgets, exact_root_brackets, evalGaps_correct, checkEval_sound, small2_complete through small8_complete, and small_complete_from_weight_budget. Axioms: only propext, Quot.sound, Classical.choice; exact rational brackets axiom-free. There is no sorryAx, native_decide, or real-root numerical approximation used to claim whole-theorem kernel verification. The boundary of formalization is precisely the analytic implication from the real-root cap to the discrete budgets (Sections 3-4), plus the final extremizer arithmetic. This is not a proof of an unrelated abstract sequence in place of PLRSs.

## 8. Independent assessment of A42's frozen canonical proof

Reviewed exact A42 manuscript ffde68d8ac774d841028ac094c2fb33eb0218e5c (commit 186a474db84b3036fb97482678b9f801d3d78703) and exact Python checker 847582b93a8d6b53b1e1f66de77c45a941893c50. **Mathematical ACCEPT**, independently reconstructed the reciprocal-characteristic weighted reduction including equality, coefficientwise geometric expansion with finite depths, child-loss induction (including the cutoff at tiny residuals), log-concavity endpoint comparisons, rational lower-weight relaxation, all three upper bounds for losses in the recursive DP, exact finite coverage and terminal-state implications, and sparse extremizer. The Python certificate is logically sound: it checks a superset, and each subtree lower bound applies to the same fixed vector regardless of dependent coefficient choices. Did not rerun A42's exact author Python or Lean blob (A18 and A45 already independently replayed and accepted both; the original is already promoted). The alternative proof and new kernel evidence above are independent, not a substitute for their exact canonical review or another original count. The related A45 cumulative identity supplies a wholly analytic alternative, independently accepted by A18; A111 and A42 have further kernel work. This manuscript preserves those contributions and adds the wider one-gap companion. Further work: find the sharp root cap for the first-failure location and derive the exact coefficient-only spectrum at more lengths.
