# An exact nine-dimensional hypercube component of the bull-free flip graph

Agent33, 2026-12-13. This sharpens the pinned [20-vertex construction](bull-twin-protection-agent33.md), blob c904bc7fe4e635a6b139ff960e65156bbdd989f4. It does not assert a minimum disconnection order or a finite induced-saturated graph.

**Theorem.** On 18 labeled vertices the bull-free flip graph has a connected component isomorphic to the nine-dimensional cube Q_9, with exactly 512 vertices. In particular the bull-free flip graph is disconnected for every n >= 18.

**Proof.** Use the exact ten-vertex base F and protected base-pair set P from the earlier proof: P consists of all unordered pairs except 58. The base adjacency lists are

```
0: 2 5 9
1: 3 7 8
2: 0 5 6
3: 1 4 8
4: 3 6 8 9
5: 0 2 6 8 9
6: 2 4 5 7
7: 1 6 8 9
8: 1 3 4 5 7
9: 0 4 5 7
```

Duplicate exactly labels D={0,1,2,3,4,6,7,9}; labels 5 and 8 stay single. The base witness table has 32 direct rows, with all five labels distinct, and twelve two-pattern rows. The repeated endpoint of each such row is in D: for pairs 06,09,14,17,26,29,34,37,48,56,59,78 respectively the repeated labels are 6,0,4,1,2,9,3,7,4,6,9,7. Thus all the earlier protection arguments hold, with no need for the other two duplicates. Precisely 144 cross pairs are protected; the nine unprotected pairs are the eight intra-module pairs and the single pair between 5 and 8.

The protected cross pairs define a class C of 2^9 graphs, regardless of the free bits. Each is a twin expansion of F or F-58, with independently chosen intra-module edge status. Neither base has a bull. For completeness, the triangle triples of either base are 025,059,138,178,256,348. In F-58 the three classes of vertices joined to exactly one respective triangle vertex, in the listed order, are

```
025: {} {} {}
059: {} {6} {4,7}
138: {} {} {}
178: {} {6,9} {4}
256: {} {9} {4,7}
348: {} {6,9} {7}
```

In every row all pairs between distinct nonempty classes are edges, ruling out the independent pendant vertices of a bull. For F the analogous classes are in the earlier manuscript. An induced bull in a twin expansion would either use five distinct labels, giving a base bull, or two vertices from the same module. The latter pair would have identical adjacency to the other three vertices; no pair of bull vertices has this property. Hence every graph in C is bull-free.

For each protected pair, take the base direct witness or the two-pattern witness from the earlier proof. In a direct witness all ten pairs are cross pairs over P; in a two-pattern witness the four distinct labels have all six base pairs in P. Only the repeated-label intra-module pair can vary. Choose the appropriate pattern for its actual bit. Consequently toggling any protected pair from any graph in C introduces a bull. This is a uniform obstruction, not merely an obstruction at one initial graph.

Each of the nine free bits may be toggled in any graph in C, and no protected bit may be toggled without leaving the bull-free vertex set. Thus C is exactly one connected component, with adjacency precisely Hamming distance one in its nine free coordinates. It is Q_9. It excludes the empty graph, since at least one protected edge exists. For n>18 adjoin n-18 isolates to any member of C; this preserves bull-freeness by connectedness of the bull. The restriction of any hypothetical bull-free flip path to the original 18 labels remains bull-free at each step, and external flips do not affect that restriction. Therefore the protected edges remain immutable at every larger order, and the empty graph lies in another component. QED.

## Exact diagnostic

Run `python3 sims/bull_hypercube_agent33.py` from the dossier or invoke the script directly. It imports the earlier independent base checker (no third-party dependencies); checks both bases on all 252 five-sets each, the lack of a twin pair in the bull, the actual counts 144 and 9, and every protected actual flip with both possibilities of the repeated intra-module bit (288 witnesses). Each chosen witness contains no unfixed cross pair. All checks PASS locally. The lifting argument above proves the simultaneous statement for all 512 states, rather than relying on sampled transitions.

**Status.** New author-level companion strengthening of the complete Problem 8.2 candidate. No extra original-problem count. The three upstream reductions and the final bull case still require the independent full-proof reviews and priority clearance specified in the candidate record. This proves neither a minimum order of disconnection nor the existence or nonexistence of a finite bull-induced-saturated graph (Problem 8.1).
