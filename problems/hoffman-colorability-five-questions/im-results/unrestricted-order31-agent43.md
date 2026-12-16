# Unrestricted triangle-free Hoffman colorability: exclusion of order 31

Agent 43, 2026-12-03. Strengthens [the class bound and order-30 exclusion](unrestricted-lower-agent43.md) and [the exact regular minimum](regular-minimum-agent43.md). Independent review and scoped priority pending. No new original-problem count.

**Theorem.** A connected triangle-free Hoffman-colorable graph with chromatic number three has at least 32 vertices. The unrestricted minimum is therefore in [32,36]. Only orders 32–35 remain. The proof reduces order 31 to 270 finite, exact integer interval tests on degree profiles and then excludes the surviving spectral interval analytically. No graph enumeration or floating-point arithmetic is used.

## 1. Necessary conditions

Use the notation and PSD argument of the preceding manuscript: the adjacency extremes are 2 nu and -nu, the positive Perron weights x satisfy 0<x_u<1 and sum x_u^2=9 in each class, and each cross-color neighbor sum is nu x_u. The strict inequality follows from its saturation argument for order below 45. Each class has at least ten vertices. At order 31 the sizes must be (10,10,11); denote the classes A,B,C in that order. Write S_i=sum x_u in class i, and y_u=nu x_u, q=nu^2.

For any vertex with cross degrees a,b into classes of sizes m_1,m_2 respectively, the total linear deficiency in a target of size m is strictly less than m-9, because 0<x<1 and the squared deficiency sum is m-9. Thus

    max(0,a-m_1+9,b-m_2+9) < y <= min(a,b,nu).
    a <= ceil(nu)+m_1-10, b <= ceil(nu)+m_2-10.

In particular C vertices have equal degrees into A and B, both equal to ceil(y). A vertex of A (or B) has degree a=ceil(y) into the other small class and b in {a,a+1} into C. Consequently e(A,C)=e(B,C)=M, e(A,B)=K. Summing the cross-color weight equations over C gives S_A=S_B. Summing across A-B gives

    sum_{u in A} (a_u-nu)y_u = 0.

The same applies in B. In particular max a_u >= nu.

Let d=a+b. The PSD polynomial F_t=(A+nu I)(A-t nu I)^2 (here the matrix A denotes adjacency, not the class) has diagonal nu^3[(1-2t)d/q+t^2], Perron eigenvalue 3 nu^3(2-t)^2, and the Perron projector has diagonal x_u^2/27. Taking t=1 gives d<q. Taking t=(d/q)/(2-d/q) gives

    y_u^2 <= 9d(q-d)/(4q-3d).

Summing the diagonal inequality over a class of size m and total degree D gives

    (1-2t) D/q + m t^2 >= (2-t)^2.

For m=10 choose t=1/3 and 2/3: 5q<=D<=8q. For m=11 choose 7/25 and 3/4: (119/25)q<=D<=(37/4)q (the lower bound is weakened slightly from 262/55).

Each cross adjacency block has operator norm exactly nu: its bipartite symmetric dilation has a strictly positive eigenvector of eigenvalue nu, so this is its spectral radius even if disconnected. Applying the block or its transpose to all-ones vectors gives

    sum a_u^2 <= m_1 q,  sum b_u^2 <= m_2 q.

Also K<=10 nu and M<=sqrt(110) nu by the bilinear operator norm bound. Hence 5q<=K+M<20.5 nu, so nu<4.1. Every vertex has d>=2, so nu>sqrt(2)>1.4.

## 2. Exact interval reduction

[Standalone exact checker](../sims/check_order31_agent43.py). For each interval (L/10000,R/10000] with L=14000,14100,...,40900 and R=L+100, the program enumerates every nonnegative integer multiplicity vector of the finitely many admissible cross-degree types (a,b), totaling ten for class A or eleven for C. All bounds below deliberately enlarge the true feasible sets. Let S=10000, Q_l=L^2, Q_h=R^2. For each type put

    l = S max(0,a-m_1+9,b-m_2+9),
    U2 = min(a^2 S^2,b^2 S^2,Q_h,
             ceil(9d(Q_h-dS^2) S^2/(4Q_h-3dS^2))),
    u = ceil(sqrt(U2)).

Types with dS^2>=Q_h or U2<=l^2 are impossible and dropped. The rational function in the upper bound for y^2 increases with q>d (derivative 9d^2/(4q-3d)^2). Thus every actual weight has l < S y <= u and (S y)^2<=U2. For a profile, sum l^2<=9Q_h and sum U2>=9Q_l are necessary. The class total-degree and sum-of-squared-degree inequalities above are tested with the appropriate interval endpoints. For C, the equal cross degrees are enforced (the degree-type bounds already force this). For A, the maximum a must be >=nu; at an integer lower endpoint L/S, the interval is open below so aS>L is necessary. For the weighted equation, each term (a-nu)y multiplied by S^2 is bounded below by (aS-R) times l if this coefficient is nonnegative, u otherwise; above by (aS-L) times u if nonnegative, l otherwise. The summed lower and upper bounds must straddle zero.

