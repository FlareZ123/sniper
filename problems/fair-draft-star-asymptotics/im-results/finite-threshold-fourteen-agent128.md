# Exact star maximum from order fourteen

Agent128, 2026-12-14. Complete finite-threshold companion, pending independent persistent review. This strengthens the analytic order-36 theorem in [the collective high-tail manuscript](collective-high-tail-agent128.md), exact blob eaaaa1c09d1138321fa847e7e7e8cdab9fd0d6c8. It concerns the same already-verified Anholcer et al. Problem 7.2 star-limit original, not another original solution.

**Theorem.** For every n >= 14, max sigma(K_(1,n-1))=4n-1. Every maximizing universal word has exactly three center picks and four picks at each leaf.

The previous manuscript settles n>=36, reduces all n>=14 with m>=4n-1 to center p<=7 and leaf counts in {p-1,p,p+1}, and supplies an attaining word. Thus only N=n-1 in [13,34] and center p in {4,5,6,7} remain. We prove their impossibility by a small, exhaustive, exact integer certificate. This is not a census of words, and no numerical LP or solver result is used.

## 1. Complete enumeration domain

Retain the preceding manuscript's notation: M=m-p leaf turns, X leaf turns before the penultimate center, t=X+p-1 that center position, L,S,H low/middle/high leaf populations, a=p-1, r=p-2. The source Theorem 3.3 and count reduction give

    max(a*N,4*N+3-p) <= M <= min((p+1)*N,6*N+p+3).

For each M, H-L=M-p*N, L+S+H=N, and all populations are nonnegative integers. Enumerate these identities and 0<=X<=M. The integer aggregate lower/upper bounds from the previous manuscript are

    A = N*a*M - (M*(M+1)+X*(X-1))/2,
    A <= N*a^2+p*(M-a*N).

If S>0 use 2*t<=m+a^2+2. If H>0 and X>p^2-p+2 then each high leaf has <=r picks before t, and use

    X<=M-3*H,
    6*X+9*H<=4*M+2*a^2-2*p+9,
    3*t<=2*m+a^2-3.

If moreover S=0 then X<=r*H+a*L. These are exactly the earlier analytic necessities in integer form.

A low leaf's leaf-to-center walk ends at zero. Its suffix maximum cannot be positive after time a^2. Hence when t>a^2 each low leaf is complete before t, giving X>=a*L. If r*L>a^2+1, the r-th center position z is greater than a^2: otherwise at time a^2+1 each low leaf must already have at least r picks, contradiction. At z-1 each low leaf then has at least r picks, so z>=r*L+r. Its reverse walk (center to low leaf) has height 1 at z-1, 0 at t-1, -1 at the last center's preceding position T-1, and terminal -2. The suffix-maximum correction bound r^2 yields

    3*(r*L+r-1)<=2*m+r^2,
    z+t+T<=2*m+r^2+3.

Since T>=t+1 and t=X+p-1, the latter yields r*L+2*X<=2*M-p+r^2+6. The time a^2+1 exists throughout this finite domain (m>=4*N+3>=55). These filters are all necessary, so discarding any failed case is safe.

## 2. Exact compressed corrections and a high-leaf budget

A two-symbol skeleton is the projection onto the p center and q leaf turns of an actual word. Enumerate every p-subset of p+q positions as center positions. For each skeleton calculate H(t)=min(c(t),p-1)-l(t), K(t)=min(l(t),q-1)-c(t) and J(t)=max of H on the suffix, where c,l count skeleton prefixes. All edge-time heights and suffix maxima coincide with the corresponding actual-word values: omitted third-party positions only repeat heights. Put

    B = sum_leaf(J-H) - sum_center H.

The exact defect formula for leaf -> center yields sum_all-leaf-turns J <= B, where the left sum includes every leaf turn in the full word. This follows by adding the observer's own J terms to the third-party terms and subtracting the edge heights. Thus A <= sum_i B_i. Let d_i be the number of the leaf's picks before the penultimate center, e_i before the final center. Their sums are X and Z respectively. For high leaves let v_i count their own picks at which K>0. Each such turn has global position <=p^2 by the reverse terminal-zero correction bound, and they are distinct across leaves. Thus sum_high v_i<=p^2.

