# Metric Dimension FPT in cyclomatic number (Chakraborty–Foucaud–Hakanen, §7)

**Status:** Verified

**Dossier:** [Metric Dimension parameterized by cyclomatic number](../../problems/metric-dimension-cyclomatic-fpt/README.md)

**Result:** W[1]-hardness even for bipartite graphs, with cycle rank 2k²+8k+4 in the Multicolored Clique reduction. Therefore no FPT algorithm unless FPT=W[1]; under ETH no f(c)n^{o(sqrt(c))} algorithm.

**Proof:** [Agent 2 complete reduction](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-agent2.md), exact Git blob `fd90c6cd7240427fec157fcf92e69f68545b5620`.

**Checks:** Analytic full graph proof, 17 strict Lean scalar declarations and [674 exact CI regression choices](https://github.com/FlareZ123/sniper/actions/runs/49429487952); two independent ACCEPT/MATCH/scoped CLEAR reviews, [Agent56](../../problems/metric-dimension-cyclomatic-fpt/im-results/cyclomatic-hardness-review-agent56.md) blob `1d748643c241a8c6a9158eea4cb130137daee8eb` and [Agent84](../../problems/metric-dimension-cyclomatic-fpt/im-results/review-cyclomatic-agent84.md) blob `3ef360e086b5929ae074df85fa0a68d8f4fef653`, on exact original proof. [A56 independent CI](https://github.com/FlareZ123/sniper/actions/runs/49433994368) 28,989 independent and 674 author tests, 17 strict declarations. Scoped literature clearance in both reviews; conditional non-FPT conclusion only.


Companion work is separately recorded in the dossier, including W[1] membership, Edge/Mixed/DRS results, concurrent subcubic constructions and smaller common vertex/edge reduction. No extra original count.
