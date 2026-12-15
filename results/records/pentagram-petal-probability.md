# MO 470132 — Random pentagram petal-area probability

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/pentagram-petal-probability/README.md)
**Result:** The proposed equality to one half is false: the probability is strictly less than one half by a deterministic whole-domain interval certificate.
**Proof:** [Exact proof revision](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md)
**Checks:** A62 and A106 independently ACCEPT the exact proof and C++ source pins, original statement MATCH and scoped priority CLEAR ([A62 review](../../problems/pentagram-petal-probability/im-results/independent-review-agent62.md), [A106 review](../../problems/pentagram-petal-probability/im-results/independent-review-agent106.md)). Fresh [author CI](https://github.com/FlareZ123/sniper/actions/runs/49449304722) SUCCESS, exact log upper 576449202868863716/2^60. Separate A106 r-first/sixth-order local computation encloses p in [576347166901100645,576449201222947656]/2^60; 12 Lean arithmetic reports and kernel replay pass locally. [A106 push CI](https://github.com/FlareZ123/sniper/actions/runs/49456473656) queued at promotion. The real-analysis and IEEE proof is not fully Lean-formalized; no duplicate count.
