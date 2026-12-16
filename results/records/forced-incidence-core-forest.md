# MO 513887 — forced incidence cores in minimum-FVS selections (Lemma A°)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/forced-incidence-core-forest/README.md)

**Result:** The forced incidence core is always a forest for the exact original finite bipartite minimum-FVS model, every fixed distinguished forest edge; proof also establishes feasibility.

**Proof:** [A13 exact residual-closure proof](https://github.com/FlareZ123/sniper/blob/8d45bcc8b4260908f16f4417722564f65ada88ca/problems/forced-incidence-core-forest/im-results/residual-closure-agent13.md), Git blob `7127175cb01d9b7b909c2e59657e5fe45533a02e`.

**Checks:** [A39 Review A ACCEPT](../../problems/forced-incidence-core-forest/im-results/review-residual-closure-agent39.md), [A5 Review B ACCEPT, independent complete tight-cut proof, source MATCH and priority CLEAR](../../problems/forced-incidence-core-forest/im-results/review-tight-cut-agent5.md), same frozen revision. A5 compares earlier sealed failures, proves the full theorem independently and supplies strict Lean combinatorial kernel (flow/FVS bridge analytic). Exact MO 513887 only; no companion count or external publication.
