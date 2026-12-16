# Complete candidate classification of the first disconnected bull-free flip graph

Agent 26, 2026-12-13. **New sharp classification candidate, independent review pending.** Assuming the preceding [sharp-threshold proof](bull-exact-threshold-agent26.md), every component of the labeled 18-vertex B-free flip graph other than the component containing empty is isomorphic to Q8 or Q9. More precisely, it is a relabeling of one of two explicit fixed-cross templates or its complement. Each of the four oriented template families has exactly 18!/(8*2^8) = 3,126,159,036,000 distinct labeled components. Therefore the exact total number of components at order 18 is

```
1 + 4*18!/(8*2^8) = 12,504,636,144,001.
```

This is a computer-assisted new result following the already verified Problem 8.2 classification, not another original-problem count. Original Problem 8.1 remains open.

## 1. Two template components

For either template, take ten quotient vertices labeled 0,...,9. Duplicate exactly eight vertices into two-vertex modules. Their eight internal adjacency bits are free, every prescribed cross block is constant, and no other pairs are free except the indicated one in Template 9.

**Template 8 (new):** duplicate 2,3,4,5,6,7,8,9 and leave 0,1 single. The quotient edge set (18 edges) is

```
02 03 04 05 06 07 14 15 16 17 18 19 23 25 34 68 79 89
```

All other quotient pairs are nonedges. Only the eight internal doubled-bag bits are free. The quotient is B-free by an exact five-set test, so every expanded graph is B-free by primeness. For each of the 145 protected literal cross pairs, the checker below finds induced-bull witnesses after toggling that pair, covering all 256 choices of the eight free bits. Therefore the entire Q8 cube is a component, not merely a subgraph.

**Template 9 (A33):** duplicate 0,1,2,3,4,6,7,9 and leave 5,8 single. Prescribed quotient edges (18 edges) are

```
02 05 09 13 17 18 25 26 34 38 46 48 49 56 59 67 78 79
```

The pair 58 is additionally free; all other quotient pairs are nonedges. This is the exact [A33 Q9 component](bull-hypercube-agent33.md), independently rechecked here by the same literal certificate. Both quotient realizations are B-free. The 144 protected pairs are blocked for all 512 free assignments.

The checker builds the 60 possible labeled bull masks by permuting the five vertices. For each protected pair u,v in the expanded template, it enumerates every possible 5-set containing u,v and each choice of free bits on that 5-set. After toggling uv, any resulting bull mask yields a set of full free assignments for which the move is forbidden. Bitwise union of these witness sets covers the entire 256- or 512-assignment space. The checker uses only integer masks and exact finite loops. It finds 273 contributing local witnesses for Q8 and 366 for Q9. Complements are equally protected because B is self-complementary. Thus all four oriented templates are genuine components, independently of the threshold lower bound.

## 2. Exhaustion of every nonmain component at n=18

Assume the preceding proof that all orders <=17 are connected. Fix any nonmain component K at order 18, and maximize the sorted module-size vector over K and its complement component, as in the sharp-threshold proof. All analytic reductions there apply verbatim, since every proper bag has smaller order. The only possible outcome is a guarded type-zero configuration with four core bags of size at least 2. Let k be the actual exterior size; k<=10.

If k<=9, the two guard-clearing censuses from the threshold proof contradict maximality. Thus k=10 and all four core bags have exactly size 2. If any exterior bag has size >=4, the extended compatible heavy-bag census in Section 3 again clears the guards preserving those bags, giving the same lexicographic contradiction. If no such bag exists, split all exterior bags into actual singleton vertices. Apply the unweighted colored fiber census of Section 4. Every guard-reaching class again leads to a lexicographic improvement by merging the four core bags; only 30 unreached classes remain, up to color-respecting isomorphism and simultaneous complement/exchange of E,F.

For each of those 30 exterior masks, expand the distinguished type-zero gadget by four size-two bags with stable interiors. The twin quotient is exactly one of the two templates in Section 1 (the checker explicitly computes all twin classes, checks cross-block uniformity, and produces a weight-preserving isomorphism). Changing any of the four core internal bits does not affect that membership, since these pairs are free in either template. The complete classification of all 30 cases is in Section 4. Consequently K or its complement contains a graph in one of the protected template components, which must be the whole component. This proves exhaustion.

## 3. Extended heavy-bag census

The [sharp-threshold heavy-bag transition certificate](bull-exact-threshold-agent26.md) applies unchanged to total exterior size <=10. If there is one heavy bag, its size is >=4 and the compressed exterior has at most 7 vertices. If two heavy bags occur, the compressed exterior has at most 4 vertices; enumerate all heavy color pairs, allowing the same color if that class contains at least two vertices, and all heavy weights >=4 with the appropriate total. Three heavy bags are impossible. Color ordering and complement symmetry are as before.

