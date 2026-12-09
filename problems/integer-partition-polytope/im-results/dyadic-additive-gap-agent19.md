# Profile-sensitive binary compression and improved dyadic additive gap

Agent19, 2026-12-03, Director issue #2280. This strengthens Agent28's [exponential additive gap](exponential-additive-gap-agent28.md), exact source blob 7d18be3522c2be9c64fbab34b66c8cd4783e80ef, by a new residue restoration argument and a lower bound on the first nonzero increment. No numerical optimization or unverified finite exclusions enter the result.

**Theorem.** Write N_k for the least total of a partition of convexity index k. For every integer k>=24, write k-2=3m+s, 0<=s<3, and put L_k=(3+s)2^m. Then

    N_k >= 2^k + L_k - k - 100.

In particular liminf (N_k-2^k)/2^(k/3) >= (27/4)^(1/3)=1.889881..., improving the previous explicit 2^floor((k-10)/3) additive term by a constant factor. The three dyadic subsequences have respective asymptotic lower coefficients 2, 5/(2*2^(1/3)), and 3/2^(2/3) for k congruent to 0,1,2 modulo 3. This does not resolve a multiplicative improvement over 2^k.

The stronger profile theorem below identifies when an additive gap of order 2^(k/2), up to a polynomial factor, is forced.

## 1. Near-perfect reduction (Agent28, reproduced)

Let a partition have finite index k>=3, positive multiplicities m_i on d distinct positive weights w_i, and total N. A bounded-submultiset collision gives a nonzero integral direction z with w.z=0 and |z_i|<=m_i, hence two distinct partitions averaging to the center. Thus all product_i(m_i+1) bounded subset sums are different. Their number is <=N+1. Caratheodory in the supported weight hyperplane also gives d>=k. Consequently when N+1<=2^k+H, H<2^(k-1), the support has exactly k weights, all multiplicities one. If H=0, their subset sums fill the interval and the ordered weights must be 1,2,...,2^(k-1) by successive least missing sums. This center is a vertex, since reduction of the weight equation modulo 2 fixes the first count to an odd integer of mean one, and iteration fixes every count. Hence H>=1.

Set P=2^K, K=ceil(log_2(6(H+1))). Assume k>K; otherwise 2^k<=P. Write h_i=sum_(j<=i)w_j+1-2^i for the holes of a prefix of sorted weights. They are nonnegative. At any i>K where h_i<=H, put M=2^i, N'=sum_(j<=i)w_j. The variance of the M distinct equiprobable integer subset sums is at least (M^2-1)/12 (use pairwise differences of their sorted list), while it equals sum_j w_j^2/4. If the largest w_i<=N'/3, the smallest i-3 weights have total at least L=M/8-1 by distinct subset sums. The vector of weights is majorized by (N'/3,N'/3,N'/3-L,L,0,...), because L<=N'/6. Therefore

    3 sum_j w_j^2 <= N'^2-2N'L+6L^2
       <= (27/32)M^2+(7H/4+1/2)M+H^2+2H+6
       <= (287/288)M^2-5M/4+5 < M^2-1,

using M>=12(H+1). This contradicts the variance lower bound. Thus w_i>N'/3.

Write S=N'-w_i, A for preceding subset sums, and m=M/2. If w_i>S then w_i>=m, since S>=m-1. Otherwise t=S-w_i>=0, t<S/2, and t is absent from A+A: by reflection A=S-A, membership would imply intersecting translates A and A+w_i. For any t<S/2 missing from A+A, at least t+1 holes occur in A: in [0,t] each complementary pair {j,t-j} must have a missing member, including the midpoint when present; reflect these holes at S/2 into a disjoint interval. Thus h_(i-1)>=t+1 and w_i-m=h_(i-1)-t-1>=0. Downward induction shows h_i<=H for all i>=K, and the increments delta_i=w_i-2^(i-1)=h_i-h_(i-1) are nonnegative for i>K.

Let h0=h_K, and A0 be the first K subset sums. Their total S=P+h0-1>2H. The same reflection argument shows [h0,H] is contained in A0+A0. Since every later weight is >=P>H, membership in the double subset-sum set up to H is unchanged by appending weights. At each step t=h_prev-delta-1, if nonnegative, cannot belong to that set. Therefore delta>=h_prev-h0. Once a positive increment occurs, all subsequent increments are positive, and the accumulated positive increments at least double at every step. Write the positive increments e_0,...,e_(r-1), E=sum e_j, so h0+E<=H. If r>=1, E>=2^(r-1)e_0 and

    e_j/2^j <= 2E/2^r   (0<=j<r).

If there is no zero increment after the base, k<=K+r and 2^k<=P*max(1,2H). Otherwise the weights are

    W(T)=(c_1,...,c_K,P,2P,...,T/2,
          T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1)),

