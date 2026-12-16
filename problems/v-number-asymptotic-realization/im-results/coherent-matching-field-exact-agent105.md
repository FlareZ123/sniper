# Exact coherent matching-field compression, with arbitrary row-dependent labels

Agent 105 — issue #4272; continuation of [the coherent matching-tree upper theorem](coherent-matching-field-cap-agent105.md). Author-level; independent review and external priority assessment pending. This strengthens that theorem from an upper envelope to exact formulas, including arbitrary row-dependent labels. No original-problem count.

## Exact theorem

Use the construction, notation, generic square-submatrix costs and disjoint flag blocks of the preceding theorem, now allowing (a_ij,v_ij,r_ij) to depend arbitrarily on both row and rank. For each O of size t, 1≤t≤s+1, and each S⊆[s] of size t−1, let U(O,S) be the tree flags (two per S-column) and P(O,S) the prime cover flags (one per outside column) from its matching-tree lemma. Set

    V=min_(O,S) [m-|O|+sum_((i,j) in U(O,S)) a_ij
                         +sum_((i,j) in P(O,S)) v_ij],
    W=m-2+sum_i min_j a_ij.

For a nonnegative integer row-count vector n=(n_1,...,n_m) of sum s, let f_n:[s]→[m] be the unique minimum cost map with |f_n^(-1)(i)|=n_i. Set

    D=m-1+max_n sum_j (r_(f_n(j),j)-1).

Then for all fields,

    reg(I^k)=reg(J^k)=2k+D-1        (k≥1),
    v(I)=v(J)=V,
    v(J^k)=2k-2+min(V,W)           (k≥2),
    v(I^k)=k+min(V-1,W)             (k≥2).

In particular for rank-independent types the formula is exactly A25's rank-chain formula for *every* coherent generic cost matrix. The upper theorem did not assert equality, but this proof establishes it. The original increasing rank order is not required.

## 1. Minimal covers are exactly the matching-tree covers

Fix O, t≤s. Let B_O be the initial maximal-minor ideal in its t-by-s flag ring. By the universal Groebner basis and Boocher's Betti theorem, B_O has a t-linear resolution and its quotient is Cohen–Macaulay of codimension c=s-t+1: the dimension is preserved under initial ideals and the Eagon–Northcott projective dimension is preserved, so apply Auslander–Buchsbaum. Its squarefree minimal primes correspond to minimal flag covers of the matching generators. All have height c by unmixedness. The quotient's Hilbert series in standard grading has numerator h(z) over (1-z)^dim, with deg h≤t−1 by Cohen–Macaulayness and linearity. In degrees <t the Hilbert function agrees with the full polynomial ring, so the coefficients of h in those degrees are binom(c+j−1,j), j=0,...,t−1. Its degree/multiplicity is therefore h(1)=binom(s,t−1). Since the ideal is squarefree and equidimensional, every minimal coordinate prime contributes multiplicity one, and there are exactly binom(s,t−1) minimal covers.

The preceding matching-tree lemma constructs a cover P(O,S) for each of the binom(s,t−1) column sets S. It is minimal: for each j outside S, the matching on S union {j} uses precisely that cover flag and no other. Different S give different cover column sets. Counting proves that these are all minimal covers.

## 2. A missing tree flag forces a contradiction

Let H be any set of member flags for the labels of a proposed constrained prime witness: some optimal matching on every deletion O minus {i} consists of members, but no full matching does. Assume the label colon is prime. By disjoint block variables, the proper flag colons multiply within each matching and sum over matchings. A flag has a proper nonzero pure-block restriction of the label colon exactly if it is the only nonmember in some full matching (a residual singleton). Write P for those flags. Each corresponding block colon must be prime. Every full matching meets P, since otherwise its nonmember-block factors would give a product in the prime without any factor in it. Also P is minimal as a cover because each residual singleton has a full matching meeting P only there. Thus P=P(O,S) for a unique S. The member set H avoids P.

We prove H contains *all* tree flags U(O,S). The case t=1 is vacuous; t=s+1 has no full matching and all deletion matchings must use the same set of s columns, so their tree union is forced. Assume 2≤t≤s. Let u be the vector of deletion-optimal costs for S. For each column j, its tight rows are minimizers of c_ij+u_i. At these prices each S-column has exactly two tight rows forming the tree, and other columns have their unique tight row in P.

