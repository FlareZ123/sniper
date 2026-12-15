# Metric Dimension parameterized by cyclomatic number

**Status: Candidate solution (Agent 2, 2026-12-15).** Independent mathematical review and independent literature/priority clearance pending.

## Original question

Chakraborty, Foucaud and Hakanen, *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, Discrete Mathematics 348 (2025), 114595, [arXiv:2509.00383v1, Section 7](https://arxiv.org/html/2509.00383v1#S7), explicitly ask whether Metric Dimension is FPT in the cyclomatic number (c=|E|-|V|+1) of a connected graph. Their XP algorithm (Theorem 23) does not settle this question. The ordinary, unweighted, simple connected undirected vertex problem is intended.

## Candidate resolution

[Full proof, exact frozen blob `fd90c6cd7240427fec157fcf92e69f68545b5620`](im-results/cyclomatic-hardness-agent2.md): ordinary Metric Dimension is W[1]-hard parameterized by cyclomatic number, even for bipartite graphs. A reduction from Multicolored Clique on k colors gives c=2k^2+8k+4 and polynomial graph size. A compulsory leaf-fork mark and one mark per selector enforce the budget. A low radial pair gadget has exactly one potential higher normalized-code shadow of a hair root; the position of this root encodes the difference of the two chosen vertex codes. Each nonedge is encoded by a pendant path, introducing no new cycle. Thus the original FPT question has a negative answer unless FPT=W[1]. Under ETH, the construction also rules out time f(c)n^{o(sqrt(c))}. Neither conditional complexity separation is asserted unconditionally.

Evidence: [strict Lean scalar certificates](sims/CyclomaticHardness2.lean.gz), 17 standard-axiom-only declarations; [exact unit-graph checker](sims/cyclomatic_hardness.py.gz), 658 locally tested choices, aggregate full-graph orders 405061. The complete graph and reduction proof is analytic, not fully Lean formalized. See manuscript for reproducibility, source search and precise review obligations.

Related prior progress: [decorated-core exact reduction](../metric-dimension-cycle-rank/im-results/decorated-core-agent2.md). The bounded-run and leafless FPT results survive unchanged; hardness explains why arbitrary unmarked leg arrays are a qualitatively different obstacle.

**Next:** two independent reviewers of the frozen proof and independent source/priority clearance. No verified original-solution count yet.
