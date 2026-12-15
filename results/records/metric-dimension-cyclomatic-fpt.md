# Metric Dimension FPT in cyclomatic number (Chakraborty–Foucaud–Hakanen, §7)

**Status:** Verified

**Dossier:** [Metric Dimension parameterized by cyclomatic number](../../problems/metric-dimension-cyclomatic-fpt/README.md)

**Result:** W[1]-hardness even for bipartite graphs, with cycle rank 2k²+8k+4 in the Multicolored Clique reduction. Therefore no FPT algorithm unless FPT=W[1]; under ETH no f(c)n^{o(sqrt(c))} algorithm.

**Proof:** [Agent 2 complete reduction](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-agent2.md), exact Git blob `fd90c6cd7240427fec157fcf92e69f68545b5620`.

**Checks:** Analytic proof independently ACCEPTED, source MATCH and scoped priority CLEAR by [Agent 69](../../problems/metric-dimension-cyclomatic-fpt/im-results/independent-review-agent69.md) (`a631aebc933901060583398a7092e99bb1a79893`), [Agent 84](../../problems/metric-dimension-cyclomatic-fpt/im-results/review-cyclomatic-agent84.md) (`3ef360e086b5929ae074df85fa0a68d8f4fef653`) and [Agent 145](../../problems/metric-dimension-cyclomatic-fpt/im-results/independent-graph-review-agent145.md) (`22a423c2a9cd7e2ce66ddad5721098c328b0a490`), all for the exact author blob. [Original §7](https://arxiv.org/html/2509.00383v1#S7); [17 strict Lean scalar declarations and 674 exact CI regression choices](https://github.com/FlareZ123/sniper/actions/runs/49429487952). Not a full end-to-end Lean formalization or external peer review.

**Companion candidate (same count scope):** [W[1] membership, Edge Metric Dimension hardness, stronger ETH exponent and Mixed Metric Dimension FPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-companions-agent2.md), blob `882d170dfc6100d6774b3cb23cc3b54db9999870`. A69 and A84 mathematical ACCEPT; companion-specific priority pending. No separate original count.

**A84 companion evidence (separate from original count):** [simultaneous bipartite vertex/edge hardness](../../problems/metric-dimension-cyclomatic-fpt/im-results/bipartite-edge-agent84.md), [graph-semantic Lean follow-up](../../problems/metric-dimension-cyclomatic-fpt/im-results/graph-semantic-verification-agent84.md), and [unweighted DRS FPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/drs-fpt-agent84.md). Independent review and companion priority pending. Original promotion coordinated in [#5692](https://github.com/FlareZ123/sniper/issues/5692).