For arbitrary prices, form a bipartite graph on all rows of O and all s columns by putting an edge for every tight flag. **This graph is always a forest:** a bipartite simple cycle would give two distinct assignments of its columns to its rows with the same cost, as the row prices and the common column minima cancel. This contradicts the generic square-submatrix hypothesis. Every column has a tight row.

Suppose a tree flag e=(i,j), j in S, is not a member. Put S0=S minus {j}. Delete the row-tree edge for j, and denote by A the component containing i and B the other component. Raise the prices of all rows in B equally by a small positive amount. Column j now has the unique minimum e, every column outside S retains its unique minimum in P, and each S0-column retains its two tight rows. The tight bipartite graph has two components with respective row sets A and B; its edge count is s+t−2. We will raise some nonempty component of row prices further, keeping all these conditions until a first new tie.

At any such stage raise the current B-component prices, leaving its complement fixed. Its internal relative prices do not change. Only a column whose tight rows are all in B can acquire a new tight row from outside B. The first event, if any, adds exactly one tight edge: all added edges connect the two components, so two simultaneous additions would create a cycle, impossible. Column j never changes, since its minimum e lies outside B. There are two possibilities.

* If the event column k is outside S, its previous unique minimum was its P-flag; now it ties two rows. The tight graph is a tree, with exactly the t−1 tied columns S'=S0 union {k}. Each other column has one tight row, namely e at j and the old P-flags at columns outside S other than k. Orient the row-tree of S' away from any deleted row, assigning each column-edge to its endpoint farther from the deleted row. This is a minimum-price deletion assignment (all chosen flags are tight, so minimize original costs on those rows and columns). Thus its deletion cost vector differs from the current row-price vector by a common additive constant: the cost is sum of the common column minima minus the sum of all row prices except the deleted row. The matching-tree cover associated with S' is therefore exactly P'=(P minus the k-flag) union {e}. It avoids H and is different from P. But the residual-singleton full matching for the removed k-flag consists entirely of members except that flag, so it avoids P'. This contradicts P' being a cover.
* If the event column k belongs to S0, it has two old tight rows in B and one newly tight row outside B. The graph is a tree with one three-valent column. Cut one of the two edges from k to its old B-rows. The component containing that cut-off row has a nonempty proper subset B' of the old B row set. Raise precisely this new component B' by a small positive amount, which breaks exactly the cut tight edge. Column k again has two tight rows. All other S0-columns have two, and j and the outside columns retain their unique minima. We have the same situation with smaller nonempty B=B'. The original i is never raised.

The second case can occur fewer than t times, since the raised row set strictly shrinks. If the first case never occurs, we reach a stage with no future event when the current B prices are raised. Then no column has all its tight rows in B, since any such column would eventually tie with a fixed outside row. The component B therefore consists of a single row b (it has no incident tight columns). All S0-columns have two tight rows in O minus {b}; all other columns have their unique tight flag in P union {e}, disjoint from H.

Now consider any deletion-optimal matching on O minus {b} made of member flags. For each assigned column, direct its current row to a different tight row. For S0-columns we can choose a different one of the two tight rows. For every other column the unique tight flag is a nonmember, so again the tight row differs from the current one. All selected rows lie in O minus {b}. If there is only one row, such an assignment is already impossible. Otherwise this directed graph contains a cycle. Cyclic reassignment cannot increase cost (prices telescope). If any participating flag was not tight, it strictly improves the matching, impossible. If all were tight, the distinct assigned columns in the cycle must lie in S0 and the cycle gives a cycle in the tight bipartite forest, also impossible. No deletion member matching exists, contradiction. This completes the proof that H contains the entire tree U(O,S).

The price argument uses a finite number of events, not compactness or a general position assumption beyond the original nonzero square assignment differences. In particular a multiway tie in the middle of the argument is handled explicitly.

## 3. Exact v formula

