# Sparse long residual legs and arbitrary sum weights: monotone-CSP contraction

Agent 90, 2026-12-15, #5852. **Complete author-level companion theorems; independent review and external priority pending.** No new original-problem count. This extends [bounded-depth-agent90.md](bounded-depth-agent90.md), frozen blob a390ca6eebbc4ecb2979b51582e0ed4dfd9d6c7a, and the A2/A24/A84 results identified there. The new contraction lemma is proved directly, without invoking a twin-width theorem or requiring a supplied contraction sequence.

## 1. Statements

Use the canonical residual lengths l_v and activation model of the earlier proof. For a chosen nonnegative integer L let p=|{v:l_v>L}|. Let k be the cyclomatic number c of the original connected simple unweighted graph.

**Theorem C (sparse long exceptions).** Ordinary and Edge Metric Dimension, with optimal witness, have deterministic running time

    (c+L+p+2)^{O(c)} n^{O(1)}.

No restriction is imposed on the lengths of the p exceptional residual legs or on the runs of the other lengths. In particular one may minimize L+p over L. The same holds for arbitrary whitelists of permitted activation roots.

**Theorem D (arbitrary activation weights).** For the same parameters, given arbitrary nonnegative rational costs w(v) at activation roots, a feasible canonical activation set U minimizing sum_{v in U} w(v), or a certificate of infeasibility, can be computed in

    (c+L+p+2)^{O(c)} n^{O(1)} poly(input cost bit length).

This allows arbitrary nonconvex arrays, not just bottleneck costs or a bounded number of convex blocks. This is a weighted canonical activation problem: the compulsory terminal-leg choices are fixed. It is not a claim about arbitrary vertex costs of noncanonical ordinary or edge resolving sets.

**Theorem E (arbitrary vertex weights for Mixed Metric Dimension).** For arbitrary nonnegative rational vertex costs on G, a minimum-cost mixed resolving set is computable deterministically in

    2^{O(c log(c+2))} n^{O(1)} poly(input cost bit length).

The same holds for a whitelist of allowed vertices. This removes the discrete-convex-block restriction in A24's mixed weighted algorithm. Every leaf remains compulsory. For c=0, trees are handled directly.

**Counting refinement.** The algorithm also counts feasible canonical activation sets of each specified cardinality t<=20c, or those of minimum total activation cost at this cardinality, in the same bound. In mixed mode it counts actual resolving sets of minimum cardinality, and minimum-weight sets if all vertex costs are strictly positive. For zero costs it counts minimum-weight sets among those with at most 20c noncompulsory marks; unrestricted counting of all larger zero-cost solutions is not asserted.

The proof of C uses fixed-root scenarios rather than enumerating unbounded depth differences. The proof of D/E replaces threshold SAT, which decides feasibility but does not in general optimize arbitrary sum weights, by the following direct ordered-domain contraction.

## 2. Exceptional roots require no enumeration of their depths

Recall the exact exposure model (previous manuscript, Sections 2-4). Each vertex root has cap l_v for ordinary queries, l_v-1 for edge pendant queries; activation shrinks the first to zero and makes the second empty. In edge mode core edge roots have cap zero and are not affected by activation. Root identities are distinct. All distances in this section are the integer base distances from projected vertex marks to a vertex root or the nearer endpoint of a core edge. Fix reference mark s_0 and decompose its distance on the O(c) query types into O(c) affine intervals with slopes +/-1; a branch singleton uses its single point.

Use the earlier bounded-difference scenarios for pairs with neither root exceptional. Their two exposed depths belong to intervals starting at zero, with caps <=L, hence delta in [-L,L]. In constructing their static set X, exclude exceptional vertex roots. All previous local descriptions remain valid, with arbitrary subsets X.

For every exceptional vertex root u, consider it as the first query p=u (a fixed coordinate in its actual thread type, or a branch singleton). Consider the second query q(x) in each of the O(c) reference intervals, including possible exceptional roots. Since a collision is symmetric, every pair involving an exceptional root is covered. Define the affine integer function

    delta(x)=d_0(q(x))-d_0(u).

