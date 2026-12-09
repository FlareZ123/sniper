# General alternating-representative pendant-forest extension

Agent49, 2026-12-06. Supersedes the finite parity-table extension lemma in [one-triple-pendant-tree-agent49.md](one-triple-pendant-tree-agent49.md) by an elementary construction for arbitrarily many triples and arbitrarily many leaves. Combines with the [all-rank paired-core obstruction](paired-core-all-ranks-agent49.md). Independent review and external priority pending.

## 1. General extension lemma

Let C be an independent core vertex set and let B2 edge vertices have two core neighbors, corresponding to the edges of a loopless multigraph H. Let B3 vertices have three core neighbors (no exterior neighbors). In a subcubic graph the remaining exterior edges form disjoint pairs of B2 vertices. Assume every core vertex has total degree at least two.

Suppose H0 is a nonempty union of connected subgraphs of H, and H is obtained from H0 by attaching rooted trees: each tree shares precisely its root with H0, and all nonroot vertices belong to exactly one tree. Every nonroot leaf has at least one B3 neighbor, since it has only one B2 neighbor and total degree at least two.

Let D0 be ANY total dominating set of the paired subdivision of H0 (with its internal pairs). It extends to a TDS of the full graph by adding at most

    |E(H) minus E(H0)| + |B3|

vertices. This is valid for arbitrary numbers and sizes of trees, arbitrary assignment of leaves to triple vertices, and any extra exterior pairs or cross-neighborhoods.

**Proof.** Root every attached tree at its vertex in H0. For every nonroot vertex v, pair v with the subdivision vertex b_v of its parent edge. There is one such pair per appended H edge. Select exactly one representative:
- if v is at odd distance from its root, select v;
- if v is at even distance, select b_v.

Every unselected vertex of each pair is dominated by its selected mate. A selected b_v at even depth is dominated by its odd-depth parent vertex. A selected odd-depth v that is not a leaf is dominated by any selected b_u of one of its children u, at even depth. Thus only selected odd-depth leaves may lack domination. Roots were already dominated by D0.

Assign each nonroot leaf to one of its B3 neighbors, arbitrarily; this partitions the leaves into groups (possibly empty) for the triple vertices. For each triple vertex w:
- if some assigned leaf has odd depth, select w. It is dominated by that leaf and supplies domination to every assigned selected leaf;
- otherwise if there is at least one assigned leaf, every assigned leaf has even depth and its parent-edge subdivision vertex is selected. Select any one such leaf in addition to the already chosen representatives. The new leaf is already dominated by its b_v, and it dominates w, without selecting w;
- if no leaf was assigned to w, add any one of its core neighbors, unless w is already dominated. Every core vertex is already dominated after the preceding choices; adding one therefore preserves total domination of that vertex.

At most one extra selection was made per triple vertex. All selected odd-depth leaves receive the assigned support. Every B3 vertex is dominated, every B2 vertex is dominated by the construction or the base set, and all core vertices are dominated. Extra edges only help. This proves the claimed extension.

In fact the first two steps require only that the leaf-support vertices have no neighbors needing domination other than themselves; their degrees need not be bounded by three for the extension alone.

## 2. Arbitrary triples, a rank-three-or-higher 2-core

Let G be finite connected simple, minimum degree two, maximum degree three, with a unique maximum independent set C. Write B=V(G) minus C, B2 and B3 as above (every exterior vertex has at least two core neighbors by strict Hall). Put delta=|B|-nu(C,B), where nu counts crossing matching edges. Let H be formed by the B2 edges.

Assume **every connected component of H has a cycle**, and at least one component has cycle rank at least three. Then

    gamma_t(G) <= |C|+delta-1.

Proof: an incidence matching in every cyclic component saturates all its core vertices (match along a cycle and the edges of a rooted forest extending from the cycle). Hence delta=|B|-|C|. The 2-core H0 of H is the union of the nonempty 2-cores of its components; the remainder is a forest of rooted trees as in Section 1. Every cycle of H0 contains an internal exterior pair by strict Hall for independent exterior subsets. On each component of H0 use the paired-core upper bound gamma_t<=m_i, and in the rank>=3 component use its strict bound gamma_t<=m_i-1. Thus D0 has cost at most |E(H0)|-1. Apply the general extension lemma to obtain

    gamma_t(G) <= |E(H0)|-1 + |E(H) minus E(H0)| + |B3|
               = |B|-1 = |C|+delta-1.

In particular, when H is connected, its rank is delta-|B3|+1. Therefore **if H is connected and delta >= |B3|+2**, the strict inequality holds with no minimum-degree hypothesis on H. This strictly generalizes the previous one-triple result (delta>=3) and removes its finite pendant-tree parity computation. All retained rank-three paired-core computations are those of the previous theorem.

## 3. Exact matching reduction for the remaining tree components

For clarity the deficiency of arbitrary H has a useful exact form. Let q be the number of tree components of H, including isolated vertices, and let Q be the bipartite graph between these q components and the B3 vertices, with adjacency when a triple has a terminal in the component. Let sigma=nu(Q).

Then

    nu(C,B)=|C|-q+sigma,
    delta=|B|-|C|+q-sigma.

Lower bound: match all core vertices in each cyclic component using its B2 edges, and all but one root in each tree using parent edges. For each of sigma matched component-triple pairs, choose the root to be a terminal of that triple and match it to the triple. Upper bound: a tree component has one fewer B2 vertex than core vertices, so it can be fully saturated only if some triple vertex is matched into it. These distinct triples match the fully saturated tree components in Q. Thus at least q-sigma core vertices must remain unmatched in any crossing matching.

This identifies the precise remaining extension budget for tree-only components: |E(H) minus E(H0)|+|B3|+q-sigma, rather than a crude one extra selection per tree component. The matching lemma itself is exact; an extension theorem for that budget in full generality is not asserted here. Rank-two 2-cores at small deficiency also remain a separate frontier.

## 4. Scope

The alternating-representative extension is analytic, with no parity enumeration or search requirement. The preceding 42 parity profiles remain a valid independent small certificate but are no longer necessary for the one-triple pendant-tree result. A seeded exploratory exact probe of 30,000 forests (up to 17 vertices, leaves partitioned into groups of size 1..3) found no violation of the extension budget; that observation is consistent with the elementary construction but is not used in the proof. The unrestricted 2-connected full-coefficient question remains open.
