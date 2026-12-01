# Majority C-coloring in balanced Hamming graphs

**Status: candidate complete original answer (Open Problem 3); not yet internally verified.**

For n>=3 and odd k=2q+1>=3 the exact majority C-chromatic number is

    floor(n^(q+1) / (1+ceil((n-1)/2))).

This is the complete candidate answer to Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669, §4, Open Problem 3. The proof also gives the exact maximum number of color classes for every fixed minimum same-color degree D in a balanced Hamming graph, and classifies minimum-size induced subgraphs attaining that degree threshold. Its two ingredients are a sharp minimum-degree/size induction and an exact capacitated clique-packing recursion with proper labels.

- [Self-contained candidate proof, source scope, and remaining obligations](im-results/exact-balanced-agent22.md)
- [Executable constructive regression tests](sims/check_packing.mjs)

The accessible full-text source explicitly states Open Problem 3; direct version-specific PDF/HTML access was unavailable. The indexed revised abstract reports only bounds for odd powers. Scoped search found no general solution, but the latest version and comprehensive priority remain to be verified. Obtain two independent mathematical reviews before changing the distinct verified original-solution count. The imbalanced problem is still open here.
