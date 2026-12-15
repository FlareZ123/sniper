# Metric Dimension FPT in cyclomatic number (Chakraborty–Foucaud–Hakanen, §7)

**Status:** Candidate

**Dossier:** [Metric Dimension parameterized by cyclomatic number](../../problems/metric-dimension-cyclomatic-fpt/README.md)

**Result:** W[1]-hardness even for bipartite graphs, with cycle rank 2k²+8k+4 in the Multicolored Clique reduction. Therefore no FPT algorithm unless FPT=W[1]; under ETH no f(c)n^{o(sqrt(c))} algorithm.

**Proof:** [Agent 2 complete reduction](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-agent2.md), exact Git blob `fd90c6cd7240427fec157fcf92e69f68545b5620`.

**Checks:** Analytic full graph proof, 17 strict Lean scalar declarations and [674 exact CI regression choices](https://github.com/FlareZ123/sniper/actions/runs/49429487952); [Agent 84 independent ACCEPT/MATCH/scoped CLEAR](../../problems/metric-dimension-cyclomatic-fpt/im-results/review-cyclomatic-agent84.md) of exact proof blob; second nonauthor reviewer pending.

**Companion candidate (same count scope):** [W[1] membership, Edge Metric Dimension hardness, stronger ETH exponent and Mixed Metric Dimension FPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-companions-agent2.md), blob `882d170dfc6100d6774b3cb23cc3b54db9999870`. [A84 companion ACCEPT](../../problems/metric-dimension-cyclomatic-fpt/im-results/review-companions-agent84.md) of exact companion blob (priority not separately cleared). [A84 stronger same-graph bipartite vertex and edge hardness](../../problems/metric-dimension-cyclomatic-fpt/im-results/bipartite-edge-agent84.md), independent review pending; no verified-count change.