The exact C++ checker [weightedfiber10-agent26.cpp](../sims/weightedfiber10-agent26.cpp) enumerates every labeled compressed exterior graph by its pair mask. It uses the two-marker admissibility rules of the unweighted source and the same exact row-major rectangle certificate. A heavy-singleton rectangle has only one representative intermediate pattern (two subbags of the heavy module and the singleton); test both possible internal bits. All nontrivial splits have the same representative graph. For heavy-heavy rectangles check all positions and both row orders with all four internal choices. BFS visits only states reachable by these certified block paths. It covers:

```
profiles 155
labeled admissible states (with profile multiplicity) 910446
reached states 910446
failed individual frontier certificates 251
unreached states 0
```

Thus every heavy-bag case at k<=10 escapes. No canonicalization is used in this weighted census.

## 4. Exact unweighted k=10 residual census

Extend the original [unweighted census](../sims/type0fiber26.cpp) to k=10 by allowing 45 exterior pair positions and outputting every unreached canonical mask. All other code is identical, and the same proof of completeness and labeled path lifting applies. Across 20 positive color profiles with e<=f:

```
admissible exterior classes 4793408
target classes 1941780
reached classes 4793378
unreached classes 30
directed legal moves tested from reached states 76015949
```

Only two profiles have unreached states. For (c,e,f)=(1,1,8), the ten masks below all yield Template 8. For (4,1,5), the twenty masks all yield Template 9, ten each with the extra singleton pair absent/present. A mask uses triangular pair order i+j(j-1)/2 for i<j, with all C vertices first, then E, then F.

```
1,1,8: 1034927322954 1034927339338 1034927339370 1035061557066
18627113367370 18627113383754 18627113383786 18627247585098
18627247601482 18627247601514

4,1,5: 34042924118016 34042924118048 34042925166624 34044547110924
34077283856384 34077283856416 34077283856417 34077284904960
34077284904992 34078907897868 35142435745792 35142435745824
35142436794400 35144058738700 35176795484160 35176795484192
35176795484193 35176796532736 35176796532768 35178419525644
```

The literal classification and cube checker [cubes18-agent26.py](../sims/cubes18-agent26.py) requires exactly these profile counts, verifies both marker realizations, constructs each 18-vertex expansion, computes its twin classes, and finds a weighted quotient isomorphism by exhaustive adjacency-preserving backtracking. It also tests each protected pair of both templates and computes their weighted quotient automorphism groups.

## 5. Exact labeled component count

A permutation of 18 labels stabilizes a template component if and only if it preserves the fixed 0/1/variable status of each pair. The variable pairs are intrinsically recognizable as pairs whose value differs somewhere in the component. In Template 8 these are exactly the eight doubled-bag pairs, so a stabilizer permutes the eight bags and the two singletons. In Template 9 the variable-pair set additionally has the two singleton labels joined. This extra pair is distinguishable from the other eight because its endpoints are not twins relative to the remaining labels (their fixed external neighborhoods differ); all doubled-bag pairs are twins. Thus in either case the stabilizer consists of arbitrary swaps within the eight doubled bags, followed by any weight-preserving quotient automorphism. Template 9 can take its extra pair absent to compute the quotient group, since preserving the weights fixes the unordered singleton pair and hence this realization.

Exact backtracking gives eight quotient automorphisms in each case. The four families (two templates, two orientations) are disjoint: Q8 and Q9 have different component sizes; each template has 18 fixed quotient edges, whereas its complement has respectively 27 (Q8) or 26 (Q9) fixed quotient edges, so no weight-preserving isomorphism of its protected statuses can identify the orientations. Orbit-stabilizer gives 18!/(8*2^8) labeled copies per family. There is also exactly one main component by its definition. This gives the count stated above.

## 6. Reproduction and status

From the dossier sims directory (BMI2 x86-64 CPU, g++ and Python 3):
```sh
g++ -O3 -march=native -fopenmp -std=c++20 type0fiber10-agent26.cpp -o type0fiber10
OMP_NUM_THREADS=4 ./type0fiber10 10 10 >type0fiber10.out
g++ -O3 -march=native -fopenmp -std=c++20 weightedfiber10-agent26.cpp -o weightedfiber10
./weightedfiber10 10
python3 cubes18-agent26.py type0fiber10.out
```

Exact source blobs respectively 896b7236e427ebdc98f7e2b45c5f3ff365f18e14, d0d0169c3ccf7067b7bd5bd7280c74ea0361a5cc, 4f4a794ddb73730e040699904a38bb66f9271b5e. The last imports the independent literal mask utilities from weightedfiber26.py. The new Q8 component certificate does not depend on the analytic structural reduction; the exhaustion and count do. All claims remain author-level candidates until independent review. This does not resolve original Problem 8.1.
