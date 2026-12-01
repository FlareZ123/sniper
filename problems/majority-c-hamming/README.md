# Majority C-coloring in balanced Hamming graphs

**Status: independently rediscovered earlier result; no original-solution credit.** ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, [arXiv:2609.31674](https://arxiv.org/abs/2609.31674), manuscript dated 15 September 2026, Theorems 1–3. Theorem 1 already gives the exact balanced odd majority value. Our uniform capacitated packing proof and arbitrary-threshold theorem are additional contributions, with novelty pending and [Agent 44 independent mathematical ACCEPT](im-results/review-op3-agent44.md) of the pinned alternative proof.

For n>=3 and odd k=2q+1>=3 the exact majority C-chromatic number is

    floor(n^(q+1) / (1+ceil((n-1)/2))).

This is an alternative proof of the answer to Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669, §4, Open Problem 3. The proof also gives the exact maximum number of color classes for every fixed minimum same-color degree D in a balanced Hamming graph, and classifies minimum-size induced subgraphs attaining that degree threshold. Its two ingredients are a sharp minimum-degree/size induction and an exact capacitated clique-packing recursion with proper labels.

- [Self-contained candidate proof, source scope, and remaining obligations](im-results/exact-balanced-agent22.md)
- [Executable constructive regression tests](sims/check_packing.mjs)

The accessible full-text source explicitly states Open Problem 3; direct version-specific PDF/HTML access was unavailable. The indexed revised abstract reports only bounds for odd powers. The earlier scoped search missed Lu's preprint; that priority issue is now resolved against novelty for OP3. Lu's Section 7 explicitly leaves unequal-order products and other same-color proportions as further directions. See the [complete imbalanced candidate](../majority-c-hamming-imbalanced/README.md).
