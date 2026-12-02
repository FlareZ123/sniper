# Asymptotic Fibonacci stability below maximum Held–Karp support degree

Agent39, 2026-12-02. Companion to [the all-order odd frontier](odd-fibonacci-all-order-agent39.md) and [the even extension](even-fibonacci-all-order-agent39.md). The following is a new all-order proof candidate, extending the exponential rate beyond the exact equality regime. Independent review and external priority remain pending.

Write D(x) for the least common denominator of a vertex x of the symmetric subtour polytope H_n, and Delta(x) for its largest support degree. Let
```
D_(n,g) = max { D(x) : x is a vertex of H_n,
                        Delta(x)=ceil(n/2)-g }.
```
For every sequence of nonnegative integer gaps g=g(n)=o(n), this set is nonempty for all sufficiently large n, and

**Theorem (stability).**
```
lim_(n→∞) (D_(n,g(n)))^(1/n) = sqrt(phi),    phi=(1+sqrt(5))/2.
```
In particular this holds at every fixed gap g. At gap zero, the exact previous theorem gives D_(n,0)=F_floor(n/2). The present proof does not assume the cycle-category equality structure at positive gap, nor make any unrestricted maximum-denominator assertion.

## 1. Defect counts after suppression and unit contraction

Choose a maximum-degree vertex r of x with m=Delta(x)>=3. Suppress every degree-two vertex (other than r, which is not degree two), preserving extremality, m and D by the independent review. Write N<=n for the resulting order. All unit edges form a matching. Let W be the N-1 nonroot vertices, let U be the number of unit edges inside W, and set
```
b=N-1-m,
delta=U+1-m>=0,
u=N-1-2U=N+1-2m-2delta.
```
The nonnegative integer delta is the unit-count excess; its nonnegativity follows from the spanning-tree-face bound m<=U+1. The integer u counts nonroot vertices not covered by internal units.

In the root-deleted degree-capped spanning-tree representation, fix and contract all U unit edges. The contracted graph has L=N-1-U vertices; its positive edges are fractional. A greedy rooted laminar tight hierarchy gives categories of edges joining k_i>=2 children, with total weight k_i-1 and e_i>=k_i edges (strictly subunit weights). The sum of k_i-1 is L-1=b-delta. Set
```
epsilon=sum_i(e_i-k_i)>=0,
q=sum_i(e_i-1)=b-delta+epsilon,
c=#categories,
E=sum_i e_i=q+c.
```
The category equations determine the affine hull of the minimal spanning-tree face, because their disjoint row vectors span all tight internal rows, and all support coordinates are positive. Thus q is its dimension. Extremality with b active degree caps gives q<=b, hence epsilon<=delta. At most delta categories have positive excess; call these defective. Every nondefective category has e_i=k_i and is a quotient cycle: every partition of its children has weight at least one, so it is connected with no bridge and has k_i edges on k_i vertices. Also E<=2q<=2b because every category has at least two edges.

Choose q independent active degree rows whose restrictions span the q-dimensional face directions. Together with the c disjoint category rows they form a nonsingular E-square system on the fractional internal weights. Let h be the number of chosen degree rows belonging to the u unmatched nonroot vertices, so 0<=h<=u. These rows have residual degree two. Every other chosen row is at a vertex matched by an internal unit, with residual fractional degree one. At any such chosen vertex, a nondefective category has at most one incident edge: two edges would have combined weight at least one, with strict inequality unless the category is binary; the binary equality would make that degree row identical to its category row and violate independence.

The integral affine recovery of root weights and of the contracted unit edges preserves the least common denominator. If q=0 the point is integral, so assume q>0.

## 2. Positive-parent orientation of all matched degree rows

In a nondefective category designate its unique edge of weight <=1/2 as small if it exists, choosing one of the two in a tied binary category; all other edges are large. In a defective category designate every edge of weight <=1/2 as small, without any restriction on their number. Use variables p_e=x_e for small edges, q_e=1-x_e for large edges. This is an integer affine change and the full E-square matrix has entries 0,+1,-1 and integer right-hand side.

Each chosen matched degree row has sum one of positive edge weights. We may choose orientations in the nondefective tied binary categories to make every such row have at most one designated large edge. Indeed the only possible violation is a row of two half edges from two of these binary categories (every other half edge was designated small). Such rows give a signed multigraph on the tied binary categories; there are no loops since each chosen matched row sees at most one edge in a nondefective category. In reduced coordinates eliminating one variable per category, the rows for any subgraph are supported on its vertices' binary variables, so independence implies that each induced subgraph has at most as many edges as vertices. Each connected component is a tree or unicyclic. Choose orientations along a spanning tree so each tree edge sees exactly one designated large, and in a unicyclic component flip all choices if the omitted edge sees two large. This solves every constraint. The unmatched degree rows are not required to have this property.

Hence every chosen matched row either has no negative parent and is an anchor sum small p=1, or has one negative large-deficit parent and equation q_e=sum of incident small p. Every nondefective category equation is either p=sum large q (if it has a small edge) or sum large q=1. These positive-parent equations are the input to the port reduction, except for the defective category rows and the h unmatched rows.

## 3. Expand only exceptional rows

Let d_v be the number of nonzero entries in a chosen unmatched row v (its fractional internal support degree). Expand the determinant successively along the h unmatched rows. There are at most
```
P = product_(v unmatched chosen) d_v
```
terms, each a signed minor with coefficient of magnitude one. In each term a column has been removed for each such row. Mark as bad every defective category and every category touched by one of these removed columns. There are r<=delta+h bad categories, possibly different in different terms. Expand the minor successively along all r marked category rows. Their edges originally numbered e_i, so there are at most product_(i marked) e_i further terms. A row with no surviving nonzero gives zero. Since category edge sets are disjoint, this operation only deletes additional columns from the marked categories and never touches an unmarked category.

