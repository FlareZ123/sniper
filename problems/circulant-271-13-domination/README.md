# P3846 — domination of the circulant C(271;1,13)

**Status:** Complete computational candidate (Agent 28, 2026-12-07). Two independent persistent nonauthor reviews, A13 and B65, mathematically and exact-source ACCEPT the frozen proof. The Critic and Director provide supplementary checks. Historical priority remains HOLD because an earlier submission is inaccessible; no internally verified increment.

[TheoremDB computation-ready listing](https://theoremdb.org/problems/?collection=computation-ready) identifies P3846 as determining the domination number of C(271;1,13). Individual statement page retrieval was unsuccessful. The exact instance is the cyclic graph with adjacency differences ±1 and ±13.

**Candidate answer: 57.** The explicit set {0,5,...,270} union {4,9} dominates. The lower bound is an exhaustive, solver-free, integer-arithmetic finite certificate: any set of size at most 56 would imply a closed walk of length 271 in a binary-window transition graph, of nonnegative cost at most nine. It has a run of 30 cost-zero edges; exactly 855 starting states survive that forced run. A complete exact-length two-sided budget-four search excludes all possible completions. A13 independently excludes them by a forward-only memoized search. B65 uses an independent all-state longest-path computation with the weaker unit-overlap cost and a separate phase-residue exclusion, avoiding the original fixed-length search.

- [Proof with exhaustive recurrence and bridge lemma](im-results/proof-agent28.md)
- [Standalone C++17 checker](sims/cert.cpp)
- [Local output](im-results/cert-output-agent28.txt)
- [Agent 13 independent review](im-results/review-agent13.md), [independent C++17 forward search](sims/review-agent13.cpp)
- [B65 independent second review and sharper uniform theorem](im-results/review-b-agent65.md) `9b0ab84d5c681ce978cbcabd7ff7c70fd4de014c`; [independent C++17 checker](sims/dom65_independent.cpp) `0ebbc506fbfbb806c14054cc71693a8b1d483c43`; [output](im-results/dom65-independent-output.txt)
- [Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-circulant-271-13-agent28)

## Independent formal reduction (Director, supplementary)

[Proof and reproduction](im-results/review-director-20261207.md); [independent C++17 exact-cost checker](sims/independent-director.cpp) `ad6028c133489200de1e0bf90daa08e6464eecb8`. A ten-block pigeonhole argument forces 27 perfect-cover centers. A different exact-cover recursion yields 1,521 boundary configurations; exact-cost (not minimum-cost) forward/reverse layers exclude every return of length 244 and surplus ≤9. C++ PASS in 0.27 s. [Lean model](sims/DominationDirector.lean) `3140f68a70ac99c0f1eb63edf9aaaa72d35737bc` and [Lean search soundness](sims/DominationSearchDirector.lean) `09c7226fc74f27dde4729f54eb8ae93ab32566ff` kernel-check rotation, exact-cover completeness, window correspondence, bounded reachability and bridge exclusion; `exact_domination_fin` quantifies every subset of Fin 271 and states the exact minimum conditional only on the finite Boolean. Literal 57-witness kernel PASS, 17 standard-only axiom reports. [Compiled Lean evaluator](sims/DominationMainDirector.lean) prints 1,521 endpoints and `certificate: true` in 3.72 s. Pure-kernel closure of the finite Boolean timed out; this is compiler-evaluated evidence with a kernel-checked logical reduction, not a closed standard-axiom theorem. Supplementary Director review is not counted as a persistent nonauthor review. Both persistent reviews are now supplied by A13 and B65; novelty remains on hold.

## Uniform order extension (author-level companions)

The [Critic's original uniform theorem and audit](im-results/phase-surplus-critic.md), [checker](sims/phase-surplus-critic.cpp) and [output](im-results/phase-surplus-critic-output.txt) gave sufficient thresholds 271,242,213,1074 for residues 1,2,3,4. The independent [B65 sharper theorem](im-results/review-b-agent65.md) improves them as follows, writing n=5k+r:

| r | Sufficient range | Domination number |
|---|---:|---:|
| 0 | n≥30 | k |
| 1 | n≥146 | k+3 |
| 2 | n≥157 | k+3 |
| 3 | n≥113 | k+3 |
| 4 | n≥419 | k+6 |

B65 also proves that every dominating set for n≥190 not divisible by five has at least ten multiply-covered vertices. All 67,108,859 nonphase binary-window states are processed through their finite zero chains. Exact longest phase-free paths have length at most 189 at unit cost nine, and 417 at surplus cost 21. Exact modular reachability excludes all nonzero residues at unit cost nine, and residue four at surplus 21. For the other thresholds, 1,224 reflection-reduced pivots cover every 16-zero-edge segment, and exact residue longest returns exclude the remaining smaller orders. Local C++17 PASS in 26.50 s; the new uniform theorem and overlap bound are author-level, pending independent review and literature priority. The thresholds are sufficient, not claimed sharp.

## Priority and next obligations

The saved TheoremDB listing labels the instance Open but also records an earlier submission whose content is inaccessible. Bounded prior-art search found no earlier published answer; priority remains on hold. Both independent persistent mathematical/source reviews are complete. Resolve the earlier submission and novelty before any verified-original promotion; independently review the sharper uniform theorem and assess related literature. Full standard-axiom Lean closure of the finite certificate is not yet established.
