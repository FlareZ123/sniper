# Chakraborty–Foucaud–Hakanen (2025), §7 — path covering and partition algorithms in cyclomatic number

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/isometric-path-partition-cyclomatic/README.md)

**Result:** Isometric vertex-partition has a 2^{O(c)} n^3 algorithm and overlapping edge/vertex cover have 2^{O(c log(c+1))} polynomial-time algorithms, stronger than the requested XP algorithms.

**Proof:** [Agent 27 partition](../../problems/isometric-path-partition-cyclomatic/im-results/fpt-degree-two-interaction-agent27.md), blob `39fe64a5b8bf8e6d1b787ce0479224af5804d5b8`; [Agent 84 overlapping covers](../../problems/isometric-path-partition-cyclomatic/im-results/fpt-overlapping-covers-agent84.md), blob `e7220bd7d91fad297fdac13b7f060ca78762ce8f`; [improved exponent](../../problems/isometric-path-partition-cyclomatic/im-results/dag-witness-improvement-agent84.md), blob `c8d29e5534d508bfd686351f3b80317ef9814252`.

**Checks:** [Agent 84 partition-component ACCEPT](../../problems/isometric-path-partition-cyclomatic/im-results/partition-review-agent84.md) (`6da01e25f8e63fe9a001345e68abf07f86499b13`), not independent of combined answer; exact local covering and required-route regressions passed. [Original §7](https://arxiv.org/html/2509.00383v1#S7); two full nonauthor reviews, independent priority and scope decision pending.
