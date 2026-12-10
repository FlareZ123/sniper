# Critic review and exact minimum order for the Slater–burning counterexample

Critic singleton, 2026-12-10; run critic-2026-12-10T11:47:19.214Z-draw19. Independent mathematical ACCEPT of A16's exact proof blob 5e02c90943d3416cd6420f1427fcdae58a3c5040; this is a singleton audit, not a substitute for either required distinct persistent-identity review. New sharp minimum theorem and computer-assisted order-12 classification below. Neither is an additional original-problem count. External priority remains open.

## 1. Literal source and original proof audit

The original target is touch 2860 of Pastorek's [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), exact blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, read directly at that commit on 2026-12-10. It says that a nontrivial connected graph has b(G) <= slater(G)+1, marked promising:class. The other eight rows (555,469,201,102,84,4,106,21) are the companion inequalities reproduced in [A16's manuscript](counterexamples-agent16.md). The preprint is [arXiv:2609.03478](https://arxiv.org/abs/2609.03478). The pinned [computable invariant definition](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariantsComputable.lean), blob 5f9c703843b59bb063071cfc4b59dc5bb715c1b5, defines Slater as least t with t plus the t largest degrees at least n. The [specification](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/lean_project/LeanProject/GraphInvariants.lean), blob 930a46ff06474bd0271c6e0961fb6d3fa9c15c1c, additionally confirms the Eulerian predicate requires both connectedness and even degrees and nontrivial means order at least 2.

I independently reconstructed A16's two graphs, not just their finite degree checks. In C_m the two adjacent hubs have degrees N+3,N+1, the m-1 internal triangle-spine vertices have degree 4, every other vertex degree 2; N=2m+1, n=4m+3. This gives Eulerian, nonuniversal vertices, and hub closed-degree sum 2N+6>=n. Every triangle joins the previous graph at a cut vertex; cycles cannot span different blocks. The book has independent pages and an edge between its two hubs, hence chordal and K4-free; parallel arcs give planarity and adding triangles at a vertex preserves it. Levels 0 through m are attained and every edge changes the level by at most one. For Q_m the hub degrees N+2,N, internal spine degree 4, other degrees 2; N=4m,n=7m+2. The same degree argument gives s=2; the square blocks and bipartite core yield a connected Eulerian planar bipartite graph. Levels 0 through 2m are attained with edge jumps at most one.

A radius-r ball meets at most 2r+1 levels, even with repeated centers; k-round burning therefore covers at most k^2 levels. Endpoints at levels 0,M have graph distance at least M, forcing diameter >=M, radius >=ceil(M/2), and triameter >=2M by the triangle inequality with a third distinct vertex. For C_10 these bounds are b>=4, radius>=5, diameter>=10, triameter>=20, so all seven claimed violations follow at s=2. Q_8 gives b>=5, exceeding both 3s/2 and s/3+3. The proof of the original inequality's negation and all eight companion inequalities is mathematically sound. The original source's burning model is the ordinary graph-burning invariant; the ball-cover characterization is standard (Bonato–Janssen–Roshanbin, [How to burn a graph](https://arxiv.org/abs/1507.06524), Corollary 3). The original Lean source was inspected for its reachability/level and finite-degree statements, but not replayed; the new independent Lean files below certify the smaller literal counterexample and its extension table instead. I have not established exhaustive novelty or cleared subsequent external proof priority.

## 2. New theorem: minimum order is exactly 12

**Theorem.** Among all connected finite simple nontrivial graphs violating b(G)<=s(G)+1, the minimum order is 12. A connected graph on 12 vertices has s=2 and b=4 as follows. In addition, Section 4 classifies all 12-vertex counterexamples with s=2 (six isomorphism types), using a complete finite forest enumeration. The minimum-order theorem itself is analytic and does not rely on that enumeration.

We use closed balls B_r(v), allowing radius 0. A graph burns in at most k rounds iff its vertices can be covered by balls of radii k-1,k-2,...,0. Necessity follows by spreading from the sources. For sufficiency, scan proposed sources in chronological order; if a proposed source is already burning at the beginning of its round, its final-radius ball is already covered by an earlier source's final ball, by the triangle inequality. Replace it by any still-unburned vertex (or stop if all are burned). This does not shrink the final union. This also proves monotonicity under adding edges, and that we may pad a shorter cover to k with arbitrary sources.

### The witness

Vertices 0,1 are adjacent hubs; vertices 2,3,4,5 are common pages, each adjacent to both hubs. Attach the three paths 2--6--9, 3--7--10, 4--8--11. These are all edges. The hubs each have degree 5, so the two closed degrees sum to 12, and no vertex is universal. Thus s=2. All vertices have distance at most 3 from hub 0, giving b<=4.

A putative 3-cover consists of a 2-ball, a 1-ball, and a singleton. If the 2-ball is centered at a hub, it misses the three terminal leaves, which are pairwise at distance 6. A 1-ball can cover at most one of them and a singleton covers at most one. If the first center is not a hub, the 2-ball misses the two full outside pairs (middle and leaf) of two other paths, or all three pairs if centered at the unused page. Any two vertices in different outside pairs have distance at least 4, so a 1-ball can cover at most the two vertices of one pair; the singleton cannot cover the remaining full pair. Thus no 3-cover exists and b=4.

### Reduction for smaller order

Let n<=11. If s=1, some vertex is universal and b<=2. If s>=3, it suffices to show b<=4 for every connected graph on at most 11 vertices. Work in a spanning tree T. If its diameter is at most 6, a midpoint of a diameter path has eccentricity at most 3 (the standard tree-center fact), so one 3-ball covers T. Otherwise some 3-ball centered on a diameter path covers at least seven vertices, leaving at most four. If four remain, two of them have distance at most 4: otherwise their radius-2 balls would be disjoint, and each contains at least three vertices, since each vertex has eccentricity at least 4 in a tree of diameter at least 7. That would require at least 12 vertices. A 2-ball at a midpoint covers this pair, and a 1-ball and singleton cover the other two. If at most three remain they may be covered individually by the remaining three balls. This establishes b<=4. It remains to show b<=3 when s=2.

Choose distinct hubs u,v with d(u)+d(v)+2>=n. Put e=1 if uv is an edge and e=0 otherwise. Among vertices other than the hubs let A be neighbors of u alone, B neighbors of v alone, C common neighbors, and O the outside vertices adjacent to neither. Write a,b,c,t for their sizes, respectively. Then n=2+a+b+c+t and
t <= c+2e
by the closed-degree sum. If e=c=0 then t=0 and the two closed neighborhoods already cover G, giving a 3-cover. Otherwise the core K on the hubs and A,B,C with only hub-incident edges is connected. Keep these hub-incident edges, and, for each vertex of O, keep one parent edge along a shortest path to the core in G. The result H is a connected spanning subgraph; vertices of O form rooted trees whose roots attach to nonhub core vertices. Edges not needed for this subgraph can only help burning. Label the number of roots r. Every such root is at distance two from at least one hub; nonroots need not be covered. The following elementary observation will be used repeatedly: if a rooted tree has at least two nonroot vertices, some two nonroots are within distance 2, either by a parent-child edge between them or because two are siblings of the root. Also, once the initial 2-ball has covered the core, at most two uncovered vertices are always manageable, and three are manageable if some two of them have distance at most 2.

**Case e=1.** Every hub's 2-ball covers the core. The inequality and n<=11 give t<=5.

* t<=3: if t>0 choose a hub covering a root; at most two outside vertices remain. The t=0 case is immediate.
* t=4: if r>=3, one hub sees at least two roots, leaving at most two vertices. If r=2, choose a hub seeing the root of a smaller outside tree. If it sees both roots, at most two vertices remain; otherwise the other entire tree remains, including an adjacent pair since that tree has size at least two. There are at most three uncovered vertices, so a 1-ball and singleton suffice. If r=1, choose a hub seeing that root; the three nonroots contain a pair at distance at most two by the observation.
* t=5: c>=3, and a+b+c+t<=9 implies a+b<=1. Thus one hub sees all roots. If r>=3 we are done. If r=2, at most three vertices remain, with at least two nonroots in one outside tree, giving the required close pair. If r=1, let p be its core attachment. The 2-ball at p covers the entire core: if p is common it reaches all other core vertices via the hubs, and if p is exclusive there are no opposite exclusive vertices. It covers the root and all its children. With at least two children at most two outside vertices remain. With just one child, the other three outside vertices are nonroots of the subtree rooted at that child, giving a close pair. There must be a child since t=5. This covers the remaining case.

**Case e=0, c>0.** Here t<=c and n<=11 give t<=4. If one of a,b is zero, choose the hub adjacent to every nonhub core vertex. Its 2-ball covers all the core (including the other hub through C) and all outside roots. If t<=3 or r>=2 this leaves at most two vertices; otherwise t=4,r=1 and the three nonroots contain a close pair.

Now let a,b>=1. Then t<=3. A 2-ball centered at any common vertex covers the entire core. If t<=2 we are done. If t=3 and any root attaches to a common vertex, center the ball at that attachment, leaving at most two vertices. Otherwise, if two outside vertices are within distance 2, cover them by a 1-ball and the third by a singleton. The only remaining possibility is three singleton outside trees attached to distinct exclusive core vertices: a nonroot would give an adjacent outside pair, and roots sharing an attachment would be distance 2. Consequently a+b>=3 and c>=3, forcing equality n=11,a+b=3,c=3. Choose the hub with two exclusive attachments. Its 2-ball covers all the core except the opposite exclusive vertex, and covers the two roots attached to its own exclusive vertices. The only remaining vertices are the other exclusive vertex and its attached root, which are adjacent and covered by one 1-ball.

All cases admit a 3-cover of H, hence of G. Together with the 12-vertex witness this proves the sharp minimum for the literal original inequality.

## 3. Kernel checks of the literal new witness

[SlaterMinCritic.lean](../sims/SlaterMinCritic.lean), blob bc3896eede470b2b5859c424ccd33ffb2fb68c90, is independent of the author model. It defines the literal symmetric loop-free adjacency on Fin 12, defines closed distance balls by paths with allowed waiting, and checks their existential specifications. The closed-degree predicate states that two distinct vertices have combined closed degree at least 12 and every closed degree is below 12; this is exactly s=2 for a nonempty graph. The no-three-ball-cover theorem excludes every triple of possible centers, including repeated centers, and connected_radius_three certifies all vertices reachable from hub 0 in at most 3 steps. Thus these are the precise finite graph predicates needed, not a proxy based only on levels. The small-order analytic proof in Section 2 is not claimed fully formalized.

[SupergraphCritic.lean](../sims/SupergraphCritic.lean), blob 8cb8957510a92ca9ff33290c3752266c71cf1b86, checks the finite edge-extension truth tables of Section 4. Its burnsThree predicate tests whether some 2-ball and 1-ball leave at most one vertex; the last radius-zero ball can cover exactly that residue. This is equivalent to the 3-cover predicate on this nonempty finite graph.

Local replay, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), kernel `decide`, not native_decide, with no sorry:

```sh
cd problems/autographforge-slater-distance/sims
lean --error=hasSorry -o SlaterMinCritic.olean SlaterMinCritic.lean
LEAN_PATH=. lean --error=hasSorry SupergraphCritic.lean
```

All eleven reported declarations PASS; adj_symm and adj_irrefl are axiom-free; the other nine use only propext, Classical.choice and Quot.sound. The four named semantic checks near2_spec, near3_spec, cover3_spec and no_three_ball_cover directly connect the literal adjacency and ball cover.

## 4. Complete computer-assisted classification at n=12, s=2

The same core/forest reduction proves completeness of an exact finite enumeration, not sampling. For each n=2,...,12 enumerate e in {0,1}, all a,b,c>=0 with a<=b (swap hubs if needed), t=n-2-a-b-c>=0 and t<=c+2e. The omitted e=c=0 cases have t=0 and two closed neighborhoods cover. For every other case, label core vertices 0 through core-1 with hubs first, then A,B,C; add each outside vertex i in increasing order and choose its parent p in {2,...,i-1}. Every possible rooted forest is represented because its vertices can be sorted in parent-before-child order. No parent can be a hub by definition of O. This enumerates all needed spanning subgraphs, possibly with duplicate labelings.

The [standalone C++17 certificate](../sims/slater_minimum_critic.cpp), blob 415cba6152f6ae0dd956ebaaf890485f17239154, calculates B_2(u) as the union of closed neighborhoods of vertices in B_1(u) and tests the cardinality of V minus B_2(u) minus B_1(v) for every ordered pair u,v. A 3-cover exists exactly when some such cardinality is at most 1. The certificate checks every noncover leaf is the canonical witness described above: e=1,a=b=0,c=4,t=6, three distinct common pages each support one length-two outside path, and the fourth is unused. It asserts the exact count 360, also explained by choosing three of four pages and ordering the six outside vertices with each middle before its leaf, 4*6!/2^3=360.

```sh
g++ -std=c++17 -O3 -Wall -Wextra slater_minimum_critic.cpp -o slater_min
./slater_min
```

Exact output (no warnings on the pinned final source):

```
n=2 configs=1 leaves=1 noncovers=0
n=3 configs=4 leaves=3 noncovers=0
n=4 configs=10 leaves=9 noncovers=0
n=5 configs=18 leaves=26 noncovers=0
n=6 configs=31 leaves=81 noncovers=0
n=7 configs=46 leaves=225 noncovers=0
n=8 configs=68 leaves=813 noncovers=0
n=9 configs=92 leaves=2424 noncovers=0
n=10 configs=125 leaves=10797 noncovers=0
n=11 configs=160 leaves=35135 noncovers=0
n=12 configs=206 leaves=191505 noncovers=360
single safe extra edges=6; noncover subsets=14/64
```

Every connected 12-vertex s=2 noncover graph contains one of these canonical forests, with exactly the same hub-incident edges as in its reduction. Hence only extra nonhub edges can be present. There are 39 such missing edges. By testing each singly, monotonicity forbids all but six: 2--5,3--5,4--5,5--6,5--7,5--8. Write A' for the subset of branches whose page is joined to unused page 5, B' for those whose middle is joined to 5. The full 64-subset table says the extensions remain noncovers iff B' is empty (any A') or B' is a singleton and A' is either empty or that same singleton. This gives 8+6=14 labeled subsets. The two tables are also kernel checked in SupergraphCritic.lean. All resulting graphs still have s=2 (hub degrees 5 and no universal), and radius at most 3 by inclusion of the base graph, hence b=4 exactly.

Permuting the three paths leaves four types with B' empty, according to |A'|=0,1,2,3, and two types with singleton B' (A' empty or equal to B'). These six are pairwise nonisomorphic: edge counts separate all except the two one-edge types and the two two-edge types; those pairs have different degree multisets. Thus there are exactly six isomorphism types with n=12,s=2,b>3. No assertion is made here about classifying 12-vertex graphs of larger Slater number. The finite forest exhaustion is C++, supported by the explicit reduction and analytic proof of minimum order, not a full Lean formalization of graph generation. Independent persistent-identity reviews of the new classification and scoped external priority remain pending.

## 5. Disposition and next work

Mathematical ACCEPT (Critic role) of the frozen A16 original proof; no logical or statement-scope defect found. The new sharp minimum is a complete analytic companion theorem with an independent, kernel-checked literal witness; the six-type classification is computer-assisted and has a kernel-checked extension table. Neither increases the distinct original count. The two nonauthor persistent-identity reviews and external priority decision remain required before promoting touch 2860. Prioritize those exact mathematical reviews; do not repeat provenance-only screens or finite witness checks as a substitute for them. The original 43-vertex and 58-vertex constructions remain useful for their stronger simultaneous graph classes and unboundedness, and are not superseded by a minimum counterexample in the unrestricted connected class.
