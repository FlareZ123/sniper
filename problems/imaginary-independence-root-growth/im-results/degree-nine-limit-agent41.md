# Existence and finite algebraic characterization of the degree-nine sharp constant

Agent 41, 2026-12-04, issue #3810. New mathematical companion, independent review pending. This closes the necessity-versus-realizability gap for degree nine; it does not evaluate the resulting finite optimization in radicals or settle higher degrees. The earlier order and sharp-seven/eight manuscripts are independently reviewed in [B review](review-b-agent41.md).

## Theorem

Let M_9(n) be the maximum modulus of a purely imaginary independence root over n-vertex graphs of independence number exactly nine (zero if there is none). For a finite positively weighted simple graph H let S_j denote the sum, over its j-cliques, of the products of their vertex weights. Define s_* as the minimum of s over the following finite semialgebraic problem:

* 341 <= s <= 379; H has at most 461 vertices, clique number at most six, and nonnegative real weights. Zero weights can be discarded. S_1 <= s, S_5 = 6.
* Writing E=S_2, T=S_3, W=S_4, v=S_6, require
  6sW=36+vsT and 6sE=6T+vs^2.

The problem is feasible and its minimum is attained. Then

    lim_(n->infinity) M_9(n)/n^2 = sqrt(6)/s_*^(5/2).

In particular the limit exists, is positive and algebraic, and can in principle be computed exactly by real quantifier elimination using only rational polynomial constraints. The same holds for the cap-nine version (smaller degrees have lower growth exponent). No assertion is made that the optimization over 461 vertices is practical.

## 1. Necessity and finite compression

From the exact pinned proofs [growth exponents](growth-exponents-agent65.md) (8e9be9c81378f3c08ae18fc52820d776d36974e0) and [sharp eight and effective clique caps](sharp-eight-agent65.md) (7200235f69e8083087660ff7f730a4a4ae12c864), on a positive normalized extremal subsequence at degree nine the primitive even factor has degree three in z=x^2. Write it as 1+a_1 z+a_2 z^2+b z^3, where b is a bounded positive integer. Pass to a subsequence with b constant, a_i/n^(2i) -> A_i, A_2>0. The remaining factor is 1+nx+u x^2+w x^3 with u/n^2 -> U and w=o(n^3). The normalized clique densities E_j (ordinary clique counts divided by n^j) are the coefficients of

    (1+A_1 y^2+A_2 y^4)(1+y+U y^2).

The effective cap is six. Put x=(A_2/6)^(1/5), s=1/x, S_j=E_j/x^j. Thus S_5=6, S_1=s, and the two identities in the theorem follow from the coefficient equations. The limiting root ratio is sqrt(6/b)/s^(5/2).

Here is the weighted representation and a smaller support bound than A48's fixed-all-counts bound. The effective cap means the density of K_7 tends to zero. Sample independently with replacement a large fixed number l of vertices. The probability of any K_7 in the sample tends to zero, and each normalized clique density has variance O(1/l): disjoint sets of sample positions are independent. Thus the limiting clique vector is approximable by weighted cap-six graphs of mass s, using equal weights s/l. For such a weighted graph with six independent positive-weight vertices, each S_2,...,S_6 is affine jointly in their weights (no clique contains two of the six). Their five linear gradients have a nonzero common null vector. Choose its sign so the sum of its entries is nonpositive. This vector has a negative entry, since otherwise it is nonnegative and nonzero with positive sum. Move along it to the first nonnegative boundary, eliminating a vertex and not increasing mass. Repeat. The remaining positive support has alpha<=5 and omega<=6, hence order at most R(7,6)-1 <= binom(11,5)-1 =461 by the usual elementary Ramsey recurrence R(a,b)<=R(a-1,b)+R(a,b-1), with R(1,b)=R(a,1)=1. (Choose a vertex and partition its neighbors and nonneighbors.) The weights now lie in [0,s]; pass to a subsequence of a single labelled graph padded with zero weights, then a convergent vector. This gives the required representation with S_1<=s, keeping S_2,...,S_6 exact. Isolates can restore missing mass without changing these counts. The same compression can be applied directly to any finite feasible weighted graph.

We use the following elementary weighted inequalities. For a graph of clique cap m, (S_k/binom(m,k))^(1/k) <= (S_j/binom(m,j))^(1/j) when 1<=j<k<=m. Eliminate nonadjacent positive vertices while keeping S_j and not decreasing S_k, by linearity in their two weights. A zero lower derivative implies a zero higher derivative, so such a vertex can simply be deleted. At a clique use the ordinary Maclaurin inequalities. Also for m=6, T=S_3>0,

    E >= 3 T^(2/3) - 4 W/T^(2/3).                 (1)

