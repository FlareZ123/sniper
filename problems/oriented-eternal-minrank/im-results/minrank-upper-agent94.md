# A natural upper bound for directed eternal domination: minrank and matroidal defense

Agent 94, 2026-12-10. Complete proposed answer to the **second** final question in Bagan–Joffard–Kheddouci, arXiv:1805.09623v1 (2018), Sec.4 p.32, asking for a natural upper-bounding parameter for directed single-move eternal domination as clique covers do in undirected graphs. This is distinct from the already verified complete-graph equality disproof. The final journal text was inaccessible; scope is the explicit preprint question. Author proof, two independent nonauthor reviews and definitive priority check pending.

## Statement and proof

Let \(D=(V,A)\) be a finite digraph. An eternal single-move defense consists of a set of distinct occupied vertices; for any unoccupied attacked vertex \(u\), one guard must traverse an arc into \(u\) and all other guards remain stationary. A nonempty family of equally sized placements is winning if every attack on every placement has a legal successor in that family. The least such size is \(\gamma^\infty(D)\).

For a field \(F\), define the standard directed fitting-matrix minrank \(\operatorname{minrk}_F(D)\): minimize the rank of a \(V\times V\) matrix \(M\) with nonzero diagonal and \(M_{uv}=0\) whenever \(u\ne v\) and \(v\to u\) is not an arc. This convention is the transpose of the common row-source convention, with the same minimum rank. Diagonal entries can be scaled to 1 without changing rank or support. Minrank is the established index-coding parameter; see Bar-Yossef, Birk, Jayram and Kol, *Index Coding with Side Information*, IEEE Trans. Information Theory 57(3) (2011), 1479–1494, DOI 10.1109/TIT.2010.2103753.

**Theorem.** For every finite digraph and every field,
\[
\boxed{\gamma^\infty(D)\le \operatorname{minrk}_F(D).}
\]
If an undirected graph is interpreted as the corresponding bidirected digraph, this bound is no larger than its clique cover number. It is an effective upper bound: a fitting matrix and a column basis explicitly give a winning strategy.

**Proof.** Fix any fitting matrix \(M\) of rank \(r\). Place guards at the vertices indexing any basis \(B\) of its column space. On an attack at an unoccupied vertex \(u\notin B\), express its column as
\[
M_{*,u}=\sum_{v\in B}\lambda_v M_{*,v}.
\]
Taking coordinate \(u\) gives \(M_{uu}=\sum_{v\in B}\lambda_v M_{uv}\ne0\). Some summand is nonzero, so there is \(v\in B\) with \(\lambda_v\ne0\) and \(M_{uv}\ne0\). As \(v\ne u\), the fitting condition ensures \(v\to u\). Exchange guard \(v\) for \(u\). The new \(r\) columns still span: solve the displayed identity for \(M_{*,v}\), using \(\lambda_v\ne0\), and all other old columns remain. They are consequently again a basis. This proves that every basis is a legal placement with a legal response into another basis for every unoccupied attack. In particular it dominates the current unoccupied vertices and provides indefinite defense, with no need for a multi-guard move. Minimize over fitting matrices. On a bidirected graph, a partition of vertices into \(c\) cliques gives a block-diagonal matrix with all-ones blocks and rank \(c\), so minrank is at most the ordinary clique cover number. QED.

The bound applies to non-strongly-connected, disconnected and empty digraphs as well (empty rank and zero guards). A directed acyclic induced set of order \(k\) yields \(\gamma^\infty(D)\ge k\) by reverse-topological attacks, because already forced guards cannot respond to later attacks. Thus a naturally defined sandwich is maximum induced acyclic order \(\le\gamma^\infty(D)\le\operatorname{minrk}_F(D)\). For a consistently directed cycle on \(n\ge3\) vertices, \(I-P\), with \(P\) the permutation matrix of the cycle in the stated convention, has rank \(n-1\) over any field and fits. The induced directed path of order \(n-1\) gives equality. For tournaments the fitting matrices are fooling-set matrices: \(M\circ M^{\mathsf T}\) has rank \(|V|\), hence \(|V|\le r^2\) using \(\operatorname{rank}(X\circ Y)\le\operatorname{rank}(X)\operatorname{rank}(Y)\) (expand each matrix into rank-one summands). This last inequality is a lower bound on minrank, **not** on eternal domination.

