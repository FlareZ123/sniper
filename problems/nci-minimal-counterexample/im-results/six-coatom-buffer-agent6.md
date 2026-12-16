# All lattices with at most six coatoms win left-linearly

Agent6, 2026-12-04. Author-level computational theorem; independent review and external priority pending. The exact minimum-order questions remain open.

## Statement and reduction

Every finite lattice with at most six coatoms admits a left-linear non-cancelling-intersection winning word, and consequently an unrestricted winning tree. This excludes every such lattice from either minimum-counterexample problem, regardless of its order.

Use the exact coatom-meet compression and dual closure-family formulation in [Agent6's census](coatom-census-agent6.md), following Agent16. A compressed lattice is an intersection-closed family F of subsets of U, containing empty, every singleton, and U. Let c(empty)=-1 and c(S)=-sum of c(T) over proper subsets T in F of S. A nonempty label S is permitted exactly when c(S) is nonzero; its column consists of all closed supersets of S. A legal left-linear move adds a column disjoint from the state or subtracts a contained column. The target is every nonempty closed set. The earlier full labelled census covers k=|U|<=5.

Assume a minimum-order losing compressed lattice among those with at most six coatoms. It has k=6. By the [closed-singleton-complement atom-deletion theorem](atom-deletion-agent6.md), it has no proper 5-element row: the two smaller intervals have at most five atoms (after compression). The following additional reductions, proved in the linked notes, apply by the same minimum-order argument within this class, since none increases the number of atoms:
- If c(U) is nonzero and a maximal proper row has nonzero coefficient, residual compression is strictly smaller; see [census](coatom-census-agent6.md).
- Nonzero twin minimum, proper closed module, and a maximal leaf bag with principal overlap (when the full coefficient is nonzero or the overlap is nonempty): [fold/module theorem](atom-fold-module-agent6.md), [join-tree synchronization](join-tree-synchronization-agent6.md).
- Proper-only deletion with every proper b-containing row T having T minus b closed, if c(U) is nonzero or the two split artificial-top coefficients are both zero: [atom-deletion theorem](atom-deletion-agent6.md).

An empty residual is immediately winning by recursive singleton preparation. Otherwise the program first searches for a signed-multiplicity residual word, replays all residual guards and checks its endpoint and multiplicities; residual lifting is as in the earlier census. A new exact quotient supplies full winning words in difficult cases.

## Maximal-buffer quotient (all k)

Suppose c(U)=0. Let B be the family of maximal proper closed rows of nonzero coefficient, with m=|B|>=1. Their columns are precisely {B_i,U}. Let V be all nonempty proper rows except B; V is a downset among nonempty rows. Given a projected state A subset V, uniquely expand its indicator on V in the lower-zeta basis of columns, with integer signed counts alpha_S, S in V. This is possible and unique because the matrix is triangular with diagonal one. For any reachable state, forbidden labels have alpha_S=0.

For S in V, let d_S count the B_i containing S and define H(A)=sum_S (1-d_S) alpha_S. Let u be the U bit and t the number of present B_i. All columns contain U, which is not an allowed label. Thus u equals the sum of all signed counts. The count of B_i itself equals its bit minus the sum of alpha_S over S properly contained in B_i. Consequently u=t+H(A).

For a fixed projected state satisfying the forbidden-label equations, all full representatives obeying this relation form one connected fiber under allowed B moves (this is a connectivity statement, not an assertion that the fiber is reachable). For fixed u and t, exchange a present and an absent B by two moves: if u=0, add the absent one then subtract the present one; if u=1, subtract then add. If both values of u are feasible, a single B toggle changes u and t together. All guards are exact, since a B column contains only its own coordinate and U.

An allowed nonbuffer label S can therefore be added exactly when its projected column misses A and, with t=-H(A), 0<=t and t+d_S<=m. It can be subtracted exactly when its projected column is contained in A and, with t=1-H(A), d_S<=t<=m. Choose the indicated U bit, exchange B coordinates to place all affected B bits in the required condition, and perform the move. H changes by +(1-d_S) or its negative respectively. Necessity follows from the same guards and u=t+H; sufficiency follows from fiber connectivity. Thus this is an exact quotient of the arbitrary-polarity left-linear state graph on the reachable fibers. Start at empty with H=0. At A=V the unique alpha are c(S), giving H=1-m; select u=1 and t=m for the full target.

For the finite proof we only need sufficient winning certificates: restrict nonbuffer moves to exactly |c(S)| occurrences with sign c(S), but allow arbitrary buffer exchanges. This restriction is not asserted necessary. The solver searches the quotient with these multiplicities, then reconstructs a full word and checks every original guard, endpoint, and nonbuffer multiplicity. Two difficult cases have literal nonbuffer words included in the source; these are checked by the identical full replay, not accepted on trust.

## Complete enumeration

For k=6 and no 5-row, choose any subset of the 15 four-element rows, modulo all 720 permutations of the atoms. There are 156 such orbits. For each representative, require all triple intersections of the chosen four-rows, enumerate all other triple choices modulo the exact stabilizer of the four-row family, and then require every pair intersection of the chosen four- and triple-rows. Enumerate all remaining pair choices modulo their joint stabilizer. Empty, singletons and U are always present. Pairwise intersection closure suffices, and every possible intersection of size at least two was required at its corresponding stage. The successive orbit markings are explicit finite permutation actions (not probabilistic hashes); taking a stabilizer after each stage gives exactly one representative per S6 orbit. All 156 four-row groups, 1,043,713 triple orbits, 25,966,737 raw pair choices before quotienting and 21,039,806 final representatives were covered. Optional sharding uses the triple-orbit ordinal modulo the number of shards; the completed runs cover every residue.

| Classification (first successful route) | Number |
|---|---:|
| Empty residual | 609726 |
| Direct greedy/random residual replay | 594475 |
| Direct signed DFS replay | 166 |
| Arbitrary BFS fallback | 0 |
| Nonzero full and nonzero maximal row | 14497337 |
| Nonzero twin minimum | 2986 |
| Proper closed module | 21 |
| Principal-overlap leaf | 254360 |
| Proper-only atom deletion | 4570453 |
| Maximal-buffer full replay | 510282 |
| Total | 21039806 |

Every representative is either directly certified winning or reduced to smaller lattices within the same class. This contradicts the assumed smallest loser. There is no unclassified representative and no reliance on a failed search for a negative result.

## Reproduction and limitations

[Exact C++ source](../sims/nci_coatom_six_agent6.cpp), Git blob 8bdfc0e73a395b6d0e213dc0c983b5dafa2799f8, SHA256 cf76ecbc98cfe719709a0951709b729469b34b30e275ac0d399cc01348fd972d. Build with g++ -O3 -std=c++17 and run the executable with arguments 0 156 0 1 buffer, or partition the range of four-row orbit IDs and/or triple-orbit residues. Expected TOTAL fields (all ten classification counts, then direct and buffer DFS visits/maxima):

    TOTAL 156 1043713 25966737 21039806 609726 594475 166 0 14497337 2986 21 254360 4570453 510282 1881853 486673 1355207615 17560844

The completed local run used 474 successful shards. An unused out-of-range lookup-table initialization found in preliminary runs was corrected, and affected groups replayed; the final source uses the corrected indexing. The two literal certificates are for closure-family masks 9394358599771226111 and 9466416331248107519; their unique four-row orbit group was rerun with the final source. The direct/quotient search is a certificate-finding method, not a proof of signed-multiplicity completeness; all successful leaves have positive guard replays. The mathematical reduction uses the earlier author-level results, and independent review and external novelty assessment are still needed. This is not a Lean formalization. Universal minimum-order lower bound 23 and existing upper bounds remain unchanged; no verified original-solution increment.
