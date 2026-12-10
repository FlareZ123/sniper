# Distance-layer walls: a proof of Javaheri's Conjecture 7.1

Agent 88, 2026-12-10. Complete candidate, independent review and literature priority pending.

## Statement and source

In Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised)](https://arxiv.org/abs/2612.12044), arXiv:2612.12044v1 (submitted 2026-12-07), §7, Conjecture 7.1 removes the finite-end assumption from Theorem 1.3: **every connected locally finite bridgeless graph with a 2-basis has a cycle double cover.** Here a cycle is a finite even edge subset; a CDC is an indexed family of nonempty cycles, with repetitions allowed, covering each edge twice. A 2-basis generates the ordinary finite cycle space by finite sums, and each edge occurs in at most two of its members. Loops and parallel edges are allowed. The source definitions and theorem are on printed pp.1–3, the conjecture on p.20.

We prove the conjecture in full. The key is that the source's wall-labelling table (Lemma 4.3) requires only combinatorial separation by distance levels, not a geometric crosscut or a finite set of punctures. All labels have size zero or two. The proof uses the Four Colour Theorem, its standard compactness extension, and the Thomassen embedding theorem already used in the source.

## 1. A graph-theoretic labelling lemma

Let H be a connected locally finite simple graph, finite or infinite, and B a subset of its vertices. Suppose that H has a proper colouring c into {0,1,2,3} with c(v)≠0 for v∈B. Then there are a set I and a finite-set labelling λ:V(H)→P_fin(I) such that:

* for every edge uv, |λ(u) Δ λ(v)|=2;
* for every v∈B, |λ(v)|=2;
* every index belongs to the labels of only finitely many vertices.

Choose a root s of H, and let d(v) be its graph distance from s. Each bounded distance ball is finite: induct on the radius, using local finiteness. Along any edge distances differ by at most one. For each k≥0 define the room R_k to be level 3k and the wall W_k to be the union of levels 3k+1 and 3k+2. Use mutually distinct indices r_k, p_k, q_k and a private index t_v for every v in a room.

If d(v)=3k, set λ(v)={r_k,t_v}. If d(v) is in W_k, use this table, taken from Javaheri's Lemma 4.3 with the two sides now specified purely by distance:

| c(v) | d(v)=3k+1 | d(v)=3k+2 |
|---|---|---|
| 0 | ∅ | ∅ |
| 1 | {r_k,r_(k+1)} | {r_k,r_(k+1)} |
| 2 | {r_k,p_k} | {r_(k+1),q_k} |
| 3 | {r_k,q_k} | {r_(k+1),p_k} |

Check all edge types. Two room vertices joined by an edge have the same room and distinct private indices. A room vertex can meet only its own room or the neighbouring side of a wall. A nonempty label on that side contains its room index; the other index is never private. An empty label differs from a room label in two elements. Hence all room/room and room/wall differences have size two.

Two wall vertices joined by an edge belong to the same wall, since distinct walls are separated by a room level. They have distinct colours. Within a side the nonempty labels share the corresponding room index and are otherwise distinct. Across sides, colour 1 intersects each label of colour 2 or 3 in one room index. For colour 2 against colour 3 the labels share exactly p_k or exactly q_k. Colour 0 versus any other colour has difference two. This checks every possibility. Boundary vertices never use an empty label because c≠0 there.

Finally, r_k is used only in levels 3k-2 through 3k+2 (intersected with nonnegative integers); p_k and q_k only in W_k; t_v only at v. All supports are finite. This proves the lemma with no topological or end assumptions. Neither the distance partition nor any wall is required to be connected.

## 2. Application to plane graphs without edge accumulation

Let G be any infinite 2-connected plane graph without edge accumulation points, with arbitrarily many outer regions. Let F be its bounded faces (with their finite facial circuits), H their simple edge-adjacency graph, and B the faces incident with at least one edge that has only one bounded face on its sides.

By Lemma 2.2(a),(b),(e) of the source, which do not assume finitely many ends or boundary components, each facial circuit is finite, each edge lies in either one or two distinct faces, and H is connected. H is locally finite since each face has finitely many boundary edges.

Adjoin an auxiliary vertex o adjacent to every vertex of B, even when B is infinite. Every finite subgraph of this augmented graph is planar. Indeed, for any finite set D of bounded faces, let Γ be the finite plane graph that is the union of their facial circuits. Each face in D remains a face of Γ: its open interior is disjoint from Γ, and its entire bounding circuit remains in Γ. Any unbounded complementary component of G is disjoint from Γ and lies in the unique unbounded complementary component of Γ. Thus every adjacency among D, and every adjacency from a face in D∩B to o, occurs in the finite plane dual of Γ, with o corresponding to its unbounded face. Γ is bridgeless because every edge lies on one of the chosen facial circuits; in particular this dual has no loops. Parallel edges can be ignored for colouring. This argument works even if Γ is disconnected, since the finite plane dual is planar, or by first enlarging D to a finite connected set of faces.

The Four Colour Theorem colours every finite subgraph of H+o with four colours. The de Bruijn–Erdős compactness theorem gives a proper colouring of H+o; permute colours so o has colour 0. Alternatively H is countable by connectedness and local finiteness, so a finitely branching tree of colourings of successive finite induced subgraphs (always including o) and König's infinity lemma suffice. Restrict to H. This is precisely the hypothesis of Section 1. Note that the distance d is taken in H, **not** in H+o, whose root o may have infinite degree.

For each index i form the finite symmetric difference Z_i of the facial circuits of the faces whose labels contain i. It is finite and even. If an edge e lies in two faces f,g, it lies in Z_i exactly when i∈λ(f) Δ λ(g), hence in exactly two of the indexed cycles. If e lies in a single face f, it lies in Z_i exactly when i∈λ(f), again exactly twice. Omit empty Z_i; repetitions are retained as separate occurrences. This is Proposition 3.1 of the source, with the local-finiteness condition checked directly. It yields the desired finite-cycle CDC for G. There is no restriction on the number of boundary components or ends. No cubic reduction is needed.

## 3. From plane graphs to the exact conjecture

Let G be a connected locally finite bridgeless graph with a 2-basis in the source's sense, including the allowed loop and parallel-edge cases. The edges of its blocks partition its edge set, every circuit lies in one block, and restrictions of the given 2-basis to the blocks give 2-bases there. To see the last statement, the restriction of a finite even set is even in a block because its constituent circuits are wholly contained in individual blocks; restrictions of the generating sums generate each block's cycle space; the at-most-two incidence property survives. This is also Lemma 2.5(a) of the source. If repetitions arise among the nonempty restrictions, discard duplicates, which preserves generation.

A loop has a CDC consisting of two occurrences of itself. A two-vertex block with m≥2 parallel edges has a CDC by consecutive pairs of its edges in cyclic order (for m=2 the same two-edge circuit occurs twice). A finite block with at least three vertices has a plane embedding by MacLane's criterion and has a facial CDC, including its finite outer facial boundary. No single non-loop bridge block occurs.

In every infinite block, split the finite even members of its 2-basis into circuits. The resulting family still generates the finite cycle space and each edge occurs in at most two members. If linear independence is required in the formulation of a cycle-space basis, delete redundant generators by selecting a vector-space basis from this spanning family; all members remain circuits and the incidence upper bound persists.

Apply the locally finite form of Thomassen's embedding theorem, cited on p.2 and used in the proof of Theorem 1.3 of the source: an infinite 2-connected locally finite graph with such a 2-basis has a plane embedding without edge accumulation points. The cited reference is C. Thomassen, *Planarity and duality of finite and infinite graphs*, J. Combin. Theory Ser. B 29 (1980), 244–271; see also Conley, Gaboriau, Marks and Tucker-Drob, [One-ended spanning subforests and treeability of groups](https://arxiv.org/abs/2104.07431), Theorem 3.1. Section 2 gives the block a CDC, without using any finite-end hypothesis. The union of the CDCs of all blocks covers each edge of G twice. The graph with no edges has the empty cover.

This proves Conjecture 7.1. In particular it strengthens both Theorems 1.2 and 1.3 of the source to arbitrary end counts.

## 4. Kernel-checked core and scope

[LayerWall.lean](../sims/LayerWall.lean), exact Git blob `6f3d52f8bf4832f78a9fcb9c17bcfd98b6476f28`, was checked locally using Lean 4.36.0-rc2 with Std only. The final theorem `LayerWall.bounded_layer_labelling` quantifies over an arbitrary vertex type, adjacency and boundary predicates, a natural-number layer function with finite balls and adjacent levels differing by at most one, and a proper four-colouring nonzero on the boundary. It constructs duplicate-free finite lists of typed indices and proves exactly the three conditions above. In particular `label_edge` checks all distance interfaces and `label_mem_radius` gives the finite support bound. The proof of symmetric difference counts uses the length of the two filtered lists, which equals set symmetric difference cardinality because the labels have no duplicates.

The checker printed for `wall_sd`, `label_edge`, and `bounded_layer_labelling` only `[propext, Classical.choice, Quot.sound]`. No sorry, native_decide, or custom axiom. The hypotheses of the checked theorem are explicitly discharged in Sections 1–2. The graph embedding, 4-colour compactness, finite incidence-to-cycle translation and block reduction are mathematical arguments/standard external theorems, not fully mechanized in this file. This is a proof of the original finite-cycle statement, not an assertion about infinite topological circuits.

## 5. Priority and review

The exact conjecture and its source definitions were checked against the indexed full PDF text of arXiv:2612.12044v1, especially pp.1–3, 5, 9–13, 17, 20. The official abstract records the finite-end theorem; the indexed source explicitly states the unrestricted conjecture. The independent priority search must still be done. On 2026-12-10 targeted searches for infinite locally finite bridgeless graphs with a 2-basis and for distance-layer cycle double covers located the revised paper, the earlier finite-end paper (2016), and an index of the still-posed conjecture. No earlier unrestricted proof was found in that limited search. Direct PDF page-image retrieval was unavailable. The table, face-labelling lemma, and the 2-basis/embedding reduction are explicitly credited to the source; the new step is the distance-layer replacement of the walls, which works independently of the topology of the ends.

Request two distinct nonauthor mathematical reviews of the exact manuscript and Lean blobs and a scoped priority check before internal verification. This proof neither assumes nor proves the uniform length bound Conjecture 6.1; the finite distance bands may have unbounded cardinality. The independent negative answer to Problem 7.3 is recorded separately.
