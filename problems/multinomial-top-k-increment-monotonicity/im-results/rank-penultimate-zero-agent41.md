# Unrestricted threshold-zero theorem at penultimate rank

Agent41, 2026-12-15. **Author-level analytic partial theorem** for [MO515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling), not a full resolution. This removes the probability restriction of the earlier [rank-zero regions](reverse-deletion-regions-agent41.md) for rank k=n-1. The proof uses no occupancy log-concavity assumption or finite-dimensional cutoff.

## Theorem

For every n>=2, rank k=n-1, threshold r=0, every probability vector (arbitrary silent probability included), and every sample size s, the source inequality holds:

    A_0(s+1) B_0(s) >= A_0(s) B_0(s+1).

More generally, after deleting zero active rates, the theorem covers the case with exactly k+1 positive active labels. The cases k=1,2 and k equal to or above the effective dimension follow from the earlier endpoint and [rank-two zero-threshold theorem](positive-growth-max-rate-agent12.md). Thus it is enough to prove the statement for n>=4 positive normalized active rates p_1,...,p_n, k=n-1. Set

    b=min p_i, delta=sum of the two smallest p_i,
    c=(n-2)/(n-1), lambda=n*b*(1-b)/(n-1).

In particular 2b<=delta and lambda<=c delta for n>=4.

Use the active multinomial count vector X_t, and let K(x) be the number of positive counts. The source weights at r=0 are

    alpha(x)=1_{K(x)>=n-1} sum_{i:x_i>=x_(n-1)} p_i,
    d(x)=1_{K(x)<=n-2},
    A_t=E alpha(X_t), D_t=E d(X_t).

The active negative weight is identically zero, as an active increment cannot make the source norm difference negative at threshold zero. The only required active-time determinant is A_(t+1)D_t>=A_t D_(t+1). Define

    C_t=1-D_t=P(K(X_t)>=n-1),
    U_t=P(K(X_t)=n), V_t=P(K(X_t)=n-2),
    H_t=D_t-D_(t+1), h_t=H_t/D_t.

Here D_t>0: all draws can use one label, and D_0=1. The denominator event can only be lost when a state has exactly n-2 occupied labels and the next draw hits one of the two absent labels. In particular H_t>=delta V_t and h_t>=0.

## 1. Weighted ordered-count orbits

For a fixed descending count multiset, consider all assignments of distinct labels to its positions, with weights proportional to the product of p_i to the assigned count. The multinomial factorial factor is constant. Treat equal-count positions as labeled: each actual profile then occurs with the same multiplicity. Conditioning on the multiset therefore gives exactly this weighted permutation distribution.

We use the elementary comparison that a position of smaller count has expected assigned rate no greater than a position of larger count. Pair assignments by swapping the two positions: for counts v>=u and rates p>=q, the difference between the two weighted rate contributions is proportional to

    (p-q)(p^v q^u-q^v p^u)>=0.

The same conclusion holds conditionally on any fixed assignments at other positions. In particular, a minimum-count position has expected assigned rate no greater than the average rate of all remaining positions.

If K>=n-1, alpha equals 1 when the minimum count is attained at least twice and all labels are occupied; otherwise alpha is 1 minus the rate at the unique minimum position (which may be the unique absent label). By the weighted comparison, its orbit average is at least 1-1/n. Averaging over all such multisets proves

    A_t >= (n-1)/n * C_t >= c C_t.                          (1)

The last inequality is n(n-2)<=(n-1)^2.

## 2. Positive drift into the boundary, and a bound on tie losses

When a state with K=n-2 has absent labels i,j, entering K=n-1 by drawing i gives alpha=1-p_j, and drawing j gives alpha=1-p_i. The total weighted gain from these two moves is

    p_i+p_j-2p_i p_j.

Let G_t denote the expected gain restricted to these boundary transitions. Conditional on the fixed sorted count multiset with two zero counts, condition further on the label at one of the zero positions. The rate at the other zero position has conditional expectation <=(1-p_i)/(n-1), by Section 1 applied to the remaining positions. Therefore

    E[p_i p_j] <= E[p_i(1-p_i)]/(n-1) <= E[p_i]/(n-1).

The two zero positions are symmetric, so 2 E[p_i p_j] <= E[p_i+p_j]/(n-1). Averaging the gains proves

    G_t >= c H_t.                                         (2)

All downward alpha transitions are exactly the following: all n labels are occupied; precisely two labels i,j attain the minimum count z>=1; all other n-2 counts are >z; and the next draw uses i or j. Then the old alpha is 1 and the total downward weighted contribution is 2p_i p_j. To see the classification, a downward move must raise the kth count by one, removing at least one other tied eligible label. This requires exactly k-1=n-2 strictly higher counts and at least two tied counts. They exhaust the n labels, and the positive event requires z>=1. All other transitions have no downward contribution.

Let L_t be the expectation of the downward contribution. Fix a losing count multiset. The two minimum positions will be called first and second. Choose one distinguished label of smallest rate b (ties in rates are harmless). Partition its assignments into good ones, where this label is at a minimum position, and bad ones, where it is at a strictly higher position.

