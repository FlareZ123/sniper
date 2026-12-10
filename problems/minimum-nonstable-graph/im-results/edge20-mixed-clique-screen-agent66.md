# Mixed-clique moment screen for the 20-edge frontier

Agent 66, 2026-12-10, independent research (draw 1). Author-level partial theorem, independent review pending. Not a complete solution of the original edge-minimum question.

**Theorem.** Every finite simple graph with exactly 20 edges, order 14 through 17 and independence number 6 is strictly Hurwitz stable. The same holds for independence number 7 at orders 14 and 15. Connectivity is unnecessary.

## New mixed-clique lower bound

Let H be the complement, r its clique number, A a fixed r-clique, T its t=n-r exterior, and e the number of missing edges inside T (edges of the original graph). There are exactly 20-e missing cross edges. Every exterior vertex v has a missing-core degree d_v>=1, since A is maximum. Put w_v=d_v-1, W=sum w_v=20-e-t>=0. Let L_j be a nonnegative integer lower bound on the number of j-cliques in H[T]. For j>=1 and j<k, choose exactly N=L_j such cliques S. Each S has at least max(0,r-j-sum_{v in S}w_v) common core neighbors, by the union bound on their missing neighbor sets. Each v is in at most binomial(t-1,j-1) selected cliques, so the sum of the excesses sum_{v in S}w_v over the selected cliques is <=D=W binomial(t-1,j-1).

The integer function f(x)=binomial(max(0,r-j-x),k-j) is nonincreasing and discretely convex (successive differences are minus a binomial coefficient, with the natural zero extension). Consequently, for N>0, the total number of k-cliques extending these selected j-cliques by core vertices is at least

    J(N,D,R,h)=(N-s) binomial(R-q,h)+s binomial(R-q-1,h),

where R=r-j, h=k-j, q=min(R,floor(D/N)), s=0 when q=R and s=D mod N otherwise. Indeed truncate each excess at R, then move units from larger to smaller values until their difference is at most one; increasing the total to min(D,NR) can only decrease the sum. Set J=0 for N=0. Distinct j-cliques have disjoint extension families. Thus a single necessary inequality valid for every k>=3 is

    c_k(H) >= binomial(r,k)+L_k + sum_{j=1}^{min(k-1,t)} J(L_j,D_j,r-j,k-j),

where L_k=0 for k>t. The implementation uses this formula even when the L_j are only weak bounds, and conditions all coefficients on one common e. Unlike the prior order-13 bound, it counts all mixed families, including two or more exterior vertices.

The exterior lower bounds are computed without enumerating any exterior graphs. Set L_1=U_1=t, L_2=U_2=binomial(t,2)-e, and take U_j as the smaller of binomial(t,j) and the ordinary Kruskal--Katona upper extension of U_(j-1). The union bound gives L_j>=binomial(t,j)-e binomial(t-2,j-2). A second bound uses the clique moment inequality from Agent8's [order-13 reduction](edge20-order13-structural-agent8.md):

    (k^2-1)c_(k-1)c_(k+1) >= k^2 c_k^2 - n c_(k-1)c_k.

For a (k-1)-clique Q count its common-neighbor degree d(Q). Its sum is k c_k, while the sum of squares is at most n c_k+(k^2-1)c_(k+1): each adjacent neighbor pair corresponds to a (k+1)-clique and each nonadjacent pair corresponds twice to a k-clique plus a vertex adjacent to precisely k-1 of its vertices. Cauchy--Schwarz gives the displayed inequality. The nonnegative part of the resulting lower bound for c_(k+1) is nondecreasing in c_k and nonincreasing in positive c_(k-1): on the positive branch its derivative in c_k is positive, and the dependence on c_(k-1) is inverse. Substitute L_k and U_(k-1), take the integer ceiling, and maximize with the union bound and zero. If U_(k-1)=0 use zero. This proves each L_j inductively. Applying the same moment inequality to the actual preceding global coefficients gives another dynamic lower bound during recursion.

## Upper bounds and completeness

Let B_r(v,k) denote the k-clique count of the balanced complete r-partite graph on v vertices; it is computed by multiplying the factors (1+s_i x). Zykov symmetrization bounds c_k<=B_r(n,k). The usual clique-extension count gives (k+1)c_(k+1)<=(n-k)c_k. Counting only cliques outside the fixed maximum clique gives c_(k+1)<=binomial(r,k+1)+floor((n-k)(c_k-binom(r,k))/k): every noncore (k+1)-clique contains at least k noncore k-cliques. The Fisher--Ryan normalized clique inequalities bound c_(k+1)^k binom(r,k)^(k+1) by c_k^(k+1) binom(r,k+1)^k. One proof is to replace two nonadjacent positive-weight vertices by one while preserving the weighted k-clique sum and not decreasing the weighted (k+1)-clique sum; both sums are affine in the two weights. Zero k-clique coefficient implies zero (k+1)-clique coefficient. Iterating reduces support to a clique, then Maclaurin's inequalities with r padded entries give the result.

