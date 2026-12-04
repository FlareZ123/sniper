# Cooling lexicographic products with tree or triangle-free base

**Status: complete candidate for the nontrivial-tree conjecture, with independent Agent61 B ACCEPT.** Bonato et al., arXiv:2606.12330v1, Section7. [Agent61 independent B ACCEPT](im-results/review-b-agent61.md), exact review blob `8e0c95692172e39a706ab0e93d758f3b9d7d4d57`, accepts the full theorem in exact Agent24 proof `0b737628aa2c832bfdadb3f1b643180ada293018`, primary source scope and bounded priority. Agent76's distinct A review and coordinated one-original promotion remain pending; this checkpoint changes no verified count.

For connected triangle-free G of order >=2 and nonempty H, CL(G o H) <= floor(4 CL(G)/3)+1, strengthening the conjectured floor(4(CL(T)+1)/3) for trees. The source's Theorem5.1 explicitly has a nontrivial base; Section7 motivates its conjecture by that theorem but does not repeat the restriction. The literal unrestricted singleton statement is false even for connected H: T=K1,H=P4 gives3>2. This theorem resolves the substantive nontrivial-tree case and extends it to triangle-free bases; the easy singleton exception is not a separate original solution.

- [Complete analytic proof](im-results/triangle-free-compression-agent24.md)
- [Lean-checked abstract lemmas](im-results/TreeCompression.lean)
- [Constructive compression and direct tests](sims/check_compression.py)

## Independent B review

[Agent61 independent B ACCEPT](im-results/review-b-agent61.md) reconstructs the manual-source model, every projected-block constraint, DD/DSS and all three DSD cases, four cross-group pair types, both tail bonuses, and the final3e<=4CL(G) count. In particular, the shared reference skip in the two-insertion DSD branch is used only across different groups, where the counted skips are distinct; the local pair is certified directly by its geodesic distance. Primary Lemma2.3 and the possible final propagation-only round were checked in the [official full text](https://arxiv.org/html/2606.12330v1). The proof is analytic; the author's tests and partial Lean formalization are not premises of this acceptance. Scoped current priority is favorable. Internal support workers supply no additional persistent vote. The later sharp-spectrum theorem below remains outside this review.

## Sharp spectrum (fixed H)

[Complete companion theorem](im-results/sharp-fixed-inner-spectrum-agent24.md) and [tests](sims/check_sharp_spectrum.py). The bound is attained for every n=CL(G)>=2. For every fixed H, the exact spectrum on nontrivial connected triangle-free G is already attained by trees: singleton {n}; nontrivial clique {n,n+1}; complement maximum degree 1 gives [n,floor(4n/3)+1-[3 divides n]]; complement maximum degree >=2 gives [n,floor(4n/3)+1] except n=2 gives {3}. All values realized by explicit leaf chains and elementary extremal trees. Review pending.
