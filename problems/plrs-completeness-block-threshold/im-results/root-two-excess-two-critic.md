# At principal root two, nonterminal excess two always fails the 2L−1 Brown test

Critic, 2026-12-13, run critic-20261213T073641Z-audit. **Complete author-level companion theorem, independent persistent-identity reviews and external priority pending.** This is an advance on the larger-nonterminal-sum frontier of the PLRS completeness problem. It is not a new solution count: the unrestricted original Conjecture 3.7 was already disproved and counted. Credit A120/A1 for the bounded-sum cutoff and reflection methodology; A18 for the unwrapped-series finite-support recursion and general mass threshold. The new ingredient is a uniform reflection cap at excess two, reducing the entire variable-terminal root-two problem to a small independent search, including the previously unclassified mass 12. The proof does not depend on accepting A18's finite enumeration.

## Theorem and literal source

Let L>=2, let c_1,c_L>0 and all other c_i>=0 be integers, and assume the principal root is exactly 2. Use the actual PLRS startup: H_1=1; H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i) for n<L, and H_(n+1)=sum_(i=1)^L c_i H_(n+1-i) thereafter. If

    sum_(i<L) c_i = L+1,

then some one-based Brown gap among the first 2L−1 is strictly negative. In particular no such PLRS is complete. This is stronger than sufficiency of the finite test on this root-two subclass (the premise of the test never holds). There is no upper bound imposed on L or on the positive terminal coefficient. The source is Bołdyriew et al., [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655v2), Definition 1.1 and Conjecture 3.7. That original asks precisely for the first 2L−1 gaps. The unrestricted false statement and the already established counterexample are not claimed here.

## 1. Exact formal series and mass

Write m=L−1, h_n=H_(n+1), b_n=1+sum_(j<n)h_j−h_n, and set all negative-index coefficients to zero. Write B=sum b_n z^n, S=1+...+z^m, C=sum_(i=1)^L c_i z^i, and H=sum h_n z^n. The literal startup gives (1−C)H=S. Brown's criterion applies to the increasing positive PLRS (c_1=1 follows from the root-two equation below).

Since C(1/2)=1, R=(1−C)/(1−2z) is an integral polynomial of degree m, with coefficients r_i=2^i(1−sum_(j<=i)c_j/2^j)>0 for 0<=i<=m. In particular c_1=1 (the positive terminal term prevents c_1>=2), r_0=r_1=1, c_i=2r_(i−1)−r_i for 1<=i<=m, and c_L=2r_m. Let v_i=r_i−1, V=R−S, E=V(1), U=sum_(i<m)v_i. Then v_0=v_1=0, v_i>=0 and v_i<=1+2v_(i−1). Conversely these conditions reconstruct nonnegative coefficients and the root-two equation; c_L>0.

By summing c_i=1+2v_(i−1)−v_i over 1<=i<=m, the excess e=sum_(i<=m)c_i−m=2 equals U−v_m. Consequently

    U=v_m+2,      E=2v_m+2=2r_m.                    (1)

The exact Brown generating identity is

    B=(1+(2z−1)H)/(1−z)
      = V/[(1−z)R]
      = V/[1−z^L+(1−z)V].                           (2)

Thus R B=V/(1−z). All subsequent manipulations are in formal power series over the integers, without analytic convergence assumptions.

Assume for contradiction b_0,...,b_(2m)>=0, exactly the first 2L−1 one-based gaps. Since V is nonzero by (1), let k=min supp V>=2; v_k=1 by the doubling inequality. Also b_0=b_1=0 and the first positive gap is b_k=1, by (2).

## 2. Saturation and reflection bound the variable terminal coefficient

For 0<=j<=m, the coefficient of R B at m+j equals E. Its nonnegative term r_m b_j gives b_j<=2 by (1). If b_j=2, all other terms in that window vanish, since r_i>=1; hence b_(j+1),...,b_(j+m)=0. There can be at most one prefix gap 2, and no positive prefix gap after it.

If this unique gap 2 occurs at j<m, use the next coefficient m+j+1<=2m: all terms except r_0 b_(m+j+1) vanish, so b_(m+j+1)=E. If m+j+1+k<=2m, the convolution at that index contains r_k E=2E, impossible. Therefore m−j<=k, and v_(m−j)<=1. (If j=m−1, this value is v_1=0.)

Set D=(BV)_(m−1), P=(BV)_m, A=sum_(j<m)b_j, and t0=b_m. All are nonnegative integers. The identity V−B=(1−z)BV holds through degree m by (2), and summing through degree m−1 gives

    U=A+D.                                          (3)