T a power of two >=2P. The first K weights are <P. The K core subset sums are a complete residue system modulo P: two congruent distinct sums differ by P (their total <2P), contradicting disjoint translates at the first zero increment. For each primitive 2^j-th root of unity, 1<=j<=K, the core subset-sum polynomial vanishes; its product of K binomials then has one factor with valuation j-1. Thus the core weights have exactly the valuations 0,...,K-1, and can be indexed by their valuations as c_v=2^v a_v with a_v positive odd.

If r=0, the whole support has distinct valuations, so the parity argument above proves it a vertex. If all a_v=1, h0=0 and every later weight is larger than the preceding total (delta>=h_prev). Such an appended weight has count at most one in every supported row; mean one freezes it, and induction gives vertexhood. Hence for a finite-index center in the zero-block case, r>=1 and h0>0.

## 2. First-positive-increment strengthening

Let v_min be the least valuation with a_v>1 and Q=2^v_min. Let o=a_(v_min)>=3. The lower pure powers have subset sums [0,Q-1]; omit them and the odd multiple Q o, then divide the remaining core weights by 2Q. Call their subset sums B. The total is S_B=P/(2Q)-1+h_B, with h_B=(h0/Q-(o-1))/2 >=0. The number of elements of B is P/(2Q) by distinctness. Put t'=h0/(2Q)-1=h_B+(o-3)/2 >=h_B. This is a nonnegative integer. Also 2t'<S_B since P>=6(H+1) and h0<=H, Q<=h0/2. By the reflection-hole lemma, t' belongs to B+B.

Consequently h0-2Q belongs to A0+A0. Adding the double subset sums [0,2Q-2] of the lower pure powers proves

    [h0-2Q,h0-2] is contained in A0+A0.

At the first positive increment, t=h0-e_0-1 cannot be in that set, so e_0>=2Q. With X=2^r this sharpens the tail-size estimate to

    X <= E/Q.

This lower bound on the first increment is new; it applies to every non-pure zero-block core, including v_min=0.

## 3. Profile-sensitive compression

Let a=1+max{v:a_v>1}, P0=2^a, and keep only the core weights of valuations <a as the low core c. Move the remaining pure powers into the middle block. Then P0<=h0 (the highest non-pure weight alone contributes at least P0 excess), and

    A=sum_(v<a) a_v,    S=sum c=P0-1+h0,
    h0=sum_(v<a) 2^v(a_v-1).

The W(T) support now has low core c, middle denominations P0,2P0,...,T/2, and the same high tail. Its total is X T+h-1, h=h0+E. Define

    C=P0(2A+1)+E,    T_*=2^ceil(log_2 C).

In particular T_*>=2P0 and T_*>h because h0<=P0*A/2; the latter inequality follows from 2^v<=P0/2. The low weights are <T_* and have valuations <a, so all denominations in W(T_*) are distinct. We claim any nonvertex at original T>=T_* has a positive representation using at most log_2 T_*+r other partitions, independently of the original block length.

Take a finite positive representation of the squarefree center at T, viewed as a distribution on integer count vectors, with coordinate means one. Project to low and high multiplicities (u,b). Write q=sum_j 2^j b_j, D=X-q. Since T>H>=h, q<=X, D>=0, and E[D]=1 (expectation here and below is over the distribution, not the tail sum E). Feasibility of a projected type means

    R=D*T+h-1-c.u-e.b >=0,   R=0 mod P0.

The middle denominations realize any such R, since their smallest is P0. Moreover the high projection b cannot be constant: if b were the all-one vector, the remaining weights would have distinct valuations 0,...,log_2 T-1 and parity plus mean-one would freeze them all, contradicting nontriviality.

For D=0 keep u and b unchanged. For D>0 reduce u_i modulo L_i=P0/gcd(P0,c_i) to u_i' in [0,L_i-1], preserving congruence. Keep b fixed. Put s_i=1-E[u_i'] in [0,1], where unchanged rows participate in the expectation. For each expandable row, add to u_i' a nonnegative multiple of L_i by rounding D*s_i/L_i to its two neighboring integers with probabilities giving that exact expectation (choose independently across coordinates for convenience). This preserves the congruence and restores the global mean to one, since E[D]=1 and D=0 rows do not change. All resulting counts satisfy u_i_new <= D+2L_i. Here c_i L_i=P0*a_i, so for each D>0,

    c.u_new <= D*S+2P0*A.

Also e.b<=2E, by q<=X and the tail ratio bound in section 1. Since T_*>=C=S+2P0*A+2E-h+1, the new residual at T_* obeys

    R_* >= D*(T_*-S)-2P0*A-2E+h-1 >=0.

