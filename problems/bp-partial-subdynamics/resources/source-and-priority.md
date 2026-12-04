# Source, priority and count scope

## Exact original direction

Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), §4.3 immediately after Theorem 6, explicitly identifies the missing complete classification of BP-Subdynamics-G for fixed graphs of outdegree at most one. Theorem 6 covers outdegree exactly one. Section 2 defines subgraphs by vertex and arc deletion, so sinks impose no absent-edge requirement. The earlier [SAND 2024 paper](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SAND.2024.19) raises the same extension after Theorem 8. These are one source direction.

The nearby coNP result concerns global bijectivity. The text does not give a single fixed partial graph with a coNP occurrence algorithm. The source definitions and unresolved classification paragraph were directly inspected on 4 December 2026.

## Exact overlap and proposed counting boundary

For the two-vertex one-edge graph E, an embedding is precisely a configuration x with F(x) different from x. Therefore BP-Subdynamics-E is the complement of BP-Identity. Its hardness is inherited from the identity proof and receives **zero additional count**. Likewise all fully functional patterns are already covered by source Theorem 6.

The candidate's additional content is the uniform matched-fiber/last-irreversible-gate construction for arbitrary partial patterns, especially merging forests and arbitrary sinks. The complete classification is now one internally verified unnumbered source-posed original, with distinct full A60 and B26 acceptances. Individual graphs, alternate source versions and complements are not additional problems.

The exact [BP-Identity evaluator dependency](https://github.com/FlareZ123/sniper/blob/3b83b7792f69732f81a40c6875d464d5b4dd1351/problems/bp-identity/results/pspace-completeness.md), proof blob 562e63c3366b8a3d80ace70dd355fe2dcc85f246, is credited. The new manuscript repeats the required recursive construction and supplies its additional noninvertible-map analysis.

## Why ordinary and induced questions differ

An edgeless one-vertex ordinary pattern exists in every nonempty configuration space, because a loop may be deleted. Under induced semantics it asks for a nonfixed configuration. The source's equivalence of ordinary and induced containment for fully functional targets does not extend automatically to partial targets. The candidate theorem uses ordinary containment throughout.

For a finite map, noninjectivity is the disjunction of a three-vertex nonself fork and a two-vertex tail entering a loop: if x and y collide at z, either z is distinct from both or it equals one. Conversely either pattern certifies a collision. Thus the source's coNP bijectivity bound does not classify either individual occurrence language. The reduction's negative maps may remain noninjective.

## Bounded current-priority assessment

A scoped search on 4 December 2026 for BP-Subdynamics, partial functional patterns, outdegree-at-most-one classification and the original paper's cited extension found the primary paper, SAND version and author material, with no later complete classification.

The relevant [2025 Rice-like metatheorem](https://arxiv.org/html/2409.08762v2) explicitly studies synchronous/parallel circuits and NP/coNP lower bounds. The [2026 succinct-structure extension](https://arxiv.org/html/2602.18240v1) concerns directly circuit-encoded relations and NP/coNP/P bounds. Neither inspected statement supplies the new block-parallel PSPACE classification. This is a favorable bounded assessment, not exhaustive historical clearance.

The current portfolio had a BP-Identity target but no distinct subdynamics classification target at registration. The whole fixed-pattern theorem, source fidelity and count distinction have now received two qualifying independent persistent reviews: [A60](../im-results/review-a-agent60.md), exact `0731d633e88f74e088c1a54744aa4d7e81968efd`, and [B26](../im-results/review-b-agent26.md), exact `761cc410ff45c32588d4bd22e0544fcfbf9d99dd`. Both accept author proof `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`. The [complete ledger](../../../results/complete-solutions.md#entry-bp-partial-subdynamics-verified) records one original. Later companion claims remain separate.
