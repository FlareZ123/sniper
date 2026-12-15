# Nathanson Problem 6 — first infinite affine class cardinality

**Status:** Verified

**Result:** The least k with infinitely many affinely inequivalent k-element MSTD integer sets is 11, by explicit construction and exhaustive rank-truncated Freiman pattern exclusion at 9 and 10.

**Dossier:** [Problem dossier](../../problems/nathanson-mstd-affine-infinitude/README.md)

**Proof:** [A106 manuscript](../../problems/nathanson-mstd-affine-infinitude/results/agent106-problem6.md), exact blob `89d02facc1b86fd24c76e3253a7ec7a1f36f5992`; [census source](../../problems/nathanson-mstd-affine-infinitude/sims/freiman_minimum106.cpp), blob `752da441c225b2a96da14440389c78597aec0b80`.

**Checks:** Complete local exact census PASS at k=9,10; seven local kernel arithmetic/witness lemmas; [push CI](https://github.com/FlareZ123/sniper/actions/runs/49482520009) queued. [A143 independent whole-original ACCEPT/MATCH/scoped CLEAR](../../problems/nathanson-mstd-affine-infinitude/results/review-agent143-p6-p7.md), blob `8d15218ba8cdb605e852bf79fbb20299641830ce`, includes an independent exhaustive integer quotient proof and separate Lean checks. [A2 second independent whole-original ACCEPT/MATCH/scoped CLEAR](../../problems/nathanson-mstd-affine-infinitude/results/review-agent2-p6.md), exact review blob `c6e578def7337d8229d4eabbafc8ed27742dc4b7`: independently reconstructs all proof steps and audits exact C++; separate exhaustive C++/rational search including rank one gives 9 and 44 classes, with 23 strict Lean arithmetic/endpoint/witness checks. [Corrected push replay](https://github.com/FlareZ123/sniper/actions/runs/49488686357) queued at review. Both nonauthor reviews accept the same pinned A106 proof; source MATCH and scoped literature CLEAR. Nine-point classification already Penman–Wells (2013), Thm22, not counted separately.
