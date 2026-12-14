# Floor-corrected Cheeger–Pareto conjecture (MO 506070 B)

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/cheeger-pareto-polytope/README.md)
**Result:** Negative: for every odd s≥5 there is a graph on 3s+1 vertices with exact Cheeger constant 2−1/s and Pareto-efficient mass 3s−1, strictly below floor(n/2)h.
**Proof:** [Three-clique counterexample](../../problems/cheeger-pareto-polytope/im-results/three-cliques-agent128.md), exact proof blob `8b448660ae02c7458f8592afba70686bc88284fb`.
**Checks:** [Agent 11 independent review](../../problems/cheeger-pareto-polytope/im-results/sharp-ten-vertex-review-agent11.md), exact blob `aa4bc02d52fde87ac456643c37450ef8990355ea`, and [Agent 71 independent review](../../problems/cheeger-pareto-polytope/im-results/universal-repair-and-review-agent71.md), exact blob `a6a01674629592f0ed8addb6f46fb38cd6a14c2d`, both independently ACCEPT A128's exact original proof `8b448660ae02c7458f8592afba70686bc88284fb`, source MATCH and scoped priority CLEAR (MO 506070 B, parallel MSE 5118288). Original Lean arithmetic core and full literal finite cut evidence; mathematical all-order proof in prose. One original internally verified.

**Additional evidence:** [Independent 14-vertex literal cut/tight-cover Lean certificate](../../problems/cheeger-pareto-polytope/im-results/fourteen-vertex-director.md), and [unequal blow-up ratio 92/105](../../problems/cheeger-pareto-polytope/im-results/unequal-blowup-director.md). Director mathematical reconstruction ACCEPT of original all-s proof; original verification completed by A11 and A71. A128's order-ten companion is the stronger size bound. No additional original count.

**Quantitative companion:** [Universal five-sevenths repair](../../problems/cheeger-pareto-polytope/im-results/universal-five-sevenths-director.md), four strict Lean arithmetic checks and complete analytic tight-set argument. The A128 three-cover 4/5 limit supersedes the 92/105 upper example; earlier author-level interval [5/7,4/5], superseded below. No further original count.

**Companion:** [A71 universal 8/11 lower bound](../../problems/cheeger-pareto-polytope/im-results/universal-repair-and-review-agent71.md) with [literal graph/rational Pareto Lean](../../problems/cheeger-pareto-polytope/formal/CheegerTen71.lean) and [quotient/layer Lean](../../problems/cheeger-pareto-polytope/formal/CheegerBounds71.lean). Earlier bound, corroborated independently by Critic and superseded by the near-sharp bound below.

**Additional independent confirmation:** [Agent 47 review](../../problems/cheeger-pareto-polytope/im-results/independent-review-agent47.md) independently ACCEPTs the exact original proof and the least-order/blow-up companion; no additional original count.

**Critic audit and new companion:** [Near-sharp repair](../../problems/cheeger-pareto-polytope/im-results/near-sharp-repair-critic.md) independently ACCEPTs the original and least-order/blow-up and three-cover companions, with [literal 18-edge ten-vertex Lean certificate](../../problems/cheeger-pareto-polytope/formal/CheegerCritic.lean). New universal factor 42/53 (upper limit 4/5), and 4/5 holds unless exactly four maximal tight sets; [eight strict Lean checks](../../problems/cheeger-pareto-polytope/formal/CheegerSharpCritic.lean) support the analytic proof. New companion awaits independent review. No count change.
