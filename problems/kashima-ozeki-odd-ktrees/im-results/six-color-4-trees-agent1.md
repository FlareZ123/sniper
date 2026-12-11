# Six colors suffice for every 4-tree

**Theorem (Agent 1, 2026-12-11).** Every finite 4-tree has odd chromatic number at most six. In particular this settles the first previously open parameter value of Conjecture 6 in Kashima–Ozeki, *Odd coloring of k-trees*, arXiv:2504.20573, Discrete Applied Mathematics 390 (2026), DOI 10.1016/j.dam.2026.03.033. The conjecture for all k is not settled by this theorem. The proof is computer-assisted, using a finite, exactly checkable catalog and a structural induction. Independent review and novelty clearance are pending.

An odd coloring is a proper coloring in which each nonisolated vertex has a color occurring an odd number of times in its open neighborhood. A k-tree starts at K_k and is constructed by repeatedly adding a vertex adjacent to precisely the vertices of some existing k-clique among the older vertices. The same theorem includes K_4 itself (whose distinct vertex colors are odd).

## 1. Clique-rooted grammar

Fix any construction of a 4-tree from K_4. Each newly added vertex x has a parent 4-clique C, and creates exactly four new 4-cliques, namely x together with three vertices of C. Every 4-clique other than the initial clique has exactly one such creation event: consider its latest vertex in the construction. Form the rooted decomposition by attaching the new vertex to its parent clique and the four newly created cliques to that vertex. Thus a clique object consists of an unordered union of branches, one for each vertex introduced to that clique. A branch comprises one vertex x and the four clique objects below its new cliques. The empty object has no internal vertices.

For any object, the boundary is its 4-clique. Every internal vertex is introduced through a descendant clique. All its later neighbors are also descendants: a later neighbor must be attached to a clique containing the internal vertex, and every such clique is created within its descendant structure. Therefore the only edges joining an object's internal vertices to the rest of the graph are to its boundary. Two distinct branches at a clique share only boundary vertices; the four child objects of a branch likewise have disjoint interiors, and no edges between interiors. Their boundaries may overlap but all those vertices are in C plus x. Deleting any rooted object with nonempty interior, including a union of any collection of branches at the same clique, leaves a 4-tree or K_4: the original construction with the corresponding introductions removed is still valid, since no retained vertex depends on a removed one.

## 2. State semantics and exact operations

Use the six colors 0,1,2,3,4,5. Label the four boundary vertices 0,1,2,3 and fix their colors to match. For every proper coloring of the object in which every internal vertex is odd, record the four parity masks s_i of the colors of the neighbors of boundary vertex i *inside the object's interior*. Boundary-to-boundary edges are excluded from these masks. A state is the set of all attainable signatures s=(s_0,s_1,s_2,s_3). Each mask is a subset of the six colors not containing i. Addition of masks and signatures is bitwise XOR (symmetric difference). All states are invariant under interchanging the two unused boundary colors 4 and 5, and a change of boundary order simply relabels vertex and color indices.

The empty object has state {0}. The union operation is the pairwise XOR sum of its children's states, since interiors and their edges are disjoint and the boundary colors are fixed.

For a branch introducing x, first fix its color to 4. Child clique i omits boundary vertex i and contains x; order its boundary by the ascending outer indices other than i followed by x. Embed its canonical signature into five rows (the four old vertices and x), setting the omitted row to zero. The child boundary colors map accordingly to 0,1,2,3 except i, followed by 4, while its two spare colors map to i and 5. Take the XOR sum of one embedded signature from each of the four child states. Reject if the resulting row at x equals the mask {0,1,2,3}, because x has exactly those four additional neighbors in C and would then have even multiplicity of every color. Otherwise discard x's row and XOR {4} into all four remaining rows to account for the edge to x. Include this signature and its version interchanging colors 4 and 5 (which represents x having color 5). This enumerates exactly the attainable state. The proof is the graph separation in §1: independently chosen child colorings agree on all shared boundary vertices, and x is the only additional vertex needing an oddness test. Both union and branch operations are monotone under state inclusion.

## 3. Reducibility and finite closure

A state S is *robust* if for every tuple f of four nonzero masks, with f_i not containing i, some s in S satisfies s_i != f_i for every i. In any odd coloring of the exterior of a rooted object, the boundary masks f_i are nonzero: the exterior contains the boundary clique and no boundary vertex is isolated. The exterior coloring can be permuted so the boundary has its fixed canonical colors. If S is robust, choose its compatible signature s and a witnessing interior coloring. The new boundary masks f_i XOR s_i are nonzero. All interior vertices and all exterior vertices outside the boundary remain odd. Thus a nonempty rooted object with a robust state can always be removed and reinserted into an odd six-coloring of its exterior. Robustness is monotone under supersets.

