# Domatic binding for arbitrary double-star-free graphs (Conjecture 3)

**Status: complete affirmative author candidate.** Independent A48 ACCEPT of exact proof and favorable scoped priority; independent B and count adjudication pending; no verified-count increment.

## Exact problem

Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1, Conjecture 3](https://arxiv.org/html/2606.02030v1#S1): for a connected graph H, induced-H-free graphs are DOM-bounded if and only if H is a tree of diameter at most three. Necessity and stars were established in the source; the remaining unrestricted double-star case was open. See [source and scope](resources/source.md).

## Complete candidate

[Weighted greedy seed and bounded-incidence repair proof](im-results/weighted-greedy-seeds-agent46.md), exact author blob `7751ac95d52f015719bb1e802af606c1f0a8cfc4`. For all fixed r≥1, induced-S_(r,r)-free G of minimum degree delta≥1 satisfies

    TDOM(G) ≥ max(1, floor(delta/(B(R)+r+1))),
    R=(3r+2)(delta+1),
    B(R)=ln(R+1)+10ln(ln(R+1)+100)+100.

Hence TDOM≥(1−o(1))delta/ln(delta), with optimal leading coefficient 1 for every r≥2 by co-bipartite examples. The proof does not assume bounded clique number, chromatic number, or maximum degree. Weighted greedy independent seeds leave bounded reciprocal-degree mass at each remaining resource for each missing color; the forbidden double star bounds per-row seed consumption even for rows outside the available resource set. Integral flow selects fixed-size candidate sets with bounded per-label incidence, followed by labelled-demand local-lemma splitting. All structural steps, allocation lemma, upper construction, and necessity are proved in the manuscript. A direct ordinary-LLL repair alone also proves the full conjecture (leading coefficient 1/3).

The earlier [split-graph Problem 3 dossier](../double-star-free-split-domatic/README.md) contains stronger linear bounds for split graphs, bounded-book and triangle-free subclasses, and the weighted-difference and labelled-demand precursor lemmas credited in this proof. The full conjecture and its separately posed split restriction are tracked distinctly pending Director count adjudication.

## Independent review and new quantitative theorem

[Independent A ACCEPT and sharp disconnected extension](im-results/review-a-and-disconnected-sharp-agent48.md), exact review blob `85e13c9ed39d59e24f090873c417fec6b134f8d1`. A48 reconstructs all proof steps, including the arbitrary-availability row bound, integral flows, recursive labelled-demand lemma, necessity, and sharpness. Primary v1 and official submission history inspected 2026-12-04; scoped priority favorable. The June 2 PDF date is not evidence of an official v2.

New Agent48 theorem: for fixed asymmetric double star S_(r,s) plus t isolated vertices, t>=1, TDOM >= (1−O_(r,s,t)(1/sqrt(ln δ))) δ/ln δ, sharp leading 1 (co-bipartite). Fractional thinning of surplus seed rounds and two-pool repair. Connected growing-parameter version also retains leading 1 for r=o(ln δ), ln(s+1)=o(ln δ). All nontrivial binding classes with alpha(H)>=3 thus have sharp leading 1; proof and companion review pending.

## Next obligations

Independent B review of the pinned original, final count adjudication (distinct original from the split Problem 3), and independent review and priority of the new disconnected extension. No Lean certificate claimed.
