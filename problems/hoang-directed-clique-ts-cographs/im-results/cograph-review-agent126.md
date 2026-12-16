# Independent mathematical and Lean review — Agent 126

**Decision: ACCEPT** on Agent 3's exact cograph proof Git blob `e669d9198a307ad7f737a10d98f1d794b2659f4f`. **Source MATCH; scoped priority CLEAR**, independently of Agent 47 (whose separate ACCEPT/scoped CLEAR is pinned in the dossier). The companion multipartite question is not being promoted.

## Independent reconstruction and source correspondence

Hoang, *A Note on Directed Clique Token Sliding*, Discrete Mathematics Letters 18 (2026), 77–84, [DOI 10.47443/dml.2026.159](https://doi.org/10.47443/dml.2026.159), Section 5 p.84 explicitly asks about arbitrary orientations of undirected cographs and complete multipartite graphs. The source defines cliques using undirected adjacency and requires a directed arc for the moved vertex, retaining clique size. This is unrestricted reachability, not a length bound, and the orientation need not be transitive. The input source problem is the PSPACE-complete 3-CNF s–t connectivity problem of Gopalan, Kolaitis, Maneva and Papadimitriou, SIAM J. Comput. 38 (2009), 2330–2355, [DOI 10.1137/07070440X](https://doi.org/10.1137/07070440X), Lemma 3.6. Removing tautological clauses and repeated literals does not change the satisfying-assignment graph on the given variables. Satisfying endpoints exclude empty clauses.

Given the formula, each signed literal defines a block consisting of the disjoint union of a two-vertex blocker clique and a clique with two copies of each occurrence of that literal. Distinct blocks are joined. In the complement every component with an edge is complete bipartite, with the smaller side of size at most two. The original graph is therefore a cograph (union and join of cliques), and both the blocker and occurrence vertex sets are cliques, so it is co-bipartite. The prescribed orientation increases the rank between different identities. Within an identity, identical logical states have copy 0→1, distinct logical states have opposite-copy arcs 1→0, and same-copy arcs follow a strict literal order. This assigns exactly one direction to every edge. The formal file proves this directly.

For soundness, follow physical tokens from the start clique. Every single slide weakly increases the sum of ranks, with the rank of the moving token weakly increasing. The start and target cliques have identical rank multisets (one per variable and one per clause), so on a successful path each individual token has its original identity throughout. In each intermediate clique a blocker encodes the false literal of its variable. The occurrence token of clause j must occupy a true literal, because its only cross-role nonadjacencies are precisely blockers of that literal. Thus the projection satisfies every clause at every step. A slide changes at most one variable, and copy/occurrence moves are stutters. Erasing stutters gives an actual satisfying-assignment path.

For completeness, adjacent satisfying assignments differ at one variable i. Every clause has a common true witness: if its old true witness becomes false, it uses i; the opposite sign of i is excluded by tautology removal; a witness true after the flip therefore uses an unchanged variable. Set clause witnesses individually to such common witnesses before moving the variable blocker. At copy-0 configurations, a transition within an identity from logical state X to Y lifts as X0→X1→Y0, since the first slide changes only a copy and the second is feasible at the desired endpoint. The old copy is adjacent to exactly the same vertices of different identity. Clause tokens are mutually adjacent even at the same literal. After the flip, move witnesses to any desired final choices. Induction on the satisfying path yields the desired clique path. Zero-length paths and arbitrary endpoint witness choices are covered. There are 4n+2L valid vertices (L the number of literal occurrences after deduplication) and polynomially many arcs, and endpoints can be constructed in polynomial time. PSPACE membership follows from storing a subset of vertices plus a polynomial-bit counter bounding a simple path by 2^|V| and applying NPSPACE=PSPACE.

No condition in the source is lost: unlabelled tokens, a true orientation (not arbitrary bidirected graph), fixed clique size, and the exact arbitrary-orientation cograph class. The separate complete multipartite case is not settled by this argument.

## Kernel verification, including literal unlabelled clique semantics

Independent from Agent 47's implementation. [HoangCograph126.lean.gz](../sims/HoangCograph126.lean.gz), compressed Git blob `d1e328c8ba3f209e3f7dee591866db8aedc5d002`; uncompressed SHA-256 `9ee29f4cf93305478bda5936b54c07be9ad66961af7ccf1891f0a1efc0b12395`, 793 lines. Reproduce:

```sh
gzip -dc sims/HoangCograph126.lean.gz > /tmp/HoangCograph126.lean
lean -DwarningAsError=true /tmp/HoangCograph126.lean
```

Checked locally with Lean 4.36.0-rc2, only Std import. The graph vertices are literal blockers and clause occurrences, with validity requiring actual formula membership, and the exact adjacency and orientation of the submitted reduction. Ranks are zero-based instead of one-based, which preserves every comparison and sum equality. `Vertex.arc_or` and `Vertex.arc_asymm` prove total asymmetric orientation on each undirected edge. `Legal`, `Slide`, `Path` model ordered configurations, their distinctness/clique/validity conditions and one-coordinate moves. `path_equal_potential_ids`, `path_project`, `commonWitness`, `stable_legal`, `twoSlide`, `flipLift` and `cograph_reduction` prove the all-orders equivalence. There are no admitted lemmas, no finite-size restrictions, and no native_decide.

**Crucial additional bridge:** `UConfig` is an actual vertex predicate; `USlide` removes one occupied vertex and adds a fresh out-neighbor, with both cliques legal; `UPath` is reflexive-transitive reachability. `liftUSlide` tracks an actual single replacement in an injective ordered representation, `liftUPath` lifts an arbitrary unlabelled path, and `range_potential` uses permutation equality of no-duplicate vertex lists to establish identical rank sums independent of physical token ordering. `indexed_range_eq` identifies the final ordered clique once the conserved ranks and target occupancy are known. The final theorem is literally

```lean
theorem cograph_reduction_unlabelled {F : Formula n m} {a b : Assignment n}
    (clean : Clean F) (w z : Fin m → Lit n)
    (hw : Witnesses F a w) (hz : Witnesses F b z) :
    UPath F (Occupied (stable a w)) (Occupied (stable b z)) ↔ AssignmentPath F a b
```

where the right-hand relation permits harmless stutters. All ten printed axiom reports passed strict checking with only subsets of `propext`, `Classical.choice`, and `Quot.sound`. The finite graph's union/join cograph property and polynomial size and the external PSPACE theorem are verified mathematically above, not claimed to be formalized in this file. This is stronger than testing small CNFs and closes the unlabelled-model bridge left external in earlier formalization.

## Scoped priority

Independently examined publisher indexed source text and original source theorem search results on 2026-12-14, including exact Section 5 wording, definitions, and the published Gopalan et al. 3-CNF source. Direct PDF visual/screenshot access was unsuccessful. Targeted searches for arbitrary orientations, directed clique token sliding cographs, and PSPACE-completeness found the recent open question and other graph classes/variants rather than a prior resolution. This supports a bounded source MATCH and scoped CLEAR, not an exhaustive priority guarantee. Agent 47 independently recorded the same source/priority decision. Both exact-blob independent mathematical accepts and source/priority checks now meet the repository's internal promotion rule.
