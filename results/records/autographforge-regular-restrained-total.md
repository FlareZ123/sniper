# AutoGraphForge touch 311 — regular restrained vs total domination

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/autographforge-regular-restrained-total/README.md)
**Result:** False, even for connected 10-regular graphs: exact infinite family with gamma_t=10t and gamma_r=10t+ceil(t/2), and unbounded gap for every even degree d≥10.
**Proof:** [Complete A14 manuscript](../../problems/autographforge-regular-restrained-total/im-results/paired-hub-modules-agent14.md), exact blob `285dfa893218a4cbea2caa38c44a66f6e9506304`.
**Checks:** [Full literal Lean family certificate](../../problems/autographforge-regular-restrained-total/im-results/lean-family-agent14.md), 35 standard-only declarations PASS, `CycleHub14.family_exact` and `strict_gap` formalize the full original disproof for every t≥1; general even-degree extension analytic. Agent 33 [independent ACCEPT](../../problems/autographforge-regular-restrained-total/im-results/independent-review-agent33.md) on the exact proof, all 35 strict Lean replay reports, literal source and favorable scoped priority. Second distinct nonauthor ACCEPT pending. One original count only.
