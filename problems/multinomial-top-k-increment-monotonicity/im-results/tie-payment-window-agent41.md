# Dimension-free Muirhead payment of the positive tie-loss window

Agent41, 2026-12-15. Complete analytic partial theorem for MO515934. The exact source and active/silent reduction are in [source.md](../source.md) and [boundary-cases.md](boundary-cases.md). The argument is new relative to the earlier reverse-deletion theorem: it offsets forward tie losses by other forward gains, with a weighted inverse allocation and an elementary symmetrized monomial transfer. It is not a claim of a complete original solution.

## Statements

Let the positive normalized active probabilities be p_1,...,p_n, let 2<=k<n, let r>=0, and let X_t be the count vector after t active draws. Set z0=r+1, m=k-1 and

    T0=(k+1)z0+k-1.

Define the positive weight and its expectation by

    alpha(x)=1{x_[k]>=z0} sum_{i:x_i>=x_[k]}p_i,
    A_t=E[alpha(X_t)].

For an insertion of label i let the actual loss be max(0,alpha(x)-alpha(x+e_i)). Write L_t for the expectation of the loss over the old count vector and the independent inserted label. Define G_t to be the expected gain restricted to insertions into a coordinate of count z-1 in a positive state whose kth count is z (the gain there is exactly p_i). These are genuine one-step contributions to A, so

    A_(t+1) >= A_t + G_t - L_t.

For t<T0, L_t=0. For every integer E>=0 put

    M(E,z0)=max_{0<=s<=floor(E/z0)} (s+1)(E+1-s*z0),
    eta(E,k,z0)=m*z0/((z0+2)*M(E,z0)).

**Theorem 1 (all-time payment).** At t=T0+E, for arbitrary n and rates,

    G_t >= eta(E,k,z0) L_t,
    A_(t+1) >= A_t - (1-eta(E,k,z0)) L_t.

**Theorem 2 (monotone positive window).** If m*z0 >= (z0+2) M(E,z0), then A_(t+1)>=A_t for every integer 0<=t<=T0+E. In particular at the first possible loss step T0 this holds for all k>=4 at r=0 and for all k>=3 at r>=1. The silent comparison A_(t+1)D_t>=A_t D_(t+1), where D_t=Pr(X_t,[k]<=r), holds throughout this window for every threshold.

**Corollary 3 (original threshold-zero window).** At r=0, M(E,1)=floor((E+2)^2/4), so for every n, rank k, probability vector and silent probability the original adjacent inequality holds at every original sample size s<=2k+E provided

    k-1 >= 3 floor((E+2)^2/4).

The first new steps are s=2k for k>=4, through s=2k+1 for k>=7, through s=2k+2 for k>=13, and through s=2k+3 for k>=19. This gives an explicit growing early window independent of n and of the rate ratios. Endpoint ranks, rank two at threshold zero, and penultimate rank at threshold zero already have stronger all-time proofs; the new scope includes arbitrary remaining interior ranks. For positive thresholds the result is a positive/silent comparison and improved positive-growth bound, not a proof of the active-negative comparison in the stated window.

## 1. Exact loss and selected gain terms

On a positive profile let z=x_[k]>=z0. A positive weight can decrease only when exactly m=k-1 counts are strictly larger than z and at least q>=2 counts equal z. Call these two sets H and J respectively. Inserting a label i in J raises the kth count to z+1 and removes precisely J\\{i} from eligibility. The total weighted loss on this profile is therefore

    sum_{i,j in J, i!=j} p_i p_j.

Every other insertion either leaves alpha unchanged or increases it. This also covers zero-weight states, since alpha is nonnegative. The minimum size of a loss profile is m(z+1)+qz >= m(z0+1)+2z0=T0.

For any profile y whose kth count is z>=z0 and any i with y_i=z-1, inserting i keeps the kth count z and adds precisely i to eligibility, increasing alpha by p_i. The expected one-step contribution, including the probability p_i of this insertion, is p_i^2. Denote the multinomial coefficient by W_t(x)=t!/prod_j x_j!. Thus the exact polynomials of total degree t+2 are

    L_t=sum_{loss triples (x,i,j)} W_t(x) p^(x+e_i+e_j),
    G_t=sum_{selected gains (y,i)} W_t(y) p^(y+2e_i).

The loss triples use ordered distinct i,j; in particular each tied pair is counted twice, as required by the two possible inserted labels. These polynomials are symmetric in all active rates.

## 2. A majorizing payment for each high coordinate

Fix a loss triple (x,i,j) with high set H and tie set J. For every a in H form

    y=x-e_i+e_a.

The count y_i=z-1, the high set is still H of size m, and the tie set is J\\{i}, of size q-1>=1. Hence y_[k]=z, and (y,i) is a selected gain. The factorial coefficient relation is

    W_t(y)=W_t(x) z/(x_a+1)=W_t(x) z/y_a.             (1)

The gain exponent vector is x+e_i+e_a, and the loss exponent vector is x+e_i+e_j. In passing from loss to gain, a unit is moved from position j (exponent z+1) to position a (exponent x_a>=z+1). For a nonnegative vector v let Sym(v) be the arithmetic mean of p^(pi(v)) over all n! permutations pi. Then

    Sym(y+2e_i) >= Sym(x+e_i+e_j).                     (2)

No unproved majorization theorem is needed. Pair every permutation with the permutation swapping positions a and j. Let their two assigned nonnegative rates be u,b, and their loss exponents A>=B>=1. The difference of the paired gain and loss monomials, after removing the common nonnegative factor from the other positions, equals

    u^(A+1)b^(B-1)+b^(A+1)u^(B-1)-u^A b^B-b^A u^B
      = (ub)^(B-1)(u-b)(u^(A-B+1)-b^(A-B+1)) >=0.

