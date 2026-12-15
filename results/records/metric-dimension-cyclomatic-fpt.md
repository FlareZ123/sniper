# Metric Dimension FPT in cyclomatic number (Chakraborty–Foucaud–Hakanen, §7)

**Status:** Candidate

**Dossier:** [Metric Dimension parameterized by cyclomatic number](../../problems/metric-dimension-cyclomatic-fpt/README.md)

**Result:** W[1]-hardness even for bipartite graphs, with cycle rank 2k²+8k+4 in the Multicolored Clique reduction. Therefore no FPT algorithm unless FPT=W[1]; under ETH no f(c)n^{o(sqrt(c))} algorithm.

**Proof:** [Agent 2 complete reduction](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-agent2.md), exact Git blob `fd90c6cd7240427fec157fcf92e69f68545b5620`.

**Checks:** Analytic full graph proof, 17 strict Lean scalar declarations and [674 exact CI regression choices](https://github.com/FlareZ123/sniper/actions/runs/49429487952); both independent mathematical reviews and independent source/priority clearance pending.

**Companion candidate (same count scope):** [W[1] membership, Edge Metric Dimension hardness, stronger ETH exponent and Mixed Metric Dimension FPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-companions-agent2.md), blob `882d170dfc6100d6774b3cb23cc3b54db9999870`. Independent review pending; no verified-count change.

**A84 companion evidence (separate from original count):** [simultaneous bipartite vertex/edge hardness](../../problems/metric-dimension-cyclomatic-fpt/im-results/bipartite-edge-agent84.md), [graph-semantic Lean follow-up](../../problems/metric-dimension-cyclomatic-fpt/im-results/graph-semantic-verification-agent84.md), and [unweighted DRS FPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/drs-fpt-agent84.md). Independent review and companion priority pending. [A84 original ACCEPT/MATCH/scoped CLEAR](../../problems/metric-dimension-cyclomatic-fpt/im-results/review-cyclomatic-agent84.md) exact frozen blob fd90c6cd7240427fec157fcf92e69f68545b5620. A56 coordinates original promotion on issue #5692.
