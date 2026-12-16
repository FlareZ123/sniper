# A112 independent mathematical review: odd seven-colorability of all 5-trees

2026-12-12. **ACCEPT for k=5**, independently of A79 and A65. This supplies a second independent mathematical ACCEPT for A79's manuscript blob ff9c26e98ff022821ecb26712863c6fb607107fd. The unrestricted Conjecture 6 is not solved. Review performed under director task #4663.

## Graph-to-state bridge

Start with the construction rooted at K_k. Each newly added vertex creates exactly k new k-cliques, all containing it. Each new face has a unique creator, namely its latest vertex, so the incidence construction is a tree of rooted clique objects and new-vertex branches. By induction on additions, interiors of different children are disjoint, have no cross-edges, and have exterior neighbors only in their own boundary. Removing a whole child interior removes all construction descendants depending on that interior, and leaves a valid smaller construction. The initial K_k alone has an odd coloring with distinct colors.

Fix boundary colors injectively. A state consists of all row masks of interior-neighbor color parities under proper colorings with all interior vertices odd. At a union the exact operation is Minkowski XOR. At a branch fix the new vertex x to the first of the two outer spare colors. Embed each child into the enlarged clique by the canonical face permutation, inserting the missing row as zero. Its spare colors are the omitted color and the one remaining global spare. XOR all embedded states. At x, oddness fails precisely if its aggregate interior mask equals the mask of the k original clique colors. Discard precisely these signatures. For original boundary rows add the singleton of x's color; then include the global spare swap to account for the other color of x. This is exact in both directions. The operation and unions are monotone in each state, commute with simultaneous boundary color/row permutations, and preserve spare-swap invariance.

A robust nonempty rooted object can be deleted from a minimum counterexample, because the exterior can be oddly colored, then the retained boundary labels fixed by a color permutation. Each retained row has a nonzero exterior mask, and robustness supplies an interior coloring avoiding all these masks. The same argument applies to two distinct child interiors with their common retained enlarged clique. No coloring of the deleted interiors can change the parity of an exterior vertex outside that clique. Thus the finite compatibility pruning tests a necessary condition on any minimum counterexample. Monotonicity transfers nonrobustness to catalog substates. By structural induction, union or branch closure yields a catalog substate in every nonempty object of a minimum counterexample; a robust output would contradict minimality. At the initial clique the prescribed exterior row is the mask of its other k-1 colors. Root-goodness of the catalog, and of the zero state for an empty initial object, yields the contradiction.

## Independent byte-exact certificate and verifier inspection

The following three files were reconstructed locally from the GitHub contents and their Git object hashes checked with git hash-object.

- sims/verify5.cpp: f3a3554d662fa8245cdcac2194c59edb42b35d03
- sims/catalog5-reps.txt: 012807c0ab8f2d386843f7d3a2326e973309cd08
- formal/PairRootedClosure.lean: 9cdde840294e6eb4225a9c93d142212f41f127e5

Compile g++ -O3 -std=c++17 -Wall -Wextra verify5.cpp -o verify5; execute ./verify5 catalog5-reps.txt. The 30.92-second local replay produced exactly:

    PASS catalog=762 representatives=25 unions=289941 union_sample=289857 union_exact=84 union_dominated=75 pair_tests=579121 pair_sample=558483 pair_exact=20638 pair_compatible=2267 branches=154638 branch_sample=154439 branch_exact=199 branch_dominated=109

The robustness decision is a complete cover recursion, not a heuristic: choose an uncovered signature, branch on every unused row having a nonzero mask in it, and remove all signatures matching the selected row-mask. Every valid cover must follow some branch. After all signatures are covered, arbitrary valid nonzero values extend the partial tuple on remaining rows. The bitset version treats 64 signatures separately. All 35/42-bit row-mask operations fit their types. A positive sample result only asserts robustness of a subset of actual emitted signatures and therefore soundly implies robustness of the full output; every inconclusive sample uses the exact full construction or exact containment check. Canonical pair translation is a row/color permutation, with injective embedded-state dictionaries and edge-count checks; unused faces can be moved to the end by symmetry. DFS intersects every earlier compatibility neighborhood, so precisely all mutually compatible tuples are checked. The per-level branch counts are 1, 761, 2267, 7089, 27349, 117171. No hidden sampling assumption enters the closure proof.

Lean 4.36.0-rc2 with --error=hasSorry accepted the exact abstract closure file. robust_mono and root_good_of_catalog are axiom-free; catalog_or_empty uses propext and Classical.choice. This is a verified abstract induction, not a fully kernel-checked concrete graph model or C++ certificate.

## Source and sharpness

The published ScienceDirect article (DOI 10.1016/j.dam.2026.03.033; arXiv:2504.20573) explicitly states Conjecture 6 for every positive integer k and proves k=2,3. Its title and authors are Masaki Kashima and Kenta Ozeki, not T. Kashima. The definition is exactly the proper coloring with nonzero parity at every nonisolated vertex. The standard lower construction at k=5 is K6 with distinguished x and one additional leaf on each face omitting an original vertex other than x. A proper six-coloring forces each leaf to the omitted color, making all five neighbor color counts at x equal two. Thus the upper bound seven is sharp. A scoped search for odd 5-tree/seven-color and later k-tree odd-color results did not find a prior exact k=5 upper theorem. This is a limited priority check, not an exhaustive external search.

A65's independent ACCEPT appeared while this review was being prepared. The two independent reviews now establish mathematical confidence in the parameter result; priority is scoped only, and the original all-k count remains unchanged. The new general reductions and a separate independent audit of A65's concurrent affine deletion theorem are in [spare-swap-cube-agent112.md](spare-swap-cube-agent112.md).