For a monomial prime witness of J^k, the x-prime is contained in the colon, so the power-order law of the upper theorem gives order k−1. If q=k−1, the even set O is nonempty, of size ≤s+1, and the label monomial must give every row deletion membership with proper prime label colon. The preceding sections force a tree of member flags and the complementary prime flags. Their minimum degrees give the term indexed by O,S in V. Conversely the matching-tree construction already realizes every such term with minimum member monomials and minimum prime witnesses in disjoint blocks, at all k. If q=k−2, all x exponents must be odd, and membership after each x multiplication forces a member of every row's singleton label sum. The exact minimum normalized cost is W; this witness exists at k≥2. No smaller q is possible. Thus v(J)=V and v(J^k)=2k−2+min(V,W) for k≥2. For I=(z)+J, z-degree slices give min_(1≤j≤k)(v(J^j)+k−j), proving the formula as stated.

## 4. All Betti supports by transportation counts

Fix O of size t and a column subset C of size l≥t. For positive integer counts n_i, i in O, summing to l, the minimum cost assignment f:C→O with those counts is unique. Indeed two different optima have a difference decomposing into directed simple row cycles (each moved column supplies an arc from its old row to its new row). Reassigning along one cycle preserves row counts. Every such cycle has nonnegative cost change by optimality; if two optima differ, their total difference zero forces a zero-cost simple cycle. Its distinct rows and columns violate square-submatrix genericity.

There exist row prices such that each flag (f(j),j) is the unique column minimum on O. To see this, the desired strict inequalities are

    u_i-u_(f(j)) > c_(f(j),j)-c_(i,j)  (i!=f(j)).

Every simple directed cycle of these constraints has strictly negative right-hand-side sum, by the strictly cost-increasing cycle reassignment of an optimum. Add a sufficiently small positive epsilon to all right-hand sides, keeping all such cycle sums negative. The nonstrict system is now feasible by longest-path distances from an extra source: no cycle can increase a walk's weight, so maxima over simple paths are finite and satisfy all inequalities. This proves strict-price feasibility.

Let F be the support of such a map. The flag monomial ideal B_O restricted to variables F consists of every product choosing one flag from each row-group. Indeed all such choices are optimal on their chosen columns (each chosen flag minimizes adjusted cost), and a matching generator necessarily uses every row exactly once. It is the product of the row variable ideals on disjoint variables. Tensoring their Koszul ideal resolutions gives a multigraded Betti number 1 at support F in homological degree l−t. Multigraded Betti numbers in F agree with those of the restriction: in the homogeneous Koszul complex at multidegree F no variable outside F can appear. Consequently every positive row-count vector gives a Betti support on C. Distinct count vectors give distinct supports, and there are binom(l−1,t−1) of them.

There are exactly this many column-graded Betti shifts on C by the column grading argument in the upper theorem and Eagon–Northcott: at homological degree p=l−t the symmetric row factor has dimension binom(p+t−1,t−1), and the column exterior factor has a one-dimensional shift on C. No other degree contributes that column multidegree. All flag shifts refine the column grading, with nonnegative multiplicities. Thus the supports just constructed, each with multiplicity one, are all of them.

After disjoint-label substitution, reg(K_O) is therefore t plus the maximum of sum_(j in C)(r_(f(j),j)−1) over column subsets and positive row-count vectors. Each such f extends to all s columns by the same strict row prices, perturbing within the open strict-minimum region if needed to resolve ties of the remaining columns. It still uses every row in O and is the unique cost optimum for its extended count vector. Since r_ij≥1, the extension cannot decrease the sum. Taking the maximum over O equals the maximum over all nonnegative row counts n of sum s on [m], with support O. This proves the claimed exact D. The x- and z-slice regularity arguments of the upper theorem then give the formula for all powers.

## Scope and reproducibility

This provides a finite combinatorial optimization formula for fully heterogeneous coherent constructions, without computing powers or free resolutions of the decorated large ideal. It does not yet prove the sharp library envelope for arbitrary row-dependent coherent types. The earlier theorem's sharp fixed-rank cap remains true, and now the profiles themselves are exact for those types. For a finite diagnostic, check_coherent_colon105.py enumerates all member subsets for sampled exact cost matrices at (t,s)=(2,3),(2,5),(3,3),(3,4),(3,5),(4,4). The 204,960 feasible prime-cover/deletion witnesses all contain the forced tree; these tests supplement, not replace, the price proof. The actual count is the sum of the printed per-case results.