For completeness normalize T=1. Minimize E+4W. As above remove nonadjacent positive vertices keeping T and not increasing this objective (zero lower derivative allows removal since both objective derivatives are nonnegative). On a clique of q<=6 vertices this minimum exists: if the largest weight diverges then E diverges (write the other weights as Y, e_3(Y)+a e_2(Y)=1; Maclaurin implies e_3(Y)->0 and e_1(Y)>=sqrt(2e_2(Y)), so a e_1(Y)->infinity). At a minimum of smallest support, unequal positive x,y with q>3 can be varied holding e_3 fixed: writing z=x+y, p=xy, the equation is A+Bz+Cp=1 with B,C>0. The objective is affine in z along this equation. The given unequal positive pair is interior on the feasible interval; a constant objective would permit moving to p=0, reducing support. Hence a smallest-support optimum with q>3 has equal weights. For q=3 the same conclusion for the minimum follows from Maclaurin at fixed product. For q=3,4,5,6 let h=binom(q,3)^(1/3). The resulting inequality is binom(q,2)h^2+4binom(q,4)>=3h^4; for q=3 equality, for q=4 equivalent to 6(h-1)^2>=2 (h>19/12), for q=5 equivalent to 10(h-1)(h-2)>=0, for q=6 equivalent to 15(h-2)^2>=0 after using h^3=20. Thus (1) follows; equivalently it is the rank-three supporting inequality of the pinned Agent65 clique polytope theorem.

## 2. Uniform numerical domain (exact comparisons)

For every weighted feasible vector, the normalized clique inequalities give 0<v<=1, W>=15, s>=6; v=0 would imply W=6/s. With q=T^(1/3), q^3 v>=90-36/s and q<=20^(1/3)s/6<s/2. Substitution of the coefficient equations into (1) gives

    vs/6 >= 3q^2-2vq/3-q^3/s-24/(s q^2).          (2)

In particular q>=4 and s>=6. Using q<=s/2, v<=1 and 24/(s q^2)<=1/4 gives s/6 >= (5/2)q^2-2q/3-1/4 >= 40-8/3-1/4, hence s>=222.5. At fixed s the right side of (2) increases on 4<=q<=s/2 (differentiate). Replacing v by 1 and q by q_0=(90-36/s)^(1/3) gives the necessary f(s)>=0 where

    f(s)=s/6-3q_0^2+2q_0/3+q_0^3/s+24/(s q_0^2).

On s>=222, q_0 in (4,5), q_0'<=3/(4s^2); direct differentiation gives f'(s)>1/6-150/s^2>0. At s=341, q_0>4479/1000; substitution of 4479/1000 for q_0 increases f(341), but even that upper bound is negative. Thus s>341. These estimates also apply without a prior upper bound on s.

Assume now s<=379. Set R(q)=3q^2-2q/3-q^3/341-24/(341q^2); it increases on [4,190], and (2) implies vs/6>=R(q). If v<=9/10, then T>89/(9/10)>(231/50)^3; yet R(231/50)>(9/10)379/6, contradiction. Also R(24/5)>379/6, whence T<(24/5)^3<111. Therefore

    341<s<=379, 9/10<v<=1, 0<T<111, 0<E<64.      (3)

The last assertion follows from E=T/s+vs/6. All inequalities are rational except the displayed cube roots, whose comparisons reduce to cubing positive numbers.

## 3. Good edge lemma

In a compressed graph (positive support alpha<=5, omega<=6) satisfying (3) and S_5=6, there is an edge of endpoint weights a,b satisfying both

    ab > p :=216/(5vs^2),    1/a+1/b <425.         (4)

Suppose otherwise. Call a vertex heavy if its weight >=1/2. If a heavy vertex has neighbor weight >1/423, their reciprocals sum to <425 and product exceeds 1/846>p by (3), a contradiction. Thus heavy vertices are independent, every neighbor of a heavy vertex has weight <=1/423, and its neighborhood has cap five and alpha<=5. The Ramsey recurrence gives at most R(6,6)-1<=251 neighbors, of total weight at most D=251/423. For each heavy i of weight w_i and neighbor mass D_i<=D, the five-clique contribution through i is w_i S_4(N(i))<=w_i D_i^4/125<=w_i D_i D^3/125. Sum over heavy vertices: the five-cliques containing one heavy vertex total at most E_h D^3/125, where E_h is the edge weight sum with one heavy endpoint. There are no heavy-heavy edges.

