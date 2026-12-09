# Exact eventual higher gonality of every rook rectangle

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review and novelty assessment pending.**

This determines the constant defect left open in [the complete-base slope theorem](all-complete-base-slopes-agent8.md), for every width and rank, with a sufficient threshold independent of the width except through the base degree. It also gives a necessary normal form for every minimum class.

## Theorem

For m>=2 and g>=0 write g=am+b, 0<=b<m. Put

    q_i(g)=a+1_(i>m-b),
    R_m(g)=sum_{i=1}^m binom((q_i(g)+2-i)_++1,2)-1.

For any r>=1 let g be the least integer with R_m(g)>=r, and put

    Delta=R_m(g)-R_m(g-1)>0,
    h=R_m(g)-r,          0<=h<Delta.

Then for every integer

    n > N_g := (g+1)^2+floor(g^2/4),

we have the exact formula

    gon_r(K_m square K_n)=gn-h.                         (1)

In particular this proves all fixed-width, fixed-rank eventual numerical sequences (and also allows growing width and rank wherever the stated inequality holds). The previous eventual-affine theorem now has explicit slope g **and** explicit defect c_(m,r)=h. For m=2,3 the [two-row](two-row-all-ranks-agent8.md) and [three-row](three-row-all-ranks-agent8.md) theorems already eliminate the threshold entirely. Rank four is [exact for every rectangle](square-closure-agent8.md).

At degree gn-h, every class of rank at least r is equivalent to

    P^lift - E,        deg P=g,  E effective, deg E=h,   (2)

where P is an effective divisor on K_m and, for a range-<=m-1 representative Q~P sorted increasingly, its base block obstruction cost attains the maximum R_m(g)+1:

    sum_i binom((Q_i+2-i)_++1,2)=R_m(g)+1.              (3)

The balanced base class q(g) always gives rank >=r after subtracting any effective E of degree h. Exhaustiveness of which base classes satisfying (3) and which subtractions in (2) attain rank r is not asserted here (except for the previously resolved special families).

## 1. A weighted base-order majorization lemma

Write

    C(g)=R_m(g)+1,
    C(Q)=sum_i tri((Q_i+2-i)_+),
    tri(T)=T(T+1)/2,

where the entries of Q are sorted increasingly.

We first show that any integral degree-g base divisor class has a representative Q whose entries have range at most m-1. Choose one minimizing the sum of squares. Transferring m chips from a largest to a smallest coordinate is a principal change (fire the former and inverse-fire the latter), so the range is at most m. If the range is exactly m, repeatedly fire each vertex of the original maximum block once. More explicitly, firing one current maximum q_max reduces it by m-1 and increases all other entries by one; it now ties the raised minimum. After firing all original maximum-block vertices, both the original minima and the moved maxima have entry q_min plus the number of firings, while every other original entry lies between this value and it plus m-1. Thus the new representative has range <=m-1. This argument allows signed representatives.

For any sorted integral vector Q of degree g and range <=m (not necessarily an energy minimizer), the [base cyclic-majorization proof](all-complete-base-slopes-agent8.md), Section 1, gives

    C(Q)<=C(g).

Let S=C(g)-C(Q)>=0 be its slack, and take a representative of range <=m-1 as above. Partition its sorted entries into maximal equal-value blocks. For a block beginning at index i, let

    B=(Q_i+2-i)_+

be the largest positive staircase capacity within that block. Decrease just the first entry of this block by one. The resulting vector remains sorted: its preceding entry, if any, was strictly smaller. Its range is at most m, and its degree is g-1. Its block cost is C(Q)-B, because only one capacity decreases by one when positive. Applying the same majorization at degree g-1 gives

    C(Q)-B <= C(g-1) = C(g)-Delta,
    B >= Delta-S.                                      (4)

Thus every equal-value block has largest capacity at least max(0,Delta-S). This is the key additional inequality: a block with small capacity can occur only if the unweighted block-order obstruction already has slack.

Let H_v>=0 be arbitrary integer deficits assigned to the labeled base vertices, with total H=sum_v H_v. Permute the vertices of each equal-value block so the H_v are decreasing. The capacities in a block are B,B-1,...,1,0,..., truncated at the block length. Its total saving

    sum_{v in block} min(H_v,t_v)

is at least min(sum_block H_v,B). Indeed if there are at least B positive H_v, the first B each save at least one. Otherwise, if every H_v fits its capacity, the entire sum is saved; if some H_v exceeds its capacity at position j<=B, its saving B-j+1 and the preceding j-1 positive deficits save at least B altogether. These cases also cover a block shorter than B.

