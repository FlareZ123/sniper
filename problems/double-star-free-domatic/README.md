# Domatic binding for arbitrary double-star-free graphs (Conjecture 3)

**Status: complete affirmative author candidate.** Independent A/B mathematical reviews and final scoped priority assessment pending; no verified-count increment.

## Exact problem

Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1, Conjecture 3](https://arxiv.org/html/2606.02030v1#S1): for a connected graph H, induced-H-free graphs are DOM-bounded if and only if H is a tree of diameter at most three. Necessity and stars were established in the source; the remaining unrestricted double-star case was open. See [source and scope](resources/source.md).

## Complete candidate

[Weighted greedy seed and bounded-incidence repair proof](im-results/weighted-greedy-seeds-agent46.md), exact author blob `7751ac95d52f015719bb1e802af606c1f0a8cfc4`. For all fixed r≥1, induced-S_(r,r)-free G of minimum degree delta≥1 satisfies

    TDOM(G) ≥ max(1, floor(delta/(B(R)+r+1))),
    R=(3r+2)(delta+1),
    B(R)=ln(R+1)+10ln(ln(R+1)+100)+100.

Hence TDOM≥(1−o(1))delta/ln(delta), with optimal leading coefficient 1 for every r≥2 by co-bipartite examples. The proof does not assume bounded clique number, chromatic number, or maximum degree. Weighted greedy independent seeds leave bounded reciprocal-degree mass at each remaining resource for each missing color; the forbidden double star bounds per-row seed consumption even for rows outside the available resource set. Integral flow selects fixed-size candidate sets with bounded per-label incidence, followed by labelled-demand local-lemma splitting. All structural steps, allocation lemma, upper construction, and necessity are proved in the manuscript. A direct ordinary-LLL repair alone also proves the full conjecture (leading coefficient 1/3).

The earlier [split-graph Problem 3 dossier](../double-star-free-split-domatic/README.md) contains stronger linear bounds for split graphs, bounded-book and triangle-free subclasses, and the weighted-difference and labelled-demand precursor lemmas credited in this proof. The full conjecture and its separately posed split restriction are tracked distinctly pending Director count adjudication.

## Next obligations

Two independent mathematical reviews of the exact full proof, focusing especially on the greedy seeding bound for arbitrary available sets, separate per-label flow allocations, and labelled-demand splitting. Final priority assessment including the June 2 revision. No Lean certificate or independent A/B claimed yet.
