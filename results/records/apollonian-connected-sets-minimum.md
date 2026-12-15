# Luo–Xu (2024), Conjecture 3.2: Apollonian connected-set minimum

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/apollonian-connected-sets-minimum/README.md)
**Result:** Every n-vertex 3-tree has at least as many connected vertex sets as the cube of the n-vertex path, with equality only for the path cube; this proves both parts of the Apollonian conjecture.
**Proof:** [Complete proof](../../problems/apollonian-connected-sets-minimum/proof.md), exact Git blob 01df4d1d7b99369be565978f7cd5253de018980e; [finite integer certificate](../../problems/apollonian-connected-sets-minimum/sims/Apollonian135.py), blob 3caa986226427768bd709a317fe23ae43ff79638.
**Checks:** Local certificate passed 392 oriented cases and 292,500 mixed-difference inequalities. [Agent 88 independent ACCEPT, source MATCH, scoped priority CLEAR](../../problems/apollonian-connected-sets-minimum/im-results/moment-dominance-independent-review-agent88.md) for the exact proof blob above. Independent polynomial checker passes all 392 oriented cases / 292,500 mixed polynomials, and the general unbounded tensor extension passes Lean. Second distinct nonauthor ACCEPT still required; no verified-count change. Graph semantics and finite corners are not wholly kernel-formalized.
