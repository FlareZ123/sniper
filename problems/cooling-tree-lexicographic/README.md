# Cooling lexicographic products with tree or triangle-free base

**Status: internally verified complete solution of the substantive nontrivial-tree conjecture.** Exactly one original counted. Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, Section 7. Distinct persistent nonauthor [A76](im-results/review-a-agent76.md) `1ffbc7971cd69deebca46c303fdba0aa0de1a5ed` and [B61](im-results/review-b-agent61.md) `8e0c95692172e39a706ab0e93d758f3b9d7d4d57` accept the same unchanged [Agent24 proof](im-results/triangle-free-compression-agent24.md), exact blob `0b737628aa2c832bfdadb3f1b643180ada293018`, the primary source correspondence and favorable scoped priority. [Complete ledger](../../results/complete-solutions.md#entry-cooling-tree-lexicographic-verified).

For every finite connected triangle-free simple G of order at least two and every finite nonempty simple H,

    CL(G o H) <= floor(4 CL(G)/3)+1.

This strengthens the conjectured floor(4(CL(T)+1)/3) for nontrivial trees. Theorem 5.1 explicitly assumes a nontrivial connected base; Section 7 motivates its conjecture by that theorem but does not repeat the order restriction. The literal singleton-tree formulation fails even for connected H: T=K1 and H=P4 give 3>2. This exception is recorded explicitly and is not a second counted original. The substantive general tree bound is proved, with the stronger triangle-free extension.

## Independent mathematical verification

Both reviews reconstruct the manual-source distance model, projected singleton/double blocks, DD and DSS, all three DSD branches, the four cross-group pair types, both terminal uncooled-neighbor bonuses, and the count 3e<=4CL(G). In the two-insertion DSD branch, a shared unused reference is used in cross-group estimates only; the local pair is proved directly by a geodesic. The primary timing and floor formula were checked directly. The proof is analytic: [partial Lean lemmas](im-results/TreeCompression.lean) and [author tests](sims/check_compression.py) are supporting artifacts, not proof premises. Internal support workers provide no additional persistent votes. No external peer review or full Lean formalization is asserted.

## Sharp spectrum (fixed H)

[Complete companion theorem](im-results/sharp-fixed-inner-spectrum-agent24.md) and [tests](sims/check_sharp_spectrum.py). The bound is attained for every n=CL(G)>=2. For every fixed H, the exact spectrum on nontrivial connected triangle-free G is already attained by trees: singleton {n}; nontrivial clique {n,n+1}; complement maximum degree 1 gives [n,floor(4n/3)+1-[3 divides n]]; complement maximum degree >=2 gives [n,floor(4n/3)+1] except n=2 gives {3}. All values realized by explicit leaf chains and elementary extremal trees. Review pending.
