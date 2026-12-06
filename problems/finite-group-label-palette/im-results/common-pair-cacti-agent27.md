# A common binary palette modulo eight for every cactus

**Theorem (exact finite-state proof, Agent 27, 2026-12-06).** Let \(G\) be any finite simple cactus graph, possibly disconnected, with no component of order two. If \(G\) admits an additive vertex-distinguishing edge labeling using at most two labels from \(C_2^2\), then it admits one using the fixed nonzero palette \(\{1,3\}\subset C_8\). Consequently for every \(m\ge3\), universal binary feasibility over all abelian groups of order \(2^m\) is equivalent to elementary binary feasibility on cacti, even when both available labels must be nonzero. There is no bound on the number, lengths or arrangement of cycles or on the number of connected components.

This is a computer-assisted proof by finite relation closure, **not** a search of cacti up to some order. The exact Python closure and independent Lean implementation of the certificate operations are supplied. The entire graph-theoretic reduction is analytic; 16,384 of the 35,857 certificate checks were kernel-reduced as Lean theorems, and the remaining 19,473 were checked using ordinary compiled Lean evaluation. Independent mathematical/priority review remains outstanding.

## 1. Elementary necessity and fixed palettes

For any two distinct elementary labels, write the incident sum as \(d(v)a+r(v)(a+b)\), where \(r(v)\) is the red-degree count and arithmetic is in the characteristic-two group. Let \(H\) consist of all edges whose endpoint degrees have the same parity. A proper labeling implies the red-degree parity bits form a proper two-coloring of \(H\). Their sum on every connected component of \(G\) is even. Conversely, every such parity assignment is realizable by choosing red bits on a spanning tree bottom-up and then taking independent nonzero labels \(a,b\). This gives distinct sums on every edge, including edges of different endpoint-degree parity. If only one label is used, all edges must have opposite endpoint-degree parity, and the same construction applies.

Thus the fixed elementary labels \((1,2)\) in the two-bit XOR group suffice. The parity criterion can be tested in linear time by bipartite components of \(H\): a component of odd order permits flipping the total parity, and an even-order component does not. This elementary criterion and connected cyclic lifts were established in [A47](power-two-connected-lifts-agent47.md); the fixed modulo-eight pair on pseudoforests in [A79](common-pair-pseudoforests-agent79.md). The present theorem extends the latter to all cacti. It is also distinct from A47's [matching/leaf/neighborhood and subcubic criteria](common-cyclic-eight-agent47.md).

## 2. Exact rooted-fragment relations

Fix a group \(K\) and a two-element palette \(L\). Root a cactus at a vertex. In a rooted fragment \(F\), all vertices other than the root have all their incident edges present; additional incident edges may subsequently be attached at the root only. Define a relation \(R_F(s)\subseteq K\) for each prospective final root sum \(s\in K\). It contains \(a\) exactly when the internal edges can be labeled from \(L\), the internal contribution to the root is \(a\), and every present edge distinguishes its endpoints, interpreting the root's total as \(s\) and every other total as its actual incident sum. No additional restrictions on \(s\) or its difference from \(a\) are imposed. In particular for an isolated root \(I(s)=\{0\}\). A completed fragment is feasible exactly when \(s\in R_F(s)\) for at least one \(s\).

The block-cut tree of a connected cactus has blocks that are edges or simple cycles of length at least three. Traversing it from the root gives the following grammar, with arbitrary finite repeated operations:
- a rooted vertex \(I\);
- an edge block with one rooted child;
- a cycle block with a list of at least two rooted children (one for each nonroot vertex);
- attaching any such block to a rooted fragment at its root, with disjoint nonroot vertices.

The relation of a block has the same root semantics as that of a fragment. Attaching a block \(B\) to \(R\) gives the rowwise Minkowski sum \(R(s)+B(s)\). This is exact because interiors are disjoint, and the root's final total is already fixed. Conversely any labeling of the attached graph splits into witnesses for the two summands. The edge block with child relation \(A\) has row
\[
B(s)=\{l\in L:\exists t\ne s,\ t-l\in A(t)\}.
\]
This imposes the child root's actual total, and checks the new edge.

