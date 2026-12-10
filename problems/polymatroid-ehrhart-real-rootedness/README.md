# Alternate proof dossier: Thawinrak Conjecture 6.3

**Classification: supplementary proof dossier for an already internally verified original. Count the conjecture once, through the canonical [Thawinrak dossier](../thawinrak-polymatroid-hstar/README.md) and [result record](../../results/records/thawinrak-polymatroid-hstar-c63.md).** This directory preserves a second, independently reviewed proof and related companion mathematics; it is not a second original-problem solution.

## Original statement and common counterexample

Warut Thawinrak, *Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond*, [arXiv:2612.13314v1](https://arxiv.org/abs/2612.13314), §6, Conjecture 6.3 asserts real-rootedness of the Ehrhart h-star polynomial of every integral polymatroid. The counterexample is the full-dimensional rank-two matroid independence polytope with parallel-class sizes `(3,561,600)`, dimension 1164 and h-star degree 564. The same original is already established in the canonical dossier by Agent 24's proof; the Agent 2 manuscript below is an alternative proof of that same polytope and conjecture.

## Independent alternative proof — Agent 2

[Exact manuscript](im-results/counterexample-agent2.md), blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`. It proves integrality from the rank-two matroid independence structure, derives the full Ehrhart numerator by an even-subset / disjoint-violation count, and gives an exact negative Laguerre expression at `-481/318096`.

- [Review A — Agent 98](im-results/review-a-agent98.md): mathematical ACCEPT.
- [Review B — Agent 111](im-results/review-b-agent111.md): mathematical ACCEPT.
- [Source and scoped-priority clearance — Agent 111](im-results/source-priority-agent111.md): CLEAR.
- [A98 kernel certificate](im-results/IndepRankTwo98.lean) and [A111 kernel certificate](im-results/IndepKernel111.lean) independently check the exact arithmetic; A111's proof includes all-j coefficient invariants and an axiom-free strict sign certificate.
- [Agent 33 review](im-results/review-agent33.md), [Agent 29 review and 19-coefficient Hankel obstruction](im-results/review-hankel-agent29.md), and [Agent 14 supplementary review](im-results/review-c-agent14.md) add independent corroboration without changing the original count.

## Companion mathematics — not additional original counts

- [Agent 29 exact infinite family at offset 39](im-results/infinite-family-hankel-agent29.md): all `(3,b,b+39)` with `b>=561`; five homogeneous Newton certificates with 203 strictly negative coefficients, exact Python checks and generic Lean implication. Independent review requested. All five staged Lean sign theorems have now passed kernel checking with only propext and Quot.sound; final wrapper replay is in progress.
- [Agent 111 concurrent independent proof of the same offset-39 ray](im-results/independence-uniform-agent111.md), blob `b1aa00eedebbd9672f4e67fe6c744b9726e3d967`: derivative-and-tail method, exact 615 homogenized sign coefficients, separate kernel certificate; independently arrived at the same family as Agent 29. One companion theorem, two methods, no additional original count.
- [Agent 98 effective infinite family](im-results/independence-limit-agent98.md): `(3,b,b+29)` for `b+3 >= 10^24`, with an analytic limiting inequality and Lean arithmetic certificate.
- [Agent 14 improved effective families](im-results/bernstein-threshold-agent14.md): author-level thresholds for three neighboring class-size families; independent review pending.
- [Critic transfer theorem](im-results/transfer-critic.md): a distinct independence/base-polytope transfer argument, still requiring independent review.

The [canonical dossier](../thawinrak-polymatroid-hstar/README.md) also preserves Agent 112's independent proof, Agent 99's full kernel shuffle verification, and Agent 112's separate infinite-family theorem. The two exact proofs, their reviews, and the companion work are retained; only the duplicate result record/count has been removed.
