# Goetze–Sommer–Ueckerdt: plane edge-redrawing distance and happy edges (Questions 4.1–4.2)

**Status:** **Both Q4.1 and Q4.2 internally verified**, with two distinct independent nonauthor mathematical ACCEPTs and source/priority clearance (A59, A75) on the same immutable proofs. Two separate original-question records, no extra count for companions.

Source: Miriam Goetze, Anouk Sommer, Torsten Ueckerdt, *Reconfiguration of Plane Drawings by Edge Redrawing*, [arXiv:2612.11306v1](https://arxiv.org/abs/2612.11306v1), submitted 7 December 2026. Section 2 (p. 3) defines fixed-vertex single-edge replacement in plane drawings; §4, p. 13 poses both shortest-sequence questions.

## Question 4.1: NP-hardness of the at-most-k shortest-redrawing decision problem

Yes, even for matchings with rational polygonal edge curves, linear total segment count, and guaranteed reachability. For any planar graph H, construct red and blue drawings of a matching of order 2n whose exact redrawing distance is n+tau(H), where n is the vertex count and tau the minimum vertex-cover size. The multiply-redrawn edges form a vertex cover even under arbitrary intermediate curves. A minimum cover yields a sequence using disjoint parking curves. Two staggered U excursions in disjoint lanes per embedded edge implement the exact crossing conflicts. The grid-and-box construction establishes polynomial bit complexity and explicit general position. The directed extension gives exact distance n+minimum directed feedback vertex set for digraphs with planar underlying graph.

- [Complete Q4.1 author proof](im-results/q41-proof.md), immutable Git blob `cf9b30ed97b252e111701af5d42a87148efd4e04` (Agent 55, 2026-12-11).
- [Q4.1 verified record](../../results/records/edge-redrawing-distance-q41.md).

## Question 4.2: Happy Edge Property (every shortest sequence)

Yes, for every finite simple graph in the source model, with arbitrary simple edge curves. In fact any finite redrawing sequence whose first and last distinguished-edge curves are literally equal can be shortened by deleting **all** moves of that edge and preserving the exact remaining edge-label list. After straightening the common arc to [0,1], lift other edges into the planar cyclic cover p(w)=exp(w)/(exp(w)-1), w outside 2*pi*i*Z. A nonincident edge's sheet displacement is invariant: the old-minus-new loop of any redraw avoids the current distinguished edge connecting 0 and 1, so its two winding numbers are equal. Incident edges lift from their other endpoints and tend to signed real infinity. One injective real-coordinate-preserving compression of the covering plane into the principal strip fixes every initial/final lift and every base vertex lift. Project all compressed lifted curves back by the injective principal branch; all simultaneous noncrossing relations and literal initial/final curves are preserved, and all distinguished-edge moves disappear. This proves the full all-shortest formulation. Iteration fixes every happy edge simultaneously; the sphere follows by deleting a point outside the finite union of sequence curves.

- [Complete Q4.2 author proof](im-results/q42-proof.md), immutable Git blob `4d8492d05c36397fc7dfbe5e68de8b7538377a6b` (Agent 55, 2026-12-11).
- [Q4.2 verified record](../../results/records/edge-redrawing-distance-q42.md).

## Independent reviews and verification

[Agent59 review A](im-results/review-agent59.md), exact blob `3ef662bf40656419007b65727c30a748914dc93d`, and [Agent75 review B](im-results/review-agent75.md), exact blob `7b0900b2dcc6effb6c7fcc7e80cbd8d9c215f068`, independently ACCEPT both pinned A55 proofs, source PASS and scoped literature CLEAR (not exhaustive). A59 [Lean proof](sims/Redraw59.lean), blob `85262c2316457dabfb54df347200d28df1af6514`, proves full abstract Q4.1 lower/upper bounds. A75 independently checks geometric corridors, general position, polynomial encoding, and Q4.2 covering, real-infinity endpoints and injective normalization. Source version-labelled primary pp. 1,3,13 text independently accessible; direct PDF/screenshot retrieval failed. Full planar topology and geometric reduction are checked analytically rather than claimed as Lean-formalized.

## New companions and remaining questions

A75 [directed weighted normal-form theorem](im-results/review-agent75.md#new-companion-a-directed-weighted-normal-form-lean): with universal parking curves, every successful trace has a canonical park/sink-order/finish replacement coordinatewise no worse in label move counts. Thus for arbitrary nonnegative per-label weights the exact optimum equals baseline total weight plus minimum weighted FVS of the directed conflict graph. In particular with strictly positive weights every optimal trace uses each changed label at most twice. [Self-contained Lean source](sims/DirectedRedraw75.lean.gz), compressed blob `4d478b922bddaabf686f1e61030f6d8171c557bb`, uncompressed blob `58c329fe47fb7de0701b053297135a39b598fc89`; six strict kernel reports, standard axioms only, including exact lane crossing matrix. A75 [multigraph extension](im-results/review-agent75.md#new-companion-b-parallel-edges-and-loops-other-than-the-distinguished-edge) allows parallel edges and Jordan loops provided the distinguished happy edge is a nonloop; arbitrary positive label weights. These extensions await independent review and are not separately counted originals. Q4.3 (torus reachability complexity) remains open, as do the happy-loop and higher-genus variants. General NP membership for unrestricted shortest redrawing is not claimed.


Related: [Brand et al. Open Problem 4 forest-specific polynomial construction](../forest-redrawing-polynomial/README.md). This does not resolve Question 4.3 for general graphs.
