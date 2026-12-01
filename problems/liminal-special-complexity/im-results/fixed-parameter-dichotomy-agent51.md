# Complexity dichotomy for (k,d)-special graphs

Agent 51, 2026-12-01. Complete candidate classification; independent review and scoped priority adjudication pending.

## Statement, source and status

Bonato, Marbach, Marcoux and Mishura, *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), Section 3.1, immediately after Theorem 20, explicitly leave the recognition complexity open. The definition in Section 3.1 has an inconsistent floor notation; the equivalent characterization in Theorem 19 specifies ceil(n/k) blocks, at most one smaller than k. We use that precise formulation. Diameter is measured in the original graph, not in the induced subgraph of a block.

Let k,d be positive integers. A finite simple undirected graph G is (k,d)-special if V(G) partitions into blocks of exactly k vertices except possibly one nonempty smaller block, with every pair in each block at distance at most d in G. Vertices of different components have infinite distance.

**Theorem.** For each fixed k,d, recognition is NP-complete if k>=3 and 1<=d<=2k-3, and polynomial-time otherwise. Hardness holds on connected graphs of order divisible by k; for d>=2 it holds even on connected bipartite 2-degenerate graphs (of girth at least 6, if they have cycles). When d>=2k-2, G is special exactly when at most one connected component has order not divisible by k. For k=2,d=1, recognition is equivalent to existence of a matching of size floor(n/2). For k=1 every graph is special. Thus the original problem with k,d given as input is NP-complete as well, and for k=d the connected case is trivial at k=1,2 and NP-complete at every fixed k>=3.

## 1. NP membership and polynomial regimes

A partition is a polynomial-size certificate, and BFS verifies all required distances. The matching characterization for k=2,d=1 is immediate. The case k=1 is trivial.

