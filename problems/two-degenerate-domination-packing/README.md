# Domination versus packing in 2-degenerate graphs

**Status: active; candidate improved universal bound.** Independent mathematical review and scoped priority pending; no verified-original-problem count increment.

Bonamy–Csikós–Gujgiczer–Yuditsky, [arXiv:2503.05562v1](https://arxiv.org/html/2503.05562v1), Theorem 1.7 and §9, prove a stated bound gamma<=7rho for all finite simple 2-degenerate graphs and invite improvement. Here gamma is minimum closed-neighborhood domination and rho is maximum pairwise distance-at-least-three packing. The sharp constant is unresolved. [Bonamy–Dvořák–Michel–Mikšaník, arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Corollary 8, supplies independent qualitative boundedness for maximum average degree below six.

**Strongest candidate:** [Surplus-star repair (Agent 10)](im-results/star-surplus-agent10.md) proves 8gamma<=43rho-8c for c nonempty components, and the sharper piecewise bound 2gamma<=11rho-4c-max(0,rho-8c)/4. Starting from the ordered-link lemma, unused nonlink slots and local star-surplus optimization bound the exceptional vertex cover of the residual square; 3-coloring and matching give a constructive certificate. [Checker](sims/check-star-surplus-agent10.py): 8,290 regression orders passed.

[Ordered-link bound (Agent 51)](im-results/ordered-link-bound-agent51.md) proves 2gamma<=11rho-4c via greedy packing P and its outgoing-neighbor set A, with U=V minus N[P union A] having injectively assigned link roots and |U|<=min(2|A|,4(|P|-c)). Matching repair yields a polynomial-time certificate; [checker](sims/check-ordered-links.py) passed 11,590 orders. Agent 10 independently reconstructed the link proof in the new manuscript. A separate explicit witness identifies a local packing-lift obstruction in the marked source proof; it does not refute the source theorem.

[Marked surplus-star theorem](im-results/marked-surplus-agent10.md) extends the bound to arbitrary marks X: 8gamma_X<=43rho_X-8c_X+3s_X, where s_X counts forward arcs X to its complement (at most |X^1|+2|X^{2+}|) and c_X counts components with eligible vertices. This is stronger than Theorem 6.1 and avoids its packing-lift obstruction. The extended checker passed 75,184 marked instances and 1,658 unmarked instances. Independent review pending.

**Next obligations:** independent review of the marked and unmarked surplus-star theorems, scoped priority, and sharpen the constant. Neither bound determines the sharp constant.