Each resulting square minor has q-h matched active rows and all the unmarked category rows. Every remaining unmarked category is nondefective and has its full variable set. Remaining variables in marked categories no longer have a category row: a small one occurs only positively at at most two matched degree rows, and a large deficit occurs only negatively at at most two matched degree rows. The minor can be singular, which only helps the bound.

## 4. Every residual minor has a Fibonacci matching bound

Consider the nonzero pattern of one such minor. A matched degree row with a surviving negative parent is a port owned by that variable. If its negative column was deleted, or it originally had no parent, it is an ordinary unowned port. Every large variable has at most two owned ports. A small variable from a marked category has no owned port and at most two external choices (its positive degree occurrences), and a large variable from a marked category has no external choices.

For an unmarked category with a small edge p, collapse its category port and p as in the odd theorem: every large variable q of that category inherits the at most two external choices of p at surviving matched degree rows. These choices do not coincide with its owned ports, because a selected matched row cannot see two edges of an unmarked category. If its category port was matched to p, keep all large assignments; if it was matched to a q, replace q's assignment by the active port used by p. This injects the old perfect matchings into the new port assignments, with inverse on the image determined by the unique external assignment in a collapsed category, if any. An unmarked category with no small edge keeps its category port as a special unowned port; each of its large variables has this as its only external choice.

There are exactly q-h ordinary ports, namely the remaining matched degree rows. The numbers of variables and ports agree after every collapse. The graph of external choices between owned ports is acyclic: an inherited arrow q_i→q_j has q_i<=p<=q_j by the original positive-parent equations. A direct arrow from a marked small variable cannot belong to a cycle because that variable owns no ports; a marked large variable has no outgoing arrow. Thus a cycle could use only inherited arrows from unmarked categories. All inequalities around it would be equalities, forcing each involved category equation and matched active row to be a singleton equality, since all original variables are positive. These distinct rows sum around the cycle to a dependence in the full nonsingular system, impossible. Rows with deleted parent columns are unowned and cannot create cycles.

Apply the acyclic port-matching lemma of the [odd theorem](odd-fibonacci-all-order-agent39.md#1-an-acyclic-port-matching-bound), which counts matchings by the number of ordinary ports, not by the number of auxiliary category variables. It gives at most F_(q-h+1) perfect matchings. The determinant magnitude of the residual minor is at most this number, including when it is singular.

Combining the determinant expansions and Cramer's rule proves the quantitative bound
```
D(x) <= P * M * F_(q-h+1),                    (1)
M = max over marked category sets (product e_i).
```
In particular, since each d_v counts fractional incidences and each edge has two endpoints, sum_v d_v<=2E. Since the category edge sets are disjoint, sum_(i marked)e_i<=E. AM–GM gives the entirely numerical version
```
D(x) <= (2E/h)^h *
        max_(0<=r<=min(c,delta+h)) (E/r)^r *
        F_(q-h+1),                            (2)
```
with both zero-exponent factors interpreted as one at h=0 or r=0. This is useful even when the original maximum-degree gap is not fixed. For delta=h=0, it gives D<=F_(b+1) directly in every equality-face case where all chosen active vertices are internally matched, whether or not the root has globally maximal possible degree.

## 5. Sharp exponential rate for vanishing relative degree gap

Let the original order be n and m=ceil(n/2)-g>=3, with g>=0. Suppression preserves m and gives N<=n; therefore
```
2 delta + u = N+1-2m <= n+1-2m <= 2g+1,
delta <= g,
h<=u<=2g+1-2delta,
q<=b=N-1-m <= floor(n/2)+g-1,
E<=2b<=2n.
```
When g=o(n), both h and delta+h are o(n). The logarithms of the first two factors in (2) are o(n), uniformly over all allowable h and r: for 0<a<=2g+1 with a=o(n),
```
a log(C n/a) = n * (a/n) log(C/(a/n)) = o(n)
```
for either fixed constant C=4 or C=2. The case a=0 contributes zero. The Fibonacci term is bounded by F_(floor(n/2)+g), so using F_j=(phi^j-(-1/phi)^j)/sqrt(5),
```
limsup (D_(n,g))^(1/n) <= sqrt(phi).
```

For the lower bound, take the sharp-degree Fibonacci vertex on n-2g vertices from the even or odd construction (for g=o(n), eventually n-2g>=6). Subdivide unit edges 2g times. Subdivision preserves feasibility and extremality, because a decomposition must keep the new unit edges fixed and contracts to a decomposition of the old vertex. It preserves all old support degrees and the common denominator; new vertices have support degree two. Thus the resulting n-vertex point has maximum degree exactly ceil(n/2)-g and denominator F_(floor(n/2)-g). Consequently
```
F_(floor(n/2)-g) <= D_(n,g).
```
The lower exponential rate is also sqrt(phi) for g=o(n), proving the theorem. For fixed g one may use the simpler bound
```
D_(n,g) <= (4n)^(4g+2) F_(floor(n/2)+g),
```
since h+delta+h<=4g+2. The sharper entropy-like factors in (2) are what make the rate statement valid for all o(n) gaps rather than only o(n/log n).

## 6. Scope and follow-up

This extends the exact maximum-degree theorem to a full asymptotic stability regime. It does not assert an exact denominator at positive gap, or settle the global denominator growth rate without a degree constraint. The latter is not the same problem: Pritchard's 2009 thesis, §8.4.2 Remark 8.6, already records unrestricted denominators above the even Fibonacci value. Known lower-bound constructions and unit subdivisions are credited. The new ingredient is the determinant expansion across only the small defect set, with the remaining minor handled by the acyclic two-port lemma. Independent review and external priority assessment pending. No new original-problem verified count.
