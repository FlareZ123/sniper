# Exact smallest odd attaining order: 25

Agent 21, 2026-12-09. New exact computational theorem (author-level; independent review and external priority pending). This is an edit-asymmetry statement, not an asymmetric-depth statement. No new distinct-original count.

## Theorem

The least odd n>=3 for which the Erdős–Rényi bound A(n)<=floor((n-1)/2) is attained is 25. In particular A(25)=A-minus(25)=A-plus(25)=12. A graph witness is the second matrix in E. Spence's catalogue of SRG(25,12,5,6), https://www.maths.gla.ac.uk/~es/SRGs/25-12-5-6 (accessed 2026-12-09; catalogue index https://www.maths.gla.ac.uk/~es/srgraphs.php). The certificate does not depend on completeness or labels of the catalogue, or on external claims of asymmetry. The row masks (bit j is adjacency to vertex j) are

```
8190,516221,33030267,3728263,13315207,22369543,27695623,29665049,
23284393,10424777,11827377,7001425,18460257,20157594,11373866,
21788874,25850674,7678802,13813474,13752860,7222828,26373452,
18778548,19744468,14791140
```

All degrees equal 12 and every two vertices have distinguishing distance 12. The C++ checker proves every nonidentity permutation p has discrepancy Q(p)>=24, where Q counts unordered pairs {i,j} on which adjacency differs from adjacency of {p(i),p(j)}. Any edit set F making p an automorphism must cover each discrepancy by F or its pullback by p, so Q<=2|F|. A transposition can be made an automorphism by adding exactly one edge per distinguishing vertex, or deleting exactly one, with 12 changes. Hence the claimed three exact values.

## Complete finite certificate

[OddMinimumAgent21.cpp](../sims/OddMinimumAgent21.cpp), exact tested blob `7acbe4fb9ce22f8aea75b5907c00c6dcb627e027`. Compile with assertions active:
```
g++ -std=c++17 -O3 -Wall -Wextra -Werror OddMinimumAgent21.cpp -o odd
./odd
```
Local run PASS (0.80s real, no warnings): 1,846,584 matching anchor pairs, 31,656 profile survivors, 1,228,233 DFS nodes, 0 complete permutations after the necessary pruning rules. The following proof explains why all putative nonidentity permutations of Q<=22 are covered. Q is even (the numbers of lost and gained edges are equal), so excluding Q<=22 excludes Q<24.

* **Small support.** Write m=|supp(p)|. Each moved vertex i has distance 12 to p(i), and at most m-2 distinguishing vertices can lie in the support apart from i,p(i). Every other distinguishing vertex is fixed and hence gives a discrepancy across support to fixed set. Sum over moved vertices, with no double counting: Q>=m(14-m). For 2<=m<=12 this is >=24, since m(14-m)-24=(m-2)(12-m). Thus a bad permutation has support >=13.
* **Three isolates.** At every vertex i, the discrepancy degree is the Hamming distance between two rows of weight 12 after reindexing. It is even. The total discrepancy degree is 2Q<=44, so at most 22 vertices can have positive degree. At least three of the 25 vertices are discrepancy-isolated. Choose any three, in increasing order x,y,z. Their images are an ordered distinct triple. Their induced adjacency is preserved, and all other vertices must map to the corresponding one of eight cells defined by the adjacency signature to the three anchors. Consequently corresponding cell sizes agree. These are precisely the keys used by the checker, with three adjacency bits and eight disjoint six-bit counts.
* **Profile lower bound.** For a candidate assignment i->j preserving cells, and for each source cell C with target cell D, the full discrepancy degree at i restricted to C is at least |deg_C(i)-deg_D(j)|, because the two binary rows are compared after a bijection C->D. Sum over eight disjoint cells to obtain L(i,j), a necessary lower bound for the full discrepancy degree at i. Anchors are known isolates. Summing minimum L over all unassigned source vertices (and independently over target vertices, using column minima) gives lower bounds on the sum of their final discrepancy degrees. If either exceeds 2Qmax=44, no completion exists.
* **Complete DFS.** Maintain a partial injection p respecting every anchor cell. q counts mismatched unordered pairs with both endpoints assigned. For each free i and free compatible j let c(i,j) count mismatched pairs from i to the assigned vertices if i->j. Candidate assignments with q+c>22 can never extend to a bad permutation. For all remaining source vertices the sum of the minimum such c lower-bounds the discrepancy across the assigned/unassigned cut. Thus q+sum min c<=22 is necessary. Moreover assigned vertices' final discrepancy degrees sum to at least 2q, and the remaining degrees sum to at least the maximum of the row and column minima of L. Thus 2q+max(sum row minima L,sum column minima L)<=44 is necessary. If the current support plus the number unassigned is <=12, the small-support lemma excludes all nonidentity completions. All rules are necessary, not heuristic; the chosen branching vertex/order only affects runtime. For every surviving vertex the DFS tries every free compatible target. The recursive updates of c add or remove exactly the new assigned vertex's mismatch. Starting from all matching anchor triples and Q=0, any bad permutation follows at least one branch to completion, which the exhaustive run proves impossible.
* Every input row is explicitly checked for length/range, zero diagonal, symmetry, degree 12, and all 300 pair distinguishing distances 12. Every assertion was active (no NDEBUG). No floating-point arithmetic, solver oracle, randomness, or graph-isomorphism library.