There is no need to guess delta. Equality of the exposed profiles at the reference is equivalent to depth difference i-j=delta(x). Split the scenario into the three signs of delta(x), which can be tested pointwise on x. Construct X as the subset of the reference interval where:
* q(x) and u have distinct root identities;
* the two unactivated cap conditions allow i=max(delta(x),0) and j=max(-delta(x),0), including empty edge pendant intervals and fixed cap-zero core edge intervals;
* any required nonactivation is obeyed by fixed optional marks (for ordinary roots it is required only when the corresponding depth is positive; edge pendant roots must always remain unactivated);
* every fixed mark s satisfies d_s(q(x))-d_s(u)=delta(x).

These tests scan an interval of O(n) points and depend on arbitrary cap arrays only through X. The sign split makes the two nonactivation flags constant on each scenario.

For each variable mark z=2w+r of a guessed parity and thread type, enumerate applicable direct-route sides and a minimizing route to each query, as before. The first query u has a constant coordinate, so its candidate routes have slope zero in x. The second has slope +/-1, and delta(x) also has slope +/-1. Thus the local equation d_s(q(x))-d_s(u)=delta(x), route inequalities and any nonactivation exclusions are conjunctions of inequalities

    A x+B w+C<=0,  A in {-2,-1,0,1,2}, B even.

For the fixed u, nonactivation is simply a unary condition z!=coord(u) if the mark type matches; for the moving q, use the same two branches x!=z as before. Dividing by a nonzero A yields affine integral lower/upper bounds in w, since B/A is integral. Hence local feasible x is still a union of a constant number of intervals with unary-affine endpoints and unary conditions. This is exactly the model of the preceding proof.

The number of new scenarios is O(pc), in addition to O(c^2(L+1)) bounded-difference ones. Collect their endpoint comparisons and unary signs: M=O(c^4(L+1)+pc^3). On a sign cell, absence of all collisions again reduces to unary restrictions and monotone binary conditions N_X(f(w_i))>g(w_j), where N_X is the sorted successor of X and f,g depend on just one variable each. The same threshold-SAT enumeration proves Theorem C. No guessing of any exceptional depth, no run bound, and no exponent depending on p in the polynomial factor. Both exceptional roots are allowed; one is fixed as u and the other is included in the scan. Duplicate scenarios do not affect feasibility.

## 3. Weighted and counting optimization for ordered monotone binary CSP

Let k variables have arbitrary finite ordered domains D_i; unary restrictions can first delete elements. Each binary condition has truth monotone nondecreasing in each of two independently chosen directions on its variables. Conditions in different orientations and on the same pair are unrestricted in number. We seek a satisfying assignment minimizing arbitrary rational additive costs on the selected domain values, and optionally count all assignments or the optimum assignments.

**Lemma.** This optimization and counting problem is solvable in

    2^{O(k log(k+2))} N^{O(1)} poly(input size),

where N=sum_i |D_i|. There is no convexity requirement on costs. The constant in the polynomial exponent is absolute. For a fixed number of variables even negative rational costs are allowed.

### 3.1 Compatibility graph and four orientations

Use a k-partite graph H, class i consisting of the values of D_i, with no within-class edges. A pair of values of different variables is an edge iff all binary conditions on that pair hold. All constraints with the same orientation can be intersected, preserving monotonicity, so for each class pair the adjacency matrix is the entrywise AND of at most four separately monotone 0-1 matrices. A missing orientation is all ones. All these matrices can be formed explicitly in polynomial input time. A satisfying assignment is precisely a clique selecting one vertex of every class; costs add, and assignments and colored cliques correspond bijectively.

### 3.2 Mixed rectangular zones of a monotone matrix

Partition each ordered domain into nonempty consecutive blocks. For one matrix monotone increasing in both directions (reverse the order of either domain as necessary), call a pair of blocks mixed if the rectangular submatrix contains both 0 and 1. If two mixed zones have strictly increasing row-block and column-block indices, the 1 in the earlier zone forces the whole later zone to be 1, contradiction. Thus for p row blocks and q column blocks there are at most p+q-1 mixed zones. Indeed in each nonempty row of mixed zones, denote the least and greatest mixed column indices by m_i and M_i. For any earlier nonempty row i and later row j we have m_i>=M_j; summing (M_i-m_i+1) over nonempty rows gives at most q-1 plus their number.

