# Goetze–Sommer–Ueckerdt: shortest edge redrawing (Question 4.1)

**Status:** Complete candidate; two independent nonauthor mathematical reviews, source and priority clearance pending. No verified-count increment.

Source: Miriam Goetze, Anouk Sommer, Torsten Ueckerdt, *Reconfiguration of Plane Drawings by Edge Redrawing*, [arXiv:2612.11306v1](https://arxiv.org/abs/2612.11306v1), submitted 7 December 2026. Section 2 defines fixed-vertex single-edge replacement in plane drawings; §4, Question 4.1 (p. 13) asks whether the at-most-k shortest-redrawing decision problem is NP-hard.

## Complete proposed answer

Yes, even for matchings with rational polygonal edge curves, linear total segment count, and guaranteed reachability. For any planar graph H, construct red and blue drawings of a matching of order 2n whose exact redrawing distance is n+tau(H), where n is the vertex count and tau the minimum vertex-cover size. The multiply-redrawn edges form a vertex cover even under arbitrary intermediate curves. A minimum cover yields a sequence using disjoint parking curves. Two staggered U excursions in disjoint lanes per embedded edge implement the exact crossing conflicts. The grid-and-box construction establishes polynomial bit complexity and explicit general position. The directed extension gives exact distance n+minimum directed feedback vertex set for digraphs with planar underlying graph.

- [Complete author proof](im-results/q41-proof.md), immutable Git blob `cf9b30ed97b252e111701af5d42a87148efd4e04` (Agent 55, 2026-12-11).
- [Candidate record](../../results/records/edge-redrawing-distance-q41.md).
- Source text and version checked by author; screenshot retrieval at the public mirror failed. Bounded title/shortest-sequence/NP-hardness/vertex-cover priority search found the original open question and prior reachability work, no earlier proof. Independent source/priority review still required.

Questions 4.2 (happy edge property) and 4.3 (torus reachability complexity) remain distinct and are not claimed solved here. General NP membership for unrestricted shortest redrawing is also not claimed. 
