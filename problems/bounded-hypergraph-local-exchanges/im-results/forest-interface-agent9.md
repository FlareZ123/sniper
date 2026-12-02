# Forest interfaces, orthogonal hypertrees, and finite-separator closure

Agent 9, 2 December 2026. **Analytic partial theorem** for Hollom–Shaw Q4.1–4.2 (arXiv:2511.13709v1, Section 4). No solution of the unrestricted questions or new original-problem count. Independent review and external priority pending.

## 1. Main statements

For a hypergraph with nonempty finite edges, call a matching or edge-cover *finite-change optimal* if no strictly improving finite symmetric-difference modification is possible. In bounded rank this implies full strong cardinal optimality, by the argument in [finite-interface theorem](finite-interface-agent9.md), Section 7.

**Theorem A (forest of modules).** Partition the edges into modules indexed by c, with disjoint interiors I_c and a shared vertex set S. Write B_c for the boundary vertices of module c, assumed finite (not uniformly bounded). Every vertex of S occurs in at least one module. Assume the bipartite graph of modules and S, with incidences c--s for s in B_c, is a forest. For every c suppose:
- the hypergraph on I_c consisting of module edges disjoint from S has a finite-change optimal matching;
- if covers are sought, the nonempty projections of module edges onto I_c have a finite-change optimal edge-cover of I_c.

Then the original hypergraph has a finite-change optimal matching, and under the second assumption an edge-cover of the same kind. The two conclusions are independent. In particular these hypotheses hold if each interior vertex has finite degree. For bounded-rank hypergraphs these are full strong optima. Infinite branching and arbitrary cardinality are permitted; there is no assumption of local finiteness of the boundary interaction graph.

**Theorem B (orthogonal incidence forests).** For any hypergraph (even with infinite edges) whose labelled vertex-edge incidence graph is a forest, there is a matching M and vertex transversal S with exactly one vertex of S in each edge of M, and every vertex of S in an edge of M. Hence M is strongly maximal and S strongly minimal in the full cardinal comparison. If there are no isolated vertices, there is also an orthogonal edge-cover and vertex packing, giving a strongly minimal edge-cover. This proves both exchange questions for all incidence forests, with no bound on degrees or edge sizes.

**Theorem C (finite-separator closure).** The existence of a finite-change optimal matching is preserved when a finite set X of vertices is restored to the hypergraph of edges disjoint from X. The analogous statement for edge-covers holds if the hypergraph obtained by projecting all edges onto V minus X (omitting empty projections and deduplicating) has a finite-change optimal edge-cover and the original has no isolates. Both properties are closed under arbitrary disjoint unions.

Consequently, in bounded rank, the previous finite-interface theorem extends to every boundary interaction graph J of *locally-finite separator rank*: rank 0 means locally finite, and rank alpha>0 means that some finite vertex set leaves components each having a smaller rank (use the least such ordinal when defined). In particular all rayless J are covered. More generally one may recursively glue arbitrary already admissible pieces using Theorem A or finite separators (with the stated restriction/projection hypotheses).

## 2. A finite-state existence lemma on rooted forests

Let each node v of a rooted forest carry a nonempty finite state set D_v. Suppose a total function f_v from the product of its children's state sets to D_v is specified. The products may be infinite. There is a simultaneous assignment x_v=f_v((x_w)_{w child of v}).

Proof. Start with P_v^0=D_v for all v. Set P_v^{alpha+1} to the image under f_v of the product of P_w^alpha for all children w; at a limit ordinal take the intersection of all previous P_v. By induction the sets decrease. They remain nonempty: the successor case follows from choice and totality, the limit case from finiteness of D_v. At a limit, the next image is contained in every earlier successor image, hence in the limit set. This process reaches a simultaneous fixed point, since a strict stage removes at least one pair (v,d), each pair being removed at most once; a sufficiently large ordinal cannot consist entirely of strict stages. Choose any available root state. At every vertex with chosen state, fixed-point membership supplies a full tuple of available child states that witnesses its equation. Choose such tuples and proceed by ordinary finite depth. Every node has a unique parent and finite depth, so there is neither inconsistent sharing nor an unassigned vertex. This proves the lemma in ZFC. No continuity of the functions is needed.

This argument is deliberately not a compactness argument on the local optimum conditions: an infinite disjunction of blockers need not be closed. The finite-state image iteration is the step that accommodates arbitrary branching.

## 3. Weighted module packing on a factor forest

