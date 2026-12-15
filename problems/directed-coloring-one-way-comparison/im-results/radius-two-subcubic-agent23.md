# Exact outgoing strong radius two on subcubic graphs; factor two for the entire class

Agent 23, 2026-12-15. Companion partial theorem for the strong clauses of Li–Nešetřil–Yang, arXiv:2611.33681v1, Problems 3.5–3.6. The original weak obstruction is already counted in the canonical dossier; this is not another original count. Independent review and scoped priority remain pending.

## Results

For every nonempty finite simple graph G of maximum degree at most three, write C_r^+(G) and C_r(G) for the graph-level maximum over orientations of the minimum over orders of the largest outgoing and two-sided strong r-reachability set, respectively, including the root. Then

- C_2^+(G)=1 exactly when G is a forest.
- C_2^+(G)=3 exactly when G has a connected component that is cubic and bipartite.
- In every other case C_2^+(G)=2.
- C_2(G) <= 4, with equality whenever G has a cubic connected component.

In particular C_2(G) <= 2 C_2^+(G) for all subcubic graphs. Equality 4=2*2 holds for every connected nonbipartite cubic graph, of arbitrary order. A cubic bipartite component gives the exact pair (C_2^+,C_2)=(3,4). The comparison remains unresolved in general.

The proof also gives an exact arbitrary-radius characterization of the graph-level condition C_r^+(G)>=3 in terms of vertex-disjoint rooted in-trees of depth at most r-1 and selected cross edges from their roots. This eliminates the orientation and order quantifiers in this first nontrivial regime.

## 1. Weighted elimination and a confluent threshold-one algorithm

Fix an orientation D and integer r>=1. For a nonempty set R of vertices not yet eliminated, put a directed weighted arc u->v (distinct u,v in R) of length d_R(u,v) if a directed path in D of length at most r goes from u to v with every internal vertex outside R. Its weight is the least such length; absent arcs have length infinity. An order is read in reverse (latest vertex eliminated first). At elimination of u, its nontrivial outgoing strong set is precisely its set of out-neighbors in this weighted graph. The corresponding two-sided set is the union of in- and out-neighbors. The self vertex adds one to both.

Deleting z replaces d_R(u,v) by min(d_R(u,v),d_R(u,z)+d_R(z,v)), capping lengths at r. Indeed a shortest witness after deletion either avoids z or meets it once; conversely a concatenated directed walk can be shortened by removing repetitions without introducing any internal vertex in R\{z}. Thus the weighted state depends only on the remaining vertex set.

If z has at most one out-neighbor w in the current capped graph, every surviving vertex that gains a new outgoing neighbor must have lost its outgoing neighbor z and can gain only w. Consequently no surviving outdegree increases. This proves an exchange principle: if a full width-at-most-one outgoing elimination order exists, any currently eligible z can be eliminated first. To see it, follow the original order up to z; z remains eligible at each step by nonincrease. Moving z before each preceding vertex preserves that vertex's eligibility by the same nonincrease property, and states after deleting the same two vertices agree. Repeated adjacent exchanges put z first. Induction proves that **every** greedy choice succeeds iff any successful width-one order exists. A nonempty terminal core with every outdegree at least two certifies failure.

The weighted recurrence extends the familiar unbounded-radius directed elimination/Kelly-width connection to this threshold. For unbounded radius the elimination characterization of Kelly-width is due to Hunter and Kreutzer, TCS 399 (2008), 206–219, DOI 10.1016/j.tcs.2008.02.038; the unweighted threshold-one greedy algorithm is known (Meister, Telle and Vatshelle, *Characterization and recognition of digraphs of bounded Kelly-width*). We do not claim these prior results as new. The radius cap is essential in the following classification.

## 2. Exact rooted in-tree obstruction for all finite radii

**Model.** Choose nonempty roots B, vertex-disjoint rooted trees T_b (b in B), each containing its root b and of depth at most r-1, all edges taken from G. Choose some directed cross edges x->z of G, where x is a root, z belongs to a different rooted tree T_b, and each x has selected edges into at least two distinct foreign trees. No undirected cross edge may be chosen in both directions. No other vertices or edges are required.

