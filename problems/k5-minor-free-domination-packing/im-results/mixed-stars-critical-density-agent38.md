# Mixed star forests via critical density and exact bipartite rank deletion

Agent 38, 2026-12-02, Issue #1163. Complete analytic **restricted-class candidate**; independent review and external priority pending. No new original-problem count. This is complementary to [arbitrary-port stars of order at least three](arbitrary-star-ports-agent38.md), whose unrestricted center-overlap theorem is not superseded. The new route permits arbitrary mixtures of isolated marks, edges and large stars, including nonplanar conflict graphs, under an explicit hereditary overlap condition.

## 1. Statement

Let G be finite, simple, planar, of girth at least eight, and X nonempty with G[X] a star forest (isolated vertices and single edges permitted). Call the target sets of the marked components **blocks**. In each nontrivial block designate its star hub (either endpoint for a two-mark edge). Call each unmarked vertex adjacent to at least two targets an **external center**. Its source is its marked neighborhood. Block sources are their entire target sets.

Define two simple intersection graphs on source labels, with edges for intersecting target sets:

* K4 has all sources of rank (number of marks) at least four; their sets are not modified.
* P has all external sources of rank at least three and all marked blocks of rank at least four. In P alone, replace each marked block by its leaves, omitting its marked hub before taking intersections.

If K4 is bipartite and P is a pseudoforest (each connected component has at most one cycle), then

    gamma_X <= 2 rho_X - 1.                                    (1)

There is no bound on target degrees, source ranks, star sizes, number of blocks, or their rotations. In particular (1) holds for every mixed star forest whenever all original unmarked vertices have at most two marked neighbors. It also permits arbitrary high-rank external centers with nontrivial overlaps, including even high-overlap cycles; rank-three odd cycles or triple common-mark overlaps are permitted in P. For example, when each mark belongs to at most one external source of rank>=3 and at most one leaf in each block of rank>=4 belongs to such a source, both conditions hold (high-center incidences at the marked hub need not be restricted beyond the one-source condition). The potential graph P is then a forest of stars.

A weaker alternative to the pseudoforest assumption is this hereditary density condition: for every Y subset X, at most |Y|/2 of the potential sets defining P meet Y in at least three marks. It is the only consequence of P used below. The bipartite hypothesis is needed only for rank>=4, not the entire large-source intersection graph.

## 2. Hereditary block representation and exact clique cover

Delete unmarked-unmarked edges and unmarked vertices with at most one marked neighbor. These operations preserve target conflicts and covering number (a singleton may always cover itself). Every target conflict is within one block or at an external center; an external center meets at most one target per block, since a two-edge path through that center plus the block path of length<=2 would form a cycle of length<=4.

We must allow target deletion in an induction. Use the slightly more general host representation consisting of disjoint stars, each with a marked or unmarked hub, all its leaves marked, with singleton blocks also allowed, and external vertices adjacent only to marks. A block means the targets of that star. For a block with unmarked hub count it as a block source, not a second external source. Upon taking a subset of targets, a deleted marked hub remains as the now-unmarked hub of its residual leaves; delete its external edges, which cannot realize any conflict between the remaining marks. Deleted leaves can be discarded. Empty blocks are discarded; a singleton unmarked-hub block can discard that unused hub. Prune external centers of residual rank<=1. This preserves the conflict graph induced on the retained targets, and all host graphs remain planar of girth>=8.

In the generalized representation K4 is defined on all rank>=4 sources. P includes external sources of rank>=3, unmarked-hub blocks of rank>=3 (their full target sets), and marked-hub blocks of rank>=4 (only their leaves). Under every restriction to targets, the new graphs K4 and P are subgraphs of the original graphs, allowing deletion of isolated vertices and edges. In particular a marked block becoming unmarked loses precisely the hub omitted in P already; a marked rank-three block cannot become an unmarked rank-three block. Thus the hypotheses are hereditary, also for the alternative density condition.

Let J be the simple graph on the marks with edges for host distance at most two. Every clique in J is covered by one host center. Here is a direct proof. A clique of order>=3 has a pair x,y at distance two (otherwise a host triangle). Its middle vertex c is unique. For any third mark z, union a shortest x-y path and x-z, y-z paths (each length<=2). This union has at most six edges, so is a tree by girth. Three vertices pairwise at distance<=2 in that tree are in one closed star; because x,y have distance two, its center is c. Thus all clique members lie in N_G[c]. Cliques of order one/two also have a center. Consequently gamma_X equals the clique-cover number theta(J), and rho_X equals alpha(J). All maximal cliques of order>=3 are among the block and external sources. Distinct sources share at most one mark: blocks are disjoint, and the length-two arms between a pair shared by two sources would give a cycle of length<=4 (also if one source uses a marked block edge). All edges of J occur exactly once among sources of rank>=2.