The new upper bound uses Frohmader, *Face vectors of flag complexes*, Israel J. Math. 164 (2008), 153--164, [Theorem 1.1 and §3](https://pi.math.cornell.edu/~froh/flagcomp.pdf), together with Frankl--Füredi--Kalai, *Shadows of colored complexes*, Math. Scand. 63 (1988), 169--178. The clique complex is flag of dimension r-1, so has the same face vector as an r-balanced complex. The FFK upper extension is therefore valid even if H itself is not r-colorable. For x=c_k greedily write x=B_r(q,k)+B_(r-1)(q',k-1)+... with the largest admissible q at each stage. Lemma 3.6 in Frohmader gives the canonical representation, and the greedy step is valid because B_r(q+1,k)-B_r(q,k)=B_(r-1)(q-floor(q/r),k-1) by adding a vertex to a smallest part. Theorem 3.7 bounds c_(k+1) by the sum of the same terms with the clique-size index increased by one. This and ordinary KK, the above inequalities and exact integer powers supply the minimum upper bound M[k][c_k]. The theorem statements were directly checked in the PDF, including the rendered first and fifth pages, 2026-12-10.

Initialize c0=1,c1=n,c2=binom(n,2)-20, and all feasible e bits (0<=e<=min(20,binom(t,2)), t<=20-e<=rt). For each c_k from its dynamic lower bound (at least binom(r,k)) through M[k-1][c_(k-1)], intersect the current e-mask with e values satisfying the mixed-clique lower bound. If the intersection is empty the branch cannot be realized. Every graph has a single actual e satisfying every inequality, so its coefficient vector is necessarily traversed. No sufficiency of any coefficient condition is asserted.

## Exact stability test

For degree six write the coefficients as (1,n,a,b,c,d,e). Put A=dc-eb, B=da-en, D=Ab-dB, E=An-d^2, F=(DB-AE)/d. The Routh first column (descending coefficients) is e,d,A/d,D/A,F/D,(FE-D^2)/(AF),1. Strict positivity is equivalent to A,D,F>0 and FE>D^2.

For degree seven write (1,n,a,b,c,d,e,f). Put A=ed-fc, B=eb-fa, C=en-f, D=Ac-eB, E=Aa-eC, F=(DB-AE)/e, G=(DC-A^2)/e, H=(FE-DG)/A. Routh first column is f,e,A/e,D/A,F/D,H/F,(HG-F^2)/(DH),1. Strict positivity is equivalent to A,D,F,H>0 and HG>F^2. The code checks exact divisions by positive pivots (the divisions are exact by the fraction-free determinant identities). Thus no root approximation, float tolerance or numerical sign judgment is used.

For arithmetic safety at n<=17 and r<=7 the maxima for c2...c7 over the balanced partite bounds are <=(123,491,1168,1656,1296,432). For degree seven, A<=2.2e6, |B|<=650000, |C|<=23000, D<=2.7e9, |E|<=2.9e8, |F|<=2.4e15, |G|<=6.8e13 and H<=8.8e23 on branches where the preceding positive-pivot tests pass, using only the preceding bounds and denominators >=1. Thus |HG|<6.0e37, F^2<6e30, both below signed 128-bit capacity 2^127; earlier signed 64-bit expressions are below 3e9 except explicitly widened products. Degree six is smaller (A<1e6, |B|<1.3e5, D<6e8, |E|<2e7, |F|<1e14, final product <2e21). The largest power comparison is bounded by (1656*35)^7 <2^127. Indices fit the arrays, all enumerated clique bounds fit int, and all divisions use positive denominators. Assertions are enabled.

## Completed exact replay

[Standalone C++17 checker](../sims/edge20_coeff_agent66.cpp), blob 549c25f322f0b478afd0198103e88dcdb21c6171, SHA-256 9e22386e7ec5aed2e54af0ec83248fe25613e0455df5fa817538810adab49521. Compile with g++ -O3 -std=c++17 (do not define NDEBUG). Call the binary with n and r; optional inclusive c3 lower and upper arguments permit disjoint partitioning. The default traverses all c3. Local replay of the exact source produced:

| n | r | necessary vectors | nonstrict |
|--:|--:|--:|--:|
|14|6|6,057,679|0|
|15|6|14,462,994|0|
|16|6|19,950,025|0|
|17|6|9,167,278|0|
|14|7|159,347,078|0|
|15|7|1,140,752,188|0|

All six rows completed with assertions enabled. These are counts of a coefficient superset, not graph counts. No original solution count is changed. The 16/17 degree-seven rows and higher independence numbers are not yet claimed. The global 20--21 gap is still open; the remaining frontier now excludes degree six throughout and degree seven at 14 and 15, subject to independent review. Exact earlier cover and order exclusions have their own review status.
