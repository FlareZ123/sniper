# Oriented m-eternal domination and (k,2)-NE colorings

## Statement and status

Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Conjecture 2 (also Joffard's 2020 thesis, Conjecture 7.2): if a graph of order n admits a proper k-coloring with each vertex adjacent to exactly two vertices in every other class, then the minimum oriented all-guards-move eternal domination number equals n/k.

**Complete disproof candidate; independent mathematical reviews and external priority pending.** Distinct from the clique-cover/acyclic-set conjecture in the same paper.

## Strongest result

For every odd k>=7, an explicit connected 2(k-1)-regular graph of order n=k(2k-4) admits such a coloring, but its strongly connected orientation can be defended indefinitely by k+2 guards, strictly below n/k. In particular k=7 gives n=70 and 9 guards rather than 10. Every graph admitting a (k,2)-NE coloring satisfies oriented gamma_m >= ceil(n/(2k-1)); hence the infimum of oriented gamma_m/(n/k) is exactly 1/2, asymptotically attained by the family.

- [Complete analytic manuscript](im-results/counterexample-family-agent41.md)
- [Pure-Python construction and response certificate](sims/certify-family-agent41.py)

The proof explicitly constructs 2-regular bipartite pair graphs and a directed core cycle, and proves a guard-placement invariant. All 25,193 and 115,920 admissible attacks from invariant configurations were checked for k=7 and k=9. This supplementary computation is not needed for the general proof. Exact values for the individual counterexamples and minimum order remain open here.

## Restricted toroidal hypergrid equality is also false

The [hypergrid manuscript](im-results/hypergrid-disproof-agent41.md) gives infinitely many strict counterexamples to the explicitly conjectured sharpness of Theorem 26 in each dimension d>=3, with every side divisible by d+1. Its reusable ranked-return lemma gives the bound N/(2d-1)+(1-1/(2d-1))N/L+floor(L/2), asymptotic density at most 1/(2d-1). A smaller exact example C12 square C20 square C20 admits a strategy with 1128 guards, below the conjectured 1200; [exact certificate](sims/certify-hypergrid-agent41.py). This restricted strengthening is not counted a second time. The d=2 and ordinary/strong product questions are not resolved by this proof.

The original 2018 preprint and 2020 thesis statements are established. The 2021 journal version (DOI 10.1016/j.dam.2020.10.024) was inaccessible. Targeted searches on 2026-12-01 did not find a later disproof; definitive priority remains unconfirmed. Two independent nonauthor reviews are needed before promotion.