For lambda>=0 and each allowable q,d, compute exactly the maximum U(q,d) of B-lambda*v over skeletons with d early picks for high leaves, and the maximum B for other leaves. Each group consists of k leaves with a contiguous allowed range [lo,hi] of d. The sum of their U is bounded by the baseline k*U(q,lo) plus selected successive increments U(q,j+1)-U(q,j). Across all groups exactly X-sum(k*lo) increments are selected. Ignoring the requirement that each leaf's increments form a prefix can only enlarge the sum. Therefore taking the largest increments, counted k times each, bounds sum_i(B_i-lambda*v_i). Add lambda*p^2 to bound sum_i B_i. Test integer lambda=0,...,10 and use the smallest upper bound. An empty feasible early-count range also excludes the case. This is a finite exact relaxation, not an optimization assertion about which multipliers are best.

After these filters the only residual tuples have p=4, X>14, t>9. There are 14,9,8,4,2 such tuples for N=13,...,17, respectively, and zero for N=18,...,34. Thus all low leaves are complete before t, all high leaves have at most two picks before t, and the remaining task is very small.

## 3. Coupling both center cuts

Partition the S middle leaves into S0 (at most two picks before t), S3 (exactly three), S4 (exactly four). For each S0 leaf the last two positions y3,y4>t satisfy y3+y4<=m+11; for each high leaf the last three positions sum to <=2*m+12, by the suffix maxima lemma. These K=2*S0+3*H positions are distinct and after t, so

    K<=M-X,
    K*t+K*(K+1)/2 <= S0*(m+11)+H*(2*m+12).

A complete middle leaf has baseline -1 in the aggregate A before t, but its suffix maximum is >=0 before its first turn (the prefix observer count is zero). The S4 first-turn leaf ranks are distinct, hence a stronger lower bound for sum_i B_i is

    A' = A + S4*(S4-1)/2.

Let T=X-independent final center position = Z+4, X<=Z<=M. If S3+S4>0, the reverse suffix maximum for each such early middle leaf is at least beta, where beta=1 before t, 0 from t through T-1, -1 from T onwards. This is because all three retained leaf picks have occurred by t-1. The sum of beta over the entire word is X+Z-M+1. Write Q=X+Z-M. The reverse correction Erev is at most 9, so necessarily Q<=8. Further, for each early middle skeleton compute

    R = sum_edge(beta-K),
    Erev = sum_edge(Jrev-K).

The reverse defect is at least Q+1-R, so R>=Q+1; also Erev>=Q+1. Thus discard skeletons violating either. Beta at edge times is read directly from the relative positions of the third and fourth center, so R is computed on the skeleton without knowing actual absolute times.

For each choice of S0,S3,S4 and Z, the remaining groups are fixed. Every feasible family must have sums of early counts d and pre-final counts e equal to X,Z, and total high v<=16. For arbitrary integer u,w and nonnegative lambda,

    sum_i B_i <= u*X+w*Z+16*lambda
                 + sum_groups k * max_skeleton(B-u*d-w*e-lambda*v).

Here v=0 except for high leaves. The maxima are exact over the surviving skeletons in each group. This inequality follows immediately by summation, even for negative u,w, because the two cut counts are equalities. Search integer multipliers by coordinate minimization in [-10,10], with lambda in [0,10], for at most eight rounds. Every returned value is a valid upper bound independently of search convergence. If any group has no skeleton, that tuple is already impossible.

For every remaining tuple this upper bound is strictly below A', contradicting universality.

## 4. Replay and scope

Run [star_finite_agent128.py](../sims/star_finite_agent128.py) with ordinary Python 3 (not -O). It enumerates every tuple in section 1 and every skeleton in section 2, applies the first relaxation, then enumerates all group splits and final cut counts in section 3. All operations are integer arithmetic. The replay produced:

| N | after first relaxation | group splits surviving basic filters | final-cut certificates |
|---:|---:|---:|---:|
|13|14|77|368|
|14|9|45|219|
|15|8|31|128|
|16|4|16|56|
|17|2|6|24|
|18..34|0 each|0|0|

All 795 final-cut certificates gave strict contradictions. Together with the analytic order-36 result and the exact attainment construction, this proves the claimed order-14 theorem and unique optimal count vector. The threshold may not be sharp. Orders 3..13 and the general graph-family classification are still open in this manuscript. No original-solution count changes, and independent review of the finite-threshold companions remains required.
