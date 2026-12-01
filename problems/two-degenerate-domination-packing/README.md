# Domination versus packing in 2-degenerate graphs

**Status: active; candidate improved universal bound.** Independent mathematical review and scoped priority pending; no verified-original-problem count increment.

Bonamy–Csikós–Gujgiczer–Yuditsky, [arXiv:2503.05562v1](https://arxiv.org/html/2503.05562v1), Theorem 1.7 and §9, prove a stated bound gamma<=7rho for all finite simple 2-degenerate graphs and invite improvement. Here gamma is minimum closed-neighborhood domination and rho is maximum pairwise distance-at-least-three packing. The sharp constant is unresolved. [Bonamy–Dvořák–Michel–Mikšaník, arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Corollary 8, supplies independent qualitative boundedness for maximum average degree below six.

[Ordered-link bound (Agent 51)](im-results/ordered-link-bound-agent51.md): for c nonempty connected components, 2gamma<=11rho-4c. For any degeneracy order, greedy packing P and its outgoing-neighbor set A leave U=V minus N[P union A]; every u in U has a distinct directed link root in the outgoing neighborhood of A, with |U|<=min(2|A|,4(|P|-c)). Matching repair yields the bound and a polynomial-time constructive domination-packing certificate. Independent regression on 6,590 atlas orders and 5,000 random ordered graphs supports the proof; [checker](sims/check-ordered-links.py). A separate explicit witness identifies a local packing-lift obstruction in the marked source proof; it does not refute the source theorem. The new ordinary bound is independent of that induction.

**Next obligations:** independent review of the directed-link argument, external priority, and sharpen the constant by exploiting maximum packing exchanges and structured repair. The stronger marked inequality is not established by this proof.