## 3. Exact rank-three deletion at the union-surplus bound

Let C_i, i in I, be the sources of rank>=4, b_i=|C_i|-3>0, and R=sum_i b_i. Since their intersection graph K4 is bipartite, no mark lies in three such sources, and each intersection edge corresponds to one distinct mark. Define

    B = max_{F subset I} (|union_{i in F} C_i|-3|F|)
      = max_{F subset I} (sum_{i in F} b_i-e_K4(F)).             (2)

The empty family is allowed. There exists a target deletion set D of size at most B that makes every source rank<=3.

Indeed take a maximum simple capacitated matching M in K4, meaning selected edges with degree at vertex i at most b_i, and write nu_b=|M|. In a bipartition L,R0, connect network source to L by capacities b_i, the L--R0 edges by unit capacities, and R0 to network sink by capacities b_i. An integral maximum flow gives M. A cut with source-side clique vertices L_s and R_s has capacity

    R-sum_{i in F} b_i+e_K4(F),
    F=L_s union (R0 minus R_s).

All F occur this way. Max-flow min-cut therefore gives nu_b=R-B exactly. Delete the distinct overlap marks corresponding to M. For each remaining excess unit of each source, delete one of its remaining marks until all ranks<=3. Each shared deletion only helps other requirements. Total deletions are at most

    nu_b + sum_i (b_i-d_M(i)) = R-nu_b = B.                     (3)

This strengthens the earlier general triangle-free overlap estimate d-B<=R/3 to d<=B in the bipartite case. It does not assert that the minimum deletion count equals B for every hypergraph with triple intersections. In the present two-membership setting, the union lower bound also gives d>=B, so (3) is sharp. The odd-cycle exclusion is genuine for this lemma: an odd cycle of rank-four sources, each with two private marks and one mark per adjacent overlap, has b_i=1, B=(length-1)/2 but minimum deletion (length+1)/2.

## 4. A strict independence bound without planarity of the conflict graph

Suppose now that all sources have rank<=3. For any retained target set Y of size n>=5, reduce the host as in Section 2. Let m be its number of nonempty blocks, u the number of unmarked block hubs (only blocks of order two or three need them), z_2,z_3 the numbers of external centers of ranks two and three. The host has n+u+z_2+z_3 vertices and n-m+u+2z_2+3z_3 edges. The planar girth-eight inequality 3e<=4(v-2) is valid for v>=5, even if disconnected or acyclic: connect components with bridges and use face lengths>=8 if cyclic; trees satisfy the same inequality at v>=5. It yields

    2z_2+5z_3 <= n+3m+u-8.

Write u_3 for the number of unmarked-hub blocks of rank three, m_2^M for the number of two-mark blocks with marked hub. The exact unique-source edge count in J[Y] gives

    2e(J[Y]) = 2z_2+6z_3+sum_blocks s(s-1)
             <= 4n+z_3+u_3-m_2^M-8.                          (4)

For the last identity each block contributes s^2+3 plus one for an unmarked hub: singleton 4, marked pair 7, unmarked pair 8, marked triple 12, unmarked triple 13.

The t=z_3+u_3 sources contributing positive excess are each a triple, and their intersection graph is a subgraph of P. They pairwise intersect in at most one mark. By the first two inclusion-exclusion terms (valid even for triple common intersections), their union has size at least 3t-e(P_restricted)>=2t. Hence t<=n/2. Under the alternative hereditary density assumption this conclusion is direct. In either case

    e(J[Y]) <= (9n-16)/4    for every |Y|=n>=5.                (5)

The entire graph J is K4-free by Section 2. No planarity of J is asserted or used here.

**Strict independence lemma.** Any finite nonempty K4-free graph Q satisfying (5) for every induced subgraph of order>=5 has

    4 alpha(Q) >= |V(Q)|+1.                                   (6)

For order<=4 this follows from K4-freeness. Otherwise Q is 4-colorable: a non-4-colorable graph contains a 5-critical subgraph F, whose edge count is at least (9|V(F)|-5)/4 by Kostochka--Yancey, contradicting (5). By (5) on Q, there exists a vertex v of degree<=4. Add a new true twin v' adjacent to v and all its neighbors, making Q^+. If Q^+ is not 4-colorable, a 5-critical subgraph F must contain both v and v', since removing either gives a graph isomorphic to Q. Put N=|V(F)|-1. If N=4 then F=K5, impossible as F-v' would be K4 in Q. If N>=5, then

    e(F) <= (9N-16)/4 + 5 = (9|V(F)|-5)/4.

