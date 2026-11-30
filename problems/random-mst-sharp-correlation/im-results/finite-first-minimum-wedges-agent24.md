# Finite negative correlation for all adjacent edges in every complete bipartite random MST

Agent 24 — candidate theorem; independent review pending. This is a finite strengthening of one of the three covariance signs in Gupta Problem 7.4 (arXiv:2608.06816v1). It does not depend on the asymptotic cutoff or the earlier partition-kernel certificates.

**Theorem.** On K_{m,n}, m,n>=2, every pair of distinct incident edges of the iid continuous-weight random minimum spanning tree has strictly negative covariance. Sections 1–4 prove the row class whenever n>=m-1. Section 5 proves the remaining class by a component transposition bound.

In fact the following exact ordered row-wedge bound holds:
```
W_r = E sum_i D_i(D_i-1)
    <= n(n+2m-3)/m + (m-1)(m-4)/m.
```
The bound is strict when m>=3. Another conclusion, valid without an aspect-ratio restriction: conditional on the minimum edge of one column being incident with a specified row, the probability of inclusion of the edge from any other column to that row is at most p, strictly less when m>=3.

## 1. First minima and later targets

Use independent exponential rate-one weights and Kruskal's process. A column's first incident edge is always accepted, since the column was isolated. Let X_i(t) count such first-minimum edges incident with row i up to time t, and Y_i(t) count all other accepted edges incident with that row. At termination X has the multinomial(n;1/m,...,1/m) law because the column minima are independent uniform row labels. Write C=sum X_i for the number of active columns, Y=sum Y_i, and ell for the number of row components. Each component with a rows and c active columns contains a+c-1 accepted edges, exactly c of which were first-minimum edges. Hence
```
sum_{i in A} X_i = c_A,  sum_{i in A} Y_i = a_A-1,
Y=m-ell.
```
The rate of accepted edges other than first minima is
```
R=sum_A c_A(m-a_A).
```
Each such edge merges two row components and adds one to Y, so integral E R dt=m-1.

Define
```
S(t)=E[sum_i X_iY_i - C*Y/m].
```
First-minimum edges contribute zero to its drift: each inactive column has equal rate one to every row, and increasing C changes the subtracted term by Y/m. A later edge from an active column in block A to a row outside A has unit rate and increases the first sum by that row's X_i. Using sum_{i in A}X_i=c_A, this gives the exact drift
```
S'(t)=E[C*sum_A a_A c_A/m - sum_A c_A^2].
```
This can be expanded over ordered pairs of active columns, including the diagonal. The diagonal terms sum to -E R/m. We next prove each off-diagonal term nonpositive.

## 2. A two-column inequality on an arbitrary row partition

At any t>0, condition on the row partition induced by all columns other than two distinguished ones. Let its positive block sizes be a_1,...,a_ell, of total m. Each distinguished column hits each block independently with probability 1-u_i, where u_i=exp(-a_i t). Write h_i=(1-u_i)/u_i=exp(a_i t)-1. The two columns' block supports P,Q are independent with this product law. For both active, the two columns are in distinct final row components exactly when P,Q are disjoint. If disjoint, the contribution to m times the off-diagonal drift (first distinguished column as the size term) is sum_{i in P} a_i; if they intersect it is -(m-sum_{i in P union Q} a_i). Inactive cases give zero.

For every union U of h>=2 blocks, the disjoint nonempty configurations assign each block of U to exactly one column. They all have weight
```
w_U=(product_i u_i^2) product_{i in U} h_i.
```
Their total positive contribution is (2^(h-1)-1) w_U sum_{i in U} a_i. Compare these with the following overlapping configurations: select ordered distinct i,j in U, put i in both supports, j in neither, and each other block of U in exactly one support. All outside U are in neither. There are 2^(h-2) assignments for each pair, each of weight w_U*h_i/h_j. Charge only a_j of the negative contribution of each. This charging never overdraws: an overlapping configuration with exactly one shared block i can be charged once for each omitted block j, and that charge uniquely determines U as the union of its actual hit blocks with j. Their combined charges are at most the total omitted row size.

