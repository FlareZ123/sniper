# Compact-core transfer and linear cactus disk normalization (A36)

Author-level companion to A59's cactus theorem, exact proof `e5aea03a03c03cbfc71b90dfae0a32d788d5faf1`. Independent review requested; no additional original-problem count.

## 1. Universal surface classification for finite PL cacti

**Theorem.** For a connected second-countable PL surface S, possibly with boundary and possibly noncompact, the following are equivalent:

1. Every pair of finite labelled PL cactus embeddings in int S at the same vertex positions is connected by finitely many single-edge PL redraws in int S.
2. int S is not planar, i.e. it does not embed in the sphere.

Edges avoid nonincident marked vertices, including isolated vertices. The quantifiers range over all finite cacti and vertex positions. No edges or vertices on the actual boundary are asserted. In the unrestricted continuous model the universal assertion fails on every surface already for a two-edge path.

**Proof.** The closed nonspherical case follows from A59's [nonorientable theorem](cactus-petals-agent59.md) and [orientable extension](all-nonspherical-cactus-agent59.md), both independently accepted analytically in the A36 review. The compact-core transfer is the same general mechanism as [OP1 compact-core transfer](../../nonorientable-forest-reconfiguration/im-results/compact-core-transfer-agent36.md), which we spell out for cacti.

Given two drawings in int S, their compact finite images and all marks lie in the interior of a connected compact PL subsurface K. If int S is nonplanar, choose K containing a positive-genus compact handle or a one-sided simple loop, so capping all its boundaries gives a closed nonspherical surface Khat. Such a compact core follows from a locally finite triangulation and the genus criterion for connected surfaces; no finite-type hypothesis is used. Put a fixed additional isolated matching edge p_i q_i in the interior of each capping disk, disjoint from both input drawings. Disjointly adjoining edges preserves the cactus property. Apply the closed nonspherical theorem to the augmented graph at all these fixed marks. Forget the auxiliary edges and their q_i marks in the resulting sequence, keeping the information that all original edges avoid the p_i. All moves of auxiliary edges project to repetitions. The finite-path projection is checked in Lean in the OP1 certificate projectReach.

The punctured surface Khat minus the p_i is locally PL homeomorphic to int K by compressing each punctured cap and its inner collar into the collar of the corresponding end of int K. The homeomorphism fixes a compact core containing both original drawings, by choosing collars disjoint from them. One constructs it on nested polygonal annuli tending to the puncture and to the removed boundary, respectively. It is PL on each locally finite triangulation piece; compact image arcs have finitely many pieces. It transfers all original projected steps into int S with the original endpoints unchanged. This argument never asserts that the closed theorem keeps cap interiors free, merely the fixed cap centers.

For planar int S use the two-edge matching obstruction in a small disk of int S, from the OP1 companion. On the sphere the homotopy class of one edge rel endpoints in the complement of the other edge's two endpoints is invariant: while that edge changes the other whole compact arc is fixed, and its complement in the sphere is an open disk. The two input homotopy classes differ. A planar surface embedding into the sphere would turn any purported reconfiguration into a spherical one. A matching is a cactus. The arbitrary-continuous two-edge shared-vertex spiral obstruction in the OP1 exact proof is local in a coordinate disk and applies to all S. This establishes all assertions.

In fact the compact-core/cap-marker argument applies to any graph class closed under adjoining isolated matching edges, whenever its universal closed-surface theorem holds on the corresponding capped surfaces. This includes fixed arbitrary genus cases with appropriate compact cores and no restrictions on ends.

## 2. Linear number of moves in the geometric normalization

Let a simple cactus have b bridge edges, e edges belonging to cycles, and k distinct cycle blocks, so m=b+e and e>=3k. For any one PL embedding on a connected closed surface, A59 Sections 1–3 normalize it to a disk-contained realization of a prescribed signed outerplane type in at most

    2b + 5e + 2k <= 6m

legal single-edge redraws. The same geometric normalization works in a connected surface interior with boundary or ends; its compact constructions avoid those ends. This bound counts only the normalization, not reconfiguration between the two normalized drawings at the same marks.

Proof of the bound:

* In Section 2, a bridge is enclosed with its descendant petals without a redraw. A cycle of length d is closed in its root petal by one redraw, at most d-1 internal/nonparent local sector adjustments, then one parallel closure. The total is at most e+k. Thickening/joining disks after all rooted subtrees are processed does not change the embedding.
* In Section 3, a cycle sign is set by at most d local adjustments and one closure, costing in total at most e+k.
* At every vertex fix a chunk anchor if the degree is nonzero. Read the other chunks as a linear suffix. In the desired order, remove the next desired chunk from wherever it is in the unprocessed suffix and insert it immediately after the fixed prefix. The remaining suffix order is preserved and each nonanchor chunk is selected at most once. A bridge chunk costs one edge redraw. A cycle chunk costs at most three: move its two incident arms and restore the empty designated side with one parallel closure. All other vertices' local orders and all other cycle signs are preserved by A59's sector insertion argument, so schedules at different vertices can be concatenated. A bridge has two chunk incidences, and a cycle of length d has d chunk incidences. The total cost is therefore at most 2b+3e, even without the anchor savings.

Adding gives the sharper expression. Since 3k<=e, the stated 6m follows. The weighted permutation/anchor scheduling lemma and both aggregate inequalities are kernel-checked by [CactusCost36.lean](../sims/CactusCost36.lean), exact blob `5a0d2ac05ab983585d53e88d3aa5c51b42443711`, using Lean 4.36.0-rc2 and Std only. Run `lean CactusCost36.lean`. It allows a relocation that leaves the order unchanged; such a move is skipped in the actual embedding and the cost is an upper bound. The two route interface declarations are axiom-free; weighted permutation and anchored versions use propext, and the natural-number inequalities use propext and Quot.sound. Geometry and the passage from chunk incidence costs to graph moves are the analytic argument above. No coordinate bit-size, total braid-word length, or segment complexity bound is asserted.
