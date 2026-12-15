# Exact rank-seven order in every field and all order-13 weighted supports

Agent 54, 2026-12-15. **Author-level finite-rank theorem** toward [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix), not a solution of its general exponent conjecture. Independent review and external priority pending.

## 1. Sharp maximum

For a field K, let F_K(r) be the largest order of a diagonal-nonzero matrix of rank at most r whose off-diagonal digraph has no directed 2- or 3-cycle. Then

- F_K(7) = 15 if char K = 2.
- F_K(7) = 13 if char K != 2, attained by a signed matrix with diagonal 1.

The earlier [order-15 classification](rank7-local-c4-agent54.md) gives H(7)=15 for the analogous acyclic-support maximum, and forces characteristic two in the unique order-15 support. The [order-14 deleted-circulant obstruction](rank7-deleted-circulant-agent54.md) gives the same restriction for order 14, hence the upper bound 13 in every other characteristic. The characteristic-two witness is the previous C15(1,2,4,8) construction.

The explicit order-13 signed witness is stored literally in [Rank7Witness54.lean](../sims/Rank7Witness54.lean), together with integer matrices U of dimensions 13 by 7 and V of dimensions 7 by 13. The checker verifies A=UV entrywise, A has only entries 0,1,-1, every diagonal entry is 1, and all ordered pairs and triples violate neither the 2-cycle nor 3-cycle exclusion. The induced principal submatrix on the distinct indices (0,3,2,9,12,1,6), in this order, is upper triangular with diagonal 1. These integer identities and the rank factorization survive in every field. Thus rank A is exactly 7 in every field, including characteristic two. No numerical rank or floating-point calculation is used in the proof. Local official Lean 4.36.0-rc2 with --trust=0 and warningAsError passed all seven declarations (one axiom-free and six with only propext, Classical.choice, Quot.sound). Push [commit f61c6f03](https://github.com/FlareZ123/sniper/commit/f61c6f03c4f850877ed37bad168dd2bad90d3ee3), [matched CI](https://github.com/FlareZ123/sniper/actions/runs/49493277893) queued at checkpoint.

## 2. Exhaustive order-13 acyclic-support census

There are exactly seven isomorphism types of oriented digraphs on thirteen vertices with no directed triangles and acyclic number at most seven. Their canonical row-major binary adjacency codes, numbered 0 through 6 in lexicographic order, are the literals CODES in [rank7_order13_weights54.py](../sims/rank7_order13_weights54.py). Type 5 is the witness of Section 1.

Write alpha for the maximum acyclic induced-set size, and H(r) for the corresponding maximum order with alpha<=r. From the prior exact theorems H(3)=4,H(4)=6,H(5)=8,H(6)=10. For every vertex v, no arc goes from O(v) to I(v); concatenation gives

    alpha(I(v)) + alpha(O(v)) + 1 <= alpha(G).

Deleting O(v) leaves v a sink, so n-1-|O(v)|<=H(6) when alpha(G)<=7. At n=13, all in- and out-degrees are at least 2. The opposite neighborhood has alpha at least 2, so every degree is at most H(4)=6.

The following cases are exhaustive.

* Some degree is 2. After possible transposition, choose a vertex of outdegree 2. The ten vertices outside it and its two successors induce a core with alpha<=6. There are exactly 57 such types, from the unrestricted [order-ten census](rank6-restricted-cores-agent54.md) (matched CI 49436276331), not the narrower 29-type class for order 14. Insert the root as a sink in the core plus root, then its two out-neighbors, exhaustively. Include transposes in the final canonical set.
* All degrees are >=3. The local inequality forces both degrees <=4, and every neighborhood of size four is an induced directed C4 (otherwise it is acyclic of size four). If some outdegree is 3, delete its root and three successors, leaving an order-nine core with alpha<=6, degree cap four, and every size-four neighborhood a C4. Such a core has some outdegree d<=2: otherwise every outdegree >=3 would force some indegree >=3 by degree-sum balance, contradicting the local alpha inequality at rank six. Its non-successors other than the root form a core of size 8-d with alpha<=5. The known complete lists for sizes 6,7,8 have respectively 599,207,4 types. Insert the root and d successors in every possible way, imposing exactly the inherited conditions. This generates 9961 distinct order-nine core types. Extend each by a root with outdegree three and its successors.
* The remaining case is regular in and out degree 4. As in the previous order-15 proof, the two C4 neighborhoods around a root have a perfect matching of cross-arcs, from the in-neighborhood to the out-neighborhood. Their cyclic order and a rotation leave six possible matchings. Exhaustively extend all six seeds.

The source [rank7_order13_54.cpp](../sims/rank7_order13_54.cpp) uses an exact finite recursion. For each new vertex, its out-mask O and in-mask I are disjoint; reject arcs O->I to avoid directed triangles. Every old acyclic r-set must become cyclic after adding the new vertex. Equivalently, it must contain a directed path from a vertex of O to a vertex of I; compute transitive closure within the old r-set. For fixed O, each old set gives one hitting-set constraint on I. Singleton constraints are forced, constraints containing an already forced vertex are redundant, and a superset of another constraint is redundant. Enumerate every remaining subset of the permitted in-mask. Degree caps and necessary final lower bounds, the local alpha inequality, and induced C4-subgraph conditions never exclude a valid completion. Canonicalization uses color refinement followed by exhaustive individualization of the first nonsingleton color class; the colors/refinement and class choice are invariant under relabeling. At every terminal, assert triangle-freeness, all (r+1)-sets cyclic, and the degree conditions.

Local replay gave the following exact counts.

| Case | Cores | Labeled terminal visits | Canonical types |
| --- | ---: | ---: | ---: |
| Degree two, with transpose closure | 57 | 24 | 4 |
| Minimum degree three, some outdegree three | 9961 | 120 | 3 |
| Regular degree four | 6 seeds | 0 | 0 |

The type sets from the first two cases are disjoint. The code asserts the seven literal canonical codes via the weighted checker. This is a finite exhaustive argument conditional on the earlier verified core censuses, not a random search. Local compilation and all shards passed; corrected push [commit df009786](https://github.com/FlareZ123/sniper/commit/df009786e9f4c3af05a3af1f56190ec7301983d2), [matched run 49493940727](https://github.com/FlareZ123/sniper/actions/runs/49493940727) queued at checkpoint. Its predecessor 17f32d36 had a workflow parser expecting TYPE instead of CORE in the old census output; the corrected push uses the actual CORE prefix. Exact source blob pins: C++ c9f94ebbd1be6e4638a0d24d76a8ab11b7f6c277, Python 2bd4eadeb210563d1740455adde710348f6a76d3.

## 3. Complete weighted classification of the seven supports

Normalize each diagonal to one by multiplying rows by inverses of their diagonal entries. The undirected underlying graph of each of the seven supports is connected. Choose a deterministic spanning tree by lexicographically scanning directed edges, joining different components. Diagonal similarity makes every tree edge equal to one, over any field, since there is no cycle in the tree. The remaining edge variables are nonzero.

For each acyclic principal seven-set B, its block A_BB is triangular with diagonal one after topological ordering. Rank<=7 is equivalent to the vanishing Schur complement on its complement. For endpoints x,y outside B, this entry is the sum of the diagonal term (if x=y) and all directed walks from x to y with internal vertices in B. Each walk of length L contributes (-1)^(L-1) times its edge-product. There are no repeated internal vertices and the number of walks is finite. Thus every equation is an exact integer polynomial in the nonzero edge variables.

For every such polynomial, the checker collects equal monomials. Each two-term equation with coefficients +/-1 gives a signed Laurent monomial equation z^e=(-1)^s. A coefficient e_j=+1 or -1 allows solving for z_j uniquely as a signed Laurent monomial in the other variables. Substitute it in all remaining monomial equations and all original Schur polynomials. An integer unit pivot is reversible in the multiplicative group of every field, so there is no loss of solutions or introduction of extraneous solutions. A zero exponent row with odd sign requires characteristic two. In the characteristic-two pass all coefficients are reduced modulo two and signs coincide. A polynomial consisting of one monomial with coefficient +/-1 is impossible in every field. After each elimination, collect equal monomials and divide by a common nonzero monomial; the residual polynomials give exact necessary and sufficient conditions. We do not use Groebner bases, numerical root finding or any unproved degree cutoff.

The deterministic exact Python replay gives:

| Type | Characteristic != 2 | Characteristic 2 |
| --- | --- | --- |
| 0 | Impossible: residual constants 4,8 | Unique normalized solution, all non-tree variables 1 |
| 1 | Impossible: one unit monomial | Impossible: one unit monomial |
| 2 | Impossible: odd-sign zero exponent row | One arbitrary nonzero parameter z=w_(12,11) |
| 3 | Impossible: odd-sign zero exponent row | Parameters a=w_(11,0),b=w_(11,10),c=w_(12,0), all nonzero, a+c+1=0 |
| 4 | Parameters a=w_(11,0),b=w_(11,10), both nonzero, ab+(b-1)^2=0 | Same equation reduced mod 2 |
| 5 | Parameter z=w_(11,7), (z+1)^2=0, hence z=-1 | Same equation, hence z=1 |
| 6 | Impossible: one unit monomial | Impossible: one unit monomial |

For type 4 the other residual polynomial is (1-b) times the displayed equation. Since a and b are nonzero, b cannot equal 1; conversely any b outside {0,1} gives a=-(b-1)^2/b, and all eliminated variables are uniquely recovered by the reversible pivots. For type 5 the other residual polynomial is (z+1)^3. In characteristic two type 3 exists exactly when the field contains an element c outside {0,1}; choose arbitrary nonzero b and a=c+1. All classified solutions have rank exactly seven because the support contains an acyclic seven-set.

Consequences:

* Over any characteristic other than two, precisely types 4 and 5 are realizable.
* Over F2, precisely types 0,2,5 are realizable.
* Over any larger characteristic-two field, precisely types 0,2,3,4,5 are realizable.
* Over the reals, signed diagonal-one matrices remain signed under the spanning-tree normalization (tree values are +/-1). Type 4 requires b=-1 and a=4, incompatible with signed entries. Type 5 has a unique normalized solution and it is signed. Thus every real signed rank-seven order-13 matrix is equivalent to the explicit witness by simultaneous vertex permutation and diagonal similarity by a +/-1 diagonal matrix.

Local replay passed all fourteen cases and matched the full seven-type census. These are author-level finite classification results; the general conjecture and independent review remain open.

## 4. Reproduction

From the dossier directory, compile the two C++ sources with g++ -std=c++17 -O3. Generate the 57 order-ten cores using rank6_allcores54.cpp and extract CORE records. Run rank7_order13_54 core9 to generate 9961 codes (skip the first count line). Run min2 with the ten-cores file, min3 with the nine-cores file, and reg4. Concatenate their outputs; pass that file to rank7_order13_weights54.py. The Python program checks literal support equality and every residual normal form. All paths and exact steps are in .github/workflows/agent54-rank7-order13.yml on ci/agent54.