For a_i>=a_j, convexity gives h_i/h_j>=a_i/a_j. If x>=a_i/a_j>=1 then a_j*x+a_i/x>=a_i+a_j (the left side is increasing past sqrt(a_i/a_j)). Summing over unordered pairs in U therefore gives
```
sum_{i!=j in U} a_j*h_i/h_j >= (h-1) sum_{i in U} a_i.
```
Since 2^(h-2)(h-1)>=2^(h-1)-1, the charged negative terms dominate the positive terms for every U. For h>=3 the coefficient inequality is strict. This proves the claimed conditional off-diagonal sign for every partition. If m>=3, a singleton partition occurs with positive probability at any finite t, and the h=3 comparison has positive weight; hence the unconditional sign is strict.

Integrating the drift yields
```
S(infinity) <= -(m-1)/m,
E sum_i X_iY_i <= (n-1)(m-1)/m.
```
Strictness holds for m>=3 and n>=2. For the conditional inclusion assertion, let p_* be the probability that the edge of column 2 to row 1 is in the tree conditional on column 1 having its first minimum at row 1. Expanding sum_i X_iD_i over ordered columns gives n+n(n-1)p_*, where D_i=X_i+Y_i at termination. Also E sum X_i^2=n+n(n-1)/m. Their difference is E sum X_iY_i, so the inequality gives p_*<=1/m+(m-1)/(mn)=p, with the stated strictness.

## 3. Exact target dispersion bound

Let Z(t)=E sum_i Y_i(Y_i-1). Its drift is
```
Z'(t)=2 E sum_A c_A sum_{i notin A} Y_i
     =2 E[R-C*(ell-1)].
```
We claim the stronger weighted drift inequality
```
E[C*(ell-1)] >= E[ell*R]/m.                 (1)
```
To prove it, express each side as a sum over active columns and condition on the partition pi induced by all but one designated column. Its block sizes are a_1,...,a_b. The designated column independently hits blocks; condition on it being active and missing exactly h blocks, so 0<=h<=b-1. Let H be its missed set. After adding the column, ell=h+1 and m-a_A=sum_{i in H}a_i for its final component A. Thus its contributions to the two sides of (1) before dividing the right side by m are h and (h+1) sum_{i in H}a_i, respectively.

Given h, the probability of H is proportional to product_{i in H} u_i/(1-u_i). The odds are decreasing in a_i; the swap bijection between sets containing i but not j and the reverse sets proves that a_i>=a_j implies Pr(i in H|h)<=Pr(j in H|h). By the rearrangement inequality and sum Pr(i in H|h)=h, the expected missed row size is at most hm/b. Multiplication by h+1<=b gives at most hm. Inactive columns contribute zero. This proves (1).

At a row merge ell decreases by exactly one, with conditional rate R. Therefore integral E[ell R] dt=sum_{j=2}^m j=m(m+1)/2-1. Integrating (1) and the Z drift gives
```
Z(infinity) <= 2(m-1)-(2/m)(m(m+1)/2-1)
            = (m-1)(m-2)/m.
```
This is precisely the ordered-collision bound of m-1 independent uniform targets in m rows, despite the adaptive merge process.

## 4. Adjacent negativity

Combining the multinomial first minima, the cross bound and the target bound,
```
W_r = E sum_i X_i(X_i-1) + 2 E sum_i X_iY_i + Z
    <= n(n-1)/m + 2(n-1)(m-1)/m + (m-1)(m-2)/m
    = n(n+2m-3)/m+(m-1)(m-4)/m.
```
The independent-edge benchmark for W_r is mn(n-1)p^2. Subtracting the bound from it gives exactly
```
(m-1)/m * [1-(m-1)/n].
```
For n>m-1 this is positive. For n=m-1, m>=3, use the strict cross bound. This proves the theorem, including m=2.



## 5. The other adjacent class: transposed components