**Theorem.** C_r^+(G)>=3 if and only if such a model exists.

Sufficiency: retain just the model subgraph and orient each tree toward its root. Nonroots have outdegree exactly one initially (all cross-edge tails are roots). Eliminate all nonroots greedily; they stay eligible by nonincrease. Each selected cross edge x->z followed by the oriented tree path z->b has length at most r, so after the nonroots are gone each root has at least two distinct outgoing neighbors. The greedy algorithm is stuck, and its exchange theorem excludes every width-one order. Adding unused edges or vertices to the ambient graph and orienting them arbitrarily cannot reduce the optimum: restriction of any ambient order preserves the witnesses in the model subgraph.

Necessity: choose an orientation with no width-one order, and greedily delete eligible vertices until a nonempty core B remains. Every b in B has at least two outgoing arcs to distinct other roots in the final capped graph. Let X be the deleted set. For z in X, there is at most one root b in B which is reachable by a directed path of length <=r from z with all internal vertices in X. Prove this by reverse induction on deletion time. On any such path, the first vertex after z that was still present when z was deleted is uniquely determined: it must be the sole outgoing neighbor of z in that capped state. If it is a root, it is the endpoint; otherwise apply the inductive statement to its suffix, which is still length <=r. (If no such path exists there is nothing to assign.) This argument uses the actual greedy sequence, not arbitrary orientations of a contracted graph.

Assign to T_b every nonroot z admitting such a path to b of length <=r-1. The assignments are disjoint by uniqueness. For each assigned z choose an arc to the next vertex on a shortest path to b avoiding the other roots. Every subsequent vertex is assigned to the same b by the suffix criterion, and its shortest distance strictly decreases. Hence these chosen arcs form an in-tree of depth <=r-1, possibly with only the root. Now for each final arc x->b choose a shortest witness path of length <=r with internal vertices in X. If the path has length one, choose the cross edge x->b; otherwise its first internal vertex belongs to T_b by its suffix length <=r-1. Select the first edge x->z as cross edge. Distinct target roots give distinct selected edges; original D supplies their consistent directions. This constructs the required model.

## 3. Radius two, subcubic rigidity

For r=2 the trees in Section 2 are stars (possibly singleton). Let b=|B|>0, x be the number of nonroot leaves, e the number of selected direct root-root edges, and c the number of retained root-leaf edges, including each leaf's tree edge. The chosen subgraph has no leaf-leaf edges. Because every root has at least two distinct foreign target trees, at least 2b edges are used as cross edges, each counted once. Exactly x of the c root-leaf edges are tree edges, so

    2b+x <= e+c.
    2e+c <= 3b.
    c <= 3x.

The second and third inequalities count degrees in the subcubic ambient graph. The first two imply e+x<=b. The first and third imply 2b<=e+2x<=b+x, giving x>=b. Consequently x=b, e=0, c=3b=3x. Every vertex of the selected subgraph has all three of its ambient neighbors in the opposite part. There are no edges to unused vertices and no extra edges within either part. Thus the model is a union of cubic bipartite connected components of G.

Conversely, any cubic bipartite component with bipartition B,X has a perfect matching: for S subset of B, counting 3|S| edges incident to S gives |N(S)|>=|S|, and |B|=|X|. Orient matching edges X->B and all other edges B->X. Each x in X is the sole leaf of its matched root. Each b in B has two distinct nonmatching neighbors in X, matched to two distinct roots different from b, because the graph is simple and the matching is bijective. This is the model in Section 2. Hence C_2^+(G)>=3 exactly for cubic bipartite components.

To show the upper bound C_2^+(G)<=3, fix an orientation and put its strongly connected components in topological order (earlier sources first). An outgoing path with an earlier endpoint must stay in the starting component. Inside a nontrivial strongly connected component each vertex has original outdegree <=2, since it has indegree at least one and total degree <=3. At every remaining nonempty induced subgraph of this component some vertex has at most one **original** outgoing edge inside the remaining set, because the number of original edges is <=3|R|/2. Eliminate such a vertex. At radius two a newly created outgoing arc can only arise through two original length-one edges; thus each predecessor gains at most one new neighbor after losing the eliminated vertex. No outgoing degree increases. The initially at-most-two outgoing degree remains at most two throughout; singleton components are trivial. This proves the claimed upper bound.

