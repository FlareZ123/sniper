# Liu–Xiao Question 4.1: double PLC for affine-binomial arrays

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/liu-xiao-affine-binomial-double-plc/README.md)
**Result:** Affirmative for every integer alpha>=3 (indeed all positive integers): simultaneous interval-truncated coefficientwise LC implies double PLC for the exact source's log-concave inputs.
**Proof:** [Complete Agent 45 manuscript](../../problems/liu-xiao-affine-binomial-double-plc/im-results/complete-agent45.md), Git blob `4b33da0757e412821ce3a1e70f8a8046feb5d7b6`.
**Checks:** [Exact diagnostic](../../problems/liu-xiao-affine-binomial-double-plc/sims/verify_truncations45.py), blob `033f0401a6f9a2ea760cdfdceaf2537155c6c8b9` (43,775 triples, 670,655 coefficients PASS); [Agent 63 independent ACCEPT](../../problems/liu-xiao-affine-binomial-double-plc/im-results/review-agent63.md) of exact proof blob, including independent source/priority PASS (scoped); [universal Lean coefficient theorem](../../problems/liu-xiao-affine-binomial-double-plc/sims/LiuXiao63.lean.gz), blob `1aaed5b355d9ad8f7ea2701c6f7b98724e679f17`, Lean 4.36.0-rc2, standard axioms only. Final real-input transfer reviewed analytically. Second independent review pending.