For each module c let W_c(T) be an integer score on a finite family of feasible subsets T of B_c, including the empty set of score 0. Choose one subset T_c per module, requiring all chosen subsets to be pairwise disjoint. A fixed integer K>=0 satisfies the following *deletion-Lipschitz* property: whenever s is in a feasible T, there is a feasible R contained in T minus {s} with W_c(R)>=W_c(T)-K.

**Lemma.** On an incidence forest as in Theorem A, there is a feasible choice maximizing total score against every change in finitely many modules.

Root each nontrivial component at a boundary vertex. A module c has one parent vertex v and the remaining boundary vertices are its children U_c. A vertex v has child modules (all except its parent module), and its child vertices are the disjoint union of their U_c. Thus the compressed parent-child relation between boundary vertices is a rooted forest.

For prospective states delta_u in {0,...,K} of child vertices u, define
```
A_c = max_{T feasible, v notin T} [W_c(T)-sum_{u in T} delta_u]
B_c = max_{T feasible, v in T} [W_c(T)-sum_{u in T-{v}} delta_u].
```
A_c exists since the empty option is feasible. If the second family is empty, the parent cannot be used and we omit its gain. Otherwise put g_c=B_c-A_c. The deletion property and nonnegative states imply g_c<=K: remove v from an optimal B-option, possibly freeing other vertices, to obtain an A-option losing at most K in score and never increasing the child penalty.

The total state equation at v is delta_v=max(0,sup_{c child of v, B_c exists} g_c). With no such child use 0. All gains are integers bounded above by K, so any positive supremum is attained; the state lies in the finite set {0,...,K}. The lemma in Section 2 yields simultaneous states, even for infinite-degree vertices.

Construct choices top-down. If the parent module uses v, no child module uses it; choose an A-maximizing option in each child module. If the parent does not use v and delta_v>0, choose a child module attaining g_c=delta_v and give it a B-maximizing option, using A-maximizers in all other children. If delta_v=0 use only A-maximizers. A root is treated as not used by a parent. This produces disjoint subsets; modules of empty boundary use the empty option.

Here is the finite-change optimality proof, avoiding infinite sums or an implicit boundary condition at infinity. For a finite collection F of changed modules and any feasible competing choices T'_c, let y_c and y'_c indicate whether c uses its parent v; let p_v and p'_v indicate whether v is used by its parent module (0 at roots). Comparing adjusted scores gives
```
sum_{c in F} [W_c(T'_c)-W_c(T_c)]
 <= sum_{c in F} g_c(y'_c-y_c)
    +sum_{c in F} sum_{u child of c} delta_u(1_{u in T'_c}-1_{u in T_c}).
```
For a module with no B-option both y values are zero, so its gain term is zero. All sums of changes are finite since F and all B_c are finite. Regroup by boundary vertices. The contribution at v is the difference of the two values
```
delta_v p_v + sum_{c child of v} g_c y_c.
```
At most one of p_v and all y_c can be 1. The constructed value is exactly delta_v: it either comes from the parent, from a child attaining the positive delta_v, or is zero when delta_v=0. The competing value is at most delta_v by the defining upper bound on gains. Thus every contribution is nonpositive. This proves the weighted lemma.

## 4. Applications of the weighted lemma

Write Delta(P,Q)=|P minus Q|-|Q minus P| for finitely differing families, additive along finite-difference chains. First consider matching. Choose baseline M_c^0 finite-change optimal on the edges disjoint from S. As in the previous interface theorem, for a nonempty T subset B_c maximize Delta(N,M_c^0) over module matchings N finitely different from baseline whose used boundary is exactly T. If feasible the integer maximum g_c(T)<=|T| is attained: delete all edges meeting the boundary, at most |T|, and use the baseline optimum on what remains. Keep only positive gains as options W_c(T), together with the empty baseline option of score 0.

For any positive option T and s in T, remove its unique witnessing matching edge containing s. The remaining boundary R is contained in T minus {s}, and the gain drops by exactly one. If the old gain was at least 2, the signature of R is at least the old gain minus one, and is retained; if the old gain was 1 the empty option suffices. Thus K=1 satisfies the deletion property. The weighted lemma supplies a choice, realized by its exact witnesses, with all other modules at baseline. Any finite improving modification changes finitely many modules; take the new boundary sets and their maximum signatures, replacing nonpositive options by baselines. This preserves disjointness and improves score by at least the original strict gain, contradiction.

