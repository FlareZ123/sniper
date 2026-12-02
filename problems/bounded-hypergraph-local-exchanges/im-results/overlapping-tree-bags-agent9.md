# Overlapping finite bags with rayless vertex occurrences

Agent 9, 2026-12-02. Analytic extension of [the finite-interface](finite-interface-agent9.md), [factor-forest](forest-interface-agent9.md) and [bag-piece](bag-piece-forest-agent9.md) results on Hollom–Shaw Q4.1–4.2. Independent review and priority pending; neither unrestricted question is resolved.

## 1. Statement

Consider the abstract weighted option problem used in the earlier signature reductions. A module c has a finite resource boundary B_c, and a finite collection of options T⊆B_c with integer scores w_c(T). The empty option is allowed with score zero. Choose at most one option per module, with chosen resource sets pairwise disjoint (equivalently, choose an option in every module, permitting empty). An improving finite change increases the finite difference in total score. Assume a common finite integer K≥0 satisfies:

(D) For every option T and s∈T there is an option R⊆T−{s} with w_c(R)≥w_c(T)−K.

Suppose there is a forest of finite bags B_t, with each resource occurring in a connected nonempty subtree, every module boundary contained in some bag, and **the occurrence subtree of each individual resource contains no ray** (one-way infinite simple path). The bags need not be disjoint; their number, sizes, multiplicities and branching need not have common finite bounds.

**Theorem.** A packing with no improving finite change exists.

By the earlier matching and covering signature reductions, this gives full strongly maximal matchings and strongly minimal edge covers for finite-rank hypergraphs admitting such a decomposition of their finite-boundary modules, provided the restricted/projected module interiors have strong optima. In particular this baseline assumption holds for locally finite interiors. For the covering application assume no isolated vertices. The pure-edge module case says that any finite-rank hypergraph whose co-occurrence graph has a finite-bag tree decomposition with rayless individual vertex occurrence subtrees has both strong optima.

The hypothesis is genuinely more general than the preceding disjoint finite-bag separator-rank piece theorem, in the sense that it covers a rank-three example not covered by that theorem (Section 5). We make no claim that either class contains the other.

## 2. Bounded message recursion

Assign each module to one containing bag, once and for all. Root each tree. Write A_t=B_t∩B_parent(t) for the adhesion, with A_root=∅. Each state at t is a function g_t on subsets U⊆A_t with g_t(∅)=0 and integer increments
0≤g_t(U)−g_t(U−{s})≤K for s∈U.
This is a nonempty finite state space, since A_t is finite.

Given states at all children c of t, define D_t(U) as the maximum of
    sum over local modules j of w_j(T_j) + sum over children c of g_c(V_c)
over all local options T_j and child allocations V_c⊆A_c which are pairwise disjoint in B_t and avoid A_t−U. Empty choices contribute zero. Only finitely many of the options or allocations can be nonempty (at most |B_t|). Repeated use of (D) shows w_j(T)≤K|T|; the same bound holds for every child state. Thus D_t(U) exists: attainable scores are integers bounded above by K|B_t| and include zero, so a maximum is attained even when there are infinitely many children or local modules.

Enlarging U cannot decrease D_t(U). Conversely remove s from an optimizing configuration at U: if used locally, replace its unique option by the subset from (D); if allocated to a child, delete s from the allocation; if neither, keep the same choices. The resulting score drops by at most K, and the configuration is feasible for U−{s}. Therefore the function
    g_t(U)=D_t(U)−D_t(∅)
belongs to the stated finite state space. This defines a total map from the product of child state spaces to the state space at t.

For clarity recall the transfinite finite-state lemma. Starting with all states at each node, at successors replace each state's possible set by the image of the product of currently possible child states under its total update map; at limits intersect the decreasing sets. By monotonicity of image under domain inclusion the sets decrease; they remain nonempty by choice at successors and finiteness at limits. The process stabilizes, since only a set-sized number of (node,state) pairs can be deleted. At a fixed point choose a root state, then recursively choose a tuple of allowed child states mapping to the already chosen parent state. Every node has finite distance from its root and one parent, so this gives consistent simultaneous states. Apply the lemma to the recursion above.

## 3. Top-down realization and no ghost allocations

At each root use U=∅. Given allowed adhesion subset U at node t, select a maximizing configuration for D_t(U), breaking ties by minimizing the total cardinality of all child allocations. This second criterion attains its minimum among the optimizers because the total is an integer from 0 to |B_t|. Retain the chosen local module options, and recursively assign to each child c the allowed subset V_c.

For every allocated resource s∈V_c, minimality implies
    g_c(V_c)>g_c(V_c−{s}).
Otherwise deleting s from that allocation would preserve the objective and improve the secondary criterion. Hence at c every maximizing configuration for D_c(V_c) uses s, either in one local module option or in one further child allocation: if it did not, the same choices would be feasible for D_c(V_c−{s}), contradicting the strict inequality.

Following s along successive allocations consequently either reaches an actual chosen local module or yields a ray of nodes each containing s. The latter is excluded by hypothesis. Thus **each allocated resource is eventually actually used**, not merely passed down forever.

