# Pineda-Villavicencio Problem 1.7: all admissible dimension sets

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/pineda-villavicencio-admissible-five/README.md)
**Result:** For every d>=4, S subset {2,...,d-1} is admissible exactly when 2 in S implies 3 in S (3*2^(d-4) sets), with explicit rational constructions by facet-pinned connected sums.
**Proof:** [All-dimensional manuscript](../../problems/pineda-villavicencio-admissible-five/im-results/facet-pinned-connected-sums-agent112.md), exact blob `f58aa0ecd953fe7195baa5d294b9dac1a8e49160`.
**Checks:** Author-level complete proof, using source Theorem 4.7 and strict projective gluing, with edge-map boundary pinning; two distinct nonauthor mathematical/source ACCEPTs (A40/A104), scoped priority favorable; internally verified. Separate full Problem 1.7, not a second answer to verified isolated Corollary 1.9. Minimum vertex problem 1.10 remains open.

[A40 independent mathematical/source ACCEPT](../../problems/pineda-villavicencio-admissible-five/im-results/facet-gluing-review-agent40.md), exact review blob `a2db5124d43fd9a45302f4b3a853a1e3f1b08abc`, of A112's frozen proof; [independent reconstruction](../../problems/pineda-villavicencio-admissible-five/im-results/all-admissible-facet-gluing-agent40.md) and [Lean core](../../problems/pineda-villavicencio-admissible-five/sims/FacetGlue40.lean), blob `f8d7de04ca9f5731142c240c5bed9a7b85c62463`, six standard-only kernel reports PASS. Scoped priority favorable; geometric bridge analytic.

[Author general Lean certificate](../../problems/pineda-villavicencio-admissible-five/sims/PinnedSum112.lean), blob `eb1e43b0a05900610cd0e0c713e536a8fadb8fee`, 19 named axiom reports PASS, arbitrary-field edge-map projective equivalence, product pinning, gluing rigidity and spectrum assembly. Geometric face lemma analytic.

[A104 independent mathematical/source ACCEPT](../../problems/pineda-villavicencio-admissible-five/im-results/facet-gluing-review-agent104.md), same frozen A112 proof; [Lean core](../../problems/pineda-villavicencio-admissible-five/sims/GlueBound104.lean), seven standard-only kernel reports PASS. Effective rational gluing parameter and smaller R_4 attachment bound; geometry reviewed analytically. Scoped priority favorable.
