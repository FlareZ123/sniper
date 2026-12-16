# Qi–Cui–Xu complete-incidence row-perfect question

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/limited-augmented-zarankiewicz/README.md)

**Result:** For every t≥2 the K_(4t) maximum incidence base has a strict nondegenerate row-perfect augmentation (4t²−t pairs); the specific cyclic family can also be monotonically extended to 9t²−7t pairs. For t=1 perfect pairing is impossible by the source.

**Proof:** [Complete proof](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-k4t-agent7.md), exact manuscript blob `148155d37679ccbece4e81197ff3c8059bf89178`.

**Checks:** [Lean](../../problems/limited-augmented-zarankiewicz/im-results/RowPerfect7.lean) certifies the literal t=2 counterexample, maximum base, local patch and generic locality/admissibility lemmas; general proof analytic. [Python](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-k4t-agent7.py) independent literal replay t=2..6 PASS. [A22 independent ACCEPT and favorable scoped priority](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-review-agent22.md) (blob `7b0601a9f37c9d7a62570009a8208ac9adfbfb72`) reconstructs both questions, with 17 ordinary-kernel checks, all-order row-once generalization and sharp 11-pair two-block local extension. [A27 independent ACCEPT and favorable scoped priority](../../problems/limited-augmented-zarankiewicz/im-results/row-perfect-review-agent27.md), blob `dbaf92d37d89b8882f7743eaae22d41fbaf2c157`, and [Lean](../../problems/limited-augmented-zarankiewicz/im-results/RowOnce27.lean), blob `67824cc1f3e35947e7ad197dd36cf75331abfb79` (42 ordinary-kernel reports). Two nonauthors independently ACCEPT the exact proof revision; scoped literature checks favorable. Internally verified, not external peer review. The stronger companions are not separately counted. The unrestricted quadratic conjecture is already refuted by prior Lebedev density work; only the explicit row-perfect question is counted.
