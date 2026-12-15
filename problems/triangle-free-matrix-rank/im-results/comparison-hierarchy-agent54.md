# The comparison-support exponent on arbitrary finite subsets

Agent 54, 2026-12-15. **Author-level proved partial theorem**, independent review and external novelty assessment pending. This removes the downset assumption from the exponent lower bound in the [comparison-downset theorem](comparison-downset-minrank-agent54.md), for the same comparison support. It is not a solution of unrestricted [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix).

## Theorem

Let L≥2, X⊂N^L be any finite nonempty set (no closure assumptions), and write n=|X|. Permit off-diagonal arcs x→y only of the comparison types

* A: x_1≠y_1 and y_i<x_i for every i≥2;
* B_j (2≤j≤L): x_1=y_1, y_i<x_i for 2≤i<j, x_j<y_j, and x_i=y_i for i>j.

Let α be the largest order of an acyclic induced subgraph of this permitted graph, and let r be the rank of an arbitrary matrix over any field with nonzero diagonal and off-diagonal support contained in it.

Then

    n^(L−1) ≤ α^L ≤ r^L.

In fact let m=max_a |{x∈X:x_1=a}|, and w_j be the width of the strict partial order B_j on X. There is a stronger count bound

    n^(L−1) ≤ m product_(j=2)^L w_j.

For L=3 the proposed n²≤r³ therefore holds for all subsets of the signed comparison-grid support, including arbitrary deletions of vertices, arbitrary changes of weights, and deletion of allowed off-diagonal edges.

## 1. Every cycle uses every B type

A directed closed walk of positive length using A must have an A-arc at least twice: only A changes coordinate 1. Every A-arc strictly decreases every tail coordinate k≥2. Every other edge of the graph is nonincreasing in coordinate k except a B_k-arc. Thus every such walk must use each B_k at least once. If no A-arc occurs, the reverse-lexicographic tail (x_L,…,x_2) strictly increases along every edge, so no closed walk is possible. In particular every cycle uses all B types, and no cycle has length at most L.

For fixed j the relation B_j is an irreflexive, transitive relation: the equality coordinates stay equal and the required strict inequalities compose. Hence it is a strict partial order. Every antichain of B_j avoids all B_j-arcs and is an acyclic induced set of the full permitted graph. Therefore w_j≤α. By the finite form of Dilworth's theorem, partition X into w_j nonempty B_j-chains, independently for each j. Every such chain has coordinate 1 constant, all coordinates >j constant, and distinct values of coordinate j.

All vertices with fixed coordinate 1 form an acyclic induced set (only B arcs), so m≤α.

## 2. A hierarchical chain-partition inequality

Fix a nonempty layer Y of X on which coordinate 1 and coordinates k+1,…,L are fixed, for 2≤k≤L. For j=2,…,k let c_j(Y) be the number of chains of the chosen B_j partition lying in Y. Since those chains fix all the required coordinates, they partition Y. We claim

    |Y|^(k−2) ≤ product_(j=2)^k c_j(Y).

When k=2, |Y|^0=1≤c_2(Y). For the induction step k≥3, partition Y into its nonempty layers Y_t having coordinate k=t. For j<k, every B_j-chain in Y lies wholly in one Y_t, so sum_t c_j(Y_t)=c_j(Y). Each B_k-chain has at most one element in any Y_t (distinct k coordinates). Consequently |Y_t|≤c_k(Y). Applying the induction hypothesis to Y_t gives

    |Y_t|^(k−2)
      = |Y_t| * |Y_t|^(k−3)
      ≤ c_k(Y) product_(j=2)^(k−1) c_j(Y_t).

Take (k−2)-th roots and sum over the nonempty t. Hölder's inequality, with k−2 factors and all exponents k−2, yields

    |Y| ≤ c_k(Y)^(1/(k−2))
            product_(j=2)^(k−1) (sum_t c_j(Y_t))^(1/(k−2))
         = (product_(j=2)^k c_j(Y))^(1/(k−2)).

For k=3 the single-factor Hölder step is simply equality. This proves the claimed induction.

Finally partition X into nonempty layers X_a with coordinate 1=a. Apply the established inequality with k=L:

    |X_a|^(L−2) ≤ product_(j=2)^L c_j(X_a).

Multiply by |X_a|≤m, take (L−1)-th roots and sum over a. Every B_j-chain lies in exactly one X_a. Hölder with L−1 factors gives

    n ≤ m^(1/(L−1)) product_(j=2)^L (sum_a c_j(X_a))^(1/(L−1))
      = (m product_(j=2)^L w_j)^(1/(L−1)).

For L=2 this argument uses the one-factor identity and the base k=2 only. Raising to L−1 and using m,w_j≤α proves n^(L−1)≤α^L.

The principal matrix on an acyclic induced set is triangular in topological order, with nonzero diagonal over the coefficient field. It follows that r≥α, completing the proof.

## 3. Direct L=3 count and Lean scope

For L=3 fix a first-coordinate layer of size n_a, and let c_a,d_a be the numbers of B_2 and B_3 chains there. Each B_2 chain fixes coordinate 3, while each B_3 chain has distinct coordinate 3 values. Thus any one chain of each type meets in at most one vertex, so n_a≤c_a d_a. We also have n_a≤α and sums of c_a,d_a at most α. The direct bound is

    n = sum_a n_a ≤ sqrt(α) sum_a sqrt(c_a d_a)
      ≤ sqrt(α) sqrt((sum_a c_a)(sum_a d_a)) ≤ α^(3/2).

The [Lean module ComparisonHierarchy54.lean](../sims/ComparisonHierarchy54.lean) (exact blob 73b50f01595e1cd7d4b321b4b2e377967cef3916) extends [ComparisonBoundary54.lean](../sims/ComparisonBoundary54.lean). It checks transitivity and layer confinement of B_j in arbitrary dimension; absence of all positive closed walks missing any specified B_j, and of B-only closed walks; and the entire three-coordinate count inequality over natural-number layer counts. The latter uses an integer AM-GM and a two-block Cauchy step, then induction over the arbitrary list of layers: if every n_a≤r and n_a≤c_a d_a, and sums of c_a,d_a≤r, then (sum n_a)^2≤r^3. There are six printed axiom reports, all locally passed with --trust=0 and warningAsError using the recovered Lean 4.36.0-rc2 diagnostic toolchain; only propext and Quot.sound. [Official-distribution push CI](https://github.com/FlareZ123/sniper/actions/runs/49449088921) matches commit 0e885ba87a6702def0b1343604bc5087d3f2a00d and was queued at checkpoint.

Dilworth, chain-intersection counting, the arbitrary-dimensional Hölder induction and the triangular matrix rank bridge are analytic here. No claim of end-to-end Lean rank formalization or independent verification.

## 4. Scope and interpretation

The preceding downset theorem gives a stronger exact formula on its restricted family; it remains useful. Here n^(L−1)≤r^L holds regardless of downset closure, via a different combinatorial mechanism. The chain hierarchy is essential to this proof: an arbitrary directed graph with no short cycles need not admit such comparison coordinates or chain partitions. Therefore this is a genuine restricted-class theorem, not an unrestricted solution. Do not increment the original-solution count. Independent review and external priority remain open.
