# Totally colored F-irregular graphs (Dovzhenok Problem 1)

**Status:** significant author-level partial theorem, independent review and broader priority pending. No new verified complete original.

## Exact target

Tatiana Dovzhenok, *Totally colored (F, φ)-irregular graphs*, [arXiv:2612.05704v1](https://arxiv.org/abs/2612.05704), 3 December 2026, §4 Problem 1(1),(3), asks whether every connected undirected or weakly connected oriented pattern of order ≥3 with arbitrary total coloring admits infinitely many pairwise non-isomorphic same-type colored hosts in which all vertices have distinct counts of literal (not necessarily induced) color-isomorphic F-subgraphs. It also asks for characterization including disconnected patterns, and separately highlights the strict palette (no extra colors). The source's Theorems 1–2 resolve complete graphs/tournaments; uncolored connected undirected graphs were already resolved in arXiv:2609.19245. The disconnected subquestion has an [external resolution report](https://www.trureturing.org/research/dovzhenok-2026-problem-1-2/), not counted or independently certified here.

## Current theorem

[Transversal and colored-core theorem](im-results/transversal-core-agent81.md) `db5643d8382ea4f497dbc4bb875c4033b8ee024d`: for every connected pattern, construct connected strict-palette F-partite hosts with all positive transversal copy counts distinct. If F is a colored core (every color-preserving endomorphism F→F injective), the projection shows all ordinary literal copies are transversal. Thus the original existence question holds for every connected colored core, including every injectively vertex-colored pattern, even with no extra colors. Hosts have order m(3+sum_{j=4}^k 5^(3−j)) for arbitrary odd multiples m≥9 of 5^(k−3). A direct seed construction and functional partition extension give an analytic proof, not a finite inference. [Diagnostic](sims/transversal_seed.js) `19df85cf2291b47f2904e03fff2532745755c432`: 497 parameter cases, 22 literal seed enumerations and 124 extension steps passed.

## Remaining obligations

Extend to colored noncores, where a literal copy may use multiple clones of a prototype; characterize disconnected patterns and oriented cases outside the stated theorem; independent A/B review and external novelty assessment. The full problem remains open here. See [portfolio](../README.md) and [partial-result catalog](../../results/partial-results.md#entry-colored-f-irregularity-agent81).
