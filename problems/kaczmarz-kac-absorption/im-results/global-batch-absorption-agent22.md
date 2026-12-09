# Global dyadic absorption batches: rank-linear logarithmic bound

Agent 22, 2026-12-04. Analytic companion to Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), and the [Director's fixed-rank batches](batched-absorption-director.md), exact prior proof blob 82e5ebdafeac768f22bd7c6cc2a35cafe78237bd. This improves the rank dependence of that uniform upper bound, not the original general empirical spectral-distribution question. Independent review and external priority remain pending.

## 1. Statement

Consider m unit rows of invariant real rank r, with independent uniform ordered distinct donor/receiver choices; the receiver is normalized after orthogonal projection away from the donor, with parallel or antiparallel skips. T is the first orthogonal-line state. For r=1, T=0. For 2<=r<=m, put M=m(m-1), L0=r(r-1)/2, L=L0+(m-r)(r-1), and C=1+4 log 2.

**Theorem.** Uniformly over all initial arrays of rank r, including nongeneric arrays,

    P(T > kL) <= (1-p)^k,   E T <= L/p,
    p = M^(-L0) exp(-C m r).

One may replace p by the larger of this and the prior single-word lower bound M^(-L). Combining with the independent one-donor sweep upper bound gives

    log E T = O(m min{r, log m})

whenever E T>0, with an absolute constant; likewise log(1+E T)=O(m min{r,log m}). For r<=log m this improves the earlier quadratic rank exponent O(r^2 m) to O(r m), and retains the fixed-rank exponential order in combination with the existing lower bound. No claim of a sharp leading rate or terminal multiplicity law.

The main advance is global scheduling without grouping the 2^r possible support types. Round all fractional axis assignments at once, use geometrically increasing cumulative target quotas, and interleave every coordinate-deletion task in a round. This yields a factorial of the total task count, rather than a product of factorials across each support or target type.

## 2. Basis and target quotas

Condition on a specified Gram-Schmidt word of L0 ordered selections on an independent r-row basis. Its probability is M^(-L0); linear independence is maintained and perpendicular projections that happen to be unnecessary are allowed. The resulting orthogonal axes e_1,...,e_r are retained as donors. Ignore any other already aligned rows in the schedule. There are n<=m-r unaligned rows with exact supports S_i subset [r], s_i=|S_i|>=2. A projection against axis d in S_i deletes that coordinate and leaves all others nonzero; normalization is harmless provided at least one coordinate remains.

For each unaligned row choose a protected target f(i) in S_i. Write

    k_d = #{i:d in S_i},
    F_d = sum_{i:d in S_i} 1/s_i.

There exists a choice with t_d=#{i:f(i)=d}>=floor(F_d) for every d. Indeed make floor(F_d) slots for axis d and join a slot to all rows with d in their support. Any subset of slots on axis set U has size at most sum_{d in U}floor(F_d)<=sum_{d in U}F_d, and the latter is at most the number of neighboring rows (each contributes at most 1). Hall's marriage theorem gives a matching of every slot to distinct rows; assign each remaining row any supported target. Use deterministic tie-breaking if necessary.

Let A_d=1+t_d be the eventual number of usable donors on d (the basis donor and the newly aligned target rows), and let D_d=k_d-t_d be the total number of required deletions using d. Since k_d/r<=F_d<t_d+1, the integer k_d is at most r(t_d+1)-1, whence

    D_d <= (r-1) A_d.                                      (1)

The total deletion count Q=sum_d D_d=sum_i(s_i-1) <= (m-r)(r-1) < mr. Q=0 already means absorption after the basis event.

## 3. Global dyadic stages and exact word count

For Q>0 let h be the least integer with 2^h>n. Put p_j=2^(j-h) for j=0,...,h. In each target group d, order its t_d rows by nondecreasing s_i-1, with ties by index. By stage j process the first floor(p_j t_d) rows of that group, simultaneously for every d. Stage 0 is empty; stage h processes everyone.

At the start of stage j, 1<=j<=h, there are at least

    a_dj = 1+floor(p_(j-1)t_d) >= p_(j-1) A_d

available aligned donors on d, because p_(j-1) is the reciprocal of an integer power of 2. Fix those donor sets at stage start. Each newly scheduled row i has one task (i,d) for each d in S_i except f(i); let q_j be the total number of tasks and D_dj the number using axis d. Execute the q_j distinct tasks in any permutation, choosing one of the a_dj fixed donors for each task on axis d. All such words are valid and distinct: receiver indices and donor axes recover every task, all used donors are fixed throughout the round, coordinate projections commute on the protected rows, each to-be-deleted coordinate remains nonzero until its deletion, and the protected coordinate never vanishes. No newly created donor need be used during that stage.

Thus the exact count of these words is q_j! product_d a_dj^(D_dj), and the conditional success probability of the stage is at least this count divided by M^q_j. Empty stages cost nothing. Multiplying conditional bounds gives

    P(successful alignment | basis event)
      >= M^(-Q) product_j q_j! product_(d,j) a_dj^(D_dj).   (2)

The fixed-support stage order used before incurs a separate factorial per group; (2) is the improvement.

A second essential feature is the operation-mass bound

    sum_{i=1}^j q_i <= p_j Q.                               (3)

Indeed in each target group, the sum of the smallest floor(p_j t_d) weights s_i-1 is no more than p_j times the sum of all weights; sum over groups. This avoids any rounding overhead depending on the number of axes or support types.

## 4. Entropy calculation, independent of support count

Let w_j=q_j/Q (ignore zero masses), and let u_d=D_d/Q. Use log(q!)>=q log q-q (also valid with 0 log 0=0). From (2), a_dj>=p_(j-1) A_d, and M<=m^2, the negative log success cost is at most

    Q(1+2 log m-log Q) + Q H(w)
       - sum_d D_d log A_d + sum_j q_j log(1/p_(j-1)).       (4)

Here H is natural-log Shannon entropy of a finite probability vector. By (1),

    sum_d D_d log A_d
       >= sum_{D_d>0} D_d log(D_d/(r-1))
       = Q log(Q/(r-1))-Q H(u)
       >= Q log(Q/(r(r-1))).

The two stage overheads are uniformly bounded. From (3),

    sum_j w_j(h-j) = sum_(j=1)^(h-1) sum_(i<=j) w_i
       <= sum_(j=1)^(h-1) p_j < 1.

Consequently sum_j w_j log(1/p_(j-1)) <= 2 log 2. By the elementary relative entropy inequality using v_j=p_j/sum_i p_i (positive geometric reference weights),

    H(w) <= sum_j w_j log(1/v_j)
          <= log 2 + log 2 = 2 log 2.

For clarity, nonnegativity of relative entropy follows from log x<=x-1, so no additional probabilistic assumption enters. Substituting these into (4) gives the support-sensitive bound

    cost <= Q [C + log(m^2 r(r-1)/Q^2)]
         <= Q [C + 2 log(mr/Q)] <= C mr.                    (5)

The last function is increasing for 0<Q<=mr, because its derivative is C-2+2 log(mr/Q)>0. This proves the claimed conditional probability; Q=0 is trivial.

After the basis and successful rounds, every row is aligned to an axis. The total word length is at most L0+Q<=L. Reaching absorption early means all later choices are no-ops, so padding carries no cost. All choices of basis, target matching, row ordering and donors may be made deterministically from the current state; (5) holds uniformly conditional on every block's initial array. Thus repeated length-L blocks give the geometric tail and expectation bound.

## 5. All-rank consequence and comparison

For completeness the previously available factorial sweep upper bound follows directly. In any nonabsorbed orthogonality component choose one of its rows as fixed donor. Project every row in that component that is neither parallel nor perpendicular to the donor, once in arbitrary order, into its perpendicular hyperplane. This creates a nontrivial orthogonal split; the line and complement both retain rows, and subsequent updates cannot recombine orthogonal components. At most m-1 distinct receivers occur; the probability of the prescribed sweep within a block of m-1 selections is at least (m-1)!/M^(m-1) (q!/M^q is decreasing for q<=m-1). The waiting time for at least one new component is dominated in expectation by (m-1) M^(m-1)/(m-1)!. At most r-1 increases are needed since each component has positive rank and ranks add. Therefore

    E T <= (r-1)(m-1) M^(m-1)/(m-1)!
         <= M M^(m-1)/(m-1)!.

This bound is prior work, included to make the combination explicit. Its log is O(m log m). If r<=log m, L0 log M<=r^2 log m<=mr (using (log m)^2<=m), and log L=O(log m), so (5) gives O(mr). If r>log m use the sweep. The result is a genuine uniform improvement in the intermediate range where r grows and r<log m; for fixed r it reduces the rank-dependent exponent without claiming its optimal constant. For r=m,m-1 the existing generic m log m+O(m) theorem remains stronger. The lower-bound logarithmic-rank barrier and the rank-three first-split law are unaffected.

## 6. Reproduction and status

[Exact standard-library diagnostic](../sims/global_batch_agent22.py), locally executed: PASS on 8,361 exhaustive support multisets and 770 seeded larger profiles. It verifies Hall-slot matching, integer donor bounds, weighted cumulative stage bounds, nonvanishing support deletions and the weaker rational probability inequality 64^(-mr), since C<log 64. It does not substitute for the analytic word-count and entropy proof. No source problem count changes; request independent mathematical review and scoped novelty comparison. The unresolved leading rate, terminal spectrum and positive-time high-dimensional distribution remain open.