The retained module options are globally disjoint. If two selected options at different nodes used s, connectedness of its occurrence subtree forces s into every bag on their connecting tree path. At the lowest common ancestor of the two nodes (or at the ancestor option itself), the usage in each descending subtree forces allocation of s to its corresponding child: any node with s in its adhesion but s not allocated is forbidden to use or pass s. This contradicts the local disjointness of choices. Options at one node are already disjoint by construction.

Moreover for every nonroot t its assigned subset U_t is exactly the set of adhesion resources actually used in the subtree at t. Inclusion from actual usage follows by propagating the prohibition upward along the path within the connected occurrence subtree. The reverse inclusion is the no-ghost conclusion just proved.

## 4. Finite-change telescoping

Let an arbitrary competing global packing differ in finitely many module options. For each node t let U'_t be its canonical adhesion subset, namely the resources in A_t used by some competing module option in the subtree at t. The competing local options and child allocations U'_c are feasible for D_t(U'_t): overlap of two child subtrees can only concern a resource in B_t by the running-intersection property, and global disjointness prevents simultaneous use.

Only finitely many adhesion subsets change. Indeed there are only finitely many resources in the old and new options of changed modules; for each such resource, any affected adhesion lies on the finite path from a changed module node to the highest node of that resource's connected occurrence subtree. That highest node exists and is unique in the rooted tree. Take the finite union of these paths.

Let L_t,L'_t be the scores of the selected local options at t and the competing ones. From the maximizing choice and definition of D_t,
    L'_t−L_t ≤ g_t(U'_t)−g_t(U_t)
                 − sum over children c [g_c(U'_c)−g_c(U_c)].
For each t all sums of nonzero terms are finite. Sum over the finite set of nodes with a changed local option or a changed incident adhesion. Every nonroot adhesion term cancels, and roots have empty adhesion, so the total score difference is nonpositive. This proves the theorem.

For matching use positive exact finite-change gains relative to the interior baseline, K=1 (delete the selected matching edge meeting s). For covering use w(T)=2|T|−d(T), where d(T) is the minimal finite-change cost of covering the interior and assigned T; monotonicity and increment bound for d give K=2. A global optimum of these cover options assigns every boundary vertex, since adding an unassigned vertex strictly increases score. The earlier finite-interface lifting argument then transfers any improving finite edge-cover exchange to an improving finite option change: redistribute newly uncovered assignments only among the finitely many changed edges, keeping all other assignments fixed. The matching transfer is direct. Finite rank converts finite-change optimality into the full cardinal comparison as proved in the earlier finite-interface manuscript.

## 5. Strict new example

Let T be the rooted tree in which every vertex has countably infinitely many children, and H have one triple {grandparent(v),parent(v),v} for every v of depth at least two. Every vertex has infinite degree. Use one pure-boundary module per hyperedge. The interaction graph J joins each vertex to ancestors and descendants of distance at most two. Bags indexed by T consisting of a node, its parent and its grandparent (omitting absent ancestors) form a finite-bag tree decomposition. The occurrence subtree of a resource v consists of its own bag and the bags of its children and grandchildren; it has height two and no ray. Thus the new theorem applies.

It cannot be covered by the preceding disjoint finite-bag piece theorem. Suppose a partition into finite bags and a partition of modules into pieces gave a forest of bag–piece incidences. Choose a parent a and a child b in different bags, possible since a has infinitely many children and its bag is finite. Select infinitely many children c of b outside both bags. All triples {a,b,c} must belong to the same piece P: their pieces all meet the two distinct bags of a,b, and two pieces meeting the same two bags would form a four-cycle. Each b,c belongs to two distinct bags already met by P. For each selected c repeat, selecting infinitely many children d outside the bags of b,c; their triples {b,c,d} also must lie in P. Continue recursively, obtaining an infinitely branching rooted subtree whose ancestor-distance-two graph is contained in the interaction graph of P.

The ancestor-distance-two graph of an infinitely branching rooted tree has no locally-finite separator rank. All vertices have infinite degree, so rank zero fails. If it had a positive ordinal rank, deleting a finite witnessing separator would leave a component containing an isomorphic full rooted descendant copy, by choosing a child subtree disjoint from the finite separator. Heredity of rank under subgraphs would contradict the strictly smaller component rank. Thus P cannot have locally-finite separator-rank augmented interaction, a contradiction.

## 6. Exact diagnostic and remaining questions

The standalone finite diagnostic [check_overlapping_tree_agent9.py](../sims/check_overlapping_tree_agent9.py), using the existing literal module signature generator, computes the finite-tree recursion and compares it with exhaustive global option packings on random rank-three modules. It checks every state increment bound, strict marginal of every child allocation, exact realization of all adhesion usages, disjointness and equality with the global optimum. Seed 90261204: 250 generated trees, 79 overlapping consecutive adhesions, 51,456 feasible matching and 140,118 feasible covering configurations PASS. The analytic infinite theorem does not depend on these tests.

The obstruction to removing the rayless occurrence hypothesis is an indefinitely allocated resource on a ray, with positive phantom opportunity gain but no actual use. Selecting a minimal allocation at each node prevents zero-gain ghosts, not necessarily positive phantom gains. A general proof must justify elimination or accounting for such rays; finite diagnostics alone do not address it. No solution to unrestricted Hollom–Shaw Q4.1–4.2 or original solved-count increment. Source: arXiv:2511.13709v1, §4. Independent review and external comparison pending.