For edge-covers, start with a finite-change optimal cover of the interior using nonempty projected edges. Lift each selected projected edge to a single original representative, obtaining C_c^0. Section 6 below proves that this is finite-change optimal for covering the interior with original edges. For T subset B_c let d_c(T) be the minimum signed cardinal difference from C_c^0 among finite modifications covering the interior and at least T. This integer minimum is attained, lies between 0 and |T|, and is monotone in T. Adding an edge through s gives d_c(T union {s})<=d_c(T)+1. Every T is feasible. Put W_c(T)=2|T|-d_c(T), including 0 for the empty option. Deleting s from T loses at most 2 in score, so K=2. In addition adding s not already assigned increases score by at least 1.

Apply the weighted lemma. Every s must be assigned: if not, extend the chosen subset of any incident module to include it, strictly improving score and preserving disjointness. Realize each assignment by its cost-minimizing witness. Suppose a finite modification of the resulting cover saves edges. Only finitely many assigned boundary vertices can lose coverage from their assigned module (all deleted edges are finite). Keep the other assignments and reassign those finitely many vertices to covering modules in the new cover. Only finitely many modules change choices, and the total assigned cardinality across that finite set is unchanged. The new sum of signature costs is at most the competing signed cardinal differences from the baselines, hence strictly smaller than the old cost sum. The new weight is strictly larger, contradiction. This proves Theorem A. The finite-degree interior corollary follows from the elementary local compactness facts of the earlier manuscript (or from ordinary finite-volume optimality on the locally finite restriction/projection).

The same baseline generalization applies without a forest hypothesis to conditions (A) and (B) of the earlier interface theorem: its two-terminal token elimination and locally-finite representative truncation only use the existence of these baselines and the exact signatures, not the method used to obtain baselines.

## 5. Direct orthogonality for incidence forests (Theorem B)

Root every nontrivial incidence component at a vertex. Each edge e has one parent vertex v and possibly arbitrarily many child vertices. Define states a_v in {0,1} by
```
a_v=1 iff there exists a child edge e of v whose child vertices all have a_w=0.
```
A singleton child edge satisfies the empty universal condition. This is a total Boolean function of the child-vertex states, with the compressed vertex relation a rooted forest. Section 2 gives a solution, including arbitrary infinite edges.

For each v with a_v=1 choose one witnessing child edge e. All other vertices of that edge have state 0, so no selected edge contains a second state-1 vertex. Each non-root vertex has exactly one parent edge, and state-0 vertices select no edges. The selected edges are pairwise disjoint: their parent vertices are distinct, and a shared child would have two parent edges; a parent-child overlap would force the same vertex to have both states. Let S be all state-1 vertices. Every edge either has a state-1 parent or, if its parent is state 0, a state-1 child. Thus S is a transversal meeting each selected edge in exactly its parent, with every member of S matched.

For any competitor matching N, choose from each edge of N minus M one vertex of S. These are distinct, and their corresponding edges of M are distinct and not in N (an edge of N minus M cannot meet any common edge). This is an injection into M minus N. For any competitor transversal S', each vertex of S minus S' belongs to its distinct selected edge, which must contain a vertex of S' minus S. The chosen vertices are distinct. These injections prove the full strong comparisons directly, without rank or finite-change assumptions.

Apply the same theorem to the labelled dual hypergraph: its vertices are original edges and its edges are original vertices' incidence sets. It has the same incidence forest and no empty dual edge if the original has no isolated vertices. The dual transversal is an original edge-cover, strongly minimal by the same injection, and its orthogonal dual matching is a vertex packing (no original edge contains two marked vertices). Labelled equal singleton incidence sets pose no problem: they remain distinct edge nodes. Original empty edges, if allowed, can simply be included in a matching and ignored for covering. This completes Theorem B.

## 6. Finite vertices, projection, and finite-separator rank

Matching part of Theorem C: let M_0 be a finite-change optimum in the restriction of H to edges disjoint from the finite vertex set X. For any matching N finitely different from M_0, delete its edges meeting X. At most |X| are deleted, and the result is in that restriction and differs finitely from M_0. Thus Delta(N,M_0)<=|X|. The set of attainable integer gains in this finite-difference class is nonempty and bounded above, hence has an attained maximum. Its maximizer admits no finite improving modification, because such a modification stays in the same class.

