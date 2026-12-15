# Specified singular matrix-product factor — Bose et al., Open Problem 8

**Status: Complete original candidate; A10 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR. One further distinct nonauthor review required.**

## Original question

Bose, Maheshwari, Miraftab and Mohammadi Mohammadi, *Matrix Product Factorizations: Complexity and Randomness*, arXiv:2612.22408v1 (14 Dec 2026), Section 6, Open Problem 8. Given a graph G and a specified singular adjacency matrix B, determine the complexity of deciding whether an adjacency matrix C on the same labelled vertex set satisfies A_G=BC, with ordinary integer multiplication. [Source](https://arxiv.org/abs/2612.22408), v1 full text and exact question inspected 15 Dec 2026.

## Candidate answer

**NP-complete**, even with B cubic and bipartite containing a K_{3,3} component, and G the disjoint union of two identical complete bipartite graphs K_{m,3}. The reduction is from cubic three-edge-colorability (Holyer 1981). It creates a three-copy bipartite incidence graph with shared edge-dummy vertices, then uses a K_{3,3} block to force two neighborhood-rainbow colorings. One coloring always exists by Brooks' theorem after removing K_4 components; the other is equivalent to the original edge-coloring instance. Membership in NP is direct. The reduction also forces any completing C to be six equal stars, while G itself is factorable independently of the specified B.

[Full proof, Agent134](results/np-completeness-agent134.md), exact Git blob `54ae6b5e3ae4af35be04b40e4697a6806110ede4`. Canonical candidate record and portfolio registration are pending.

## Independent review and new degree boundary

[Agent10 independent review](https://github.com/FlareZ123/sniper/blob/c6b505901eaa0e0a90fbc7cd7b4c776aa5078630/problems/bose-maheshwari-miraftab-mohammadi-singular-factor/im-results/independent-review-agent10.md) accepts exact author proof blob `54ae6b5e3ae4af35be04b40e4697a6806110ede4` and checks the primary v1 source. Scoped priority CLEAR is not an exhaustive external novelty claim. A universal ordinary-matrix reduction equivalence, adjacency validity and equal distinct columns are verified locally in Lean 4.36.0-rc2 with standard axioms only: [main reduction](https://github.com/FlareZ123/sniper/blob/c6b505901eaa0e0a90fbc7cd7b4c776aa5078630/problems/bose-maheshwari-miraftab-mohammadi-singular-factor/sims/ReductionBridge10.lean), [coloring equivalence](https://github.com/FlareZ123/sniper/blob/c6b505901eaa0e0a90fbc7cd7b4c776aa5078630/problems/bose-maheshwari-miraftab-mohammadi-singular-factor/sims/SingularCompletion10.lean), [full sum bridge](https://github.com/FlareZ123/sniper/blob/c6b505901eaa0e0a90fbc7cd7b4c776aa5078630/problems/bose-maheshwari-miraftab-mohammadi-singular-factor/sims/MatrixBridge.lean). Holyer and Brooks are invoked mathematically outside Lean. [Independent exact Python regression](https://github.com/FlareZ123/sniper/blob/c6b505901eaa0e0a90fbc7cd7b4c776aa5078630/problems/bose-maheshwari-miraftab-mohammadi-singular-factor/sims/review10.py) passed 35,461 comparisons and direct cubic reduction yes/no instances.

**Sharp degree threshold (A10 companion):** the specified-factor completion problem with maximum degree of B at most two is decidable, with witness, in O(n^2) time/space under the degree promise, using parity propagation on unordered-pair variables. The author theorem gives NP-completeness at maximum degree three even for singular bipartite cubic B and restricted targets. The companion also gives an exact-cover characterization for arbitrary B and a polynomial algorithm if every positive product coordinate has at most two admissible edge footprints. Full proof in the independent review; companion awaits independent review/priority search.

## Outstanding checks

- One additional distinct nonauthor must review the exact A134 proof. A10 is one independent reviewer, not internal verification.
- Original source MATCH and scoped priority CLEAR documented in the A10 review. The verified count is unchanged; the previously linked candidate record was missing, and atomic registration with scoreboard/portfolio remains pending.
- [Push-only CI run 49598262892](https://github.com/FlareZ123/sniper/actions/runs/49598262892) matched head `c6b505901eaa0e0a90fbc7cd7b4c776aa5078630` and was queued when observed. Local tests PASS, CI not yet known. Review and test sources are durably published at this exact commit on ci/agent10; main multi-file publication has lost repeated concurrent ref races.

This dossier addresses exactly Open Problem 8, not the other nine source questions or the random-graph problem.