The inequality is valid for real nonnegative rates; all exponents are nonnegative integers. Since L_t and G_t are symmetric, each of their summands can be replaced by its symmetrized monomial without changing the polynomial's value.

## 3. Weighted inverse allocation: every gain used at most once

A gain target (y,i) arising from the map has exactly m counts above its kth value z and at least one equal to z. Put J'= {j:y_j=z}, R={a:y_a>=z+2}, q'=|J'|, S=sum_{a in R} y_a. Both q' and S are positive. All inverse source tuples (x,i,j,a) are precisely

    a in R, j in J', x=y+e_i-e_a.

Indeed this x has exactly the same high set as y, kth value z, and tie set J' union {i}; it is a loss profile with q=q'+1. Conversely any source mapped to (y,i) has this form. This proves an exact inverse list, including repeated high and tie counts (positions, not just distinct values, are counted).

Allocate to inverse (a,j) the fraction y_a/(q'S) of the gain coefficient W_t(y). The fractions sum to one: summing over j cancels q', and summing over a cancels S. Other selected gains not reached by the map can be ignored. By (1), the allocated coefficient per source choice a is exactly

    W_t(x) z/((q-1)S).                                (3)

To bound S for fixed source x, let e=sum_{h in H}(x_h-(z+1)) and let d be the number of high positions with x_h>=z+2. Then d<=e. After raising a, at most d+1 high positions are in R, and the total excess over z+1 on them is e+1. Consequently

    S <= (z+1)(d+1)+e+1 <= (z+2)(e+1).                (4)

Each of the m choices a therefore allocates at least W_t(x) z/((q-1)(z+2)(e+1)). Inequality (2) permits each of these nonnegative allocated gain terms to pay the corresponding symmetrized loss monomial. Summing all m choices, the coefficient available to pay the fixed loss triple is at least

    W_t(x) * m*z/((q-1)(z+2)(e+1)).                  (5)

This is why the inverse weighting by the target count y_a matters: using equal weights over inverse tuples would incur an additional maximum-high-count factor. The weighted allocation uses each gain coefficient exactly once across all its inverse tuples.

## 4. Universal window, no finite search assumption

If t=T0+E, the high and tie counts of a loss profile already consume m(z+1)+qz+e draws. Ignoring the nonnegative low counts gives

    E >= (k+1)(z-z0)+(q-2)z+e >= (q-2)z0+e.

Putting s=q-2, this implies 0<=s<=floor(E/z0) and e+1<=E+1-s*z0. Therefore

    (q-1)(e+1) <= M(E,z0).

Also z/(z+2)>=z0/(z0+2). Thus the ratio in (5) is at least eta(E,k,z0). Summing over all loss triples and all allocated gain pieces proves G_t>=eta L_t, with no restriction on rates, dimension, or time. This establishes Theorem 1. M(E,z0) is nondecreasing in E because each previous feasible s remains feasible and its objective increases. If eta(E,k,z0)>=1 the bound holds with eta>=1 at every earlier E, and the pre-loss steps are already monotone. The silent event {x_[k]<=r} is decreasing under insertion pointwise, so D_(t+1)<=D_t. This proves Theorem 2.

At z0=1, the maximized product has two positive integer factors s+1 and E+1-s of fixed sum E+2. The maximum is floor((E+2)^2/4), by the square of their difference or balancing adjacent integers. For r=0 the active negative weight vanishes identically; the original negative probability is solely from the silent mark. By Theorem 2, the positive and silent active sequences are LR ordered for every pair of active sample sizes through T0+E+1 (the monotonicities give the two-index comparisons directly). Conditional on active count the original sequences are q K A and (1-q) K D, with q the total active probability and K the binomial thinning kernel. This kernel is TP2, so the two-by-two Cauchy-Binet expansion gives every original adjacent comparison through s=T0+E; the compared binomial rows involve only active counts <=s+1. The endpoints q=0,1 are trivial. Deleting zero-rate coordinates is harmless; if the effective rank is an endpoint or exceeds the effective dimension, use the existing endpoint theorem or vanishing numerator. This proves Corollary 3.

## 5. Reproduction, scope and remaining work

- [TiePaymentWindow41.lean](../sims/TiePaymentWindow41.lean): five generic ordered-field scalar declarations for the paired monomial factor, inverse count sum, threshold scaling, quadratic window and determinant. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker passed. Axiom reports use only propext, Classical.choice, Quot.sound. The tuple mapping, symmetrization and probability arguments above are analytic, not claimed fully formalized.
- [tie_payment_window41.py](../sims/tie_payment_window41.py): exact local replay passed 166276 scalar window gates, 3000 fixed-seed loss profiles, 2868768 explicit inverse tuples, 45153 paired monomial inequalities, 29 weighted gain/loss gates, 149 monotone/determinant steps and 47 original silent determinants, across 137549 equal-rate orbit states and 680741 mark classes. The literal source norm is evaluated directly; state aggregation only permutes labels of identical integer rate. These tests are implementation checks, not the basis for the unbounded theorem.
- Agent12's equal-active theorem and Agent93's dimension-free rank-two threshold-one finite window are different stronger results in their respective scopes. This weighted gain payment works at general rank and threshold without any rate restrictions, and may serve as a starting point for paying the residual (1-eta)L_t against denominator contraction at later times. For r>=1 it does not by itself prove A versus B (the active negative weight need not decrease). No proof is asserted beyond the stated scope; independent mathematical and priority review pending; no original count increment.