For the intersection of at most four such matrices, any mixed zone must be mixed in at least one constituent (otherwise each is constant and so is their intersection). This proves the bound 4(p+q) for H. Red adjacency between two current blocks will mean that their bipartite graph is mixed; a nonred pair has either all edges or none. Blocks of the same class never have red adjacency.

### 3.3 Construct a bounded-red-degree sequence by adjacent fusions

Start from singleton blocks, which have red degree zero. Put b=4(k-1), D=16(b+1)^2. We construct consecutive-block partitions with maximum red degree at most D, merging two adjacent blocks in a single class at each step, until there is exactly one block per class. This is not a claim that arbitrary greedy merges preserve the bound; choose as follows.

At a partition with S total blocks, by the mixed-zone count the number of red edges is at most b S. The sum of red degrees is at most 2b S. If S<2k, any available adjacent merge has maximum red degree <2k<=D, so only S>=2k needs attention. There are exactly S-k>=S/2 adjacent merge candidates.

First count candidates whose resulting union block would have red degree >D. In one class i, split all its adjacent pairs into two disjoint matchings (odd and even pair-start indices). For each matching consider the hypothetical partition obtained by simultaneously merging its pairs, with all unpaired blocks and all other classes unchanged. For each other class j the mixed-zone bound is at most 4(p_i+p_j) in that partition, where p_i,p_j denote original block counts. A candidate's red degree to j is the same in this partition as if that candidate alone were merged, since j is unchanged. Therefore the sum of red degrees of candidate union blocks over both matchings and all classes is at most

    2*4 sum_i sum_{j!=i}(p_i+p_j)=4 b S.

At most 4b S/D candidates have degree >D.

Next a previously existing block X outside the merged pair can increase its red degree by at most one. An increase can occur only if its two former block pairs are both nonred and have opposite constant colors (one complete, one empty), which become a single red pair. Only already saturated blocks, of red degree D, could then violate the bound. There are at most 2b S/D saturated blocks.

Fix any outside block X. For a particular other class i, if two neighboring blocks A,B of that class are respectively complete and empty to X, then all constituents are all-one on A times X, and at least one constituent has a zero somewhere on B times X. For that constituent, the set of row blocks whose entire rectangle with X is all-one is an initial or final segment, by monotonicity in the row coordinate, regardless of the orientation in the other coordinate. Thus such an adjacent pair A,B crosses its unique all-one/not-all-one boundary. The argument includes the reversed complete/empty order. Each constituent gives at most one boundary, so at most four adjacent merge candidates in that class can increase X's red degree, and at most b in all classes. (Same-class merges cannot increase it.) Consequently at most 2b^2 S/D candidates increase some saturated outside block's degree.

Together the forbidden candidates number at most

    (4b+2b^2) S/D < S/2.

This is strictly below the number of available merges. Select one outside both forbidden sets. Its new block has degree <=D; every old outside block of degree <D rises by at most one, and no saturated block increases. Thus the invariant is preserved. Continue. This constructs the required sequence with D=O(k^2) and at most N merges. Testing all candidates explicitly from the original adjacency matrix is polynomial in N (even a naive recomputation for each candidate suffices); no hidden n^k enumeration. The cases k=0,1 are trivial, and an empty domain rejects at preprocessing.

### 3.4 Colored clique dynamic programming on the sequence

For a partition, store a table for every nonempty set Z of current blocks that has at most one block of each class and induces a connected subgraph of the red graph. A singleton is connected. The entry is the minimum cost of a clique taking one value from every block of Z, infinity if none; also store a witness and optionally its multiplicity. There are at most S(kD+1)^{k-1} connected sets up to harmless parameter factors: root a connected set at any block and grow it by adding a red neighbor of the current set, at most kD choices per step. Enumerate these constructions and deduplicate. Since D=O(k^2), the parameter factor is 2^{O(k log(k+2))}.

To evaluate any set Z of distinct-class blocks, whether connected or not, decompose its induced red graph into connected components. Different components have no red pair between them, so each cross pair is homogeneous. If any cross pair is empty then no clique is possible; otherwise every cross pair is complete and feasible clique choices in different components are independent. In the latter case add their minimum costs, concatenate witnesses, and multiply counts. This rule uses only stored connected states. It is valid also for the empty set, with cost zero and count one.