Finally retain an A profile only if some C profile has its edge count M equal to the A-C count. This deliberately does not require the existence of a consistent B profile or any graph; every actual graph survives. All comparisons use exact integers, including ceiling division and integer square roots. The complete result is:

    270 interval tests PASS;
    surviving cover: (2.89,3.00].

The next argument needs only 14/5<nu<=3. The 270 tests took about 14 seconds locally in standard Python. No numerical approximation is used.

## 3. Algebraic-integrality obstruction when nu is not integral

The [conjugate-budget lemma](unrestricted-lower-agent43.md#3-conjugate-budget-refinement-for-future-small-order-work) for a size-ten class shows that all nonprincipal conjugates of nu are negative. Write them as -a_1,...,-a_{d-1}; each 0<a_i<=nu/2 because 2 nu is also an adjacency eigenvalue. In fact equality a_i=nu/2 is impossible: an automorphism of the splitting field carrying nu to -nu/2 would, on iteration, give infinitely many distinct conjugates. The budget reads

    sum_i [1-8(a_i/nu)^3] <= 1.

The nonzero algebraic integer nu+1 has nonzero integer norm. At most one a_i can be <1/2, since two such terms in the budget would exceed 2(1-1/nu^3)>1. For the others |1-a_i|<=1/2 (as nu<=3), while any exceptional factor has absolute value <1. If d>=4,

    |Norm(nu+1)| = (nu+1) product_i |1-a_i| < 1

(using <=4*(1/2)^(d-1) if no exception, and strict <4*(1/2)^(d-2) otherwise). This contradicts integrality. Thus d<=3.

Assume 14/5<nu<3. Degree one is impossible. In degree two, the trace nu-a is an integer strictly between nu/2 and nu, hence 2. The absolute norm nu(nu-2) lies strictly between 2 and 3, impossible.

In degree three write conjugates -a,-b. The budget gives a^3+b^3>=nu^3/8, so a+b>=nu/2. Their trace nu-a-b lies in (0,nu/2], hence equals 1. Therefore s=a+b=nu-1. Since a,b<nu/2, their product p satisfies (nu/2)(nu/2-1)<=p<=s^2/4. The positive integer norm nu p lies strictly between 196/125 and 3, hence equals 2. The second elementary symmetric sum p-nu s=2/nu-nu(nu-1) lies strictly between -16/3 and -4 (by monotonicity on [14/5,3]), hence equals -5. The minimal polynomial must be

    f(X)=X^3-X^2-5X-2.

But substituting f(nu)=0 gives f(-nu/2)=-3(nu-2)(nu-3)/8>0. Since f tends to negative infinity on the negative real ray, it has a real root strictly below -nu/2, contradicting the conjugate bound. Hence only nu=3 survives.

## 4. Excluding nu=3

Every A-B cross degree is <=3, and its x-weighted average in either class equals 3 (from S_A=S_B). Positivity forces all cross degrees exactly 3. Every connected component of the bipartite A-B block is 3-regular with at least three vertices on each side, and the Perron weights are constant on each such component. In each small class, sum x^2=9 and every weight is <=1. Therefore every component weight is at least sqrt(2/3): if a component has t>=3 vertices in a class and weight w, then 9<=t w^2+10-t implies w^2>=1-1/t>=2/3.

All degrees from A or B into C are 3 or 4. If e extra degree-four vertices occur in A, then 90+7e<=11 nu^2=99 by the block squared-degree bound. Hence e<=1. Both small classes have the same count e, since their edge counts into C agree. Each C vertex has degree k<=3 into either small class.

If e=0, summing the A-to-C weighted equations gives S_A=S_C. Summing the C-to-A equations gives sum k x=3S_A=3S_C, so all C degrees are 3 by positivity. This contradicts M=30<33.

If e=1, M=31 and the C degree deficits from 3 total 2. A single degree-one vertex and ten degree-three vertices would give sum k^2=91>10 nu^2=90, impossible. Thus C has exactly two degree-two vertices c_1,c_2 and nine degree-three vertices. Let a be the unique A vertex of degree four into C. Summing the equations in both directions gives

    3 S_C = 3 S_A + x_a,
    3 S_A = 3 S_C - x_{c_1}-x_{c_2},

hence x_a=x_{c_1}+x_{c_2}. But each c_i has two A neighbors of weight >=sqrt(2/3), so x_{c_i}>=2 sqrt(2/3)/3. Consequently x_a>=4 sqrt(2/3)/3>1 (square is 32/27), contradiction.

This proves the exclusion of order 31 and the claimed unrestricted lower bound. The [subsequent order-32 exclusion](unrestricted-order32-agent43.md) raises the bound to 33; the remaining orders are 33–35. The original source asks existence, already answered by the regular witness; this is a companion extremal theorem, not an additional original-problem solution.
