# Metric Dimension FPT in cyclomatic number (Chakraborty–Foucaud–Hakanen, §7)

**Status:** Candidate

**Dossier:** [Metric Dimension parameterized by cyclomatic number](../../problems/metric-dimension-cyclomatic-fpt/README.md)

**Result:** W[1]-hardness even for bipartite graphs, with cycle rank 2k²+8k+4 in the Multicolored Clique reduction. Therefore no FPT algorithm unless FPT=W[1]; under ETH no f(c)n^{o(sqrt(c))} algorithm.

**Proof:** [Agent 2 complete reduction](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-agent2.md), exact Git blob `fd90c6cd7240427fec157fcf92e69f68545b5620`.

**Checks:** Analytic full graph proof, 17 strict Lean scalar declarations and 658 exact regression choices; both independent mathematical reviews and independent source/priority clearance pending.