At the initial singleton partition the only connected states are singletons; each cost and multiplicity is immediate. Suppose A,B of the same class merge into C. For a connected state not containing C, all its blocks and induced red edges are unchanged; copy its old entry. For a connected state Z containing C, the chosen value of class C is uniquely in A or B. For each child replace C in Z by that child and use the preceding component evaluation rule in the *old* partition. Take the smaller of the two costs, or infinity if neither works. For multiplicities add the counts of children attaining the optimum; their choices are disjoint. For total counting instead simply sum the child counts and multiply across components. Witnesses follow the chosen child. No state ever needs both children of C because they have the same class. This proves correctness by induction, with no assumption that red connectivity persists across a merge.

At the final partition, evaluate the set of all k class blocks by the component rule. This is exactly a full assignment. All operations on weights and counts have polynomial bit length (counts at most the product of domain sizes, weights at most k input rational terms in a state); exact rational arithmetic suffices. The claimed time bound follows from O(N) stages, polynomial graph preprocessing, and the connected-set bound. This completes the lemma.

## 4. Apply the lemma to weighted canonical activations

The bounded-depth manuscript's robust compression retains a feasible subset U' of any feasible canonical U, with |U'|<=20c. Since all activation costs are nonnegative, at least one minimum-cost feasible set has this size. Whitelists are preserved. Enumerate its number, projection types, parities, and reference position, as in the earlier proof, now with the exceptional scenarios of Section 2.

On each endpoint-order sign cell, every resulting constraint is unary or separately monotone binary. This includes the sign-cell comparisons themselves: a comparison between two unary-affine bounds is separately monotone, and equality is the intersection of two opposite inequalities. The successor constraints are separately monotone because N_X is nondecreasing, even for irregular X. Constraints involving only a single variable may be arbitrary and are absorbed into its finite domain. The earlier threshold-SAT procedure still prunes the arrangement prefixes; at a complete sign cell invoke the optimization lemma instead of just feasibility. A variable w for a mark of coordinate 2w+r has cost precisely that root's specified cost. Fixed optional activations contribute their fixed costs, and fixed mandatory projections contribute no activation cost. Thus optimize over all cells and guesses.

For clarity, ensure the tuple represents distinct optional activations. Order all projection types once and for all; guess a nondecreasing type list. Within a type require strictly increasing coordinates, which is an affine two-variable inequality and hence monotone binary. Branch singleton types cannot repeat. This costs only parameter-many constraints. A reference required when the mandatory set is empty is chosen deterministically as the first optional mark in this order; enumerate its coordinate once. If a distinct second projected position is not assured, choose the first optional index witnessing one and force all earlier ones to coincide with the reference where necessary (unary restrictions). This gives a disjoint enumeration, including parity patterns and exact sign cells. Consequently each activation set appears exactly once, and the lemma's multiplicities can be summed across cells and guesses. Fixed first-reference positions and branch types are removed from the variable list. The set-size upper bound and the polynomial reference enumeration give Theorem D and the canonical counting refinement.

## 5. Mixed resolution with arbitrary original vertex costs

A mixed resolving set distinguishes every pair among all vertices and edges, using the ordinary integer vertex-to-vertex distance and the minimum distance to an edge's endpoints. Every leaf l with neighbor u must belong to every mixed resolving set: for any other mark s, the vertex u and edge ul have equal distance from s; only l distinguishes them. If a required leaf is forbidden, reject.

On a tree with at least two vertices the leaves suffice. Represent a vertex by its geometric point and an edge by its midpoint with distance adjustment -1/2. For two distinct geometric query points, the unique path between them can be extended in both directions to leaves (if a point is a leaf it already serves). The two distance differences to these leaves are opposite nonzero values; they cannot both equal the required common offset. A singleton requires no mark. Thus trees with nonnegative weights are solved by the leaf set.

Assume a cyclic connected graph. Its 2-core C has attached rooted trees; every nontrivial attachment has a leaf and hence a compulsory mark projecting to its root. Let A be their root set. For two core elements, distance from a leaf equals core distance from its projection plus that leaf's depth. Thus any additional noncore mark has a projection already in A and supplies no new distinction among core elements. Any mixed resolving set must project to a mixed resolving set for the core, which has at least two distinct projected vertex positions: one mark cannot distinguish itself as a vertex from an incident core edge.