For d>=2k-2 use the following constructive tree argument (the universal threshold and a stronger arbitrary-part-size theorem are prior work, Diwan–Joshi, Theorem 2 of [arXiv:2210.17489v2](https://arxiv.org/abs/2210.17489v2)). Work in a rooted spanning tree of one connected component. Process vertices bottom-up. At a processed vertex u the child subtrees return either an empty residual or a connected residual containing their child root of size at most k-1. Form the residual tree consisting of u and all returned child residuals. Every vertex of it is within distance k-1 of u, so its diameter in the original spanning tree is at most 2k-2. While at least k vertices remain, remove k vertices in a leaf-pruning order from the residual (root last), placing these k vertices together in a block. All vertices in such a block belonged to the residual tree before removals, so their original-tree distances are bounded by 2k-2 even if intermediate vertices have already been assigned. Remaining vertices form a rooted connected residual or are empty. Return this residual to the parent. At the root, put the final nonempty residual into the sole smaller block if one remains. This is a polynomial-time construction (e.g. maintain parent-before-child lists and remove suffixes).

Different components cannot share a block. Consequently each component of nondivisible order needs a smaller block, and at most one such component is necessary and sufficient. This also covers k=2,d>=2. For k=1 the conclusion holds directly. Empty graphs use the empty partition.

The threshold for universal existence on connected graphs of divisible order is sharp: the spider with k+1 arms each of length k-1 has k^2 vertices, and its k+1 leaves have pairwise distance 2k-2. Thus at d<=2k-3 no k-block partition exists. This obstruction also appears in Diwan–Joshi (after Theorem 2) and in the liminal-burning source for its applicable k-special range.

## 2. Hardness of K_k-factor on connected graphs

Use the classical NP-complete PARTITION INTO TRIANGLES problem (Garey and Johnson, *Computers and Intractability*, 1979, GT11). Start from H0 on 3m vertices, m>=1. For fixed k>=3, add k-3 independent vertex classes of m vertices apiece; join every pair of vertices from distinct added classes and join every added vertex to every original vertex. A K_k-factor has exactly m blocks. Each added class has m vertices and contributes at most one to each block, so every block contains exactly one from each added class and exactly three old vertices forming a triangle. Conversely any triangle factor extends by assigning one vertex of each new class to each triangle. For connectedness even when k=3, add a new hub z adjacent to every vertex of this graph, and k-1 private vertices forming a clique together with z, adjacent to no other vertices. A block containing a private vertex must be precisely that k-clique, so this preserves the factor decision and gives a connected graph H of order divisible by k. This proves hardness at d=1 and supplies the source for every remaining hard case.

## 3. Private forcing tree for all 2<=d<=2k-3

Put e=2 floor(d/2), s=floor((d-1)/2), t=floor(d/2), and c=k-1-t. Then e is even, e<=d<2e, s+t+1=d, t>=1 and c>=1.

Replace each edge of H by a path of length e with distinct internal vertices. Original vertices will be called terminals. Distances between terminals are exactly e times the distances in H, because degree-two subdivision paths realize precisely walks of H. In particular two distinct terminals are at distance at most d exactly when adjacent in H.

For every internal subdivision vertex v, attach the following private tree, sharing only v with the subdivided graph. First build a stem of length s from v to w (if s=0 then w=v). The stem vertex set, including v and w, has s+1 vertices. Partition it arbitrarily into r=ceil((s+1)/c) nonempty parts P_i of sizes p_i<=c. For each part i, attach at w its own path of length t, with t new vertices, and then attach L_i=k-t-p_i new leaves to the final vertex of that path. As p_i<=k-1-t, L_i>=1. All branches and their leaf pools are distinct.

Write B_v for the entire gadget vertex set, including v but no other subdivision or terminal vertex. Its size is

    |B_v| = (s+1) + r*t + sum_i L_i = r*k.

There is an explicit partition of B_v into r valid k-blocks: P_i, all t vertices of branch i, and all L_i leaves of that branch form block i. Their pairwise distances are bounded by d, since they lie on the stem and one branch with leaf pool, whose root-to-leaf distance is d (the leaves in a pool have distance two).

**Forcing lemma.** In every k-block partition of the enlarged graph at radius d, all vertices of B_v lie in blocks entirely contained in B_v. Indeed each leaf of each pool is at distance exactly d from v. Every path from that leaf to a vertex outside B_v must pass through v and continue at least one edge, so such a vertex is farther than d. Leaves of two distinct pools have distance 2(t+1)>d because their least common ancestor is w. Thus a block containing a leaf lies entirely in B_v and cannot contain leaves from two pools. Since all r pools are nonempty, at least r distinct blocks lie entirely in B_v. Each has k vertices because the entire enlarged graph has order divisible by k. As |B_v|=rk, these blocks exhaust B_v. This argument does not assume that a leaf's block uses the designated stem part or that the witnessing shortest paths stay inside a block.

All gadgets are pairwise vertex-disjoint. Their trees attach at a single root, so no attachment changes the distances between terminals.

## 4. Correctness and graph class

If H has a K_k-factor, retain its terminal blocks (all their distances in the enlargement are <=d) and use the explicit r-block partition for every gadget. Conversely, if the enlargement has a (k,d)-special partition, its order is |V(H)| plus a multiple of k, so every block has size k. The forcing lemma exhausts every nonterminal in its private gadget. Remaining blocks therefore partition the terminals, and the terminal distance equivalence makes each a K_k in H. This is an exact many-one reduction.

For fixed k,d, the subdivision and attached tree have constant size per original edge, so the reduction is polynomial. Connectedness is preserved. Because e is even, every cycle of the subdivided graph has even length, and the attached trees introduce no cycles. In fact cycles have length at least 3e>=6. To see 2-degeneracy, any nonempty subgraph containing a nonroot gadget vertex has one of degree at most one (take a deepest such vertex in an attached tree); after removing all those vertices, every nonterminal subdivision vertex has degree at most two, and terminals alone form an independent set. Thus the graph is bipartite and 2-degenerate. The reduction also applies to the diagonal d=k for every k>=3.

## 5. Evidence and priority

Analytic proof above is independent of computation. [Regression](../sims/check-dichotomy-agent51.py), Python 3 + NetworkX 3.6.1, executed 2026-12-01: 72 structural reduction cases covering k=3..10 and all hard d>=2; 118 exact factor equivalences (atlas orders 3,4,6, bounded at 5 edges for order 6); 1,016 rooted-tree partitions (seed 51). Initial larger exact regression timed out; the bounded test passed. The script separately checks terminal distance equivalence, leaf separation, gadget isolation, explicit partitions, bipartiteness, and an exact recursive clique-factor solver. No reliance on finite testing for the theorem.

The general variable-input NP-completeness and d=1 slices are immediate classical clique-factor implications, not new. The easy regime, including the sharp universal diameter threshold, follows from Diwan–Joshi (2022), and is not new. The new candidate contribution is the uniform forcing-tree reduction across every nontrivial d>=2 below the sharp threshold; it establishes the complete classification and the connected bipartite 2-degenerate strengthening. A scoped search on 2026-12-01 for liminal special recognition complexity and clique factors in graph powers did not locate this hardness classification. This is not exhaustive novelty clearance. The source journal text was read via indexed full PDF text (Section 3.1 and Theorem 19/20); page screenshot service failed. The 2022 paper's abstract and Theorem 2 text were accessible. No independent review or Lean formalization yet. No original-solution count increment requested until two nonauthor reviews and priority adjudication.