By (4), the total saving across all blocks is at least min(H,max(0,Delta-S)). Consequently there is a sorted representative and tie order for which

    sum_v [tri(t_v)-min(H_v,t_v)]
      <= C(g)-min(Delta,S+H).                          (5)

Here t_v=(Q(v)-nu(v))_+ for the acyclic order divisor of K_m, nu at position i equal to i-2. The elementary majorization also bounds max t_v<=floor(g/m)+1. Formula (5) holds for every degree-g class and every deficit vector, with no assumption that the class is effective or that H is small.

## 2. Arbitrary product divisors and the exact defect

Suppose D has rank at least r on K_m square K_n and degree d<=ng. Apply the [positive-resolvent and coordinate-quantile normalization](../../johnson-rook-scramble/im-results/quadratic-threshold-higher-pencils-agent8.md), Sections 1–2. Its sufficient hypothesis is precisely n>N_g, and it does not depend on the base size or maximum degree. It produces a fixed signed equivalent representative with column layers

    E_i=P+Z_i,

where P is an effective degree-k base divisor, k<=g, and every base coordinate has at least g+2 nonpositive deviations Z_i(v). Every effective covering witness can be written

    D'_i = n p_i + Z_i + x + L_(K_m) p_i,
    p_i>=0, x>=0, P'=x+sum_i p_i~P.

Let H_v=sum_i (-Z_i(v))_+, and H=sum_v H_v. The [generalized base-order staircase obstruction](all-complete-base-slopes-agent8.md), Section 3, gives for every base equivalent Q~P and order with capacities t_v<=g+2,

    rank(D)+1 <= sum_v [tri(t_v)-min(H_v,t_v)].         (6)

For clarity, that argument places the t_v descending positive staircase levels at distinct nonpositive deviations on each coordinate, saving at least min(H_v,t_v) demand chips by using the largest deficits. At any covering witness a level greater than x(v) forces a positive p_i(v). Thus P'(v)=x(v)+sum_i p_i(v)>=t_v for all v. But then Q-P' is principal and <=nu, contradicting the rank -1 of the base acyclic order divisor. No same-layer alignment of the staircases or auxiliary positivity of other deviations is needed.

Choose a balanced-range representative of degree k as in Section 1. Its unsaved staircase sum is <=C(k), and max t_v<=floor(k/m)+1<=g+1. If k<g, (6) gives rank(D)<=R_m(k)<=R_m(g-1)<r, impossible. Therefore k=g.

Now apply (5) to this degree-g class with its deficit vector H_v. All capacities are within the required bound, so (6) yields

    r+1 <= rank(D)+1 <= C(g)-min(Delta,S+H).

Since r+1=C(g)-h and h<Delta, we deduce

    S+H <= h.                                          (7)

This is the desired sharp inequality. Because sum_i deg E_i=d and deg P=g, we have

    ng-d = -sum_i deg Z_i <= H <= h.

Thus d>=ng-h. Conversely the [plane-section degeneration](all-complete-base-slopes-agent8.md), Section 2, constructs a balanced uniform lift of rank R_m(g) for g<mn, which holds under n>N_g. Subtracting any effective degree-h divisor gives degree ng-h and rank at least R_m(g)-h=r. This proves (1).

At equality d=ng-h, the net deficit is h. Inequality (7) forces H=h and S=0. Hence there are no positive deviations in any coordinate, E_i=P+Z_i with every Z_i<=0 and total negative degree h. This is precisely (2), and S=0 is (3). The argument also proves (7) for any rank-r class with d<=ng, not just at the minimum.

## 3. Consequences and scope

The eventual defect is no longer an unknown stabilization constant: c_(m,r)=R_m(g)-r. The result gives a single explicit quadratic sufficient threshold for every complete base and every rank. For example for m>=3 the first nine rank degrees, once their respective thresholds hold, are

    (m-1)n, mn-1, mn, 2(m-1)n,
    (2m-1)n-1, (2m-1)n,
    2mn-2, 2mn-1, 2mn.

The formula recovers the earlier quadratic two-row sequence but is no longer restricted to two rows. The weighted block inequality is entirely elementary and its savings argument handles all negative deviation distributions simultaneously. It gives a finite base-class necessary condition for complete minimum-class classification, in addition to the numerical theorem.

A matching all-class finite-width lower bound for arbitrary m>=4 and rank >=5 remains unresolved, as does exhaustiveness of the base-class constructions in (2)–(3) beyond previously classified ranks. The exact all-width rank-four theorem and full width-two/width-three numerical theorems are not conditional on this large-factor threshold.

Independent mathematical reviews and novelty adjudication are needed. No verified-original-problem count increment is claimed.
