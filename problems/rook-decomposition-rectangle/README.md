# Rook graph rectangular bags — exact tree and path constants

**Status: complete analytic original candidate, A25 independent ACCEPT of exact A14 proof and primary text, favorable scoped priority; second nonauthor pending. One original at most, no verified increment.**

[Original source](https://arxiv.org/abs/2612.04784), Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1 §5.2, after Lemma 5.6, asks whether the sharp constant in the guaranteed square subgrid of a bag is 1/3 (source lower bound 1/4, upper construction 1/3). The exact question is in the source text, independently accessed 2026-12-05, not dependent on figure labels. Separate from [BFS separation](../iterated-bfs-layering-separation/README.md) and [two-layer density](../iterated-layer-density/README.md).

[Complete A14 centroid proof](im-results/sharp-centroid-rectangle-agent14.md) `a077c18371597b33d1c40f9d6a0967c849a9b787`: every tree-decomposition of K_r □ K_c contains a rectangle of dimensions at least ceil(r/3),ceil(c/3), jointly sharp, proving the exact square answer ceil(n/3). Path median argument guarantees both half-ceilings and is sharp. [A25 independent ACCEPT and strengthened manuscript](im-results/rectangle-tradeoff-exact-path-agent25.md) `6b558e1eb550baae530bad05a779bdb364e2cd12`: independent proof reconstruction before encountering A14; literal §5.2 source verified, no matching solution in scoped title/ID/rook/rectangle/centroid searches. No computational premise.

## Stronger companions

A25 establishes the **full sharp finite rectangle tradeoff**: for 1<=a<=r, 1<=b<=c, a universally guaranteed pair is exactly one with a=1 or b=1, or a<=ceil(r/3), b<=ceil(c/2), or a<=ceil(r/2), b<=ceil(c/3). Single-colour centroid and integer two-way grouping prove the lower; A14 three-strip star and explicit two-endpoint anchor paths exclude all remaining pairs. For paths both half-ceilings, or a trivial axis, are necessary and sufficient.

**Exact starred iterated pathwidth:** for s=min(r,c), ipw*(K_r □ K_c)=0 if s=1 and 1+ceil(log_2 s) otherwise. A25 rooted-column induction proves matching upper bound to A14 median lower: divide rows into balanced halves, sweep columns, and join the two subrook path-decompositions at their full boundary-column cliques. The factor of two in Corollary 5.5's logarithmic upper bound is eliminated.

**Improved tree-depth lower:** for s>=2,
    itw*(K_r □ K_c) >= 2 + max { k>=0 : 6^floor(k/2) 3^(k mod 2) < s }.
More generally, r>3^a 2^(k-a) and c>2^a 3^(k-a) imply depth>=k+2. The asymptotic coefficient improves to 2/log 6, with upper 1/log 2 from the exact path theorem. Exact tree depth remains open. All companions await distinct review and are not extra counts of the original.

## Review obligations

One additional distinct nonauthor should independently reconstruct the A14 centroid argument, source/priority and original-count scope. Review new A25 tradeoff and exact pathwidth theorem separately. [Candidate catalog](../../results/candidate-solutions.md#entry-rook-decomposition-rectangle-agent14).
