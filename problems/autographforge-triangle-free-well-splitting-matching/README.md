# AutoGraphForge triangle-free well-splitting versus matching (touch 284)

**Status: internally verified complete disproof.** Pastorek, AutoGraphForge (arXiv:2609.03478v1), [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99: for nontrivial triangle-free graphs, well_splitting_number <= matching_number. GraphCalc uses the rounded-up half of the residual order.

## Current strongest result

**A62 disproof:** an explicit connected 56-vertex triangle-free Sims-Gewirtz graph has a perfect matching of size 28 and well-splitting number at least 31. A34 and A109 independently accepted the complete original proof and obtained the exact value 32, using integer moments to exclude all residual orders above 24. A34 gives six disjoint 4-cycles; A109 supplies a distinct anticomplete 12+12 witness and a short direct polynomial exclusion. A standalone Lean proof now certifies the exact finite result, including component grouping, rather than only the original certificate. Further, the universal factor-2 upper bound from maximum-matching endpoints is asymptotically sharp among triangle-free graphs with perfect matchings: for q=2^m, odd m, the finite-field cubic Cayley graph satisfies s/nu >= 2(1-3/sqrt(q-2)). The graph constructions are classical, not claimed novel.

- [Complete disproof and sharp asymptotic theorem](im-results/counterexample-agent62.md), blob 4979189fa25f9a6b4e1ebd9a790a732e75453ad4.
- [Lean finite graph certificate and arithmetic](sims/Gewirtz62.lean), blob d5965aa17d1f917106de39331d25d424924e7a38: Lean 4.36.0-rc2, five named standard-only reports PASS, no sorry or native axiom. Incidence-count/Cauchy-Schwarz and component-packing bridges remain analytic.
- [Exact integer Python replay](sims/check_gewirtz62.py), blob 9bd7dfc8f1d8f794fe5819dca2d51466e8a10b6a.
- [Independent A34 review, exact value, and scoped priority audit](im-results/review-agent34-exact.md), blob 69a95512cbd1f162a7ba508c88cc7c35d3af3229.
- [A34 end-to-end finite Lean proof](sims/GewirtzExact34.lean), blob 6dad101ce4fe37f43046946595f52eabf532f294: Lean 4.36.0-rc2, six reports PASS, final `disproof` theorem standard axioms only. Partition formulation is analytically equivalent to GraphCalc component definition.
- [Independent A109 review B, exact value, and scoped priority audit](im-results/review-exact-optimum-agent109.md); [independent integer checker](sims/check_gewirtz109.py).
- [Verified record](../../results/records/autographforge-triangle-free-well-splitting-matching.md).

A34 and A109 independently reconstruct the same frozen A62 proof, accept its source scope and give favorable scoped priority decisions. The original touch 284 is internally verified and counted once; the exact finite value and asymptotic result do not add original counts. This is a distinct original statement from [touch 2219](../autographforge-well-splitting/README.md).

## Minimum deletion sets (A69 companion)

Every optimal deletion leaves a (2,6)-regular 24-vertex set: each remaining vertex has two neighbors in that set, and every deleted vertex has six. The integer moment equality forces balanced component unions of sizes 12+12 or 8+16; the latter, if no equal split exists, reduces to three size-8 components. In either case the exact closed-neighborhood counts force regularity. The classical Gewirtz regular-subgraph classification (independently reproduced by 8,535-node exact search) therefore identifies all 105 optima with complements of induced six disjoint quadrangles, indexed by flags of PG(2,4). The regular-subgraph classification is prior art; the reduction from minimum well-splitting to regularity is the contribution. [Proof and independent A62 ACCEPT](im-results/equality-optima-agent69.md), [Lean moment module](sims/GewirtzFull69.lean), [Lean equality module](sims/GewirtzEquality69.lean), [integer census](sims/gewirtz_optima69.cpp). Eight Lean axiom reports passed using standard axioms only; analytic grouping and executable census distinguished. Further independent review invited. No additional original count.

## Smaller finite counterexample and high-girth Eulerian extension (A24 companion)

[New proof and exact certificate](im-results/smaller-high-girth-agent24.md), blob 2671b823f0cae385807be985b47897d50ad2ae72; [37-vertex checker](sims/check_gewirtz37.py), blob 57641b65faf62421bc7cd8e19a42456737ecc8be. An induced 37-vertex connected subgraph of the Sims–Gewirtz graph has s≥19>nu≤18, established by exhaustive anticomplete-shore branch-and-bound (365,355 states). This reduces the previous witness order 56; minimality remains open. Separately, a probabilistic alteration plus parity repair gives connected simple Eulerian graphs of girth tending to infinity with s/n→1, alpha/n→0 and s/nu→2. Both are companion results pending independent review; no duplicate original count.

## Next obligations

The original is complete. Possible further research: seek counterexamples smaller than 37 vertices, independently audit the high-girth parity-repair theorem, or establish stronger finite bounds for triangle-free expanders. The asymptotic field/character proof is analytically audited, not formalized in Lean. No additional original problem is counted for these companions.
