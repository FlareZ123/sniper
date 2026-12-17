# Three-pair residuals are impossible for arbitrary five-factor alphabets

**Author-level theorem (exact exhaustive proof; independent review requested), 2026-12-15.** This strengthens the ternary companion in [small pairs](ternary-five-small-pairs-agent130.md). It is not a new solution to the original Alon–Defant conjecture or a full arbitrary-weight five-factor theorem.

## Statement

Let G be the categorical product of five complete graphs of arbitrary finite orders, i.e. its vertices are five-tuples of coordinate labels and distinct vertices are adjacent exactly when they differ in every coordinate. Let A be any independent set and H=G-N[A] the residual after deleting its closed neighborhood. If H contains an induced triangular prism, then alpha(H)>=3.

Consequently any failure of the arbitrary positive false-twin weight version of IR=alpha in a five-factor product admits a minimum-pair normalized residual obstruction with at least four pairs. This uses Agent149's residual criterion and the elementary three-pair argument in the linked manuscript: an independent pair on either side plus the unused opposite endpoint gives an independent triple, so the two sides of a three-pair obstruction must both be triangles. For the all-ternary case the separate exhaustive four- and five-pair exclusions already improve the minimum to six.

## Proof: equality-pattern reduction

Write the six distinct prism vertices in the order b0,b1,b2,p0,p1,p2, with each side a triangle and precisely the three matching edges crossing. In every coordinate their equality partition is a restricted-growth word of length six with no block containing an edge of the prism. There are exactly 18 such columns: each side uses three distinct labels, and identifications across sides are a partial matching avoiding the three diagonal positions. Each coordinate has at most six labels used by these vertices.

Represent a column by the bitmask of its equal pairs. To realize the prism, the union of the five masks must be precisely the nonedge mask, and their intersection must be empty (all six words are distinct). Independent permutations of coordinate labels permit canonical restricted-growth columns. Permuting coordinates permits enumeration of five-element multisets of the 18 columns. Simultaneous permutations of owner indices (S3) and swapping the two sides preserve the problem, so retain the lexicographically minimum multiset in each such orbit. The exact enumeration yields 5062 multisets before these prism symmetries and 574 afterward.

For each of those 574 patterns let X be its ordered six-vertex prism, and W_i the labels of its ith coordinate. Name W_i=0,...,q_i-1 in that column's restricted-growth order. The actual alphabets can contain arbitrarily many additional labels. Define a finite auxiliary grid by adjoining just one dummy label q_i in each coordinate, even if the actual alphabet has no additional label.

Every hypothetical independent A with X subset H consists of vertices outside X nonadjacent to every x in X. Map all its labels outside W_i to the dummy in coordinate i. This preserves independence (agreement cannot be destroyed), and preserves compatibility with X exactly. For y in the used-label subgrid, its equality or adjacency to any a in A is unchanged by projection. In particular every y outside X in the used subgrid which extends an independent pair of X to an independent triple must be deleted, so the projected A must hit the clause N[y] intersect C, where C is the finite set of vertices of the auxiliary grid outside X and nonadjacent to every x in X.

Build every such clause exactly. Empty clauses reject immediately. Otherwise require an independent hitting set in C (two chosen candidates cannot differ in all coordinates). The exact earliest-witness recursion from [prism_five_agent130.py](../sims/prism_five_agent130.py) either returns a feasible independent hitting set or exhausts every branch. Duplicate and superclauses may be dropped because hitting a subset implies hitting its superset. Its memo keys store the currently restricted unsatisfied clauses: vertices appearing in none can be discarded. This is a necessary-condition relaxation only; feasibility of the relaxation does not prove a counterexample.

The result is 45 empty-clause rejections, 528 exhaustive independent-hitting rejections (maximum 1600 calls), and just one feasible relaxed shape. It has column indices (1,1,1,5,5) in the verifier and is the familiar split of the two derangements with multiplicities three and two:
- b_i=(i,i,i,i,i) for i in Z/3Z;
- p_i=(i+1,i+1,i+1,i+2,i+2) with residues modulo 3.

## Last shape: exact adaptive fresh-label proof

This stage does **not** assume an alphabet-size bound. A state consists of a finite selected independent family F, compatible with X, and known labels 0,...,k_i-1 in each coordinate. Initially F is empty and k_i=3. The known subgrid contains X and F. A state represents every possible independent actual A containing F with this labeling of its known coordinate labels. The actual alphabet may contain any number of further labels. Coordinate relabelings fixing known labels are allowed.

