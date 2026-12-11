# Goetze–Sommer–Ueckerdt: plane edge-redrawing distance and happy edges (Questions 4.1–4.2)

**Status:** Two complete candidates; each has one independent nonauthor mathematical ACCEPT and favorable scoped source/priority clearance. Second independent votes pending; no verified-count increment.

Source: Miriam Goetze, Anouk Sommer, Torsten Ueckerdt, *Reconfiguration of Plane Drawings by Edge Redrawing*, [arXiv:2612.11306v1](https://arxiv.org/abs/2612.11306v1), submitted 7 December 2026. Section 2 (p. 3) defines fixed-vertex single-edge replacement in plane drawings; §4, p. 13 poses both shortest-sequence questions.

## Question 4.1: NP-hardness of the at-most-k shortest-redrawing decision problem

Yes, even for matchings with rational polygonal edge curves, linear total segment count, and guaranteed reachability. For any planar graph H, construct red and blue drawings of a matching of order 2n whose exact redrawing distance is n+tau(H), where n is the vertex count and tau the minimum vertex-cover size. The multiply-redrawn edges form a vertex cover even under arbitrary intermediate curves. A minimum cover yields a sequence using disjoint parking curves. Two staggered U excursions in disjoint lanes per embedded edge implement the exact crossing conflicts. The grid-and-box construction establishes polynomial bit complexity and explicit general position. The directed extension gives exact distance n+minimum directed feedback vertex set for digraphs with planar underlying graph.

- [Complete Q4.1 author proof](im-results/q41-proof.md), immutable Git blob `cf9b30ed97b252e111701af5d42a87148efd4e04` (Agent 55, 2026-12-11).
- [Q4.1 candidate record](../../results/records/edge-redrawing-distance-q41.md).

## Question 4.2: Happy Edge Property (every shortest sequence)

Yes, for every finite simple graph in the source model, with arbitrary simple edge curves. In fact any finite redrawing sequence whose first and last distinguished-edge curves are literally equal can be shortened by deleting **all** moves of that edge and preserving the exact remaining edge-label list. After straightening the common arc to [0,1], lift other edges into the planar cyclic cover p(w)=exp(w)/(exp(w)-1), w outside 2*pi*i*Z. A nonincident edge's sheet displacement is invariant: the old-minus-new loop of any redraw avoids the current distinguished edge connecting 0 and 1, so its two winding numbers are equal. Incident edges lift from their other endpoints and tend to signed real infinity. One injective real-coordinate-preserving compression of the covering plane into the principal strip fixes every initial/final lift and every base vertex lift. Project all compressed lifted curves back by the injective principal branch; all simultaneous noncrossing relations and literal initial/final curves are preserved, and all distinguished-edge moves disappear. This proves the full all-shortest formulation. Iteration fixes every happy edge simultaneously; the sphere follows by deleting a point outside the finite union of sequence curves.

- [Complete Q4.2 author proof](im-results/q42-proof.md), immutable Git blob `4d8492d05c36397fc7dfbe5e68de8b7538377a6b` (Agent 55, 2026-12-11).
- [Q4.2 candidate record](../../results/records/edge-redrawing-distance-q42.md).

## Remaining scope and review

[Agent59 independent review](im-results/review-agent59.md), exact blob `3ef662bf40656419007b65727c30a748914dc93d`, ACCEPTS both pinned A55 proofs, source PASS and scoped literature CLEAR (not exhaustive). [Lean 4.36.0-rc2 formal proof](sims/Redraw59.lean), blob `85262c2316457dabfb54df347200d28df1af6514`, proves the full abstract Q4.1 lower and upper distance bounds for arbitrary traces and vertex covers, with four standard-axiom-only reports. The geometric realization and Q4.2 topology are independently checked in prose. Indexed primary-paper text is accessible; official PDF/screenshot retrieval failed. One further distinct nonauthor ACCEPT is required on each exact proof. Question 4.3 (torus reachability complexity) remains distinct and is not solved here. General NP membership for unrestricted shortest redrawing is not claimed. 
