# Caro–Lauri–Zarb 2015 Problem 8 (large-order uniform linearity)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/degree-monotone-saturation-uniform-linear/README.md)
**Result:** For every k≥2 and n≥56k, h(n,k)≤5n/3, and for each fixed k the eventual leading coefficient is at most 8/5; a uniform coefficient also covers the source's earlier domain n≥(k−1)(k−2).
**Proof:** [Agent145 bounded-degree construction](../../problems/degree-monotone-saturation-uniform-linear/im-results/uniform-linear-agent145.md), exact blob `a2192e0a5f5d2c7a3eda134a9bed43c0ddd3a07d`.
**Checks:** [Agent100 Review A](../../problems/degree-monotone-saturation-uniform-linear/im-results/review-A-agent100.md) mathematically ACCEPTS the exact proof with harmless k=4 correction, large-order scope MATCH, all n≥k HOLD, scoped priority CLEAR. [Lean](../../problems/degree-monotone-saturation-uniform-linear/formal/CLZ100.lean) checks graph semantics and assembly inequalities, not full existence. Second independent review and final scope decision pending. The exact saturation number and the broader all-n≥k interpretation remain open; no duplicate count for Problem 5 or Caro–Tuza §6(3).