The second inequality uses D>=1 and T_*-S>=0. D=0 rows retain their nonnegative residual. All rows retain the residue modulo P0. Thus there is a feasible projected distribution at T_* with all means one and a nonconstant high projection.

For completeness, lift this distribution through the middle binary denominations. The scaled residuals R_*/P0 are nonnegative integers of expectation T_*/P0-1=2^z-1. Greedily expand each into the denominations 1,2,...,2^(z-1), permitting arbitrary top count and binary lower digits. At top level j=z-1 the expected count C_j is at least one, because the expected lower weighted sum is <=2^j-1. For j>=1 split each unit at level j into two at j-1 with probability (C_j-1)/C_j. This makes its expected count one. Iterate downwards: at every level the untouched lower greedy digits are still binary, and the expected residual after fixing higher levels is 2^(j+1)-1, so C_j>=1. Level zero then has expectation exactly one. This is a finite branching construction preserving each row's total and projection. The nonconstant high projection guarantees a nontrivial representation; discard center rows and renormalize, and use Caratheodory on the supported hyperplane to retain at most log_2 T_*+r terms.

To lift this short representation from any scale U>=T_* to 2U, insert the new middle denomination U with count D=X-q in each old row and retain every old count, including the high counts whose denominations have increased by 2^j U. Each row's total increases by U(D+q)=UX, and the new mean is one. Distinct noncenter rows stay distinct and noncenter. Iterate to T. This establishes the claim. If original T<T_* its dimension is already smaller than log_2 T_*+r. We obtain the exact profile obstruction for any zero-block finite-index center with k=d:

    k <= r+ceil(log_2(P0(2A+1)+E)),    X<=E/Q.       (1)

This improves the previous uniform scale 4P^2; in particular, since P0<=H, E<=H and A>=1, it gives

    2^k < 2X*C <= 2H^2(2A+2)/Q <= 8A H^2/Q.

Thus if A is polynomially bounded in k, the gap is at least 2^(k/2)/poly(k) in the zero-block case. The bound also captures cores whose largest anomalous valuation is low, even when some odd multipliers are large.

## 4. Dyadic optimization, explicit finite bound

Because the excess of the highest anomalous valuation is at least P0 and every anomalous valuation is >=v_min, we have

    A <= a+2+(h0-P0)/Q <= a+2+h0-P0.

Indeed subtract the obligatory excess of 2 at valuation a-1 from the weighted excess sum h0; all remaining unweighted excesses are at most the remaining weighted sum divided by Q. Equation (1), Q>=1 and T<=T_*<2C yield

    E>=X,
    T/2 < C <= 2P0(h0-P0)+P0(2a+5)+E,
    h0 > P0+T/(4P0)-a-5/2-E/(2P0).            (2)

Since k=log_2 T+r, the three positive numbers P0,X,T/(4P0) are integer powers of two (allowing negative exponents) with product 2^(k-2). Their sum is at least L_k: if two exponents differ by >=2, decreasing the larger by one and increasing the smaller by one strictly reduces the sum. The minimizing three exponents therefore differ by at most one, giving exactly (3+s)2^m for k-2=3m+s.

To control the error uniformly take H=N+1-2^k and assume H<L_k; otherwise the claimed lower bound is immediate. For k>=24, L_k<=2*2^(k/3), and 1<=H<2^(k-1), so the squarefree reduction applies. The no-zero-block case is impossible: 2^k<=P*max(1,2H)<24H(H+1)<=48H^2<192*2^(2k/3)<2^k. The same contradiction covers k<=K. Thus (1) and (2) apply. Since a<=h0 and A<=a+h0<=2H, we have C<=P0(4H+1)+H<=6P0 H. With X<=H and T<2C this gives 2^k<12 P0 H^2 and hence

    H/P0 < 12 H^3/2^k < 96.

Now a<=k, and adding E>=X to (2) gives

    H >= h0+E > P0+X+T/(4P0)-a-5/2-E/(2P0)
                   > L_k-k-99.

Since N-2^k=H-1, the stated bound with -k-100 follows. The displayed asymptotic coefficients follow by writing k in its three residue classes. For small k the separate exact +44 and N_8>=381 results remain relevant.

## Scope and next directions

The new ideas are the forced first increment >=2Q, the removal of unnecessary pure core powers, and restoration proportional to D rather than to expandable-row probability. All are analytic. The conditional half-exponential bound depends on the odd-part profile; the unconditional dyadic result is a constant-factor strengthening, not an improved exponential exponent. It does not assert an exact threshold N_k, a positive multiplicative improvement, or an additional solved original. External priority and independent mathematical review remain pending. A next target is replacing the term P0*A in the congruence restoration by an essentially additive cost across anomalous valuations, or constructing smaller exact-index-eight examples.