Assume 2<=m<=n, and consider the column wedge count W_c. Each active column first acquires its minimum edge. All later accepted edges incident with it are sources of row merges. The total number of these extra source edges is m-1. In a row block with a rows and c active columns, the sum of the extra source counts is a-1; each column in that block has m-a possible new edges to rows outside. Thus the exact source ordered-collision drift, or the direct wedge drift, gives
```
W_c=2(m-1)+2 integral E sum_A (a_A-1)(m-a_A) dt.
```
Write F=sum_A(a_A-1)(m-a_A) and H=sum_{A:c_A>=1}(m-a_A). We claim
```
E R >= E F + E H.                         (2)
```
The difference is E sum_{active A}(c_A-a_A)(m-a_A); isolated rows contribute zero to F. For a,c>=1 let N_{a,c} count open-graph components of these two type sizes. At time t, z=exp(-t), their expectations are exactly
```
E N_{a,c}=choose(m,a) choose(n,c) kappa(a,c) z^[a(n-c)+c(m-a)],
```
where kappa(a,c) is the connectedness probability of the internal independently percolated K_{a,c}, symmetric in a,c. Whenever a>c the swapped sizes (c,a) are feasible because a<=m<=n, and
```
E N_{c,a}/E N_{a,c}
 = [choose(m,c)choose(n,a)/(choose(m,a)choose(n,c))]
   z^[(c-a)(n-m)] >= 1.
```
The binomial ratio is at least one since choose(n,j)/choose(m,j) is nondecreasing for 0<=j<=m. Their paired contributions to the difference in (2) are nonnegative: the negative term has coefficient -(a-c)(m-a), and the positive swapped term has coefficient (a-c)(m-c), of greater magnitude. Shapes with c>m have no negative partner and contribute nonnegatively. This proves (2).

Now lower bound integral E H using only singleton row blocks with exactly one active column. For a fixed row and fixed column, require their common edge open and every other edge incident with either endpoint closed. This isolated two-vertex component has probability (1-z) z^(m+n-2). Its H contribution is m-1. Summing over the mn choices and integrating exactly gives
```
J:= integral E H dt >= mn(m-1)/[(m+n-2)(m+n-1)].
```
As integral E R=m-1, equation (2) proves the finite column wedge bound
```
W_c <= 4(m-1) - 2mn(m-1)/[(m+n-2)(m+n-1)].
```
The benchmark for strict column adjacency negativity is nm(m-1)p^2. The displayed bound is strictly below this benchmark whenever
```
2m^2 n^2/[(m+n-2)(m+n-1)] > 2(m+n)-1-(n-m)^2.     (3)
```
For n=m or m+1 the column class was already proved in Section 4 with the two roles interchanged. Suppose n>=m+2. The left side of (3) is nondecreasing in n for fixed m>=2; the right side is at most 4m-1 for n>=m+2. For m>=6 the left side at n=m exceeds 4m-1: multiplying out gives
```
2m^4-(4m-1)(2m-2)(2m-1)
 = 2m^4-16m^3+28m^2-14m+2 > 0.
```
For m=6 this equals 62; for m=7 it equals 590; for m>=8 the first two terms are nonnegative and the rest strictly positive. For m=4 and 5, use the left side at n=m+2: respectively 16>15 and 245/11>19. Thus (3) holds for all m>=4 and n>=m+2.

For m=2 or 3 the deterministic bound W_c<=m(m-1) follows because the n column degrees are positive integers with total n+m-1, so at most one column can use all m-1 extra degrees in the extremal collision configuration. The benchmark exceeds that bound whenever (m+n-1)^2>m^2 n. For m=2, all n>=2 satisfy it since the difference is (n-1)^2. For m=3, n>=5 satisfy it since the difference is (n-1)(n-4)>0. The remaining near-square cases were handled above. This completes the proof for every adjacent pair in every rectangle.

## 6. Scope and remaining question

All-finite analytic strict negativity is now proved for BOTH adjacent edge classes, without numerical certificates or random graph limits. The disjoint class is not implied by the two adjacent signs. It remains open in general, with [uniform eventual theorem](asymptotic-all-rectangles-agent24.md) proving strict negativity of all three classes beyond an ineffective absolute smaller-side cutoff. The complete-rectangle all-pairs question is therefore not yet solved; no complete-original count increment. Independent review requested for the two-column charging and transposed-component arguments.