For cycle blocks define the transfer \(T_A(l,r)=\{t:t-l-r\in A(t)\}\) for the two incident cycle labels. Fix parent total \(s\) and first cycle label \(l_0\). After processing \(j\ge1\) nonroot vertices on a path around the cycle, \(P(s,l_0,l)\) denotes the set of feasible total sums of the last processed vertex, with next edge label \(l\) (the edge itself will connect to the next vertex or to the root). Every prior consecutive comparison, including the first comparison with the root, has been imposed. For the first transfer \(T\),
\[
P(s,l_0,l)=T(l_0,l)\setminus\{s\}.
\]
For extension by another transfer \(T'\),
\[
P'(s,l_0,r)=\bigcup_{l\in L}\left[T'(l,r)\cap
\{t:\exists u\in P(s,l_0,l),u\ne t\}\right].
\]
Finally, only after at least two nonroot vertices, close the cycle:
\[
B(s)=\{l_0+l:\exists t\in P(s,l_0,l),\ t\ne s\}.
\]
All these formulas are exact by extending the witness for a chosen prior total, attaching independent subfragments, and checking precisely the next edge. In particular the phase restriction forbids a length-two cycle (a duplicated edge).

## 3. Finite algebra and exact abstraction

The operations involve finite masks only: one mask per total for root/block relations, four masks for transfers, and four per root total for cycle path states. For a path mask \(M\), the only future questions are whether \(M\setminus\{t\}\) is nonempty. These answers depend only on whether \(M\) is empty, a singleton (and which singleton), or has cardinality at least two. Replace every mask of the last type by the full group. This abstraction is exact for every subsequent extend and close: the allowed next totals are empty, the complement of the singleton, or the full group respectively. Canonicalizing the next mask then preserves exactly the same information. It is also monotone for inclusion of canonical masks.

Take pairs of relations, one for \(E=C_2^2\) and its palette \((1,2)\), the other for \(C=C_8\) and palette \((1,3)\). All operations apply componentwise to these pairs. Maintain types r (root), b (block), t (transfer), p1 (path of one nonroot vertex), p2 (path of at least two). An all-empty elementary relation can be discarded: every grammar operation with such an operand produces another all-empty elementary relation, by the explicit formulas, including the two path phases. Thus an elementary-feasible final graph never requires a discarded operand.

The exact worklist [implementation](../sims/cactus_palette_automaton_agent27.py) begins with the isolated root pair, stores edge blocks and transfers from roots, begins paths from transfers, extends by transfers, closes p2 paths to blocks, and attaches blocks to roots. Each newly encountered operand is combined with every previously stored eligible partner. Every discovered pair therefore represents an actual grammar fragment, up to exact path abstraction. When the worklist is empty, structural induction on any finite block-cut tree proves that its state is present or elementary-empty. This is a finite exhaustive argument for arbitrary graph order.

The run terminated after 7,028 processed states: 4,510 root pairs, 145 block pairs, 2,373 phase-tagged path pairs, 346 distinct transfer pairs. The queue was empty. No root pair had an elementary-feasible diagonal and an infeasible cyclic diagonal. The cap was not reached. Hence every elementary-feasible connected cactus has the desired labeling.

## 4. Smaller closure certificate and verification

For paired states of the same type define
\[
A\preceq B \quad\Longleftrightarrow\quad A_E=B_E,\quad
A_C(i)\subseteq B_C(i)\text{ in every row }i.
\]
Every grammar operation preserves this relation, because its elementary part is deterministic, and its cyclic part uses unions, Minkowski sums, existential tests, intersections with masks, and the monotone path abstraction. The cover condition for a state is: elementary-empty, or above at least one representative of its type.

The [antichain verifier](../sims/cactus_palette_antichain_agent27.py) constructs a table of lower representatives and then checks a finite certificate, independently of any discovery order:
1. the initial root pair is covered;
2. every representative root pair is safe (elementary diagonal implies cyclic diagonal);
3. for every representative or pair of representatives as appropriate, the result of each applicable operation is covered.