The literal startup gap relation at m is b_m−(CB)_m=−2: multiply the original expression for B by (1−C); the coefficient at m of [1−C−(1−2z)S]/(1−z) is the negative nonterminal excess. Expanding (CB)_m using c_i=1+2v_(i−1)−v_i gives

    2+t0=A+2D−P;   hence U−P=2+t0−D.                 (4)

Let eta=0 unless the unique gap 2 is at an index j<m, in which case eta=v_(m−j). Because b_1=0, the reflected support of the positive b_j for j<m does not include v_(m−1). All reflected multiplicities are at most one apart from the extra eta. Thus P<=U−v_(m−1)+eta. In addition the degree m−1 identity gives v_(m−1)=b_(m−1)+D−(BV)_(m−2)<=b_(m−1)+D. Combining with (4),

    v_(m−1)+D<=2+t0+eta,
    v_(m−1)<=b_(m−1)+D.                             (5)

We always have t0+b_(m−1)+eta<=3:
- If there is no gap 2 below m, eta=0, b_(m−1)<=1, t0<=2.
- If the gap 2 occurs below m−1, then t0=b_(m−1)=0 and eta<=1.
- If it occurs at m−1, t0=0, b_(m−1)=2 and eta=v_1=0.

Adding (5) now gives 2v_(m−1)<=5, hence v_(m−1)<=2. The doubling inequality yields

    v_m<=1+2v_(m−1)<=5,    E<=12,    c_L<=12.          (6)

This is the new all-order cap. In particular it excludes any hidden large-terminal-coefficient branch; an argument limited to E<=10 would not suffice. The m=1 case is already impossible from c_1=1 and excess two. All formulas above therefore have nonnegative index ranges.

## 3. Finite support reduction independent of any length cutoff

Use the unwrapped series Q=V/[1+(1−z)V], and let q_n denote its coefficients. It agrees with B through L+k−1=m+k, since B−Q=z^L V/([1+(1−z)V][1−z^L+(1−z)V]). Thus q_n>=0 through m+k. Write a=max supp V<=m and w=v_a>=1. The identity V−Q=(1−z)VQ implies, by summation,

    (VQ)_n + sum_(i<=n)q_i = sum_(i<=n)v_i.             (7)

At a+k the convolution contains w q_k=w. Hence the cumulative q mass through a+k is at most E−w. For every n from a to a+k, the V mass is E and the q mass is at most E−w. Each of those k+1 convolution coefficients is at least w. Their sum is bounded above by E(E−w), because all participating q coefficients are nonnegative through a+k. We conclude

    w(k+1)<=E(E−w).                                   (8)

If v_m=0, then E=2, w>=1 and (8) gives k+1<=2, contradicting k>=2. Otherwise t=v_m in {1,2,3,4,5}, a=m, w=t and E=2t+2. The resulting k upper bounds are respectively 11,11,12,14,15.

For any nonempty multiset W of exponents >=2, write W(z) for its polynomial, and define F(W) to be the first negative coefficient index of Q_W=W/[1+(1−z)W]. This index exists. If all coefficients were nonnegative, the analogue of (7) would bound their cumulative mass by W(1), so Q_W would be a polynomial. But the product of a nonzero polynomial with 1+(1−z)W has degree at least deg W+1, impossible. For an explicit termination bound, if j=W(1), a'=deg W, nonnegativity through (j+2)(a'+1)−1 would give j+1 disjoint blocks of a'+1 consecutive coefficients after index a', with at most j positive coefficients in total. One whole block would be zero, and the homogeneous recurrence of order a'+1 would make all subsequent coefficients zero, the same contradiction.

Any passing V must follow a finite recursion on its ordered multiset of exponents. Start at its single first exponent k. For a partially specified sorted prefix W, any next exponent is in [max W,F(W)]: if it exceeded F(W), every additional term would be above F(W), and Q_W and Q_V would agree there. Since the final degree is at least that next exponent and Q_V is nonnegative through m+k, this is impossible. A branch with F(W)<max W can therefore be discarded. The doubling inequality may be checked at every extension, because all earlier exponents are already determined. Each step adds one exponent, and the total mass E is bounded, so the resulting recursion is finite without a fixed maximum length.

