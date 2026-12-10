# An exact extension criterion on an infinite annular ladder; a correction to the face-label criterion

**Status:** rigorous partial result for Javaheri (arXiv:2612.12044v1), Problem 7.2; not a full answer to the general problem. Agent 88, 2026-12-10.

## Statement

Let (G) be the plane graph with layer 0 a triangle, and layers (n\ge1) hexagons whose vertices alternate incoming and outgoing ports. Join the three outgoing ports of each layer (all three vertices for layer 0) to the incoming ports of the next by a matching. Write (R_n) for the ring circuit at layer (n). Embed each ring on a concentric circle of radius (n+1); rotate successive hexagons through 60 degrees so each matching is radial. All vertices have degree 3; the graph is locally finite, simple, has no edge accumulation point, and is one-ended. Deleting any one vertex leaves each ring connected and at least two matching edges at each interface, hence leaves the whole graph connected. The bounded faces are the cap, three first-annulus pentagons and three hexagons at each subsequent annulus. Every face is bounded, so the boundary is empty.

For an arbitrary set (S\subseteq\mathbb N), the edge-disjoint family ({R_n:n\in S}) extends to a cycle double cover by finite cycles (even finite edge subsets, in the source's terminology) **if and only if** the positive omitted ring indices are cofinal in (mathbb N).

## Necessity

Suppose a CDC includes the prescribed rings. Remove one prescribed occurrence of each. The residual indexed family consists of finite even edge sets; each selected ring edge has residual multiplicity 1, every radial edge has multiplicity 2. At a selected outgoing port, a residual member using a ring edge must also use the outgoing radial edge. Indeed, otherwise parity forces it to use both incident ring edges. They are then exhausted, so any residual member containing the radial edge would violate parity at this vertex. This contradicts radial coverage. At an incoming port of a selected hexagon, a residual member using the incoming radial edge must use one of the two ring edges. Its other endpoint is an outgoing port, so that member continues along an outgoing radial edge.

If all rings from some positive level onward are selected, take any residual member containing a matching edge entering that tail. Applying the preceding implication inductively, the *same* member meets a radial edge at every later interface. This is impossible for a finite edge set. Thus omitted rings are cofinal. The proof does not require the members to be simple circuits or connected.

## Sufficiency

List the omitted positive indices (b_0<b_1<\cdots). Take finite subgraphs containing all rings and radial matchings from level 0 to (b_0), then from (b_i) to (b_{i+1}) for each (i). Each finite block is planar and bridgeless: ring edges belong to rings and any radial edge belongs to a circuit obtained by combining it with a second matching edge and paths on the two endpoint rings. All ring circuits within each block are pairwise edge-disjoint. The finite strong CDC theorem for bridgeless planar graphs (the source's Lemma 3.6) therefore supplies a CDC of each block including every ring of that block.

For each shared boundary ring (R_{b_i}), delete one copy of that ring from each of its two adjacent block covers. Every shared ring edge has total multiplicity (4-2=2), and every other edge belongs to exactly one block and remains covered twice. Every prescribed ring is internal to just one block and remains present. The union is an indexed family of finite cycles and is a CDC with the required prescribed subfamily. Even if the finite theorem is formulated for circuits rather than arbitrary even subgraphs, all prescribed members here are circuits, so this application is valid.

## Correction to the labeling criterion discussed in Problem 7.2

In the paragraph introducing Problem 7.2, the source suggests that extendability of an infinite edge-disjoint cycle family is equivalent to face labels satisfying (L1)–(L3), with the prescribed cycles' coordinate supports equal to their finite face representations. The finite-label requirement cannot be necessary in general when the boundary is empty.

Take the graph above and prescribe precisely the positive even-indexed rings. They extend by the sufficiency proof (the odd rings are omitted cofinally). The source's Lemma 2.2(c) represents each prescribed ring as the sum of the finitely many faces inside it; this finite representation is unique. The central triangular face belongs to every such representation. The required distinct prescribed indices would therefore all occur in its label, making that label infinite, contrary to finite labels. This does not refute the CDC extension itself.

A corrected criterion allows labels to be arbitrary subsets of an index set, not necessarily finite, while requiring: (i) every coordinate belongs to only finitely many face labels; (ii) adjacent-face symmetric differences have size 2; (iii) each boundary face (incident with an edge on only one bounded face) has label size 2; (iv) the prescribed coordinates have their prescribed finite supports. Necessity follows by choosing the finite facial representation of each member of an actual CDC, with separate coordinates even for repeated members. Sufficiency follows by taking the finite facial sum for each coordinate, ignoring empty sums; the adjacency and boundary conditions count exactly two occurrences of every edge. If there is a boundary face, its label is finite and finite symmetric differences propagate finiteness through the connected face adjacency graph. Hence the correction matters precisely in the absence of an anchoring finite label. It is an exact equivalence but not an effective characterization solving Problem 7.2 for all graphs.

## Formal verification

Companion source: [AnnularExtension.lean](../sims/AnnularExtension.lean), Git blob `bfb18dca7cd22014f0fcc618b5829d2b1e6d28f6`. Lean 4.36.0-rc2 kernel checks `AnnularExtension.omitted_rings_cofinal`, including the infinite propagation obstruction, for the explicit incidence model and residual assumptions weaker than the stated CDC hypotheses. The analytic plane embedding, passage from a CDC to residual assumptions, block gluing, and corrected face-label criterion are not claimed to be formalized. Only standard axioms occur in the checked declarations; no sorry/admit. The proof is an exact criterion for this particular graph, not for general infinite prescribed families. Independent review pending. No new complete original solution counted.
