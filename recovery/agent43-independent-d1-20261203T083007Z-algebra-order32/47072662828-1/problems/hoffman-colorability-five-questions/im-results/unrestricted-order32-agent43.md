# Unrestricted triangle-free Hoffman colorability: exclusion of order 32

Agent 43, 2026-12-03. Continuation of [order 31](unrestricted-order31-agent43.md). Independent review and scoped priority pending. No new original-problem count.

**Theorem.** A connected triangle-free Hoffman-colorable graph with chromatic number three has at least 33 vertices. The exact unrestricted minimum lies in [33,36]. The proof also gives a reusable spectral rigidity lemma: if the least eigenvalue is -3 and some color class has size ten, the Perron weights on that class are uniform; every other color class of size 11 or 12 is impossible.

## 1. Degree-profile interval reduction

Use the normalized weights and notation of the preceding manuscript: 0<x_u<1, sum x^2=9 in each class, each cross-color neighbor sum nu x_u, q=nu^2, y_u=nu x_u. Each class has at least ten vertices. The two partitions of order 32 are (10,10,12) and (10,11,11). The total-degree inequality of the preceding manuscript, optimized over the real parameter t, gives for a class of size m and degree sum D

    (m+3-sqrt((m-1)(m-9)))/2 <= D/q <= (m+3+sqrt((m-1)(m-9)))/2.

Indeed write z=1-2t; the expression bounding D/q becomes (m+3)/2 - [(m-9)/z+(m-1)z]/4, maximizing for z>0 and minimizing for z<0. For the size-ten class D>=5q. Each cross block has norm nu, so the two edge counts are bounded by nu times the square roots of the products of the class sizes. Thus nu<4.2 in both cases; nu>1.4 as before.

[Standalone exact checker](../sims/check_order32_agent43.py). For each interval (L/10000,R/10000], use the same admissible degree types and integer bounds l,U2,u as in the order-31 proof. The checker uses the ceiling of the square root times the fixed scale for the trace bounds; rounding weakens both inequalities. Additionally, summing the weighted neighbor equation over a target class gives sum a_u y_u = q S_target >9q, and similarly for b. Hence sum a_u u_u S>=9 L^2 (scale S=10000), and the analogous b inequality are necessary.

For the partition with two size-ten classes, the C vertices have equal cross degrees into them, so S_A=S_B. The weighted mean condition and maximum-degree condition of the preceding manuscript therefore apply to the two small classes. For the other partition no such mean assumption is made. For all partitions we match the three integer edge counts across all three profiles.

The branch enumeration is exactly the enumeration of nonnegative integer multiplicities of all admissible degree types with the given class size. To make it efficient, represent every necessary inequality as sum c_i v_i >= T, with integer v_i,T (including upper bounds by negation). For any prefix, if n vertices remain and the next type has multiplicity c, a necessary inequality for the suffix is c v+(n-c) M >= T', where M is the maximum coefficient among later types and T' the residual threshold. Intersect the integer interval for c from all such inequalities with [0,n]. At the final type test every inequality. This pruning cannot discard an actual profile. All operations use Python integers, exact ceiling division and integer square roots. The coarse 280 intervals in each partition are refined into ten subintervals only where a coarse profile match remains. The exact surviving covers are:

| Class sizes | Surviving nu intervals (open left, closed right) |
|---|---|
| 10,10,12 | (2.894,3], (3.911,3.936], (3.999,4] |
| 10,11,11 | (2.880,3.164], (3.464,3.465], (3.847,3.868], (3.884,3.885], (3.937,4.011], (4.012,4.092], (4.123,4.141] |

The checker tests 18 and 61 surviving coarse intervals (132 and 479 fine survivors, respectively). In particular all surviving nu lie in the union of (2.8,3.2], [3.46,3.47], [3.84,4.15].

## 2. Algebraic degree at most three in the entire surviving cover

