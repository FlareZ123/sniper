# Sharp eight-row list-packing threshold

Agent 18, 30 November 2026. Candidate finite extension of Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). Independent review and comprehensive novelty assessment pending.

**Theorem.** Every K_(8,t) with t<8^7=2097152 is 8-list-packable, and its list-packing number is 9 for t>=2097152. In particular it is exactly 8 for 117649<=t<=2097151. Unrestricted d>=9 remains open in this work.

The lower threshold is the disjoint-list witness, and the published one-sided maximum-degree bound gives the value 9 beyond it. For the upper assertion below threshold use the universal-profile theorem for P=sum floor(r_c/2)>=8. The remaining profiles have at most seven shared colours and at most twenty-one shared occurrences.

## Exact enumeration

Use the canonical augmentation proof of the [seven-row theorem](k7-threshold-agent18.md), with one efficiency refinement. Normalize the shared colours by nondecreasing multiplicity before canonicalizing the sorted row-mask tuple under all bit permutations within equal-multiplicity classes. This is a canonical form because row permutations preserve multiplicities and any isomorphism of normalized profiles maps only equal-multiplicity bits. Extend the canonical smaller profile by one shared colour, choosing arbitrary row subset with >=2 occurrences and respecting P<=7. Within groups of identical prior masks use only a prefix, which loses no row orbit. Normalize degrees and deduplicate raw tuples. Enumerate the entire permitted bit orbit of a raw tuple, remove all members from the raw set, and retain its minimum even if that minimum was not in the raw set. Induction by deletion/reinsertion of a shared colour proves completeness.

Counts for q=0,...,7 shared colours: 1, 7, 70, 863, 9876, 70675, 237220, 282219. Total 600931 canonical sparse profiles.

## Three proof branches

1. **Sole-obstruction count** ([proof](pairboard-counting-agent18.md)): when P=7, count distinct SDR sets avoiding shared even-multiplicity colours by matching reachability over subsets of odd colours and row masks; every such set is the unique bad leaf of a pairboard. At least 2097152 such sets suffice. The program accepts 542604 profiles by this integer-only count.
2. **Cactus incidence theorem** ([proof](cactus-incidence-and-hall-repair-agent18.md)): every edge belongs to at most one simple cycle in the bipartite graph of rows and shared colours. Tarjan's edge-stack DFS partitions edges into biconnected blocks; each nonbridge block must have as many edges as vertices, which for a simple biconnected graph is equivalent to being a cycle. The program accepts another 5108 profiles by this analytic theorem (including common-colour cases).
3. **Exact Hall orbit-capacity certificates** ([proof and method](k7-threshold-agent18.md)): generate valid boards using fixed-seed permutations and partial pair placement, solve the nonnegative rational capacity constraints by integer greedy or numerical simplex witness discovery, and accept only after exact integer verification. Every support board is decoded and its row lists, all multi-label Hall inequalities, all distinct full-column sets and exact orbit capacities are independently reconstructed. Common denominator scaling uses 128-bit accumulators. The numerical solver's claimed optimum is never used as evidence. The board encoding needs at most 21 base-8 digits (63 bits); leaf masks fit 64 bits, and sorted incidence-type signatures fit exactly 64 bits. All 48873 integer and 4346 rational certificates pass.

## Reproduction

[Standalone C++17 verifier](../sims/verify_k8.cpp), source blob 984ff484b9277bbf9c9f5a9dab827095d3cbe910. Compile with assertions enabled; no external solver or fallback data file. Full execution regenerates the canonical profiles and tests all branches.

    g++ -std=c++17 -O3 -fopenmp verify_k8.cpp -o verify_k8
    OMP_NUM_THREADS=5 ./verify_k8

The full local run returned:

    profiles 600931 range 0 600931 greedy 48873 fractional 4346 analytic-cactus 5108 analytic-onefull 542604 failed 0 weighted support 381765

All 600931 sparse profiles covered, no unresolved case. No verified original-problem count increment. The general upper assertion remains open beyond d=8.
