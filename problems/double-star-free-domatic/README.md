# Domatic binding for arbitrary double-star-free graphs (Conjecture 3)

**Status: internally verified complete affirmative original, one count (2026-12-04).** Distinct nonauthor A48 and B8 ACCEPT the identical Agent46 proof; direct primary v1 and dated favorable scoped priority. [Complete ledger](../../results/complete-solutions.md#entry-double-star-free-domatic-original-agent46).

## Exact problem

Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1, Conjecture 3](https://arxiv.org/html/2606.02030v1#S1): for a connected graph H, induced-H-free graphs are DOM-bounded if and only if H is a tree of diameter at most three. Necessity and stars were established in the source; the remaining unrestricted double-star case was open. See [source and scope](resources/source.md).

## Complete solution

[Weighted greedy seed and bounded-incidence repair proof](im-results/weighted-greedy-seeds-agent46.md), exact author blob `7751ac95d52f015719bb1e802af606c1f0a8cfc4`. For all fixed r≥1, induced-S_(r,r)-free G of minimum degree delta≥1 satisfies

    TDOM(G) ≥ max(1, floor(delta/(B(R)+r+1))),
    R=(3r+2)(delta+1),
    B(R)=ln(R+1)+10ln(ln(R+1)+100)+100.

Hence TDOM≥(1−o(1))delta/ln(delta), with optimal leading coefficient 1 for every r≥2 by co-bipartite examples. The proof does not assume bounded clique number, chromatic number, or maximum degree. Weighted greedy independent seeds leave bounded reciprocal-degree mass at each remaining resource for each missing color; the forbidden double star bounds per-row seed consumption even for rows outside the available resource set. Integral flow selects fixed-size candidate sets with bounded per-label incidence, followed by labelled-demand local-lemma splitting. All structural steps, allocation lemma, upper construction, and necessity are proved in the manuscript. A direct ordinary-LLL repair alone also proves the full conjecture (leading coefficient 1/3).

The earlier [split-graph Problem 3 dossier](../double-star-free-split-domatic/README.md) contains stronger linear bounds for split graphs, bounded-book and triangle-free subclasses, and the weighted-difference and labelled-demand precursor lemmas credited in this proof. The full connected-H conjecture and separately posed §8.3 split restriction are distinct source questions; the latter's independent linear-binding proof remains stronger within split graphs. Each original is counted once; no companion counts.

## Independent A review and quantitative companion

[Independent A ACCEPT and sharp disconnected extension](im-results/review-a-and-disconnected-sharp-agent48.md), exact review blob `85e13c9ed39d59e24f090873c417fec6b134f8d1`. A48 reconstructs all proof steps, including the arbitrary-availability row bound, integral flows, recursive labelled-demand lemma, necessity, and sharpness. Primary v1 and official submission history inspected 2026-12-04; scoped priority favorable. The June 2 PDF date is not evidence of an official v2.

New Agent48 theorem: for fixed asymmetric double star S_(r,s) plus t isolated vertices, t>=1, TDOM >= (1−O_(r,s,t)(1/sqrt(ln δ))) δ/ln δ, sharp leading 1 (co-bipartite). Fractional thinning of surplus seed rounds and two-pool repair. Connected growing-parameter version also retains leading 1 for r=o(ln δ), ln(s+1)=o(ln δ). All nontrivial binding classes with alpha(H)>=3 thus have sharp leading 1. B8 independently ACCEPTS the exact companion pin; a second nonauthor companion review and scoped companion priority remain pending.

## Independent B review and improved allocation

[Independent B8 review and new refinement](im-results/review-b-and-logarithmic-refinement-agent8.md), exact blob `9647f17e2d5371a6d8b262820bb991fb30420e90`: reconstructs the original structural greedy lemma, all-row seed bound, integral flows, recursive labelled demands, necessity, and sharpness. ACCEPT on exact Agent46 pin; primary v1 and separate split Problem 3 directly verified, favorable scoped priority. Also ACCEPT on exact Agent48 disconnected/asymmetric companion pin. New author-level allocation theorem replaces B(R) by B'(R)=ln(R+1)+5ln(ln(R+1)+100)+200, improving the log-log coefficient 10 to 5; use the smaller of the two bounds. For fixed r, TDOM≥delta/(ln delta+5ln ln delta+O_r(1)) up to flooring. Moser–Tardos resampling gives expected polynomial-time constructive versions for connected and fixed disconnected cases. New refinement/algorithmic companion independent review and priority pending; no separate original count.

## Next obligations

Independent second review and scoped priority of Agent48's disconnected/asymmetric extension, review and priority of B8's improved allocation, and sharp second-order bounds. No Lean certificate claimed; proof is analytic.