Finally, every orientation of a forest is acyclic and admits a topological order with outgoing strong sets equal to the singleton root. Every graph containing a cycle admits an orientation of that cycle coherently, and the last cycle vertex in any order has an earlier outgoing neighbor. These observations distinguish the exact values one and two in the remaining cases.

## 4. Two-sided upper bound at radius two

Fix any orientation of a connected subcubic graph. For a remaining set R let H_R be the simple undirected support of its radius-two capped directed fill, ignoring arc directions. Initially H_R is G. When deleting z with at most two original neighbors in R, all new support edges are between those neighbors, at most one new edge. Each vertex incident to a new edge loses the original edge to z, so no surviving support degree increases. If max degree H_R<=3 and a vertex has original degree <=2, it is therefore safe to delete.

If the original connected graph is not cubic, start at a vertex of degree <=2. Once at least one vertex has been deleted, every nonempty remaining set has a boundary vertex adjacent in the original connected graph to a deleted vertex, hence with original degree <=2. The safe rule finishes the elimination.

For a cubic connected graph, start with any z. A source or sink creates no new support edges, so the safe rule can finish. Otherwise z has one minority-direction neighbor a and two majority-direction neighbors b,c. Upon deletion of z, only the possible support edges a-b and a-c can be added. The degrees of b,c do not increase; only a can rise above three, and then its degree is exactly four and both a-b,a-c were genuinely new. In that case immediately delete b, which has support degree <=3 and original degree <=2. This cannot increase any surviving degree. Moreover a-b was not an original edge, so a cannot be incident to a new radius-two edge created through b. It loses its adjacency to b and returns to degree <=3. Thus after at most two initial deletions the invariant max support degree <=3 holds, and the safe boundary rule finishes.

Concatenate orders over components. The maximum number of earlier nontrivial two-sided strong neighbors is at most three, proving C_2(G)<=4. If a cubic component exists, the first eliminated vertex in that component has its three original neighbors still present; every orientation has width at least three, giving equality. Forests have C_2<=2 by rooted preorder (only the parent can be an earlier strong endpoint), so the exact outgoing classification implies factor two in all subcubic cases.

## 5. Evidence and limits

The [exact Python census](../sims/radius_two_subcubic_agent23.py) independently evaluates the fixed-orientation strong optimum by subset DP, comparing outgoing and two-sided values and the greedy criterion. It passed locally for all 253 nonisomorphic nonempty subcubic graphs in the NetworkX Graph Atlas (orders <=7), 34,023 orientations, including 12 graphs with a cubic component and two with a cubic bipartite component. The graph atlas enumeration is finite regression, not the proof.

[RadiusTwoSubcubic23.lean](../sims/RadiusTwoSubcubic23.lean) kernel-checks the distinct-neighbor replacement cardinality lemma, the exact star-model incidence rigidity, the two-step overload repair arithmetic and the induced-subgraph outdegree counting contradiction. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all four; the reports use only standard Lean axioms. The graph path/forest reduction, perfect matching and complete order construction are mathematical prose, not an end-to-end Lean graph formalization.

Agent 67's existing unrestricted-radius C_infty^+<=2 theorem is distinct: it uses the four excluded treewidth-three minors and oriented two-fan certificates. The present proof provides exact finite-radius-two values on a full degree class and an arbitrary-radius rooted-tree characterization at the first nontrivial outgoing threshold. The prior unbounded Kelly-width algorithm and the existing shallow-topological density argument are explicitly distinguished. No claim of global strong comparison, independent acceptance, or novelty clearance is made.

Next: use the depth-bounded tree characterization for r>=3 and investigate whether its absence forces a width-three two-sided elimination order. This is a concrete structural route to the finite-radius P=2 frontier, not a restatement of the full problem.
