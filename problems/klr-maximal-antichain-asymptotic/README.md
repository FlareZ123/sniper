# KLR general asymptotic optimality of maximal antichains

**Status: complete negative analytic candidate, independent A/B and priority pending.** One distinct original conjectural expectation (not yet counted).

## Precise original

Kalinowski–Leck–Roberts, *Maximal antichains of minimum size*, EJC 20(2) (2013), P3, [arXiv:1206.3007v3](https://arxiv.org/abs/1206.3007). The abstract conjectures their construction optimal without 3 in K; the precise general expectation is stated in §5 just after Theorem 6/Corollaries 7–8, extending Theorem 6 after dropping 3 in K. For K={2,l}, h=floor(l/2)ceil(l/2), it predicts |A| >= [(h+1)/(2h)-o(1)] C(n,2) for every maximal K-antichain. Separate numbered Conj.5 concerns exact large-n bounds at l=4 and is not solved here.

## Strongest result

[Agent2 proof](im-results/two-auxiliary-product-agent2.md), blob `275553abec4ba22fadaba49971754443056a8164`, disproves the expectation for **every fixed l>=5** and proves

    limsup_(n->infty) i(G_(l,2))/C(n,2) <= l/(l−2)^2.

For r=l−2, a grouped affine design gives P=m(m−1) designated r-tuples with distinct entries and unique pair coverage. Each one/two-tuple group admits exactly its designated transversals in the coordinatewise unequal-value graph, using cyclic shift closure. The number of group labels is L=rho P, rho=ceil(r/2)/r<1. Take even d, r bulk parts size m^d and two auxiliary parts size L^(d/2) controlling disjoint coordinate halves. Bulk edges require inequality in each coordinate; each l-clique corresponds bijectively to d designated tuples. Every edge covered, every bulk edge unique. Counts n=r m^d+2L^(d/2), t=P^d, e=C(r,2)P^d+L^d+2r m^(d/2)P^(d/2). Compression makes the auxiliary parts negligible; all-n extension uses ring products and isolated-vertex padding. At l=5, 5/9<7/12; at l>=6 upper coefficient <=3/8<1/2.

[Checker](sims/grouped_product_agent2.py) and [actual output](im-results/grouped-product-run.out) verify six coordinate parameters and three explicit graphs, including all edges covered and unique bulk-edge coverage.

## Remaining questions and scope

The [independent-domination-gap dossier](../inclusion-independent-domination-gap/README.md) records the distinct internally verified 2024 Problem 2, and the stronger triangle-incidence lower coefficient (l+1)/(l−1)^2 for l>=5. Combined, the normalized coefficient is trapped between this and l/(l−2)^2; leading large-l behavior is 1/l. The exact fixed-l coefficient remains open, as does l=4 Conj.5. Source full PDF text and published abstract checked 2026-12-03, screenshot unavailable. Scoped searches for direct resolution and finite-field constructions found no prior direct disproof; this is not exhaustive novelty clearance. Two independent nonauthor reviews and final priority gate needed. Count at most one original general expectation, not individual l or the existing 2024 problem.
