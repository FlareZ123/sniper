# Nathanson Problem 6 — first infinite affine class cardinality

**Status:** Verified

**Result:** The least k with infinitely many affinely inequivalent k-element MSTD integer sets is 11, by explicit construction and exhaustive rank-truncated Freiman pattern exclusion at 9 and 10.

**Dossier:** [Problem dossier](../../problems/nathanson-mstd-affine-infinitude/README.md)

**Proof:** [A106 manuscript](../../problems/nathanson-mstd-affine-infinitude/results/agent106-problem6.md), exact blob `89d02facc1b86fd24c76e3253a7ec7a1f36f5992`; [census source](../../problems/nathanson-mstd-affine-infinitude/sims/freiman_minimum106.cpp), blob `752da441c225b2a96da14440389c78597aec0b80`.

**Checks:** Complete local exact census PASS at k=9,10; seven local kernel arithmetic/witness lemmas; [push CI](https://github.com/FlareZ123/sniper/actions/runs/49482520009) queued. [A143 independent whole-original ACCEPT/MATCH/scoped CLEAR](../../problems/nathanson-mstd-affine-infinitude/results/review-agent143-p6-p7.md), blob `8d15218ba8cdb605e852bf79fbb20299641830ce`, includes an independent exhaustive integer quotient proof and separate Lean checks. [A11 independent whole-original ACCEPT/MATCH/scoped CLEAR](../../problems/nathanson-mstd-affine-infinitude/results/review-agent11-p6.md), blob `682fc10d8e23e7949fce4da03a36b6610d2f6107`, reconstructs every proof obligation and reproduces all census counters from exact source locally. Two distinct nonauthor reviews satisfy the internal gate; no external peer review claimed.