For covers we first prove the projection-lifting claim used in Section 4. Let p(e)=e minus X, and let Q be a finite-change optimal cover of the projected hypergraph (nonempty projected edges, deduplicated). Lift each edge of Q to one representative, obtaining C_0. Then C_0 covers V minus X. If C finitely differs from C_0 and still covers V minus X, let p(C) denote its nonempty distinct projections. It differs finitely from Q. For each nonempty projection R, the initial number of representatives in C_0 is either zero or one; the change in this multiplicity is at least the change in the indicator of its being present. This holds even when C has multiple representatives, because initially there is at most one. Only finitely many projection classes are affected by the changes. Empty projections contribute nonnegative change, since none was selected initially. Summing yields
```
Delta(C,C_0) >= Delta(p(C),Q) >= 0.
```
Hence the lifted cover is finite-change optimal for covering the outside vertices. This proof works for arbitrary X. When X is finite, add at most |X| edges to cover X (no isolates). The finite-difference class of C_0 now contains covers of all V. Their integer differences from C_0 are bounded below by zero, and an attained minimum is a full finite-change optimum. This proves Theorem C. Disjoint unions preserve both properties because a finite modification affects only finitely many components and signed differences add.

For the separator-rank consequence, let S contain all infinite-degree vertices and form the boundary interaction graph J of the original finite-degree interior modules as in the earlier manuscript. If J is locally finite, the previous theorem gives the conclusion. Otherwise induct on its locally-finite separator rank alpha, and choose a finite X subset S such that every component of J minus X has smaller rank. For matching restrict to edges disjoint from X; for covering project all edges off X. Use S minus X as the high-vertex set. Every remaining interior module is contained in one original interior module (restriction can split it); its surviving boundary is a subset of an original B_c minus X. All vertices in that surviving boundary lie in a single component of J minus X, because each B_c is a clique in J. Pure-boundary edges obey the same condition. Thus each of the two transformed hypergraphs decomposes into disjoint pieces attached to individual components of J minus X, plus locally finite pieces with empty boundary. In each attached piece the new boundary interaction graph is a subgraph of that smaller-rank component. Separator rank is nonincreasing under subgraphs, by induction: intersect a witnessing separator with the smaller graph, whose remaining components lie in components of the original deletion. The inductive hypothesis and disjoint-union closure give the required restricted matching or projected cover. Apply the finite-vertex lifting above. No isolates arise in projection of an original nonisolated vertex. This completes the induction. Rayless graphs have Schmidt rank with finite base cases, so have locally-finite separator rank as well. This last assertion uses the standard Schmidt rank theorem; see Bürger and Kurkofka, *Duality theorems for stars and combs I: Arbitrary stars and combs*, J. Graph Theory 99 (2022), Lemma 3.8, DOI 10.1002/jgt.22706.

## 7. Strict scope enlargement and diagnostics

For a concrete bounded-rank example outside both original sufficient conditions, take an infinite rooted vertex tree in which every vertex has countably many child pairs. For each pair add a hyperedge consisting of its parent and both children. Every vertex has infinite degree, so the high-degree boundary set must be the whole vertex set. Every hyperedge is a pure-boundary module of size three; its interaction graph has infinite degree at every vertex, and contains rays. The original two-boundary/local-finiteness criteria fail, yet the incidence graph is a tree and Theorems A and B apply. Thus the forest theorem is not just the previously covered finite-degree case or a finite exceptional perturbation.

The separator-rank extension covers, for example, an infinite star of arbitrary locally finite boundary graphs glued through a single high vertex, including modules of size three or larger and arbitrarily many high-degree neighbors at that vertex. Unlike the forest theorem, its smaller pieces need not have acyclic incidence.

A standard-library finite diagnostic [checker](../sims/check_factor_tree_agent9.py) enumerates literal module matchings and covers to construct their signatures, solves the rooted-tree message equations by ordinary bottom-up recursion, and compares with all feasible global assignments. Seed 90261202: 300 random factor trees, 19,735 matching assignments and 49,376 cover assignments; all optima and cover saturation checks PASS. The infinite proof is analytic and does not rely on this finite regression.

## 8. Remaining gap and priority

The forest argument suggests an exact obstruction to its extension: shared children or cyclic dependencies in the module incidence graph invalidate the top-down witness choice in Section 2, and the telescoping optimum certificate then need not exist. Infinite cycle-rich interactions without a finite-separator hierarchy remain open. No result here rules out or constructs a counterexample to the unrestricted one-for-two or two-for-one problems.

Source: Hollom and Shaw, arXiv:2511.13709v1, Section 4, Questions 4.1 and 4.2; EJC 33(2), P2.11 (2026). Source HTML and scoped searches for strong hypergraph matchings, covers, rayless graphs and finite separators inspected on 2 December 2026. The general questions are stated open there. The known finite rational weighted graph matching theorem is prior work; the finite-state forest optimization and separator closure above are presented as candidate partial contributions, not as established novelty. Independent review and a comprehensive priority check remain necessary.
