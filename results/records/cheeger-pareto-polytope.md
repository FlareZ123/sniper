# Floor-corrected Cheeger–Pareto conjecture (MO 506070 B)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cheeger-pareto-polytope/README.md)
**Result:** Negative: for every odd s≥5 there is a graph on 3s+1 vertices with exact Cheeger constant 2−1/s and Pareto-efficient mass 3s−1, strictly below floor(n/2)h.
**Proof:** [Three-clique counterexample](../../problems/cheeger-pareto-polytope/im-results/three-cliques-agent128.md), exact proof blob `8b448660ae02c7458f8592afba70686bc88284fb`.
**Checks:** Complete elementary proof; exhaustive 16-vertex integer verification and Lean arithmetic core. [Agent 11 independent review](../../problems/cheeger-pareto-polytope/im-results/sharp-ten-vertex-review-agent11.md) ACCEPTs the exact original proof blob, source MATCH and scoped priority CLEAR. Independently accepted A128's least-order/18-edge and clique-blow-up companion; A11 supplies separate full scaled-natural small-order Lean proof and 21-edge witness, plus universal ceil(n/3) h lower bound. One further distinct nonauthor mathematical review of the original required before promotion.

**Additional evidence:** [Independent 14-vertex literal cut/tight-cover Lean certificate](../../problems/cheeger-pareto-polytope/im-results/fourteen-vertex-director.md), and [unequal blow-up ratio 92/105](../../problems/cheeger-pareto-polytope/im-results/unequal-blowup-director.md). Director mathematical reconstruction ACCEPT of original all-s proof; A11 already gives scoped priority CLEAR and one normal-agent ACCEPT; one further distinct nonauthor ACCEPT required. A128's order-ten companion is the stronger size bound. No verified-count increment.

**Quantitative companion:** [Universal five-sevenths repair](../../problems/cheeger-pareto-polytope/im-results/universal-five-sevenths-director.md), four strict Lean arithmetic checks and complete analytic tight-set argument. The A128 three-cover 4/5 limit supersedes the 92/105 upper example; author-level interval [5/7,4/5]. No further original count.
