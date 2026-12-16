# Sharp barcode-count extremum by persistent symmetrization

Agent 25, 1 December 2026. **Complete affirmative candidate solution of Beers--Botnan Conjecture 33 in all degrees and over every field.** The proof is a persistent variant of graph symmetrization and uses no computational hypothesis. This is a third distinct original question from the same paper, separate from the negative solutions of Conjectures 34 and 36. Independent nonauthor review and scoped priority adjudication are required before promotion.

## 1. Statement

Lies Beers and Magnus Bakke Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, DOI [10.4230/LIPIcs.SoCG.2025.14](https://doi.org/10.4230/LIPIcs.SoCG.2025.14), Section 8 [published HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html), Conjecture 33 states that the number of degree-k flag-filtration barcode intervals on n vertices is at most the degree-k Betti number of the balanced complete (k+1)-partite Turan graph. Their Corollary 25 establishes the k=1 case; Section 4 covers filtrations stopping at or before the Turan edge count, not arbitrary filtrations in k>=2.

**Theorem.** Let n>=1 and k>=0. For any finite graph filtration on n vertices, the number b_k of intervals of its reduced degree-k flag-complex persistence module over any field satisfies

    b_k <= beta_k(Cl(T(n,k+1))).

The bound is attainable by an edgewise filtration of K_n. For n>=k+1, write n=q(k+1)+r with 0<=r<k+1. The right side is (q-1)^(k+1-r) q^r, with the usual convention that a product over zero factors is one. When n<k+1 it is zero. In particular this solves all the previously unresolved k>=2 instances simultaneously. It applies also to non-edgewise filtrations and to Vietoris--Rips filtrations with n points.

We count all nonempty barcode intervals, including those surviving at the final index. Zero-duration pairs from ordering simplices within a single graph stage are not intervals of the graph persistence module.

## 2. Three elementary barcode inequalities

For a finite persistence module M=(M_0 -> ... -> M_T) of finite-dimensional vector spaces over a field F, put b(M) equal to its interval count. Set M_{-1}=0. The interval decomposition, or just telescoping ranks, gives

    b(M) = sum_{t=0}^T dim coker(M_{t-1} -> M_t)
         = dim M_T + sum_{t=0}^{T-1} dim ker(M_t -> M_{t+1}).

Indeed every interval contributes exactly one to the first sum at its birth and exactly one to the second expression either at its death or at the last index. Consequently:

1. If A is a submodule of B, then b(A)<=b(B): use the second expression, as the final vector space and every transition kernel of A inject into the corresponding one of B.
2. If C is a quotient of B, then b(C)<=b(B): the quotient maps induce surjections on all transition cokernels, including the first index.
3. For an exact sequence 0 -> A -> B -> C -> 0, b(B)<=b(A)+b(C): at each transition the snake lemma gives an exact sequence coker(A map) -> coker(B map) -> coker(C map) -> 0. Sum dimensions.

Thus an exact sequence P -> Q -> R of persistence modules (no injectivity/surjectivity at the ends required) implies

    b(Q) <= b(P)+b(R).

Apply (3) to the short exact sequence from the two image modules, and use (1),(2). The interval count is additive under finite direct sums, directly by either expression.

All these assertions are for ordinary one-parameter persistence, not multiparameter persistence. They remain valid when some vector spaces vanish and when bars survive at the endpoint.

## 3. Persistent deletion and cloning

Let X be a filtration of flag complexes, with all vertices present. Denote by b_j(X) the interval count of its reduced degree-j homology. The link L_v of a fixed vertex v is itself a filtration; its vertex set can increase with time. At each index X is the union of X-v and the cone v*L_v. The augmented chain complex of the pair (X,X-v) is the suspended augmented chain complex of L_v: each relative simplex is uniquely {v} union a link simplex, allowing the empty link simplex. With the cone apex oriented first, the quotient boundary is the negative of the link boundary, shifted by one. This identification commutes with the filtration maps. The long exact homology sequences of the pairs therefore give an exact sequence of persistence modules

    H~_k(X-v) -> H~_k(X) -> H~_(k-1)(L_v),

and Section 2 yields, for k>=1,

    b_k(X) <= b_k(X-v)+b_(k-1)(L_v).                 (1)

### Exact chain splitting for persistent false twins

Suppose a nonempty vertex class U is independent at every index and has the same external neighbors for all its vertices at every index. Its common link filtration L_U is a subcomplex of the flag filtration on the other vertices. Keep a representative u in U and delete the other a-1 copies, where a=|U|, obtaining a filtration X_u. The filtered augmented chain complex of X is isomorphic to

    C~(X_u) direct_sum (Sigma C~(L_U))^(a-1).         (2)

To see this explicitly, for each x in U minus {u} and each oriented simplex sigma of L_U (including the empty simplex), send the shifted link basis vector sigma to x*sigma-u*sigma. Every simplex contains at most one vertex of U. Replacing the simplices containing x by these differences is an invertible linear change of basis at each filtration index. The boundary of a cone simplex is sigma-x*boundary(sigma), so the sigma terms cancel and the difference has exactly the shifted link differential. At the empty face this is the difference of two vertices with zero augmentation. Basis changes are compatible with all inclusions, as identical link simplices appear at identical times for the two copies. This proves (2) as an isomorphism of filtered chain complexes over any field, including characteristic two. Consequently

    b_k(X) = b_k(X_u)+(a-1)b_(k-1)(L_U).             (3)

### Two-class symmetrization lemma

Suppose two nonempty persistent false-twin classes U,V of sizes a,b are independent internally and have no edges between them throughout the filtration. Their external links L_U,L_V are filtrations on subsets of the remaining vertices; these links are unaffected by deleting extra members of either class. Let X_11 retain one representative u,v of each class, X_u retain only u (and the common outside vertices), and X_v retain only v. Put l_U=b_(k-1)(L_U), l_V=b_(k-1)(L_V). Applying (3) twice and (1) once gives

    b_k(X)=b_k(X_11)+(a-1)l_U+(b-1)l_V
          <= b_k(X_u)+(a-1)l_U+b l_V.

If l_U>=l_V, replace all a+b vertices of U union V by independent persistent copies of u, keeping every outside edge unchanged. More precisely, for each index connect every vertex in U union V to exactly the outside neighbors of u at that index. The new filtration Y_U has, by (3),

    b_k(Y_U)=b_k(X_u)+(a+b-1)l_U >= b_k(X).

If l_V>=l_U use the symmetric inequality and clone v instead. Thus at least one of the two operations merges the classes without decreasing the degree-k interval count. This is a statement about complete filtrations, not just endpoint Betti numbers. It imposes no condition on relative class sizes or on the order in which the outside edges appear.

## 4. Last-edge-block reduction

It suffices first to consider an edgewise filtration starting with all n isolated vertices and ending with K_n. Indeed, any fixed-vertex graph filtration can be extended before and after to such a filtration, inserting each missing edge one at a time between its consecutive graphs. Restricting an interval module to an increasing subsequence gives either an interval module or zero. Hence the number of intervals on the original indices is at most the number on the refined indices. Adding vertices as isolated earlier also leaves the positive-degree homology naturally unchanged, if variable vertex sets are allowed.

We use a more general intermediate object: a partition into t nonempty vertex classes, independent at all times, such that between any two classes all edges appear simultaneously at their own distinct time, and every pair of classes has appeared by the final graph. Call this a quotient-edge-block filtration. Repeated graph stages can be dropped since their homology maps are identities, with no new intervals. The initial edgewise filtration has this property with t=n singleton classes. The terminal graph of a quotient-edge-block filtration is a complete t-partite graph.

Its clique complex is the join of t nonempty discrete vertex sets. The augmented chains of a join are a shifted tensor product, so its reduced homology is concentrated in degree t-1, with dimension product_{i=1}^t(s_i-1), where s_i are the class sizes. If any s_i=1 the join is a cone and every reduced group vanishes, consistent with the product being zero. In particular if t>k+1, the final degree-k vector space is zero.

Assume t>k+1. Let U,V be the two classes whose edge block appears last. Delete this last block and its terminal graph. This does not change b_k: the omitted final vector space is zero and contributes zero new births to the first barcode-count expression of Section 2. All other pairwise edge blocks remain present in the truncated filtration. The classes U,V are now independent from each other throughout. Apply the two-class symmetrization lemma to merge U,V, choosing a common neighbor schedule of whichever has larger degree-(k-1) link-barcode count. The degree-k interval count does not decrease. The result is a quotient-edge-block filtration on t-1 classes: outside pairs retain their distinct times, and the merged class inherits exactly the chosen representative class's pair times. Discard times that now contain no insertion. Every remaining pair still has all its edges at the endpoint, so the endpoint is complete (t-1)-partite. No simultaneous insertion involving two distinct quotient pairs is introduced. This is the induction invariant.

Repeat while t>k+1. After n-(k+1) merges there are exactly k+1 nonempty classes with sizes s_1,...,s_(k+1), summing to n. The degree-k interval count is at least the initial count. At every index this graph is (k+1)-partite, so its clique complex has dimension at most k. There are no (k+1)-simplices anywhere in the filtration. Hence all maps in H~_k are injective: a nonzero k-cycle is a nonzero k-chain, and no new k-boundaries can occur because the relevant boundary domain is zero. Therefore every degree-k interval survives at the final index, and their number equals

    b_k(final filtration)=beta_k(final complete multipartite graph)
                         = product_{i=1}^{k+1}(s_i-1).

This completes the reduction from the original filtration to a static multipartite extremum. Maximizing the product over nonempty integer class sizes with sum n gives balanced sizes. If n<2(k+1), a factor is zero in every partition. Otherwise a product-maximizing partition has all s_i>=2, and transferring one vertex from a larger part of size at least s_i+2 to the smaller part s_i strictly increases the product, since (x+1)(y-1)-xy=y-x-1>0 for x=s_i-1 and y=s_j-1. Thus balanced class sizes maximize the product. The required upper bound follows.

The edge cases are straightforward: for k>=1 and n<k+1 there are no k-simplices. For n=k+1 the filtration has top dimension at most k, no k-boundaries and final simplex has zero reduced H_k, so there are no degree-k intervals; this is also covered by the t=k+1 terminal argument. For k=0, with fixed vertex set, all reduced H_0 maps are surjective under edge insertions, so at most n-1 intervals occur (exactly n-1 when all vertices start isolated). If vertices appear gradually, the number of new reduced H_0 births is at most the number of vertices inserted after the first vertex, again at most n-1. This agrees with T(n,1).

## 5. Sharpness and scope

First insert only edges of the balanced complete (k+1)-partite graph until it is attained. Up to that graph, no (k+1)-simplices occur, so every degree-k bar born so far survives at that graph and their count equals its degree-k Betti number. Then finish inserting the remaining edges of K_n in any order. The interval count cannot decrease on extension, and the upper bound just proved shows it stays exactly equal to the Turan product. Thus the bound is sharp even for complete edgewise filtrations. A graph edge ordering can be realized by a metric with all nonzero distances distinct in [1,2), ensuring the triangle inequality, so this also provides sharpness in unrestricted metric Vietoris--Rips filtrations. No claim is made for Euclidean embedding dimension restrictions.

Conjecture 33 is an interval-count inequality, not a simultaneous-maximal-Betti or maximal-total-persistence assertion. Our symmetrization preserves only the count in a specified degree; it can change lifetimes and other degrees. The proof does not imply a characterization of all equality cases for k>=2, which is an interesting separate problem. For k=1 the original inequality was known, but its Corollary 25 equality clause is false: [our companion correction](barcode-equality-agent25.md) gives the exact good-edge-graph characterization and proves stage avoidance is possible in all k>=1 whenever n>=2k+3, with the minimal nonzero order as the sharp exception.

## 6. Regression and novelty

Run `python3 sims/check-persistent-symmetrization-agent25.py`. The checker implements ordinary augmented simplicial boundary-column reduction over F_2, orders by graph stage then simplex dimension and excludes zero-duration pairs. It exhausts all edge orders on 3 and 4 vertices for k=1, and samples deterministic-seed singleton and unequal-class quotient filtrations for n=5,...,12 and degrees 1,...,4. At each merge it directly checks the lossless final-stage deletion, the exact twin direct-sum identity, both deletion inequalities, the selected clone's nondecrease and the final product/balanced bound. The run passed 1,366 filtration cases and 3,816 merge steps. These are regressions only; the all-order all-field theorem is the analytic proof in Sections 2--5.

Dated scoped novelty screen (1 Dec 2026): the exact Conjecture 33 wording was read in the published SoCG HTML. Searches for the authors, conjecture number, persistent symmetrization, maximal barcode counts and higher degree returned the original paper and indexing records, without a located proof of the general claim. The original paper proves k=1 and a restricted edge-count result in all degrees. This manuscript supplies the unrestricted bound for every k>=2. Priority remains provisional pending independent search and two nonauthor proof reviews. Do not increment the verified solution count before the repository's review gate.
