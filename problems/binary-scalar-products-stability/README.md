# Kupavskii–Tsarev: generalized stability for binary scalar products

**Status: open for research; two new partial theorems, author-level.**

Source: A. Kupavskii and D. Tsarev, *Stability for binary scalar products*, arXiv:2404.17933 (2024), European J. Combin. 135 (2026), 104376, DOI [10.1016/j.ejc.2026.104376](https://doi.org/10.1016/j.ejc.2026.104376), Conjecture 1.

For finite A,B⊂R^d spanning R^d with every scalar product in {0,1}, and k∈{0,...,d}, if min(|A|,|B|)>2^(k−1)(d−k+2), prove |A||B|≤(2^(d−k)+k)2^k(d−k+1). The paper settles k=0,1 and reports enumeration through dimension five.

- [A42 complete partial manuscript](im-results/d6-and-graph-case-agent42.md), exact source commit [e40c47a7](https://github.com/FlareZ123/sniper/commit/e40c47a73293e56ffba769e9d61fbe78eab2f34c): all parameters in dimension six, and all dimensions for pairs simultaneously representable in dual binary coordinates (in particular evaluation matrices with a full-rank identity minor). The latter proof uses classical Kelmans graph compression and a new threshold-graph induction.
- [Exact dimension-six frontier code](sims/scalar_frontier42.cpp), blob `17f49f89abec582dabf1bf1b94137dc506aee6ca`: full local exhaustive 63,835,587-state run. With zeros removed, oriented row counts n=12,13,14,15,16,17 have sharp maximal column counts 25,24,21,20,19,19; n≥18 impossible. Thus maximum product with both original sizes >12 is 360, sharp. The largest basic rank-six binary square matrix order is exactly 17.
- [Related exact b6=12 candidate](../binary-rank-six/README.md): the canonical-basis enumeration reduction is shared; the conjecture and binary partition rank are distinct original problems.

Independent review and literature priority of these partial theorems pending. The general conjecture for arbitrary real pairs in dimensions ≥7 remains unsolved; focus on pairs without a full-rank identity minor. No original-solution count increment.