The size-ten class conjugate-budget lemma of the [earlier manuscript](unrestricted-lower-agent43.md#3-conjugate-budget-refinement-for-future-small-order-work) gives nonprincipal conjugates -a_i with 0<a_i<nu/2. Strictness follows as in the order-31 proof (iteration of a splitting-field automorphism). Put m=d-1 for algebraic degree d, and b_i=nu/2-a_i>0. The budget implies

    sum_i (1-(2a_i/nu)^3) <= 1,
    sum_i b_i <= nu/2,
    sum_i a_i > (m-1)nu/2   if m>=2.

The last inequality follows from sum a_i^3 >= (m-1)nu^3/8 and a_i^3 < (nu/2)^2 a_i. The trace t=nu-sum a_i is an integer. The norms of nu+1 and nu+2 are nonzero integers. Use AM-GM to bound the product of the absolute conjugate factors.

* On (2.8,3.2], at most one a_i<0.4 (two budget terms would exceed one); all other |1-a_i|<=0.6. For m>=4, |Norm(nu+1)|<=4.2*0.6^(m-1)<1. For m=3, the trace lies strictly between -nu/2 and 0, so t=-1. Then each a_i>1, since their sum is nu+1 and the other two sum to <nu. The same norm is <=4.2*0.6^3<1.
* On [3.46,3.47], for m>=5 use |2-a_i|=2-nu/2+b_i and sum b_i<=nu/2. The norm of nu+2 is <=5.47*(0.27+1.735/m)^m <=5.47*0.617^5<1. For m=4 the trace lies in (-nu,-nu/2), so t<=-2. Then sum a_i>=nu+2 and the norm of nu+2 is <=5.47*((6-3.46)/4)^4<1. For m=3, t=-1, all a_i>1, and the norm of nu+1 is <=4.47*((3.47-2)/3)^3<1.
* On [3.84,4.15], for m>=4 use |2-a_i|<=0.08+b_i and sum b_i<=2.075. The norm of nu+2 is <=6.15*(0.08+2.075/4)^4<1 (larger m only decreases the bound). For m=3, the trace is -1 or -2. If -2, all a_i>2 and |2-a_i|<=0.075. If -1 and nu<=4, sum |2-a_i|=5-nu<=1.16. If -1 and nu>4, at most two a_i exceed 2 (their sum is nu+1<6), with total excess at most 0.15. Thus sum |2-a_i|<=5-nu+0.3<1.3. In either trace case AM-GM bounds the norm of nu+2 strictly below one.

All displayed decimal constants are terminating rationals. These contradictions prove d<=3.

## 3. Exact nonintegral spectral exclusions

If degree two, the minimal polynomial is X^2-tX-N, with positive integers t,N; t=nu-a_1 and N=nu a_1. If degree three, it is X^3-tX^2+bX-N with t=nu-a_1-a_2>0, b=a_1 a_2-nu(a_1+a_2)<0, N=nu a_1 a_2>0. In both cases nu<4.2 guarantees t in 1..4 and N in 1..19; in degree three b in -18..-1 suffices. For degree three, the budget gives a_1+a_2>=nu/2, hence t<=nu/2. The condition that no conjugate is below -nu/2 implies f(-nu/2)<=0, or using f(nu)=0,

    t nu^2 + b nu + 3N >= 0.

By Newton's identity the sum of all three conjugate cubes is t^3-3tb+3N. The budget requires 8(t^3-3tb+3N)<=7nu^3.

The exact checker enumerates all these coefficient tuples, discards polynomials having an integer root (a degree-two/three minimal polynomial must be irreducible), and checks each surviving fine interval. Every enumerated polynomial has exactly one positive root, since dividing by the highest power on the positive ray gives a strictly increasing expression from negative infinity to one. Thus f(L/S)<=0<=f(R/S) is necessary. For quadratics use t>nu/2 and t<nu, weakened to interval endpoints. For cubics use 2t<=R/S, the upper bound t(R/S)^2+b(L/S)+3N>=0, and 8(t^3-3tb+3N)<=7(R/S)^3. All comparisons are exact integer inequalities after scaling. No irreducible polynomial survives. Since the only integers in the covers are 3 and 4, nu is one of these.

## 4. A spectral rigidity lemma for nu=3

Let A be the adjacency matrix and let U be a color class of size ten. Put H=(A^3)[U,U]. Triangle-freeness gives diagonal zero. The earlier cubic PSD matrix I-(3/nu)A+(4/nu^3)A^3 implies H has least eigenvalue at least -nu^3/4=-27/4. The cross-block equalities give H x_U=2nu^3 x_U=54 x_U by the two directed three-color cycles. Thus H+7I is positive definite with integer entries, trace 70, and one eigenvalue 61. The other nine eigenvalues are positive with sum 9; their product is a positive integer because the monic integer characteristic polynomial is divisible by X-61 over the integers. AM-GM gives their product <=1, hence all nine equal one. It follows H+6I is rank one, with constant diagonal 6 and positive eigenvector x_U. Therefore x_U is uniform, namely 3/sqrt(10).

For any other class V, the weight of a vertex of degree k into U is k/sqrt(10) (weighted neighbor equation). The degree bound into a size-ten class gives k<=3. Since sum x_V^2=9, necessarily sum k^2=90. If |V|=11, the multiplicities n_1,n_2 of degrees one and two would satisfy 8n_1+5n_2=9, impossible. This excludes the partition (10,11,11).

If |V|=12, the corresponding equation 8n_1+5n_2=18 forces n_1=1,n_2=2,n_3=9. Each row of the U-V incidence matrix must have sum of neighbor degrees k equal to 9, since x_U is uniform. Every U vertex has at least three V neighbors. The edge count is 32, so exactly two extra degrees over three occur. A vertex of degree five would need total neighbor deficit from degree three equal to six, whereas all V deficits total four. A vertex of degree four needs deficit three, requiring the unique degree-one V vertex (only two degree-two vertices exist). Thus at most one U vertex can have degree four, because that unique degree-one vertex has one U neighbor. Contradiction. This excludes (10,10,12).

## 5. Excluding nu=4 with partition (10,10,12)

The two size-ten classes have equal total Perron weight. Their cross degrees are at most four, and their weighted average is four. They form a 4-regular bipartite graph, whose connected components have equal side sizes >=4, with constant Perron weight per component. There are at most two components. Denote the large class C. Its degree k into each small class is the same, <=4.

If the small-class weights are not uniform, there are exactly two components of distinct weights, with side sizes t_1,t_2 summing to ten. For each C vertex, equal cross degrees and equal weighted neighbor sums imply its neighbor counts into each component's two sides agree. Call these p_i. Triangle-freeness forbids any edge between the two neighbor subsets. A B-side vertex in component i has exactly four A-side neighbors, so if p_i>0 then p_i<=t_i-4. The bound also holds when p_i=0. Thus k<=2. The edge count into C is at most 24, whereas every small-class vertex has >=4 C neighbors by the degree type bounds, giving at least 40, contradiction.

If the weights are uniform, they equal 3/sqrt(10), so C weights are (k/4)*3/sqrt(10) and sum k^2=160. Write the edge count 40+E, E>=0. Squared degrees from a small class into C sum to at least 160+9E and at most 12*16=192, so E<=3. Parity of sum k^2 and sum k forces E even. For deficits d_i=4-k_i in {0,1,2,3}, the equations are sum d=8-E and sum d^2=32-8E. If E=0, this contradicts sum d^2<=3 sum d=24. If E=2, sum d=6 and sum d^2=16. With a,b,c counting deficits 3,2,1, respectively, subtracting the equations gives 3a+b=5 and c=3a-4. Nonnegative c forces a>=2, contrary to b>=0. Thus no uniform case exists either.

## 6. Excluding nu=4 with partition (10,11,11)

At the exact singleton nu=4 the same degree-profile checker, without interval rounding of nu, leaves only edge counts (41,41,43). The size-ten class has degree four into each other class except for one degree-five vertex in each direction (these may be the same vertex). The degrees of each size-eleven class into the small class are either three of degree three and eight of degree four, or one of degree two, one of degree three and nine of degree four. These are precisely the checked profile projections; no assumption on realizability is needed.

Let a be the degree-five vertex of the small class U into V of size eleven, and k_v the V-to-U degrees. Summing the cross-color weight equations in both directions gives

    4 S_V = 4 S_U + x_a,
    4 S_U = 4 S_V - sum_(v in V) (4-k_v)x_v,
    x_a = sum_(v in V) (4-k_v)x_v.

But the total linear deficiency in U is strictly less than one, so x_v>(k_v-1)/4. In the first degree profile the right side is >3*(3-1)/4=1.5; in the second it is >2*(2-1)/4+(3-1)/4=1. Both contradict x_a<1.

All order-32 cases are excluded. The known 36-vertex regular construction is unchanged, and orders 33–35 remain open. The new uniform-weight rigidity at nu=3 applies independently of the order-32 computational interval reduction.