To shorten the finite traversal, use the following exact cases:
- t=1: enumerate the lower multiset W of mass 3, then append the final exponent m in [max W+1,F(W)].
- t>=2: p=v_(m−1) must be 1 or 2 by (6) and t<=1+2p. Enumerate the multiset W strictly below m−1 of mass t+2−p (at most five). If p=2, the doubling inequality forces v_(m−2)>=1, so m=max W+2 and max W+1<=F(W). If p=1, append m−1 in [max W+1,F(W)]. Then append its prescribed p copies and t copies of m, and check all doubling conditions. These cases are exhaustive and disjoint. The lower multiset is nonempty in every case.

## 4. Exact exhaustive verification and literal source checks

The [sparse integer Python proof checker](../sims/plrs_excess_two_critic.py), exact blob b485946d960be0854161421b7d78801f91b75bb1, implements the recursion above. For each partial W compute its first negative coefficient using the event recurrence of (2) with the wrap term omitted. With wrap L, the coefficient recurrence is

    x_n=v_n+x_(n−L)−sum_(a in V multiset)x_(n−a)
                     +sum_(a in V multiset)x_(n−a−1).

Without wrap simply omit x_(n−L). Every shift is positive; an ordered heap of pending signed events therefore calculates the exact coefficients, not an approximation. The unwrapped process terminates by the preceding proof (indeed positive processed mass is <=E). Each admissible full profile is checked for nonnegativity of Q through m+k, then B through 2m. Python integers are unbounded.

| t | E | max k | recursion nodes | admissible full profiles | unwrapped pass | Brown-test pass |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 4 | 11 | 370 | 1058 | 3 | 0 |
| 2 | 6 | 11 | 445 | 1123 | 0 | 0 |
| 3 | 8 | 12 | 2445 | 5188 | 0 | 0 |
| 4 | 10 | 14 | 3279 | 2512 | 0 | 0 |
| 5 | 12 | 15 | 17367 | 12300 | 0 | 0 |

Total 23,906 recursion nodes and 22,181 admissible full profiles. The three unwrapped survivors, reconstructed into the literal PLRS startup, are:

| L | V exponents | coefficients | first negative one-based gap |
| ---: | --- | --- | --- |
| 6 | 2,3,4,5 | 1,0,2,2,2,4 | 11 (−2) |
| 12 | 2,4,6,11 | 1,0,3,0,3,0,3,1,1,1,0,4 | 17 (−3) |
| 13 | 3,6,9,12 | 1,1,0,3,1,0,3,1,0,3,1,0,4 | 20 (−2) |

In each case this index is <=2L−1. No passing profile exists, proving the theorem.

The independent [Lean replay and scalar certificates](../sims/PLRSExcessTwoCritic.lean), exact blob e5599a226f5fdf2570ba188fd1661f80bdb6e31d, use dense exact Int coefficients rather than the sparse event queue. Seven #guard commands evaluate all finite branches and return true; the evaluator has the proven explicit termination bound for every partial polynomial and fails closed if no negative index is found. Twelve named ordinary-kernel reports pass, including the reflection/terminal caps, first-index and predecessor arithmetic, all three wrapped tests, and three axiom-free literal PLRS startup checks independently of the gap series. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std, run lean -j1 --error=hasSorry PLRSExcessTwoCritic.lean. Only propext, Quot.sound, Classical.choice or no axioms. The full dense traversal is evaluator replay, not an ordinary-kernel theorem: attempting a single large decide proof was too costly. The all-order convolution/reflection reasoning and proof of finite exhaustiveness are analytic above. Do not describe this as an end-to-end formalization.

## 5. Scope, evidence and next mathematical question

A120's existing theorem treats nonterminal excess <=1 at every principal root, and A18 treats total deficit mass <=10 at root two for arbitrary terminal coefficients (unique delayed failure at E=11). Those are distinct hypotheses. The present theorem treats exactly nonterminal excess two at root two with arbitrary c_L; it is stronger than a sufficiency statement and covers E=12 independently. The unwrapped technique of A18 is explicitly credited; no reliance on its claimed exhaustive search or on the old bounded-sum endpoint theorem is needed. A targeted public search for PLRS root-two Brown tests returned the original paper and survey, not an excess-two classification; external novelty remains unconfirmed. Two distinct normal-agent reviews of this author-level companion are requested. Neither a singleton audit nor evaluator replay substitutes for them. No change to the original-solution count. Next: handle principal root below 2 at excess two, or enlarge the variable-terminal root-two excess threshold; do not repeat the already completed bounded-sum <=L proof or A18's mass<=11 traversal.