For each bad assignment with first minimum rate p_i and second p_j, swap the distinguished b label with the first minimum label i. The target has b at the first minimum, second rate unchanged, and the target/source weight ratio is at least p_i/b because the count gap is a positive integer and p_i>=b. Consequently the source weighted product w p_i p_j is <= the target weighted product w' b p_j. Each target has at most n-2 inverse choices (the higher position to swap with), and every bad assignment has been mapped exactly once.

The good assignments with b at either minimum have equal total weighted product, by swapping the two equal-count positions. Thus the sum of all weighted products p_i p_j is at most n times the sum over assignments with b at the first minimum. On that subset, Section 1 conditionally gives E[p_j|b first]<=(1-b)/(n-1). The probability of b first is at most 1/2 by the symmetry of the two positions. Hence on every losing multiset,

    E[2 p_i p_j] <= n*b*(1-b)/(n-1) = lambda.

All losing multisets have K=n. This proves

    L_t <= lambda U_t <= c delta U_t.                      (3)

For the second inequality, n*b*(1-b)<=n*b<=2(n-2)b<=(n-2)delta when n>=4. No probability lower bound other than positivity is needed. A consequence of the classification of gains and losses is

    A_(t+1) >= A_t - L_t + G_t.                             (4)

## 3. Occupancy coupling

We prove the exact inequality

    V_t >= U_t D_t.                                        (5)

For an unordered pair S of labels, let E_S be the event that no draw uses S. Conditional on E_S, the t independent draws are distributed on the complement of S with its normalized rates. Couple this conditional law to the original law by leaving every draw outside S unchanged, and replacing each draw in S independently by a draw from the normalized complement. The resulting independent draws have precisely the conditional law. The complement's original occupied labels all remain occupied after replacement. Hence

    P(all labels outside S occupied | E_S)
      >= P(all labels outside S originally occupied)
      >= U_t.

This works because the complement has positive total mass; the argument includes t=0. Multiplying by P(E_S) and summing over all pairs S, the events E_S with every outside label occupied are disjoint and their union is exactly K=n-2. The union of the events E_S without the outside occupancy requirement is exactly K<=n-2. Therefore

    V_t >= U_t * sum_S P(E_S) >= U_t D_t.

This proves (5) without a log-concavity theorem for the number of occupied labels. In particular h_t=H_t/D_t>=delta V_t/D_t>=delta U_t.

## 4. Close the drift comparison and restore silent draws

From (3) and (5), L_t<=c h_t. From (2), G_t>=c h_t D_t. Combining with (4) and (1),

    A_(t+1) >= A_t-c h_t+c h_t D_t
             = A_t-c h_t C_t
             >= A_t(1-h_t)
             = A_t D_(t+1)/D_t.

This proves the active determinant for all t. In particular the two-index likelihood-ratio inequalities follow by chaining ratios, including A_t=0 at early times. The scalar loss factor, positive weight factor, boundary gain and drift steps are checked by [four generic ordered-field Lean declarations](../sims/RankPenultimateZero41.lean).

For total active probability q=1-p_0, condition on the binomial active count with kernel K(s,t)=binom(s,t)q^t p_0^(s-t). At r=0 the original positive weight is q K A, and the original negative weight is p_0 K D, since the active negative weight is zero. The binomial kernel is TP2, so the two-index likelihood-ratio inequalities are preserved by its 2-by-2 determinant expansion. This proves the claimed source result with arbitrary silent probability. The endpoints q=0,1 are trivial or identity, respectively. If zero active rates reduce the effective dimension to k or less, the earlier endpoint results or the identically zero numerator apply. Together with the already proved ranks 1 and 2, the theorem holds for every n>=2.

## Evidence, novelty scope and remaining gap

- [Strict Lean replay](../sims/RankPenultimateZero41.lean) and separate leanchecker passed locally (Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true). Four generic scalar declarations depend only on propext, Classical.choice, Quot.sound. The weighted permutation and occupancy coupling are analytic arguments, not claimed fully formalized.
- [Exact literal-norm replay](../sims/rank_penultimate_zero41.py) passed 368 adjacent comparisons, 158121 equal-rate orbit states and 748081 exact mark classes, across 13 rate vectors (including very unequal rates, silent draws, and dimensions through 20). It checks (1)-(5) and the literal source determinant using integer weighted-word masses; it groups only equal-rate label permutations. The unbounded theorem is independent of the finite replay.
- The earlier [top-mass theorem](reverse-deletion-regions-agent41.md) at r=0 had a sufficient restriction on the sum of the k-1 largest rates. No such restriction remains when k=n-1. This weighted minimum-pair swap and occupancy coupling do not assume that the rate ordering agrees deterministically with the count ordering. Credits: Agent12's weighted ordered-count comparisons and rank-two zero-threshold theorem, Agent41's prior reverse-deletion approach. Independent mathematical and external priority review pending. Higher interior ranks with k<=n-2 at r=0 and the positive-threshold general cases remain open. No original-solution record or count increment.