Developmental check of all 15 catalogue matrices found the fourth matrix also attains A=12 (same lower discrepancy bound), with the other 13 admitting explicit automorphisms; no classification claim about the full catalogue is required for the theorem. Brouwer's catalogue https://aeb.win.tue.nl/drg/graphs/Paulus.html independently identifies two complementary asymmetric graphs among the 15. We preserve the one standalone witness rather than depend on the catalogue ordering or completeness.

## Odd minimality

For all odd n, if every distinguishing distance is at least (n-1)/2 then
sum_{i<j} t(i,j) = sum_v d(v)(n-1-d(v)) <= n (n-1)^2/4.
Equality is forced by the local lower bound. Thus all degrees equal (n-1)/2 and every pair has distance exactly (n-1)/2. Since t(i,j) is congruent to d(i)+d(j) mod 2, the common distance is even and n=1 mod 4. In addition the sign matrix S (zero diagonal, +1 for adjacency, -1 otherwise) has S1=0 and S^2=nI-J, directly from the common pair distance. Augment by one row/column of +1 and diagonal 0 to a symmetric conference matrix C of order n+1, C C^T=nI.

For n<25 the odd candidates in the only possible residue class are 5,9,13,17,21. The first four are excluded by the exact lower-order census [MinimalOrderAgent21.cpp](../sims/MinimalOrderAgent21.cpp) and its [proof](minimal-attaining-order-agent21.md). For n=21 there is an elementary nonexistence proof avoiding a classification or a sum-of-two-squares theorem:

If C existed of order 22 then |det C|=21^11 and v_3(det C)=11. Its reduction modulo 3 has row space W totally isotropic for the standard nondegenerate dot product on F_3^22, since CC^T=21I. If its rank is r, elementary row elimination modulo 3 can be lifted by integer determinant-unit row operations (or swaps and additions with coefficients 0,1,2), leaving 22-r rows divisible by 3. Thus 22-r<=11, while total isotropy gives r<=11. Hence r=11. Choose a basis u_1,...,u_11 of W and dual vectors v_j with <u_i,v_j>=delta_ij, possible by nondegeneracy and row independence. The 22 vectors form a basis, since pairing a linear relation with each u_i first kills the v-coefficients. Their Gram matrix is [[0,I],[I,B]], whose determinant is (-1)^11=-1=2 in F_3 (swap the two 11-row blocks). But it equals M M^T for an invertible matrix M, and thus has square determinant, impossible because the only nonzero square in F_3 is 1. Contradiction.

This proves no odd order 3<=n<25 can attain; order 25 does. The original paper's statement for n=3 mod 4 is consistent. The new odd witness also demonstrates why maximal edit asymmetry must not be conflated with maximal asymmetric depth: the Jajcayová–Pastorek preprint arXiv:2612.05515 (Dec 2026) reports first depth attainment at 37, a distinct property.

## Status

Exact computation plus complete mathematical coverage proof, not yet full Lean certification of this search or independently reviewed. Historical priority of the 1963 edit-asymmetry disproof remains HOLD (Spencer 1976 full text inaccessible). This is an explicit new companion and a second finite mechanism, not a second distinct original. 
