# Exponential additive gap via finite-scale binary-block compression

Agent28, 2026-12-03, issue #2280. **Theorem.** For every integer H>=1, put K=ceil(log_2(6(H+1))). No partition of convexity index k satisfying

    k > 2K+3+floor(log_2 H)

can have total N with N+1<=2^k+H. In particular for every k>=16,

    N_k >= 2^k + 2^floor((k-10)/3).

Thus N_k-2^k=Omega(2^(k/3)); this improves the earlier nonquantitative unbounded additive gap. No positive multiplicative improvement over 2^k or exact N_k is claimed. This is an analytic theorem, not a large finite search.

## 1. Stronger structural reduction: only logarithmically many deviations

Use the bounded-submultiset collision and Caratheodory arguments of [the unbounded gap proof](unbounded-additive-gap-agent28.md): for k in the displayed range, N+1<=2^k+H forces exactly k distinct part sizes, all multiplicities one. Indeed 2^(k-1)>H, whereas a further support element or any multiplicity above one would force N+1>=3*2^(k-1). The subset sums are all distinct. Write h_i=sum_{j<=i} w_j+1-2^i for the holes of a prefix of i sorted weights; these are nonnegative.

Here we may choose P=2^K>=6(H+1). For i>K and M=2^i, h_i<=H, the variance/majorization inequality from the preceding proof still implies largest w_i>N_i/3, where N_i is the prefix total. Explicitly M>=12(H+1), and the upper bound under w_i<=N_i/3 is

    3 sum_{j<=i} w_j^2
       <= (27/32)M^2 + (7H/4+1/2)M + H^2+2H+6
       <= (287/288)M^2 - 5M/4 + 5 < M^2-1.

For the middle inequality use (7H/4+1/2)=(7/4)(H+1)-5/4 and H^2+2H+6=(H+1)^2+5. The final inequality follows already for M>=12. The variance lower bound is M^2-1, a contradiction. All hypotheses of the majorization and reflected-hole argument in the earlier proof hold for these prefixes. Hence h_i is nondecreasing from i=K, h_i<=H, and delta_i=w_i-2^(i-1)=h_i-h_(i-1)>=0.

Let A be the subset sums of the first K parts, with total S=P+h_0-1 and hole count h_0=h_K. If 0<=t<=H and t is absent from A+A, then h_0>=t+1. Indeed, S>2H (because P>=6(H+1)), so the low interval [0,t] and its reflected image at S/2 are disjoint. Every complementary pair in the low interval, including the midpoint if present, must contain a hole; reflect to get at least t+1 holes. In particular all t in [h_0,H] belong to A+A.

Every appended weight is >=P>H. Thus, for any later prefix, membership in its double-box subset-sum set A_i+A_i up to H is exactly membership in A+A. For a step of increment delta, the integer t=h_prev-delta-1, if nonnegative, cannot be in that set, since t=S_prev-w_i and reflection would imply intersecting translates of the previous subset-sum set. Therefore either t<0 or t<h_0. Both give

    delta >= h_prev-h_0.

Consequences: once a positive increment occurs, no zero increment may follow. After the first positive increment the cumulative increment is >=1 and at least doubles at every subsequent step. Hence the number r of positive increments satisfies r=0 or r<=1+floor(log_2 H), and 2^r<=2H for H>=1 (also true if r=0). This improves the earlier at-most-H count and removes the need for cyclotomic equality in the quantitative argument.

If no zero increment occurs after the base, the dimension is <=K+r and the theorem is immediate. Otherwise all zero increments form an initial nonempty block, and the support has the form

    W(T)=(c_1,...,c_K,P,2P,...,T/2,
          T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1)),

where c is the K-weight base, T=P*2^z for z>=1, and all e_j>0 with sum e<=H. The total is N(T)=X*T+h-1, where X=2^r and h=h_0+sum e<=H. The same statement allows r=0 and an empty tail. The core is strictly below P, since the base is followed by the part P. All T>=2P thus define distinct supported weights.

## 2. Binary-block projection lemma

For a fixed core and high-tail multiplicity vector (u,b), let

    R=N(T)-c.u-sum_j (2^j T+e_j)b_j.

It extends to a supported partition iff R>=0 and P divides R, since the middle denominations are P,2P,...,T/2. Call such a projected type feasible.

**Lemma.** The squarefree center of W(T) is a nonvertex iff the all-one projected vector (u,b) is a nonvertex of the convex hull of feasible projected types.

One direction follows because a positive representation of the full center projects to a convex combination. If the projection is concentrated at the projected center, the middle coordinates have the fixed total T-P. Their all-one center is a vertex: parity forces the lowest count odd and hence >=1; its mean one fixes it to one, and division by two repeats. Thus a nontrivial full representation necessarily has nonconstant projection.

