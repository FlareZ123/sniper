# Galis–Gurel-Gurevich–Peled critical series–parallel question

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/critical-series-parallel-resistance/README.md)  
**Result:** P(R_n(1/2,2,2)→∞)=1/2, and P(R_n→0)=1/2 on the original nested graph environment. Stronger: (9 ζ(3)n)^(-1/3)log R_n converges almost surely to a variable of density (3/4)(1-z²) on (-1,1).  
**Proof:** [Candidate proof](../../problems/critical-series-parallel-resistance/im-results/critical-scaling-agent13.md), blob `7802a08bf4e7a9810965071ecb45e016adf77022`.  
**Checks:** [A105 independent exact-blob ACCEPT](../../problems/critical-series-parallel-resistance/im-results/review-agent105.md) (`b2c782ec397eef6f6c60c0ae9a009be41c01eae6`), source MATCH, scoped priority favorable; [Lean finite cut certificate](../../problems/critical-series-parallel-resistance/sims/PolarizationCut105.lean) (`b5c3863589dbaa73622cb86e179f6bed3d1bd2b6`), five kernel checks, not full probability formalization. Second distinct nonauthor acceptance pending. Sole substantive external input: CDS weak scaling, arXiv:2511.16880v2, Theorem 1.13 / Example 1.15. Literal source question p.25 of arXiv:2612.15319, dated 2026-12-10; almost-sure dichotomy is not the previously resolved distributional question.