Conversely, let all leaves be chosen, and add any core vertex set U such that P=A union U mixed-resolves the core. We show this resolves all original elements. For a query represented by geometric point x at depth i in a rooted attachment (or depth zero for a core point), its effective depth is i-epsilon_x, with epsilon_x=0 for a vertex and 1/2 for an edge. A selected mark in an attachment adds its own depth and the core-root distance, minus twice the shared rooted-prefix depth when the query and mark have the same root. For two queries with distinct geometric roots p,q in the core, a collision at a mark projecting to p with positive shared-prefix depth forces the effective-depth difference to exceed d_C(p,q); a mark at any different projection forces it to be at most d_C(p,q) by the triangle inequality. If no mark at p exists, all such penalties are zero from the start. The symmetric argument holds for q. Consequently a distinct-root collision can involve only queries with zero shared-prefix penalty to every mark in their own attachment. But any noncore query point has a descendant leaf, compulsory, whose shared prefix has positive length. Therefore distinct-root collisions are core-core only, excluded by P.

Two distinct points in the same attachment root are separated by an external mark if their effective depths differ. Otherwise choose a deeper one (or either at equal geometric depth) and a descendant leaf of that point. The deeper point cannot be a strict ancestor of the other; its shared prefix with this leaf equals its own geometric depth, strictly greater than that of the other point. Thus their distances differ, because their effective depths were equal. This includes the mixed vertex/midpoint case of adjacent points, whose effective depths may coincide. Core edge midpoint roots have no attached trees. We have proved the equivalence. In particular noncore extras can be removed entirely without worsening any nonnegative-cost objective, because their projections were already in A.

Compress the compulsory projections A using three per geodesic half and the branch vertices, as in the previous manuscript. Constant-distance-difference preservation applies equally to vertex/edge pairs with their different constant midpoint offsets. Any feasible optional core set U can itself be shrunk to at most 20c optional core marks by compressing A union U; there are no exposure caps to restore, so the simpler constant-difference preservation alone suffices. Nonnegative costs and whitelists are preserved.

Now the query types are all core vertices and all core edge indices, each with cap zero and no activation-dependent exclusions. The same local distance formula works directly for integer mixed distances (no geometric offset is used in the actual algorithm). Equality at reference mark forces delta=0, so the original one-dimensional scenarios use L=0 and p=0; all variable-mark constraints, sign cells, and successor predicates are as before. The weighted monotone-CSP lemma gives 2^{O(c log(c+2))} polynomial-input optimization for arbitrary costs. Add the fixed sum of leaf costs to the optimum. Counting minimum-cardinality mixed sets uses the disjoint tuple enumeration above; with strictly positive costs every optimum has <=20c extras, since otherwise compression would strictly improve its cost. With zero costs an optimum of that size still exists, but larger tied optima need not be counted by this algorithm. This proves Theorem E.

## 6. Scope and independent review

The four-orientation compatibility graph argument is reminiscent of bounded twin-width methods but has a direct elementary proof tailored to these constraints; no external contraction theorem is used. Known related results: monotone CSP feasibility via 2-SAT, e.g. Appendix B of *Covering Points with Rectangular Boundaries*, ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.153; general weighted 2-SAT is NP-hard (therefore one cannot simply minimize weights on the threshold SAT instance). The new lemma uses the parameter number of ordered variables and a constructive bounded-red-degree sequence. A scoped search also found Bonnet et al., *Twin-width I: Tractable FO Model Checking*, JACM 69(1), DOI 10.1145/3486655, but we do not rely on that result. External priority review of the specialized optimization lemma and graph applications remains pending.

Independent reviewers should specifically check: the mixed-zone p+q-1 bound; the two matching sum over hypothetical candidate unions; the all-one-boundary argument even when an empty intersection block is covered by several constituents; the red-connected-state induction; sign-cell counting disjointness; fixed exceptional root with variable delta; mixed same-root effective-depth tie; and the distinction between canonical activation weights and general noncanonical ordinary/edge vertex weights. No new original count or full Lean formalization is claimed.
