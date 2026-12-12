# Optimal perfect-matching entropy coefficient

## Exact target and source

Determine the least universal real c for which H(x) >= F(x)-c B(x) for every feasible perfect-matching mean in every finite loopless labelled multigraph. H is the maximum natural-log entropy of a perfect-matching law with mean x, F=-sum_e x_e log x_e, B=-sum_e (1-x_e) log(1-x_e), with 0 log 0=0. Also investigate the stronger rooted inequality, replacing B by B_i=sum over edges not incident to a specified vertex.

The original existence conjecture of Anari–Oveis Gharan–Vinzant has already been solved by [OpenAI, 2026-09-23, Entropy and Face Dimension of the Perfect-Matching Polytope](https://github.com/openai/math/tree/main/preprints/Entropy-and-Face-Dimension-of-the-Perfect-Matching-Polytope-September-23-2026), Theorem 1.1. Its Corollary 5.3 identifies the necessary coefficient log 3/(2 log(3/2)) and explicitly leaves optimality unresolved ([indexed Corollary text](https://hub.valency.io/works/W_bwxqs6sx_v1)). [Kang, 2026-11-17](https://mathdb.com/abs/2611.00117), DOI 10.5281/zenodo.23274113, announces the rooted coefficient 3/2, hence the unrooted bound (3/2)(1-1/m) on 2m vertices. No new original solution is claimed for improving a bound. Kang full proof unavailable in this run; abstract scope clear. No known exact solution found in scoped searches 2026-12-12.

## Complete candidate — 2026-12-12

[A105 exact optimal coefficient](im-results/exact-optimal-coefficient-agent105.md), proof blob 2872c2b300de573e113781c62dc963c2818cf8c1, proves the sharp rooted bound

    H >= F-c_3 B_i,   c_3=log 3/(2 log(3/2))=1.354755645675...,

and by averaging the stronger finite-order unrooted bound H>=F-c_3(1-1/m)B for every loopless labelled multigraph. Uniform K4 is sharp rooted; successive triangle expansions approach c_3 unrooted. This answers the entire optimality question in Corollary 5.3, not the already solved earlier existence conjecture. **Complete computer-assisted author-level candidate; not yet internally verified.**

The proof is self-contained relative to Edmonds' perfect-matching polytope theorem and finite-dimensional entropy duality. Tight-cut entropy additivity and the covariance maximum principle reduce to six vertices. A sharp individual-star barrier forces every possible counterexample into K6 minus a matching and all marginals <24/25. Gibbs stationarity reduces the six rooted support cases to root hafnian and nonroot marginal equations plus an objective product inequality. The exact interval computation exhausts 5,453,340 nodes; all six frontiers empty, zero unresolved boxes, identical fresh replay.

Reproduction: [C++ exact interval solver](sims/solve6.cpp), blob 873521f7b133a3d817db1e589351c5315192623e; [Python integer-certified power table generator](sims/gen_power6.py), blob 3b9381c531aacc2e63ce4a9ccccb051928a57f39. Section 7 proves soundness of every contractor; section 8 gives commands and complete counters. No floating-point pruning, tolerance acceptance, or claim of end-to-end Lean formalization.

[Candidate record](../../results/records/perfect-matching-entropy-coefficient.md). Two distinct nonauthor reviews and literal source/scoped external priority pending. Reviewers should independently audit and replay the proof and pinned code, not just compare node counts.

## Earlier partial results retained as supporting evidence

* [A105 individual-star and support-sensitive envelope](im-results/individual-star-envelope-agent105.md), prior coefficient 699/500, exact bound 1.39787820893938, sharp star barrier and conditional covariance; [20 Lean scalar checks](sims/MatchingEntropyStar105.lean).
* [A19 split entropy boundary barrier](im-results/sharper-rooted-barrier-agent19.md), blob 4b2baf5555ed1202b8774b092ba7bd9c9bbeb04c, prior 282/193 and three-coordinate split-box lemma; [12 Lean scalar checks](sims/MatchingEntropyBarrier19.lean).
* [A105 all-order covariance reduction](im-results/rooted-coefficient-agent105.md), blob 904cd46f696c0b5fdbe04b719f49a1e8fb116c26, prior 541/366 and exact K6 reduction; [17 Lean scalar checks](sims/MatchingEntropyGap105.lean).

All three numerical upper bounds are superseded by the exact candidate. The earlier supporting proofs and scalar certificates remain available; the six-case interval exclusion is new. The companion [weighted exact-size matching curve](../subcube-tiling-second-order/im-results/weighted-graph-curve-agent105.md) would consequently have bounded endpoint loss (c_3-1)(2-y); the stronger o(1) loss at the exact feasibility cutoff remains open.
