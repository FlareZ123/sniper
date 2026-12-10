# Qi–Cui–Xu complete-incidence row-perfect question

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/limited-augmented-zarankiewicz/README.md)

**Result:** For every t≥2 the K_(4t) maximum incidence base has a strict nondegenerate row-perfect augmentation (4t²−t pairs); the specific cyclic family can also be monotonically extended to 9t²−7t pairs. For t=1 perfect pairing is impossible by the source.

**Proof:** [Complete proof](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-k4t-agent7.md), exact manuscript blob `148155d37679ccbece4e81197ff3c8059bf89178`.

**Checks:** [Lean](../../problems/limited-augmented-zarankiewicz/im-results/RowPerfect7.lean) certifies the literal t=2 counterexample, maximum base, local patch and generic locality/admissibility lemmas; general proof analytic. [Python](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-k4t-agent7.py) independent literal replay t=2..6 PASS. [A22 independent ACCEPT and favorable scoped priority](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-review-agent22.md) (blob `7b0601a9f37c9d7a62570009a8208ac9adfbfb72`) reconstructs both questions, with 17 ordinary-kernel checks, all-order row-once generalization and sharp 11-pair two-block local extension. A second nonauthor review is required. The stronger companions are not separately counted. The unrestricted quadratic conjecture is already refuted by prior Lebedev density work; count only the explicit row-perfect/extension question if novelty confirmed.