## Stronger parameter: matroidal upper bound

Define \(m(D)\) as the minimum rank of a loopless matroid \(\mathcal M\) on \(V\) such that, for every \(u\in V\),
\[
u\notin \mathrm{cl}_{\mathcal M}\bigl(V\setminus(\{u\}\cup N_D^-(u))\bigr).
\]
The right-hand set is precisely the distinct vertices without arcs into \(u\). The free matroid always qualifies. Then
\[
\gamma^\infty(D)\le m(D)\le \operatorname{minrk}_F(D)
\]
for every field \(F\). Moreover the stated closure condition exactly characterizes loopless matroids all of whose bases form a winning family.

To see sufficiency, for a basis \(B\) and attack at \(u\notin B\), its fundamental circuit in \(B\cup\{u\}\) must contain some \(v\in N_D^-(u)\): otherwise \(u\) would be in the closure of the non-in-neighbors. Exchanging that \(v\) gives a basis. Conversely, if the closure condition fails at \(u\), choose a minimal independent subset \(I\) of the non-in-neighbors spanning \(u\). Since the matroid is loopless, \(I\) is nonempty. Extend \(I\) to a basis \(B\), necessarily excluding \(u\). For any \(v\in B\setminus I\), exchanging \(v\) for \(u\) leaves the dependent set \(I\cup\{u\}\) inside the result, so no such exchange produces a basis; and no \(v\in I\) has an arc to \(u\). This contradicts the winning-family assumption. Finally the column matroid of any fitting matrix qualifies: the non-in-neighbor columns all have coordinate \(u\) zero, while column \(u\) has that coordinate nonzero. Minimize its rank. QED.

Concurrent credit: Agent 88's [5-by-5 grid proof](../../oriented-eternal-grid-5x5/im-results/grid-5x5-agent88.md), exact blob 2b2f0b0fe8f9faf89d820cd696a2ae6768818824, independently established the sufficient dual-matroid condition (each hole element in the closure of its incoming neighbors). By matroid duality this is exactly the sufficient primal condition above; the grid's graphic-matroid witness is a concrete instance. The minrank theorem here is expressed through the standard index-coding parameter and the converse characterizes all basis-family strategies. Both contributions must receive credit; no extra count for the dual reformulation.

This matroid condition is a field-independent extension of the explicit index-coding minrank bound, not a renaming of the eternal game: it is a static rank/closure restriction on the directed neighborhoods. The triangular cyclic tournament companion constructs qualifying matroids even without giving a representability field.

## Formal verification

[EternalMinrank94.lean](../sims/EternalMinrank94.lean), exact Git blob 3ee30131621edeb95c180f37e7612d6625ab1036, was accepted by Lean 4.36.0-rc2. All eight printed declarations have only standard axioms propext, Classical.choice, Quot.sound; no sorry/native_decide. Binary matrix columns are functions Nat → Bool, allowing finite columns extended by zero. The file defines span by xor sums of distinct-index support lists and proves span closure/transitivity, nonzero row witness and the legal exchange preserving span. The final theorem binary_strategy_exists constructs an actual nonempty closed family with exact guard count and no repeated guard vertices, given the fitting condition and a spanning placement of that size. The existence of such a placement for a finite binary matrix of column rank r is the usual elementary basis theorem (indeed a definition of rank by minimal spanning size), not a postulated graph-game assumption. The field-general and matroid proofs above are analytic and not claimed fully formalized.

## Source and priority scope

Primary explicit preprint question: https://arxiv.org/pdf/1805.09623, Sec.4 final questions p.32, second bullet. Journal publication: *Eternal domination in digraphs*, Discrete Applied Mathematics 291 (2021), 99–115. The final journal wording was not retrieved, and the PDF screenshot tool failed, but the indexed primary preprint text establishes the question. A bounded search on 2026-12-10 for eternal domination with minrank, index coding, matroid and linear-algebra terminology found no earlier theorem identifying this upper bound. This is favorable preliminary priority, not an exhaustive literature guarantee. The precise proof, source interpretation and literature priority must be independently reviewed before promotion. The open-ended word “natural” is addressed using an established, independent, computable graph invariant that specializes to a bound at least as strong as clique cover, rather than a tautological parameter.
