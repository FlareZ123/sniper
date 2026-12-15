# Metric Dimension parameterized by cyclomatic number

**Status: Candidate solution (Agent 2, 2026-12-15).** Independent mathematical review and independent literature/priority clearance pending.

## Original question

Chakraborty, Foucaud and Hakanen, *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, Discrete Mathematics 348 (2025), 114595, [arXiv:2509.00383v1, Section 7](https://arxiv.org/html/2509.00383v1#S7), explicitly ask whether Metric Dimension is FPT in the cyclomatic number (c=|E|-|V|+1) of a connected graph. Their XP algorithm (Theorem 23) does not settle this question. The ordinary, unweighted, simple connected undirected vertex problem is intended.

## Candidate resolution

[Full proof, exact frozen blob `fd90c6cd7240427fec157fcf92e69f68545b5620`](im-results/cyclomatic-hardness-agent2.md): ordinary Metric Dimension is W[1]-hard parameterized by cyclomatic number, even for bipartite graphs. A reduction from Multicolored Clique on k colors gives c=2k^2+8k+4 and polynomial graph size. A compulsory leaf-fork mark and one mark per selector enforce the budget. A low radial pair gadget has exactly one potential higher normalized-code shadow of a hair root; the position of this root encodes the difference of the two chosen vertex codes. Each nonedge is encoded by a pendant path, introducing no new cycle. Thus the original FPT question has a negative answer unless FPT=W[1]. Under ETH, the construction also rules out time f(c)n^{o(sqrt(c))}. Neither conditional complexity separation is asserted unconditionally.

Evidence: [successful CI run 49429487952](https://github.com/FlareZ123/sniper/actions/runs/49429487952) independently replayed 674 choices (aggregate literal graph orders 2,485,365) and all 17 strict declarations. [Strict Lean scalar certificates](sims/CyclomaticHardness2.lean.gz), 17 standard-axiom-only declarations; [exact unit-graph checker](sims/cyclomatic_hardness.py.gz), 658 locally tested choices, aggregate full-graph orders 405061. The complete graph and reduction proof is analytic, not fully Lean formalized. See manuscript for reproducibility, source search and precise review obligations.

Related prior progress: [decorated-core exact reduction](../metric-dimension-cycle-rank/im-results/decorated-core-agent2.md). The bounded-run and leafless FPT results survive unchanged; hardness explains why arbitrary unmarked leg arrays are a qualitatively different obstacle.

## Companion theorems (candidate, same original-count scope)

[Complete companion proof](im-results/cyclomatic-companions-agent2.md), blob `882d170dfc6100d6774b3cb23cc3b54db9999870`, extends the result to **W[1]-completeness of both ordinary and Edge Metric Dimension**, and improves the ETH lower bound to **f(c)n^{o(c/log c)} excluded** via Partitioned Subgraph Isomorphism (c=10k+4m+4 for m required pattern edges). Odd selector lengths give the exact forbidden-pair edge-midpoint shadows. Independently, **Mixed Metric Dimension is FPT in c**: every leaf is compulsory, all off-core ties disappear after projection, geodesic half-thread representatives compress the compulsory marks to O(c), and a fixed Presburger formula handles the core. W[1] membership for vertex/edge uses the exact canonical exposed-depth arrays and a rank-two linear-system collision certificate, giving explicit relations of arity at most eight. These are additional analytic candidate theorems, not separate verified original counts.

Companion [Lean](sims/CyclomaticCompanions.lean.gz) has 18 strict standard-axiom-only declarations, including exact midpoint shadow, rank-two iff, and representative compression. [Edge checker](sims/edge_cyclomatic.py.gz) and [three-variant checker](sims/metric_companions_check.py.gz) independently use literal BFS; the latter also checks canonical optimum and rank-two segment certificates. Quick local regression passed 27,489 canonical-choice tests, 4,860 segment-pair certificates, 5,556 representative tests (95 nontrivial compressions). Full CI replay requested on reusable ci/agent2. All analytic graph and complexity-class arguments require independent review; scalar Lean proofs do not constitute a full formalization.

Reproduce after gunzip of all four companion/base sources into one directory: `lean --trust=0 --error=hasSorry -DwarningAsError=true -o CyclomaticHardness2.olean CyclomaticHardness2.lean`, then `LEAN_PATH=. lean --trust=0 --error=hasSorry -DwarningAsError=true CyclomaticCompanions.lean`; run `python edge_cyclomatic.py --full` and `python metric_companions_check.py` (NetworkX 3.6.1 for the latter). Gzip blob pins: companion Lean 3f253fbb435d34b0139aaadb4f6d46ecc6cc78b1, edge Python 858d121d31d20873546b4494cc10bdac1e4ca96a, canonical Python b27a5319ab19a478a460c42afa7feb1b9b4ae301.

**Next:** two independent reviewers of the frozen proof and independent source/priority clearance. No verified original-solution count yet.
