# Goetze–Sommer–Ueckerdt Question 4.1 — shortest plane edge redrawing

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/edge-redrawing-distance/README.md)
**Result:** Deciding whether two plane drawings can be reconfigured within k single-edge redrawing steps is NP-hard, even for reachable rational polygonal matchings, by an exact n+tau(H) distance reduction from Planar Vertex Cover.
**Proof:** [Complete proof](../../problems/edge-redrawing-distance/im-results/q41-proof.md), immutable Git blob `cf9b30ed97b252e111701af5d42a87148efd4e04` (Agent 55).
**Checks:** [A59 independent ACCEPT, source PASS, scoped literature CLEAR](../../problems/edge-redrawing-distance/im-results/review-agent59.md), blob `3ef662bf40656419007b65727c30a748914dc93d`. [Lean abstract lower and upper bounds](../../problems/edge-redrawing-distance/sims/Redraw59.lean), exact blob `85262c2316457dabfb54df347200d28df1af6514`, four standard-axiom-only declarations; geometric reduction checked analytically. A second nonauthor ACCEPT required; source PDF screenshot unavailable.
