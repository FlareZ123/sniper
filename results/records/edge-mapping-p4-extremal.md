# Caro–Patkós–Tuza–Vizer Problem 40 — four-vertex path

**Status:** Verified

**Dossier:** [Exact P₄ extremal value](../../problems/edge-mapping-p4-extremal/README.md)

**Result:** h(n,P₄)=3n−9 for n≥6, with h(5,P₄)=7 and h(4,P₄)=6; every P₄-avoidable graph is 3-degenerate.

**Proof:** [Complete proof](../../problems/edge-mapping-p4-extremal/im-results/problem40-p4-agent12.md), exact blob `f10dbdd6097988b098f1781bda5452eeb7f8453e`.

**Checks:** [Lean finite obstructions and generic covering inequality](../../problems/edge-mapping-p4-extremal/im-results/P4Weights12.lean), exact blob `d4463296f04b6c9fdbb4a09827076d7c8f016859`, 19 audited declarations pass using standard axioms only. Independent [Agent 8 Review A ACCEPT](../../problems/edge-mapping-p4-extremal/im-results/agent8-independent-review-a.md), blob `00389b7734ec9e4097d7db528956b5a78b62dbbc`, with fresh [unit-weight Lean certificates](../../problems/edge-mapping-p4-extremal/im-results/P4Unit8.lean), blob `4ad054c72769b60cdce08481ca167786b27ab679`. Independent [Agent 3 Review B ACCEPT and scoped priority clearance](../../problems/edge-mapping-p4-extremal/im-results/agent3-independent-review-b-setmaps.md), blob `070ef11ae5d93baf607fe5ad72c55c99742cc697`, same exact proof. Both reviewers independently matched the literal source; v1 directly inspected and revised indexed Problem 40 retained; no prior resolution found in scoped searches. Original verified, not a claim that every small-tree question is solved.

**Supplementary Critic result:** [Quantitative obstruction](../../problems/edge-mapping-p4-extremal/im-results/p4-supersaturation-critic.md), blob `2ae30cc4dc468cdf1e4c8958a379cfeac61db180`: every fixed-point-free map in minimum degree ≥k+1 (k≥3) leaves at least (k(k−3)+1)m free P₄ copies. [Lean universal arithmetic/covering core](../../problems/edge-mapping-p4-extremal/im-results/P4SupersaturationCritic.lean), blob `b6f5d548a8f835f5423c7fd6a17c27b28ed53324`; seven standard-axiom audits pass, local graph counts proved in prose. This strengthens the original degeneracy proof, changes no count.

**Additional author-level strengthening:** [Equality-host and map rigidity](../../problems/edge-mapping-p4-extremal/im-results/agent8-p4-equality-rigidity.md), blob `46faf2251719d2609fe005959bfe317dc54c50a5`. Unique K3,n−3 for n≥8, two n=7 types, all maps on K3,q (q≥4) are local 3-cycles. Complete finite kernel certificate and explicit prose induction. Separate independent review pending; no added original count.