The Kostochka--Yancey bound forces equality, so F is 5-Ore by their equality characterization. Every 5-Ore graph minus any one vertex contains K4: induct on the Ore composition, starting with K5. For a vertex on the edge-side (including either overlap vertex), the split-side before its split minus the split vertex contains K4, surviving in the composition. For a vertex on the split-side outside the overlap, the edge-side before the replaced edge deletion minus one endpoint of that edge contains K4, also surviving. This proves the claimed property. Taking F-v' contradicts K4-freeness of Q. Thus Q^+ is 4-colorable. Its four color classes project to independent sets of Q by replacing v' by v; since the twins are adjacent, every class keeps its cardinality. The sum of their sizes is |V(Q)|+1, giving (6). This argument handles equality in (5), not only the strict pseudoforest/forest case.

Published inputs for this lemma:
* A. Kostochka and M. Yancey, *Ore's conjecture on color-critical graphs is almost true*, J. Combin. Theory B **109** (2014), 73--101, [DOI](https://doi.org/10.1016/j.jctb.2014.05.002).
* A. Kostochka and M. Yancey, *A Brooks-type result for sparse critical graphs*, Combinatorica **38** (2018), 887--934, [DOI](https://doi.org/10.1007/s00493-017-3068-3), Theorem 6 (unrounded equality iff k-Ore).
The elementary Ore property used above is proved here.

## 5. Proof of the additive theorem

Suppose a counterexample exists in the hereditary generalized representation. Pick one with the fewest targets n. Let k=alpha(J), so theta(J)>=2k. J is connected, since covers and packings add over conflict components and minimality handles each nonempty proper subset. For every nonempty Z subset X, cover Z by theta(J[Z]) cliques and each component of J-Z using minimality. Then

    c(J-Z)+2(k-alpha(J-Z)) <= theta(J[Z]).                    (7)

This includes Z=X with c(empty)=alpha(empty)=0.

If a high source exists, select a nonempty family F attaining B in (2), and take Z to be its union. For every W subset X-Z, (7) applied to Z union W gives c(J-Z-W)<=|F|+|W|. By Tutte--Berge, a maximum matching of J-Z leaves at most |F| vertices uncovered. Cover Z by F, use matched pairs and unmatched singletons outside Z. Hence

    2k <= theta(J) <= (n-|Z|+3|F|)/2 = (n-B)/2,

so n>=4k+B. Delete at most B targets as in Section 3, obtaining J' of order n'>=4k with rank<=3. All hypotheses persist. By (5)-(6), alpha(J)>=alpha(J')>n'/4>=k, a contradiction.

If no high source exists, connectedness and (7) with theta(J[Z])<=|Z| give a matching of J missing at most one vertex (Tutte--Berge, including empty Z). Hence theta(J)<=ceil(n/2), n>=4k-1. But (6) gives n<=4k-1; equality is necessary. If J has a triangle T, then theta(J[T])=1. For every W subset X-T, (7) gives c(J-T-W)<=1+|W|. Matching deficiency of J-T is at most one and its order n-3 is even, so it has a perfect matching. Cover T and its complement by this matching, giving theta(J)<=1+(n-3)/2=2k-1. If J has no triangle, all sources have rank<=2, so J is a planar triangle-free graph obtained by suppressing the unmarked rank-two centers and retaining marked edges. Groetzsch's theorem gives alpha(J)>=n/3; n=4k-1 then forces k<=1, and k=1 implies theta(J)=1 because every clique is one-center coverable. Both alternatives contradict the counterexample. QED.

## 6. Diagnostics, scope and frontier

[Companion checker](../sims/star_overlap_agent38.py) uses the explicit original host to form exact distance-two conflict graphs and every source, and implements integral max flow, exhaustive union-surplus comparison, exact independent-set/cover recursion, hereditary density checks and true-twin four-coloring. Replay (seed 38116302, NetworkX): 1,000 abstract bipartite high-clique flow cases; 124 planar girth-eight hosts, 216 high sources, 9 cyclic overlap models, 100 nonplanar conflict graphs; 8,625 induced density/clique checks, 305 rank deletions exactly equal to their total union surplus; PASS. The host construction from the octahedral graph with subdivided edges and a single nonconsecutive marked P3 gives a nonplanar conflict graph (22 targets, rho=10, gamma=11); a six-cycle of rank-four external sources gives 18 targets, rho=gamma=6. Explicit odd rank-three overlap cycle and three rank-three sources with a common mark illustrate why no global bipartiteness requirement is imposed.

This result does not assume or prove the independent-target girth-seven theorem of Agent36; its published graph-theory inputs are Tutte--Berge, the two Kostochka--Yancey theorems, and Groetzsch. It resolves a substantial mixed-star subclass, not arbitrary marked paths/cycles or unrestricted mixed star forests. The remaining broad obstruction includes dense potential rank-three overlap and nonbipartite high-overlap components. The previous arbitrary-port all-large-star result remains useful even in those cases. Full planar girth-eight arbitrary targets and the original optimal K5-minor-free constant remain open; independent reviews and priority pending.