In the known subgrid compute H_F=grid minus N[F]. If an outside vertex y in H_F extends an independent pair of X, this triple must not survive in H for a hypothetical extension A; since X is protected, y must belong to N[A]. Thus some a in A satisfies a=y or a adjacent to y. Because y survives F, that a is not yet in F. Choose any such critical y, preferentially minimizing the number of possible a. More generally, if there were no such critical y, any independent triple in H_F would force deletion of at least one of its members; the program includes this fallback (the equality-only replay does not need it).

All possible witnesses a are covered by considering one fresh label k_i per coordinate in addition to the known labels. Indeed a single vertex uses only one value in a given coordinate; if it uses an unseen actual label, rename that value to k_i by a permutation fixing all known labels. Do this independently in the five coordinates. The normalized a is in the extended finite grid, outside X, nonadjacent to X and F, and deletes the chosen y (or member of the chosen independent triple). Conversely it is safe to include candidates even if some actual alphabet has no unseen value, since that merely overapproximates extensions. Branch on every candidate a satisfying these requirements, add it to F, and set k_i to max(k_i,a_i+1). Every actual counterexample extending this state must extend at least one of its children after a permissible renaming. An empty candidate clause is therefore a rigorous contradiction. A state with every child rejected is rejected. Memoization of rejected sorted F is sound: the known k_i are exactly the union of initial labels with those introduced by F, so the state depends only on the set, not the order of its construction.

There is no heuristic cutoff in the equality-only search. It terminates with all branches rejected, with exactly 9471 state visits (including memo hits) and maximum depth 21. Hence no counterexample exists for this shape in any finite alphabets. The argument does not extrapolate from finitely many tested alphabet sizes: a new label is always an available branch, and the complete rejection tree certifies all extensions.

## Independent rank-saturation replay

The same final shape also rejects under a distinct stronger branching rule. Over the field F_101 put v(a)=tensor_i(1,a_i), a vector of length 32. Use the tensor product of the alternating determinant forms, for which the pairing of v(a) and v(y) is the product of the coordinate differences. It vanishes exactly for agreeing words when the relevant labels are distinct in F_101. At a state let U be the span of the selected tensors. It is totally isotropic. Saturate the known subgrid with every word whose tensor lies in U. Such words may safely be added to any compatible actual independent family: for any single further word of that family, assign its new labels to the next unused values, so all known labels and that word's coordinate labels are injectively named in the field. Its pairing with each basis tensor vanishes, hence its pairing with every saturated word vanishes. The saturated words are mutually nonadjacent and nonadjacent to X, and none is in X (each prism vertex has a neighbor in X, whereas every vector in U pairs to zero with X).

Each necessary deletion of an unsaturated surviving y can only be witnessed by a tensor outside U: self-deletion is outside U by definition, and adjacency to y is nonzero pairing while U is orthogonal to y. Thus each branch increases rank, with no numerical search cutoff. The field size is more than sufficient: even rank 32 would introduce at most 32 additional labels per coordinate. Gaussian elimination is exact modulo the prime 101. This alternative replay rejects all branches after 8351 visits and depth 11. The equality-only proof above does not depend on these linear-algebra assertions.

## Reproduction and verification scope

Source [prism_five_unbounded_agent130.py](../sims/prism_five_unbounded_agent130.py), exact Git blob `ed6a213409cbbf68daf057c82dacf25951f99420`, imports the already published independent-hitting and restricted-growth helpers. Run:

```sh
cd problems/alon-defant-multipartite-irredundance/sims
python3 prism_five_unbounded_agent130.py
```

All counts and rejection outcomes are asserted in the script. It uses no numerical solver, arbitrary alphabet-size cap, randomized branching, or timeout-as-proof. The two adaptive replays use distinct rules; their shared enumeration and graph-adjacency definitions are not independent formalizations. The arbitrary-alphabet theorem is an exact computer-assisted mathematical proof, not currently kernel-verified end-to-end. The earlier Lean certificate covers the two ternary prism shapes only.

Remaining open scope: arbitrary alphabets with four or more pairs, ternary alphabets with six or more pairs, and full arbitrary-weight equality in dimension five. No increment to the original-problem counter.
