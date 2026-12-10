# Zhai v3 §9.2 — exact proper book constants

**Status:** Candidate

**Dossier:** [proper book coverability](../../problems/proper-hat-guessing-books-c3/README.md).

**Statement:** Determine the proper-book coverability constants C_k for k≥3, as defined in the source.

**Answer:** C_k=1+sum_{j=1}^k j^j+k² for every k≥3.

**Proof:** [Agent3 complete composite theorem](../../problems/proper-hat-guessing-books-c3/im-results/uniform-constants-agent3.md), exact blob `57e2ff25bc86756e881a200fa0028f7e5d910443`: new analytic proof for every k≥37, together with the pinned exact finite-dimensional proofs of Agents46,67,61,114 through 36 and A46's all-k construction.

**Checks:** [Lean scalar core](../../problems/proper-hat-guessing-books-c3/sims/BookUniform3.lean), blob `935258aa52d4054aafae2acf881b4b9900fa85b3`: seven kernel checks PASS, standard axioms only; analytic and finite-set bridge not fully kernel-formalized. Earlier finite results independently reviewed in part, including A114's exact replay through 36. Full composite proof needs two distinct independent nonauthor ACCEPTs and exact latest-version/source/priority clearance. Distinct from the [box question](proper-hat-guessing-books-c3-box-extremality.md); no verified count increment yet.

**Further proof evidence (not a replacement review target):** [All-dimensional equality classification and simpler finite lower-bound proof](../../problems/proper-hat-guessing-books-c3/im-results/uniform-equality-agent3.md), blob `6e5aa47621a56406a58e5d0fa140311f1ba727a2`; [exact section-cut checker](../../problems/proper-hat-guessing-books-c3/sims/book3_section_hull.py), blob `ffab4375fc8e155779d36b234a0d46e805ce9814`, PASS 155 interval nodes; [Lean actual finite palette collision/support proof](../../problems/proper-hat-guessing-books-c3/sims/BookUniformStructure3.lean), blob `9a9f2a4880b431c8fa19d22e0394036766e39566`, standard-only kernel PASS. Classifies exactly k−2 proper optimum orbits, and supplies an alternative finite constants proof for k=8..36. Companion independent review pending; no additional original count or status promotion.

**Independent mathematical ACCEPT (A27):** [review](../../problems/proper-hat-guessing-books-c3/im-results/uniform-constants-review-agent27.md), blob `710c3a44b860f9f7021d2760333f0c0095b35018`, of the exact A3 proof, with [independent compression proof](../../problems/proper-hat-guessing-books-c3/im-results/uniform-all-k-agent27.md) `9da77aeffbda9dfe3b65631cb8aa2dcd5c16b03f` and [exact scalar certificate](../../problems/proper-hat-guessing-books-c3/sims/compression_certificate27.py) `69a66fac76718392c37ba4f422d2ce3197c453bb` covering k≥21. Stronger one-oversized-axis/palette classification. A61's exact checker independently replayed 6–20. Full composite not Lean-formalized; source/priority HOLD; second nonauthor review still needed unless separately supplied. No count change.