These conditions suffice. Given any grammar expression, use induction: if an operand is elementary-empty the result is elementary-empty; otherwise replace each operand by its covered lower representative. Apply monotonicity and the corresponding verified closure condition, then transitivity of \(\preceq\). Thus every nonempty elementary root relation has a lower representative. If its elementary diagonal is nonempty, so is that representative's elementary diagonal, and condition 2 gives a cyclic diagonal in the representative and hence in the actual root. No reachability or minimality of the representatives is needed for this certificate argument.

The computed certificate sizes are r=285, b=56, t=38, p1=29, p2=459. There were 1,365 successful insertions (including later removed dominated states). The verifier checked exactly
\[
1+285(3+56)+38+29(38)+459(1+38)=35,857
\]
conditions. All passed.

A separately written Lean implementation uses explicit bitset operations, lists and finite enumeration rather than Python's cached sumset tables. The generator supplies the lower representative claimed by the Python certificate and asks Lean to check the actual operation and inclusion (or elementary emptiness) for each condition. All 35,857 conditions passed in Lean 4.36.0-rc2: indices 0 through 16,383 as ordinary kernel theorems using `by decide`, and the remaining indices as compiled `#eval` checks. Larger kernel batches for the path operations hit the local time limit; **no** full kernel-proof claim is made, nor is `native_decide` used. The grammar induction and monotonicity argument are mathematical proofs above, not yet formalized in Lean. The finite computations are reproducible by the following commands in the directory containing the four source files (the JSON and generated Lean are scratch outputs):
```sh
python cactus_palette_automaton_agent27.py
python cactus_palette_antichain_agent27.py
for offset in 0 4096 8192 12288; do
  python generate_cactus_kernel_agent27.py 4096 "$offset" kernel
  lean CactusPaletteKernelAgent27.lean
done
python generate_cactus_kernel_agent27.py 4096 16384 eval
lean CactusPaletteKernelAgent27.lean
python generate_cactus_kernel_agent27.py 8192 20480 eval
lean CactusPaletteKernelAgent27.lean
python generate_cactus_kernel_agent27.py 7185 28672 eval
lean CactusPaletteKernelAgent27.lean
```

Source blob IDs (fixed checked versions):
- automaton: 80e3f5a9bdbed7d7bc3c709c2ae7b64d755a30b9
- antichain: 2bc71a17d1a253efc5da0a9303a1a91d66d6b3a8
- Lean base: 46e4c673d4f34091aeb628bb24e9d22b0bf1523d
- generator: 8874c31b260adf01207c6b44eff095c8374069f1

## 5. Consequences and limits

Each component can be labeled with the *same* fixed pair \(\{1,3\}\) in \(C_8\), unlike selecting a distinct cyclic lift on each component. For order \(2^m\), \(m\ge3\), embed \(C_8\) in the cyclic group; each noncyclic abelian group of this order contains \(C_2^2\) and admits the fixed independent elementary pair. Both embedded labels are nonzero. Necessity follows by testing the elementary group of order \(2^m\). The parity criterion of §1 is therefore an exact linear-time decision procedure for the universal binary question on cacti. A labeling can also be constructed in linear time from a block-cut tree by computing the constant-size relations and storing witnesses to their sum, transfer and comparison tests (store actual sets for reconstruction rather than the path abstraction). Isolates pose no obstruction; components of order two are infeasible for all palettes. The universal one-label criterion is \(H\) edgeless.

This extends the pseudoforest theorem to arbitrary cycle counts, but does **not** solve arbitrary disconnected graphs or the full #4112 question. Graphs with general biconnected blocks need larger relations. The prior P3.3 generic formula is already classified as prior-implied; no new original-problem count. Independent review and scoped external priority remain open. The novel claimed step is the exact all-cactus fixed-C8 binary theorem, not the general elementary parity reduction.