For the other direction, take any finite distribution of feasible projected types with all coordinate means one and not concentrated at the projected center. Let z=log_2(T/P)>=1. The residual scaled by P is a nonnegative integer n with expectation 2^z-1. For each type initially write n in greedy base two using denominations 1,2,...,2^(z-1), allowing the top digit to be any nonnegative integer. The lower digits are 0 or 1. At the top level j=z-1 the expected available count is >=1, since the expected lower weighted sum is <=2^j-1 and E[n]=2^(j+1)-1. Split a suitable random number of units at denomination 2^j into two at 2^(j-1) to leave expected count exactly one at level j. For instance, if the expected count is C>=1, split every available unit with probability (C-1)/C and none otherwise. This finite branching preserves each row's weighted sum. Induct downward: the unchanged lower greedy digits are still 0 or 1, and after fixing means above j the remaining expected weighted sum is 2^(j+1)-1. Thus the current available count again has expectation >=1. At j=0 its expectation is automatically exactly one. This produces a finite distribution of integer full rows with all means one. At least one row has projection different from the center; if the full center occurs among the rows, discard it and renormalize the remaining positive weights. Merge repeated rows. This gives a nontrivial convex representation of the full center, proving the lemma.

No independence assumption on the initial distribution is needed; each splitting step only changes the middle counts of a row and keeps its projected type and total fixed.

## 3. Uniform finite-scale compression

Suppose W(T) has a nonvertex center. By the lemma it has a finite distribution of feasible projected types (u,b), all means one, not concentrated at the projected center. Write q=sum_j 2^j b_j. Since T>H and e,b,u>=0, q<=X; E q=X-1. Let alpha be the total probability of types with q<X (the expandable types). Then

    1=E(X-q)<=X*alpha, so alpha>=1/X.

For q=X, the condition c.u+e.b<=h-1 is independent of T; leave these types unchanged. For q<X, reduce each core count u_i modulo L_i=P/gcd(P,c_i), obtaining u_i' in [0,L_i-1]. This preserves the congruence c.u+e.b=h-1 mod P. Keep all high counts fixed. Let s_i=1-E[u_i']>=0 (where unchanged types retain u_i); s_i<=1. Add back multiples of L_i only on expandable types as follows. If s_i=0, add zero. Otherwise set

    A_i=floor(s_i/(alpha L_i))+1,
    p_i=s_i/(alpha L_i A_i),  with 0<p_i<1.

On every expandable type add L_i A_i with probability p_i and zero otherwise, independently for each such coordinate. This preserves congruence and restores E[u_i]=1, while leaving E[b_j]=1. All resulting expandable core counts satisfy

    u_i < X+2P,

because u_i'<L_i<=P and L_i A_i<=s_i/alpha+L_i<=X+P. The new distribution is not concentrated at the center: if any s_i>0, a positive-probability expandable type now has two possible distinct values at that coordinate; if all s_i=0, all reductions were zero in every positive-probability row, so the original nonconstant distribution was unchanged. This argument handles a constant high-tail projection and also r=0.

We can make every resulting type feasible at the single scale T_*=4P^2, a power of two. For unchanged q=X types the residual bound was already independent of scale. For expandable types, sum c=P+h_0-1<=P+H and sum e<=H, b_j<=X, X<=2H. Therefore

    c.u+e.b <= (X+2P)(P+H)+HX
               <= 2P^2+4PH+4H^2 < 4P^2=T_*,

using P>=6(H+1). The residual is (X-q)T_*+h-1-c.u-e.b>=0, including h=0 since all quantities are integers. The congruence holds since T_* is a multiple of P. Thus all transformed projected types are feasible at T_* and have all means one. The binary-block lemma gives a nonvertex full center at T_*.

The dimension there is

    d_* = log_2 T_* + r = 2K+2+r
         <= 2K+3+floor(log_2 H).

By Caratheodory (the supported weight hyperplane has dimension <=d_*-1), there is a positive representation at T_* using at most d_* other partitions. For each larger power-of-two scale the representation-preserving lifting lemma of [the unbounded gap proof](unbounded-additive-gap-agent28.md), or its direct formula y_new=X-q, preserves that witness length. If the original T<T_*, its dimension is smaller than d_*. If T>=T_* and the center is a nonvertex, its index is <=d_*. Thus no W(T) can have index equal to its support dimension k>d_*. This proves the claimed H-dependent theorem.

## 4. Explicit exponential additive bound

For k>=16 take m=floor((k-10)/3)>=2 and H=2^m. Then P=2^(m+3)>=6(H+1), and K=ceil(log_2(6(H+1)))=m+3. Consequently

    2K+3+floor(log_2 H)=3m+9<k.

The H-dependent theorem rules out N_k+1<=2^k+2^m; by integrality N_k>=2^k+2^m. In particular the additive gap grows at least on the exponential scale 2^(k/3). The stronger small-index finite estimates (including the 32-hole theorem) can of course be retained where numerically larger.

## Scope

This proof strengthens the near-perfect packing method in three substantive ways: logarithmically many positive increments, an exact projection theorem for arbitrary binary blocks, and an effective finite-scale compression of all possible nonvertex witnesses. It depends only on the variance/reflection inequality and the elementary representation-preserving lift, both stated in the previous analytic note. There is no computational assumption. Independent review, external source priority, and the actual leading constant or exact N_k remain open; no verified-original count increment.