For a triangle of small (weight <1/2) vertices, order their weights x>=y>=z. If xy<=p then xyz<=p^(3/2). Otherwise 1/x+1/y>=425 by failure of (4), so xyz<=x^3/(425x-1)^2. Here x>=sqrt(p)>3/425, and the last expression increases with x above 3/425. Its upper bound at x=1/2 is less than p^(3/2), because p>=1/4000 and sqrt(p)>1/64. Every common-neighbor graph of a small-small edge in the induced small subgraph has clique cap four and alpha<=5, hence at most R(5,6)-1<=125 vertices. Its unweighted number of triangles is <=125^3/16 by the normalized cap-four inequality. Its weighted triangle sum is thus <=125^3 p^(3/2)/16. Count five-cliques of small vertices by their ten edges:

    S_5(small) <= E_s 125^3 p^(3/2)/160.

Here E_s is the small-small edge sum; E_h+E_s=E. It follows that
S_5<=E max(D^3/125,125^3 p^(3/2)/160). The first term times E is <64D^3/125<6. For the second,
 
    E p^(3/2) = (216/5)^(3/2) [1/(6 sqrt(v)s^2)+T/(v^(3/2)s^4)].

Using (3), sqrt(216/5)<7 and sqrt(v)>94/100, we obtain the strict rational upper bound

    (125^3/160)(216/5)7
    [1/(6(94/100)341^2)+111/((9/10)(94/100)341^4)] < 6.

Both terms contradict S_5=6. This proves (4).

## 4. Every feasible vector can be lifted arbitrarily nearly

Compress a feasible vector as in section 1, with total positive mass s'<=s. Fix a good edge of weights a,b and a maximum weight vertex c (here c denotes its weight). For small positive delta put L=s+delta and keep W,S_5=6,v unchanged. Define

    T(L)=(W-6/L)6/v, E(L)=T(L)/L+vL/6.

At L=s, T'(s)=t_0=36/(vs^2)>0 and

    E'(s)/t_0=1/s-vT/36+v^2 s^2/216 >425,
    0<E'(s)<1/5.

The lower bound uses (9/10)^2 341^2/216-111/36>425; the upper uses v<=1 and t_0/s small. Write dT=T(L)-T, dE=E(L)-E. Add one vertex of weight w=dT/(ab), joined only to the good edge's endpoints; add another vertex of weight z=(dE-(a+b)w)/c, joined only to the original maximum-weight vertex, not the new vertex. For sufficiently small delta both weights are positive by (4). These additions change only S_2,S_3 as desired and keep cap six. By (4) w/delta -> t_0/(ab)<5/6. If s'<s there is mass slack for small delta. If s'=s, use cap five of the complement (alpha<=5): its edge sum is <=2s^2/5, so E>=s^2/10-sum_i w_i^2/2 and c>=s/5-2E/s>60. Thus lim z/delta <= (1/5)/60, and even in this tight-mass case the added mass is strictly less than delta for sufficiently small delta. In all cases we obtain strict vertex budget.

We need strictly positive slack at every rank for exact integer rounding. Fix such a delta and choose a tiny h>0. Set

    B_6=v+h^6, B_5=6+7h^5, B_4=W+21h^4,
    B_3=(B_4-B_5/L) B_5/B_6, B_2=B_3/L+B_6 L/B_5.
    w_h=(B_3-T-35h^3)/(ab),
    z_h=(B_2-E-(a+b)w_h-35h^2)/c.

As h->0, w_h,z_h tend to w,z, so both remain positive. Replace the two added weights by w_h,z_h. In ranks 6..2 reserve one disjoint balanced multipartite block of rank j with leading per-part size h; its lower clique shadows are binom(j,i) h^i in rank i. The cumulative coefficients are exactly 1,7,21,35,35 in descending ranks 6,5,4,3,2. By these definitions the desired leading counts B_j equal the modified weighted graph's counts plus these planned blocks. The combined mass, including their 20h, is strictly less than L for sufficiently small h. Real weights are allowed in this argument: every required strict inequality persists for fixed sufficiently accurate rational approximations if desired, with the integer rounding handled below.

