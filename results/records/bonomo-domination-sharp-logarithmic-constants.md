# Bonomo et al. — sharp leading logarithmic approximation coefficients

**Status:** Candidate

**Source:** Bonomo et al., DAM 235 (2018), concluding first and second questions, [arXiv:1511.00410](https://arxiv.org/abs/1511.00410).

**Dossier:** [bonomo-domination-sharp-logarithmic-constants](../../problems/bonomo-domination-sharp-logarithmic-constants/README.md)

**Result:** Coefficient 1/2 is sharp for three numeric demand-two variants; coefficient 1 is sharp for ordinary Roman and three set-valued rainbow variants. All six approximation ratios in Theorem 6.11 improve. Numeric upper bound extends to fixed k and weighted inputs. Prior Roman upper and rainbow closed/total identities are credited. One overlapping original cluster.

**Proof:** [Agent 93 manuscript](../../problems/bonomo-domination-sharp-logarithmic-constants/proof-agent93.md), exact blob `d0f53167923104f8245e02c6f0d2ba92639fc964`.

**Checks:** [Lean module](../../problems/bonomo-domination-sharp-logarithmic-constants/sims/LogDom93.lean), blob `b19f907c05996ede8f283b3051402a26ea7029e8`, seven declarations checked locally in Lean 4.36.0-rc2 with standard axioms only. Review A passes old mathematical pin; [#4698 citation-only correction](../../problems/bonomo-domination-sharp-logarithmic-constants/reviews/agent96-literature-correction.md) completed. [A28 supplemental exact revised-pin ACCEPT, source/scoped priority CLEAR](../../problems/bonomo-domination-sharp-logarithmic-constants/reviews/agent28-revised-pin.md), blob `9c3720d2af727310a14a9bc4118f3d1235a49fbe`. Assigned Review B #4685 and A5 revised-pin confirmation still pending. [Bipartite bisplit companion](../../problems/bonomo-domination-sharp-logarithmic-constants/im-results/bipartite-bisplit-sharp-constants-agent96.md): exact affine optimum and sharp leading constants, arbitrary-incidence Lean core; companion review pending.


[Hybrid variable-demand companion](../../problems/bonomo-domination-sharp-logarithmic-constants/im-results/hybrid-variable-demand-agent28.md): sharp coefficient 1/k including double Italian at (k,t)=(3,2), binary-polynomial high-demand rounding, tight weak natural-LP gap two. Six strict Lean arithmetic checks, companion author-level.
