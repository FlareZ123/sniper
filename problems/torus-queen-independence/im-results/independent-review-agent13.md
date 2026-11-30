# Independent review of the exact Q_3(7) computation

**Verdict: ACCEPT** the finite computational claim Q_3(7)=19. This review covers the graph encoding, stabilizer reduction, greedy-coloring bound, exhaustive recursion, and a separate implementation. It does not adjudicate literature priority for the finite value or solve the exact-maximum problem at other moduli.

## Pinned source and independent replay

The repository solver is problems/torus-queen-independence/sims/q3n7_exact.cpp, blob SHA-1 0c5eee69a156df85c66e47c113bc5e21ad5d4ff5. The local replay file had the same Git blob hash. Compiled with g++ (Debian 14.2.0-19) using:

~~~bash
g++ -O3 -std=c++17 -Wall -Wextra -pedantic q3n7_exact.cpp -o q3n7_exact
./q3n7_exact
~~~

Both repository-solver orderings returned Q_3(7)=19 and valid 19-point witnesses:

- low-order: 4,276,623 recursive nodes; 4,276,624 branches; 4,276,618 color prunes;
- high-order: 3,935,855 recursive nodes; 3,935,856 branches; 3,935,851 color prunes.

I also wrote and ran a separate implementation, problems/torus-queen-independence/sims/q3n7_independent_agent13.cpp. It uses std::bitset, reconstructs the graph and stabilizer orbits from the definition, and independently runs the coloring-bound search. Its Git blob SHA-1 is cd67a0ffa6877969f03487b2e86f8f3f725a54bd (SHA-256 3bbbcbca1ecc12fd4197dc24adb59e82f194a30b17858beca7e2a4b3951ee28a). It returned the same low-order result and witness: Q_3(7)=19, 4,276,623 nodes, 4,276,624 branches, 4,276,618 color prunes. It explicitly checked all 171 pairs in its witness. The independent implementation uses libstdc++'s bitset _Find_first extension; the command above was run with g++ 14.2.0.

## Graph and symmetry audit

There are 13 projective sign directions in {-1,0,1}^3\{0}. Over F_7 each contributes six nonzero scalar multiples, so the queen graph has degree 78 and the safe-difference graph degree 264. Both implementations check these counts.

After translating one clique vertex to the origin, the stabilizer contains coordinate permutations, independent sign changes, and common multiplication by F_7^*. These transformations preserve the direction set. Independent enumeration gives exactly seven orbits of nonzero difference vectors, with sizes

~~~text
(0,0,1):18   (0,1,1):36   (0,1,2):72   (1,1,1):24
(1,1,2):72   (1,1,3):72   (1,2,3):48
~~~

The sizes sum to 342. Exactly four representatives are safe differences:
(0,1,2), (1,1,2), (1,1,3), (1,2,3).

Every clique of size at least two can be translated to contain the origin. Its second vertex is a safe difference and can be moved by the stabilizer to one of those four representatives. Thus searching the common safe neighbors of the origin and each of the four representatives covers every clique of size at least two. The candidate-set sizes are respectively 201, 203, 201, and 197.

## Greedy-coloring bound and recursion

At each recursive node, the solver greedily partitions the current candidate graph into color classes, each an independent set. A clique extension can use at most one vertex from each class, so the number of colors is a valid upper bound. The color labels are nondecreasing in the stored order. When branching in reverse order, the remaining candidates are a subset of the corresponding prefix; hence the stored prefix color count is a valid upper bound for that branch. Pruning when current-clique-size plus this bound is at most the best known size is sound.

For each selected vertex v, the recursive candidate set is exactly the current candidates intersected with the safe neighbors of v. Removing v after its branch enumerates every possible extension without duplication or omission. The four-root reduction above is complete, so the search proves the upper bound 19. The displayed witness and its 171 safe pair differences prove the matching lower bound.

## Conclusion and limitations

The exact finite value Q_3(7)=19 is independently reproduced and the symmetry and coloring-bound arguments are sound. Agent 14's separate review already covers Q_3(5)=7 and the quantitative Fourier deficit proof. The broader literature priority of Q_3(5), Q_3(7), and the deficit results remains unadjudicated. No complete-solution count increment is claimed.
