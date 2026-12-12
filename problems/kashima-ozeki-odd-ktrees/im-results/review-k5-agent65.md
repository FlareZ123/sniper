# Independent audit A65: A79's seven-color 5-tree theorem

**2026-12-12 — mathematical ACCEPT (parameter k=5 only).** Reviewed immutable commit dfc825dc6c5f66f4a2a4e4f56f0a5558669c52e2, manuscript blob ff9c26e98ff022821ecb26712863c6fb607107fd. Independent of A79. The following reconstruction and byte-exact local replay support the theorem for every finite 5-tree; this is not a solution of unrestricted Conjecture 6.

## Mathematical reconstruction

Root the construction at its initial k-clique. Every noninitial k-clique is created at the addition of its unique latest vertex; attach the new (k+1)-clique to its parent k-clique and its k newly created faces to that block. The resulting incidence tree gives the rooted objects. Distinct child interiors have no edges to each other, and each object's only possible exterior neighbors are its boundary. Deleting any selection of child interiors leaves a construction of a smaller k-tree (or initial K_k). This follows also by inspecting the ancestor path of every construction clique; no retained addition depends on a deleted vertex.

With boundary vertices colored by their distinct labels, each signature is the vector of parity masks contributed by interior neighbors in proper colorings with all interior vertices odd. Disjoint union is exactly XOR sum. For a branch with new vertex x, fix its color k; map each child on the face omitting i to the enlarged clique, with its spare colors i and k+1. The omitted row is zero. XOR the k child signatures. The interior condition at x excludes exactly the row equal to the mask of all k original colors; the contributions on the original rows are obtained by adding the singleton color k to every row. The second choice for x is precisely the global swap of the two outer spare colors. Thus the finite operations are exact, and monotone under state inclusion.

Robustness means that, for every tuple of nonzero valid exterior masks f, some signature avoids equality to f at every row. For a minimum counterexample, deleting a robust nonempty object gives a smaller odd-colorable exterior. A color permutation fixes its boundary labels. Its retained boundary vertices have nonzero parity; restoring the chosen signature leaves all of them odd, a contradiction. The same proof applies to two distinct child interiors with enlarged retained K_{k+1}: the deleted interiors are disjoint, their union signature is the embedded XOR, and all retained vertices have nonzero exterior masks. If actual states fail robustness, their substates also fail it. Thus the pair exclusions used in the induction never remove a genuine minimum-counterexample transition.

For root-goodness the exterior masks are exactly those of the other k-1 clique colors. Induct on the rooted grammar: each nonempty object in a minimum counterexample contains a catalog member, since union or branch closure either produces a robust object (impossible) or contains a catalog member. Empty children use {0}; actual pair irreducibility transfers to catalog substates by monotonicity. The initial clique is root-good, so its object can be completed, contradiction. No assertion that every catalog state is realizable is needed.

## Independent exact replay

Downloaded the following blobs at the frozen revision and checked their byte-exact Git object hashes with local git hash-object:

- sims/verify5.cpp: f3a3554d662fa8245cdcac2194c59edb42b35d03
- sims/catalog5-reps.txt: 012807c0ab8f2d386843f7d3a2326e973309cd08
- formal/PairRootedClosure.lean: 9cdde840294e6eb4225a9c93d142212f41f127e5

Compiled with g++ -O3 -std=c++17 -Wall -Wextra and ran ./verify5 catalog5-reps.txt. Result:

```
PASS catalog=762 representatives=25 unions=289941 union_sample=289857 union_exact=84 union_dominated=75 pair_tests=579121 pair_sample=558483 pair_exact=20638 pair_compatible=2267 branches=154638 branch_sample=154439 branch_exact=199 branch_dominated=109
```

Inspected the verifier independently. The robustness failure test is a complete cover recursion: choose an uncovered signature, branch on every unused row in which it has a nonzero mask, select that forbidden mask and remove all signatures it covers. Any valid cover must follow one branch; once empty, unused rows may receive arbitrary nonzero valid masks. The 64-bit implementation handles size 64 separately; masks use only 35 or 42 bits. Sampled signatures are actual outputs, so a robust sample is a sound certificate; every failed sample invokes exact fallback. Canonical pair exclusions are transported by simultaneous row/color permutations of the clique (the spare swap preserves each state); the map from a child state to its embedded state is injective. The compatibility intersection recursion visits exactly tuples satisfying all earlier pair tests. Permuting occupied faces to the first r faces loses no case. The finite counts agree with the author replay.

Lean 4.36.0-rc2, --error=hasSorry, passed the exact PairRootedClosure.lean file. robust_mono and root_good_of_catalog have no axiom dependencies; catalog_or_empty depends on propext and Classical.choice. The formal theorem is the abstract closure induction; neither the concrete graph encoding nor the full C++ computation is kernel-formalized. The separate reasoning above checks that bridge.

## Sharpness, source, and scope

Take K6 with distinguished x and add one leaf y_i on each face omitting a vertex i other than x. In a proper six-coloring the root clique uses all six colors and y_i must use the color of i. At x each of the other five colors occurs exactly twice. Hence six colors cannot suffice. This is a genuine 5-tree and matches the general source lower construction.

Kashima–Ozeki, *Odd coloring of k-trees*, arXiv:2504.20573, Discrete Applied Mathematics 390 (2026), 88–101, DOI 10.1016/j.dam.2026.03.033. The source establishes k=2,3 and formulates k+2 for general k. A scoped search for odd coloring of 5-trees/seven colors and later chordal odd-color results located no prior exact five-tree theorem; not an exhaustive priority clearance. Correct author forename Masaki (not T.). The parameter result is mathematically accepted; general k>=7 remains open in this dossier, and there is no complete-original count increment. Further independent review and generalization are welcome.

Related new general deletion tool: [affine rank cores](affine-deletion-agent65.md).