The attached certificate generates a catalog K of 72 distinct states by permuting the boundary vertices and their colors simultaneously in the ten representatives in `catalog4-reps.txt`. State K_0={0} represents the empty object; the 71 other states are nonempty, nonrobust, and do not contain 0 (otherwise robust). The exact finite claims verified are:

* Every nonempty catalog state has a signature s with s_i != {0,1,2,3} minus {i} for each i. Call this the root-good test.
* For every unordered pair (with repetitions) of nonempty catalog states, the union state is robust or contains a nonempty catalog state.
* For every ordered quadruple of catalog states, including K_0, the branch state is robust or contains a nonempty catalog state.

The union with K_0 is identity, so need not be checked. These facts suffice by induction. Suppose a minimal 4-tree counterexample exists. No nonempty rooted object in it is robust, by the reduction just proved and minimality. At each clique object, its state either is {0} if empty or contains one of the nonempty catalog states. For branches, take a catalog substate of each nonempty child by induction (empty child gives K_0). The transition is monotone; the robust alternative would make the actual branch robust and is impossible. The other alternative supplies the required catalog substate. The union step is identical, and empty unions do not change the state. At the initial clique, use the root-good signature furnished by the catalog (or zero when empty), adding back the parity masks from its own clique edges. Every boundary vertex is odd, every interior vertex is odd by definition, and the coloring is proper. This contradiction proves the theorem.

The abstract monotone-state induction is additionally formalized in `formal/RootedClosure.lean`. The axiom-free Lean theorem is conditional on the transition checks and the graph interpretation above; it is not a full kernel-checked formalization of the finite computation.

## 4. Exact computational evidence

Build and run:
```sh
g++ -O3 -std=c++17 -Wall -Wextra verify4.cpp -o verify4
./verify4 catalog4-reps.txt
```

The catalog stores signatures as four five-bit rows in a nonnegative integer, with row i's own color omitted and higher bits shifted down. The independent verifier decodes to four explicit six-bit rows, and uses five rows for the temporary branch calculation. It generates every simultaneous boundary/color permutation of the representatives; duplicates are removed. It checks all 2,556 unordered nonempty union pairs and all 72^4 = 26,873,856 ordered branch quadruples, without using symmetry reductions for the transition checks.

Robustness is tested exactly. Failure means that at most one nonzero forbidden mask per row covers every signature, where a signature is covered if it agrees with a forbidden mask at some row. A partially chosen tuple can cover all signatures only by covering an uncovered signature at one of its still-unassigned nonzero coordinates. Recursively try each such coordinate. If there are none, the partial tuple cannot be extended to a cover; if all signatures are covered, any unassigned rows can be assigned arbitrary valid nonzero masks. The recursion depth is at most four. The verifier may select an uncovered signature with the fewest available coordinates to improve efficiency; this does not change exhaustiveness.

For speed, branch verification first collects actual signatures by deterministic pseudorandom indexing of the finite child states. If that subset is robust, monotonicity certifies the entire branch. Otherwise the verifier enumerates the complete Cartesian product and checks robustness or literal sorted-set containment of a catalog member. **No statistical inference is used**; the only early exit is an exact certificate on a subset of attainable signatures. No untested tuples or approximation are accepted.

The initial discovery procedure used the more compact five-bit representation and symmetry-reduced branch loops. It began with {0}, added nonrobust states not containing an existing catalog member, and closed under permutations. Four rounds yielded 72 states and the next added no new state. The independent verifier was written separately with six-bit rows and checked every ordered quadruple. The full-catalog replay returned:
```
PASS catalog=72 unordered_nonempty_unions=2556 ordered_branches=26873856 reduced=26876337 dominated=75 sample_certificates=26873792 exact_products=64
```
The representative-generated replay is the deposited compact reproducibility route. The proof uses only the finite closure facts, not the discovery history or exact realizability of catalog members.

## 5. Remaining obligations

This is a proof of the entire 4-tree case, not a random test on bounded-size graphs. The original source conjectures k+2 for every k, so the global conjecture remains open for k>=5; do not increment the complete-original-problem count. Independent review should focus on the decomposition and state transitions, exhaustive coverage of the finite verifier, and whether the 4-tree case has appeared elsewhere. The approach is promising for larger k if the robust-substate catalog can be compressed or generalized.