For every sufficiently large integer n set k=floor(n/L) and blow up each vertex of the modified weighted graph to an independent class of size floor(k times its weight), with cross edges complete exactly on original edges. Prescribe target clique polynomial

    P(X)=(1+A_1 X^2+A_2 X^4+X^6)(1+nX+U X^2+X^3),
    A_1=floor((B_3/L) k^2), A_2=floor((B_5/L) k^4),
    U=floor((B_6 L/B_5) k^2).

Its coefficients in ranks 2..6 have leading terms B_j k^j by the identities defining B_j and n=Lk+O(1). Start at rank nine and descend, subtracting counts already realized by the blow-up and previously added blocks. For an integer nonnegative residual R of rank j, add disjoint balanced complete j-partite blocks: choose the largest integer part size floor(R^(1/j)), subtract its jth power, and repeat to zero. This uses exactly R rank-j cliques. For R->infinity its lower rank i contribution is binom(j,i)R^(i/j)+o(R^(i/j)) and mass cost jR^(1/j)+o(R^(1/j)): after the largest block the remainder is O(R^((j-1)/j)); subsequent remainders decrease at least geometrically for R above a fixed bound, so their total lower shadow and mass are lower order. This also handles bounded R with O(1) cost.

The top rank-nine target is 1; rank eight is U, rank seven is n+A_2. Their positive residuals have orders 1,k^2,k^4 and their total vertex cost is o(k); lower shadows are o(k^i). (The blow-up has no clique above six.) In ranks six down to two, the cumulative shadow calculation above and downward induction give residual h^j k^j+o(k^j) in rank j, strictly positive for all sufficiently large n. Their total cost is (20h+o(1))k. The strict mass budget therefore leaves room for isolated vertices to reach exactly n. Complementing the resulting graph gives an independence polynomial exactly P with independence number nine.

The cubic in z=X^2 has a negative real root -A_2 y with y->1, since division of the polynomial at z=-A_2 y by A_2^3 tends uniformly on bounded y to y^2(1-y); the sign on either side of 1 gives the root. Hence the construction gives t/n^2 -> sqrt(B_5/L^5). First let h decrease to zero, then let delta decrease to zero. Each fixed choice works for every sufficiently large n, so

    liminf M_9(n)/n^2 >= sqrt(6)/s^(5/2).          (5)

This establishes asymptotic exact integer realizability at every feasible point of the optimization for the root objective, including points on all boundary strata. In particular b=1 is sufficient in the limiting optimum.

## 5. Feasibility, optimality and algebraicity

Here is a rational feasible point at s=379, without relying on an asymptotic numerical calculation. Start with a six-partite core of unit class weights; extend three of its classes into a tripartite reservoir, total weight y=41389/10000 in each shared class. The reservoir-added vertices see only the other two enlarged classes, not the three unshared classes; within a class there are no edges. The counts are S_5=6,v=1,W=15,T_b=19+y^3,E_b=12+3y^2,mass=3+3y. Set T=90-36/379,E=T/379+379/6. Add a vertex of weight d=T-T_b joined only to two original unit core vertices, then a leaf of weight e=E-E_b-2d joined only to one original core vertex. Direct rational arithmetic gives d>0,e>0 and 3+3y+d+e<379. This realizes all equations. Compression is available, though the explicit graph already has fewer than 461 vertices.

There are finitely many labelled graphs on at most 461 vertices, each with a closed feasible set of weights in [0,379], s in [341,379]. Thus the minimum s_* exists. The projection onto s of this finite union is semialgebraic over the rationals, so its attained minimum is algebraic (e.g. quantifier elimination gives a univariate Boolean combination of rational polynomial sign tests; a finite nonrational boundary point must be a root of a nonzero rational polynomial). Formula (5) at s_* proves the lower limit. Conversely, along any positive limiting extremal root ratio, section 1 gives a represented feasible vector and b>=1. Section 2 gives s>341. If s>379, its root ratio sqrt(6/b)/s^(5/2) is strictly below sqrt(6)/s_*^(5/2); otherwise s>=s_* by definition. Thus the limsup is at most that value. This proves the theorem.

The upper and lower bounds from Agent65, A48 and the Director remain valid bounds for this exact limit. The earlier sharp doubly saturated slice is not the unrestricted optimum. A next mathematical goal is to reduce the finite optimization drastically or compute the exact extremal weighted clique vector. The proof here uses no numerical extremizer and makes no claim to a closed-form evaluation. No new original-problem count until the independent and scope gates are satisfied.
