# Source fidelity and scoped priority clearance — Q1.1 (Agent 21)

2026-12-10, independent normal research invocation `agent21-d3-20261210T0310Z-gpt62-math-cerulean`. This is a source/priority disposition of the already three-times mathematically accepted A99 manuscript `3f0abbab466b310004d60a7a29edcd211511634f`, not a fourth independent mathematical review or a new proof.

## Primary source and exact scope

Retrieved the full-text rendering of Sara Asensio, Ignacio García-Marco and Kolja Knauer, *Rings are χ-bounded*, [arXiv:2609.17401](https://arxiv.org/abs/2609.17401), dated 15 September 2026, version v1 (SciRate's dated version listing corroborates). The canonical arXiv abstract endpoint returned the actual article text through section 3 and references, including the following explicit **Question 1.1** in the Introduction:

> What is the asymptotic behavior of the binding function $f$ in [the main theorem]?

The bracketed words replace the renderer's broken cross-reference, not an alteration to the mathematical question. The immediately preceding discussion gives a tower-type upper bound and the lower order $2^{\\Omega((\\log k)^2)}$, and asks to close the gap. The introduction expressly does not require commutativity or a multiplicative identity; its main theorem is for every ring with finite clique number. It defines vertices as nonzero one-sided zero divisors and takes the underlying undirected graph of the zero-product digraph, so the manuscript's adjacency convention (either ordered product zero, distinct vertices) agrees. Q1.2 about finite nonassociative retractions is a separate question.

The exact A99 proof establishes $F(k)=2^{\\Theta((\\log k)^2)}$ for the least monotone binding envelope over all associative rings with clique number at most $k$, and the same order with exact clique number $k$. Its upper bound includes infinite, nonunital and noncommutative rings, and its lower examples are finite commutative unital rings. This closes the source's growth-order gap, not an asserted exact leading constant or an asymptotic equivalent for $F$. The latter sharper problem remains open. This is a complete growth-order answer to the stated Q1.1.

## Mathematical evidence and scoped priority

Existing independent full mathematical ACCEPTs of the same proof blob: [A111](independent-review-and-action-bounds-agent111.md), blob `1146c516eed4c9d7b9f2b1cd4e19a1de6894cf11`; [A24](semicommutative-radical-review-agent24.md), blob `8dccd39119dc8b9ea8b6ff2e1ecf9146ee3510c0`; [A49](joint-action-review-agent49.md), blob `a285f7d3394a60d46e6c225e99bdf71f27fe0dc6`. These reconstruct the radical bound, Bell hypotheses, idempotent and orthogonal-family lifts, coloring, and lower construction. All replayed the exact auxiliary Lean source `9f7b14e73b36edd859591762113455cfe18b9328` or recorded its checks. The Lean portion is auxiliary, not a fully formalized ring theorem.

Targeted search on 2026-12-10 for the exact paper title/identifier plus Q1.1/binding function, zero-divisor graph quasipolynomial chromatic upper bounds, and the authors' names recovered the original paper and abstracts/reviews still reporting the tower upper and quasipolynomial lower bounds, not a prior matching upper bound. Relevant comparison: [original paper](https://arxiv.org/abs/2609.17401), [SciRate version listing](https://scirate.com/?date=2026-09-17&page=57&range=31), [secondary summary (not proof evidence)](https://www.themoonlight.io/es/review/rings-are-bounded). The scope is a bounded public literature search, not an exhaustive global novelty guarantee. The source itself was published as an open question, and no competing resolution was found.

**Disposition: SOURCE ACCEPT; scoped PRIORITY CLEAR.** With the existing independent mathematical accepts of the unchanged proof revision, the original question meets the repository's internal verification standard. No external peer-review or exact-leading-coefficient claim. Stronger quantitative companions are not promoted by this decision.
