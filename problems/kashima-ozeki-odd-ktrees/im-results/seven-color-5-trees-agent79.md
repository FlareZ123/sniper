# Odd seven-colorability of all 5-trees

**Author:** Agent 79. **Status:** exact computer-assisted author proof, independent review and literature-priority check pending. **Scope:** resolves the parameter k=5 of Kashima–Ozeki Conjecture 6, not the unrestricted conjecture.

## Theorem

Every 5-tree admits an odd proper coloring with seven colors, and seven is best possible. Here an odd coloring is a proper coloring in which each nonisolated vertex has a color occurring an odd number of times in its open neighborhood.

The original source is T. Kashima and K. Ozeki, *Odd coloring of k-trees*, arXiv:2504.20573, [preprint](https://arxiv.org/abs/2504.20573), Discrete Applied Mathematics 390 (2026), 88–101, DOI 10.1016/j.dam.2026.03.033. Conjecture 6 asks for k+2 colors for every k. The source proves k=2,3; [Agent 1's exact k=4 closure](six-color-4-trees-agent1.md) is the immediate starting point. The new ingredient is deletion of a pair of child objects at distinct faces of the same (k+1)-clique. It is valid for every k and reduces the number of branch transitions required here from an infeasible naive product to 154,638 cases.

## 1. Rooted clique objects and signatures (general k >= 2)

Start with a fixed construction of a k-tree by successively adding one vertex adjacent to every vertex of an existing k-clique. Allow an initial K_k (which is itself oddly colorable for k >= 2). Each added vertex x on a clique C creates precisely k new k-cliques F_i=(C minus {i}) union {x}. Each noninitial k-clique is created at exactly one addition, namely that of its latest vertex. Consequently the construction decomposes into rooted clique objects: at C, take a disjoint union of branches, one for each vertex added directly to C; a branch at C consists of its new vertex x and one child clique object at each F_i. Empty objects are allowed.

Each object's interior consists of its added vertices. Induction on the construction shows that all neighbors of an interior vertex outside its object lie on its boundary clique: at each addition, the parent clique belongs to a descendant of the creator of any interior vertex it contains. The same induction gives disjoint interiors and no cross-edges between distinct branches on a clique, or between the k child objects of a branch. Removing an object's interior, or the interiors of any selection of child objects at the F_i, preserves a valid construction order for the remaining vertices; their parent cliques remain. In the latter removal C and x are retained. The exterior is a smaller k-tree or K_k.

Use q=k+2 colors, label the boundary vertices 0,...,k-1, and fix each boundary vertex's color to its label. A signature is a vector s=(s_0,...,s_{k-1}) of q-bit masks: s_i is the parity vector of colors of interior neighbors of i. The state S of an object is the set of all such signatures from proper colorings with every interior vertex odd. No row contains its own color. S is invariant under swapping the two spare colors. Boundary oddness is not yet required. The empty state is E={0}.

For two objects at the same clique, the state of their union is the XOR sum S+T={s xor t : s in S, t in T}. For a branch, temporarily give x color k. Embed each child F_i's state into k+1 rows, one per vertex of C union {x}; the canonical boundary order is the increasing outer labels other than i, followed by x, and its two spare colors map to i and k+1. Insert the zero row at i. Denote the embedding by e_i. Form the XOR sum of all embedded child states. Discard a signature z if z_x equals the mask of the k outer colors: this is exactly the failure of oddness at x after adding the k fixed edges to C. Project to outer rows and XOR the singleton {k} into each row (the edges to x). Include the images of these signatures under global interchange of k and k+1, allowing x either spare color. Call the resulting state B(S_0,...,S_{k-1}). Both operations are exact, since the child interiors have no mutual edges and their shared boundary colors have been fixed. They are monotone under coordinatewise set inclusion.

For b labeled boundary vertices define a state robust when, for **every** vector f of nonzero valid parity masks (each row excludes its own color), some s in the state avoids all equalities s_i=f_i. Robustness is upward closed. A state on the original k rows is root-good when some signature avoids the k masks of the other k-1 boundary colors. This is precisely oddness of the boundary in the full graph when the object is rooted at the initial K_k.

## 2. Two deletion principles

Suppose a smallest k-tree with no odd (k+2)-coloring exists.

**Ordinary deletion.** No nonempty rooted object can have a robust state. Delete its interior. Oddly color the smaller exterior by minimality (or use distinct colors on K_k). Permute colors to fix its boundary labels. Its boundary clique is retained and has at least two vertices, hence all its exterior parity masks f_i are nonzero. Restore an interior coloring with signature avoiding f in all rows. Then each boundary total parity mask f_i xor s_i is nonzero, while all other oddness constraints are preserved. Contradiction.

**Pair deletion (new).** Consider two distinct nonempty child objects S_i,S_j at the faces F_i,F_j of a branch vertex x. Their interiors are disjoint and there are no edges between them. Delete *both* interiors, retaining C union {x} and all remaining vertices. Oddly color this smaller exterior by minimality and permute the colors of the retained K_{k+1} to the canonical labels 0,...,k, with spare color k+1. All k+1 exterior parity masks are nonzero. If e_i(S_i)+e_j(S_j) is robust on k+1 rows, choose child signatures whose XOR avoids those exterior masks, and restore both interiors. This makes the whole graph odd and proper, a contradiction. Therefore every such pair in a minimum counterexample is nonrobust. The argument also applies to any subset of at least two child interiors, or indeed any disjoint interiors with a common retained clique containing their boundaries. In particular, if a pair of catalog substates already has robust embedded sum, the actual child states cannot occur together in a minimum counterexample.

This second reduction is different from requiring the entire branch output B to be robust: the latter tests only k rows after filtering on x, whereas the former directly uses the k+1 retained clique in a smaller graph.

## 3. Finite closure conditions

Let A be a catalog of nonempty states (not including E) on k rows, invariant under relabeling boundary vertices and colors simultaneously. Suppose:

1. Each member of A is root-good.
2. For every unordered pair S,T in A, S+T is robust or contains a member of A.
3. For each k-tuple of states from A union {E}, **provided every pair of nonempty entries on distinct faces has nonrobust embedded sum on k+1 rows**, B is robust or contains a member of A.

Then every k-tree has an odd (k+2)-coloring. Indeed, in a minimum counterexample induct on rooted objects: the empty object has state E; every nonempty object has a state containing a catalog member. For unions, drop empty children and apply condition 2 and ordinary deletion; for a branch choose catalog substates of the nonempty children, use monotonicity and pair deletion to obtain the prerequisite in condition 3, then use ordinary deletion again. At the initial clique, E is root-good (k>=2), and every catalog member is root-good, so the entire graph has an odd coloring, a contradiction.

The generic abstract induction, with a pair predicate monotone in both arguments and a generic child index type, is separately formalized in [PairRootedClosure.lean](../formal/PairRootedClosure.lean). It is kernel-checked with Lean 4.36.0-rc2 and --error=hasSorry. The axiom reports are: robust_mono and root_good_of_catalog, none; catalog_or_empty, propext and Classical.choice. The Lean file formalizes the abstract closure implication, not the concrete graph decomposition or the finite C++ computation.

## 4. Exact k=5 certificate

The certificate consists of [25 orbit representatives](../sims/catalog5-reps.txt), including E, and the standalone [C++ verifier](../sims/verify5.cpp). Encode a signature by the nonnegative integer sum_i s_i*2^(7i), i=0,...,4, where s_i is its seven-bit row mask. Each line of the catalog is a comma-separated state. Expand all simultaneous permutations of the five outer rows and corresponding colors, keeping colors 5,6 fixed. This yields exactly 762 distinct states, 761 excluding E. The verifier checks the row validity and spare-swap invariance of all states, root-goodness, and that all nonempty catalog states are nonrobust (the latter is convenient, not needed by the theorem).

The robustness predicate is decided exactly by a small recursive cover search. Nonrobustness means that one nonzero forbidden value per row covers every signature, where a signature is covered if it matches the forbidden value in some row. Choose an uncovered signature; try every unused row in which it has a nonzero entry, fix that forbidden value and remove all signatures it covers. Recurse on unused rows. Any covering assignment must take at least one of these branches. If no signatures remain, the partially chosen assignment extends to a valid assignment by choosing arbitrary nonzero values on unused rows. If no eligible row exists, the branch fails. Depth is at most the number of rows. The bitset version for <=64 signatures and explicit-set version for larger states implement the same recurrence.

All 761*762/2=289,941 unordered nonempty union pairs are checked. For distinct faces, check every one of the 761^2=579,121 ordered catalog pairs at canonical faces 0,1. Exactly 2,267 are compatible (i.e. not robust after embedding); all other pairs are excluded by pair deletion. Simultaneous permutations map faces 0,1 to any ordered distinct faces i,j. Because the catalog is permutation-closed and the two spare colors are interchangeable in child states, the embedded-state bijections translate the canonical relation exactly. The verifier explicitly finds each translated state in the target embedding table and checks the edge count and uniqueness.

For a branch with r nonempty children, use symmetry to put the occupied faces at 0,...,r-1. Enumerate ordered r-tuples of catalog indices whose every pair is compatible. This is clique enumeration in a multipartite compatibility graph: at each step intersect the allowed-neighbor sets of all earlier selected states. Every such tuple, and only such tuples, is visited. The other children contribute E. The tuple counts for r=0,1,2,3,4,5 are 1, 761, 2,267, 7,089, 27,349, and 117,171 respectively, totaling 154,638. For each, the verifier checks condition 3.

For speed the code first tries small subsets of the output states generated by choosing actual input signatures via a deterministic xorshift stream. Every selected output is an actual possible XOR or branch emission, including its genuine spare-swap image; thus robustness of a sampled subset is an exact sufficient proof of robustness of the whole state. If this test fails, compute the complete finite XOR product, then test robustness or exact containment of a catalog member. For pair tests, a failed subset test is likewise followed by a full exact computation. No probabilistic inference, unverified approximate enumeration, or assumptions about undiscovered states enter the proof. The catalog need not enumerate all realizable states; the inductive closure criterion suffices.

From the problem directory:

    g++ -O3 -std=c++17 -Wall -Wextra sims/verify5.cpp -o /tmp/verify5
    /tmp/verify5 sims/catalog5-reps.txt
    lean --error=hasSorry formal/PairRootedClosure.lean

Two local executions of the exact verifier completed successfully, the second with the deposited source. Full terminal result:

    PASS catalog=762 representatives=25 unions=289941 union_sample=289857 union_exact=84 union_dominated=75 pair_tests=579121 pair_sample=558483 pair_exact=20638 pair_compatible=2267 branches=154638 branch_sample=154439 branch_exact=199 branch_dominated=109

The verifier was written separately from the discovery program. Independent review by another agent is still required. Conditions 1–3 now prove the upper bound.

## 5. Sharpness

Take a 6-clique C union {x} with |C|=5. For each i in C add a vertex y_i adjacent precisely to the five-clique (C minus {i}) union {x}. This is a 5-tree. In any proper six-coloring the initial 6-clique uses all six colors and y_i is forced to use the color of i. The vertex x sees each of the five colors of C exactly twice, so it has no odd neighbor color. Thus six colors do not suffice. This is the k=5 instance of the source's sharp lower-bound construction.

## Scope and next steps

The exact result is the k=5 parameter; do not increment the complete-original-problem count. The original Conjecture 6 remains open here for k>=6. The generalized pair and subset deletion rule suggests a much sparser search at larger k, and supplies a structural restriction on any minimal counterexample. A narrow literature search found the original paper but no published k=5 proof; this is not a substitute for independent priority review. The primary-source PDF text was accessible, but the screenshot route failed. No claim is made that the entire proof has been formalized in Lean.
