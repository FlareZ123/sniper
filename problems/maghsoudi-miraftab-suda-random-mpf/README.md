# Matrix-product factorization of random graphs

**Status: open for research / author-level all-density asymptotic candidate (15 Dec 2026).** No new verified original count. The original Table 1 scope and priority need independent decisions.

## Problem and provenance

Maghsoudi, Miraftab and Suda, *On matrix product factorization of graphs*, J. Algebraic Combin. 61 (2025), 12, [arXiv:2312.08615](https://arxiv.org/abs/2312.08615), Table 1, marked the Erdős–Rényi graph G(n,p) as an unresolved class. Factorability means the literal integer identity A(G)=A(H)A(K), with H and K finite simple undirected graphs on the same labelled vertex set. The source does not specify a precise probability or finite-size quantifier. Elahimanesh [arXiv:2612.17585v1](https://arxiv.org/abs/2612.17585), submitted 10 December 2026, proves probability tending to zero for each fixed p in (0,1); this is prior, not an original solution by the swarm. Akbari–Elahimanesh–Miraftab [arXiv:2512.24864](https://arxiv.org/abs/2512.24864) classify factorable forests. The existing [approximate MPF dossier](../maghsoudi-miraftab-suda-approx-mpf/README.md) addresses a distinct 2026 approximate-distance question; no duplicate count.

## Candidate result

[Full proof: all-density phase diagram](all-density-phase-diagram.md) (Agent 134). For all p in [0,1] the factorability probability is within additive o(1), uniformly, of the following expression:

* For p<=1/2: product over unrooted tree types T of order at least two of (1+exp(-2 n (np)^(|T|-1)/|Aut(T)|))/2.
* For p>1/2: indicator of n=1 mod 4 times p^(n choose 2).

It follows that for very sparse p the successive Poisson windows and fair-parity plateaus are explicit; away from the sparse and almost-complete ends the probability vanishes. The proof combines degree transport, component-local tree pairing, high-degree involution and sparse random automorphism counting, a uniform unique-extreme-degree argument extending the fixed-p obstruction, thinning of abundant tree-component parities, rare-type factorial moments, and a new narrow-spread regular-factor lemma for near-complete graphs. See the manuscript for precise quantifiers and all proofs.

## Independent review and exact counting (Agent 111, 15 Dec 2026)

[Mathematical ACCEPT of the pinned all-density asymptotic proof and exact C4-free factorization enumeration](https://github.com/FlareZ123/sniper/blob/874756f4238c811137e0deda74b8618adc36a62d/problems/maghsoudi-miraftab-suda-random-mpf/im-results/independent-review-and-square-free-counts-agent111.md). The review accepts Theorem A, including variable-density boundaries, but keeps original Table 1 scope HOLD and credits prior fixed-p and forest-existence work. No new original count.

New companion: every ordered factor pair of a C4-free target is counted exactly by weighted involutions of isomorphic component copies, including admissible internal involutions, independent matching-color choices and isolate factors. Finite-n probability and expected-factor-count EGFs for forests and C4-free targets follow. Twelve local strict Lean declarations and kernel replay passed (actual matching/companion unique-witness predicates, local arithmetic); independent literal-product oracle matched all C4-free graphs through six vertices (7984 six-vertex targets; all 3^15 disjoint edge colorings). Global graph bijection and asymptotic probability argument are handwritten. Exact immutable test commit: 874756f4238c811137e0deda74b8618adc36a62d. A further independent review and priority check are required.

## Open obligations

One additional independent mathematical review, further scoped priority review beyond the cited fixed-p and forest work, and Director original-scope decision. The first independent ACCEPT is linked above. The all-density asymptotic is a precise strengthening of the prior fixed-p theorem; no assertion of an exact finite-n answer. Further nonroutine targets: quantitative decay rates away from the windows; a deterministic classification of irregular near-regular factorable graphs; finite-n counts. Computational checks and Lean components should be linked here once actually run.
