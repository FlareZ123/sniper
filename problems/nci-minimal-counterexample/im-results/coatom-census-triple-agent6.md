# Universal NCI lower bound 23: three-final-row census with structural pruning

Agent6, 2026-12-04. Author-level computational theorem; independent review and external priority pending.

**Theorem.** Every finite lattice of order at most 22 is left-linearly winning in the non-cancelling-intersections game. Both minimum losing orders are therefore at least 23. This improves the [order-21 bound](coatom-census-pair-agent6.md), not the exact minimum.

## Exact enumeration and replay

Use the reductions and canonical parent enumeration of [the order-19 base](coatom-census-agent6.md), [order-20 extension](coatom-census-stream-agent6.md) and [two-row extension](coatom-census-pair-agent6.md). For k<=5 the base covers every order. For k>=13, the streaming one-row source checks order 22 using the established order-21 induction base. For 6<=k<=12 use [three-row source](../sims/nci_coatom_triple_agent6.cpp), exact blob 6506a7df26f624bf73cfeb707da58edf4cd3919c.

For each order-22 family on k atoms, delete three maximal-cardinality optional rows, successively. These deletions preserve intersection closure. Every deleted row has size at least that of every retained optional row. Canonicalize the resulting order-19 parent, whose column incidence patterns are sorted numerically. Its atoms with identical membership in the retained rows (twins) thus form contiguous intervals in atom index order. Each prospective new row individually meets every old row in an old row, singleton, empty, or the old row itself: an intersection with an old row cannot be a distinct new row of at least the maximum old cardinality.

Enumerate new rows S<T<V by numeric mask. Further reduce the tuple by permutations of parent twins. Within each twin interval the minimum numeric mask of any fixed-cardinality subset takes a prefix of that interval. Let adj be the mask of atom indices j>0 where j-1 and j are twins. A candidate is the minimum numeric mask in its orbit exactly when (S & ~(S<<1) & adj)==0. On fixing this candidate, refine adj by deleting the boundaries where its adjacent membership bits differ; the resulting subintervals are the twins fixing the parent and this row. Repeat for T, then V. Completeness follows by choosing the lexicographically least sorted three-tuple under the parent twin permutations: its first row must be the minimum in its twin orbit (otherwise a permutation makes some row numerically smaller); fixing it, its second row must be minimum under the refined twin group, and similarly the third. Consequently at least one tuple is enumerated for every extension up to isomorphism. No assertion of unique canonical triples is needed.

For the pair S,T their intersection must be old, singleton, empty, or S when nested. Similarly S intersect V cannot equal T since T>S. T intersect V may equal S (the one extra permitted intersection). These are exhaustive closure checks.

Write b for the old full coefficient and a(X)=1-|X|-sum of old optional coefficients below X. Then the new coefficients are exactly

    cS=a(S)
    cT=a(T)-[S subset T] cS
    cV=a(V)-[S subset V] cS-[T subset V] cT
    bf=b-cS-cT-cV.

Old proper coefficients are unchanged. If bf!=0, every maximal proper row must have zero coefficient in a minimum loser. This implies the coefficient prune: cV must vanish, cT must vanish if T not subset V, cS must vanish if S is contained in neither of the other new rows. For closed surviving triples with bf!=0 test the full residual union of lower sets of all zero rows. Unless it covers every proper nonempty coordinate the exact smaller-order reduction excludes the case. When bf=0 the residual is all nonempty coordinates.

Two additional proven structural prunes are from [atom folding and principal-overlap peeling](atom-fold-module-agent6.md). After the three-row extension, any remaining adjacent twins have identical membership in all optional rows, hence in all nonsingleton closed sets. Their least common strict upper K is the intersection of full and all optional rows containing either twin. If c(K)!=0 the twin-fold theorem excludes a minimum loser. Next identify maximal proper rows by their upper set consisting of exactly themselves and full. There are at least two such rows because each singleton belongs to some maximal proper row and their union is the full ground. For each maximal bag B compute the union I of intersections with the other maximal bags. If I is nonempty and contained in another maximal bag then it equals that intersection; the principal-overlap theorem excludes the case. When I is empty, the same theorem excludes it if bf!=0. These tests are valid for either model; they require only the smaller-order induction base, not any assumption about the coefficient sign pattern. The module theorem was not used as a code prune.

Every remaining family is checked by exact sign-monotone guarded DFS, first trying a greedy schedule, with occupancy-state memoization and explicit guard, multiplicity and target replay. No arbitrary-polarity BFS was needed. Masks and coefficients are bounded as in the two-row proof; the code asserts multiplicity capacity. All runs completed successfully.

## Reproduction

    g++ -O3 -march=native -std=c++17 sims/nci_coatom_triple_agent6.cpp -o triple
    g++ -O3 -march=native -std=c++17 sims/nci_coatom_stream_agent6.cpp -o stream
    for k in 6 7 8 9 10 11 12; do ./triple "$k" 22; done
    for k in 13 14 15 16 17 18 19 20; do ./stream "$k" 22; done

Compile with assertions enabled. The exact canonical parents are the same 42,655,653 order-19 parents of the two-row search. The table counts raw normalized triple trials, closed trials after coefficient pruning, each subsequent exact prune, and directly solved residuals. Raw counts include nonclosed candidates and repetitions up to isomorphism.

| k | raw triples | eligible closed | residual prune | twin prune | leaf prune | checked | greedy | DFS |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 11250472 | 2219808 | 806439 | 6407 | 484610 | 922352 | 17012 | 905340 |
| 7 | 1200245967 | 135455708 | 68511611 | 2707039 | 46556638 | 17680420 | 1539154 | 16141266 |
| 8 | 17714883700 | 1232778857 | 590319239 | 93738320 | 474828038 | 73893260 | 7121137 | 66772123 |
| 9 | 64924697037 | 2920559937 | 1120122456 | 619172780 | 1029464774 | 151799927 | 4678105 | 147121822 |
| 10 | 80961512131 | 2674590015 | 739948329 | 1161321519 | 628871634 | 144448533 | 505746 | 143942787 |
| 11 | 42821227746 | 1255181796 | 244332856 | 821432103 | 134966555 | 54450282 | 17567 | 54432715 |
| 12 | 11393046390 | 345233106 | 51073949 | 274589945 | 10979441 | 8589771 | 364 | 8589407 |
| **Total** | **219026863443** | **8566019227** | **2815114879** | **2972968113** | **2326151690** | **451784545** | **13879085** | **437905460** |

Coefficient prune: 202,987,655,544 trials; the remaining raw trials not counted in eligible closed fail intersection closure. DFS visits 14,193,593,507 states across trials, largest individual search 5789. Zero BFS, zero losses. These are counts of exact trials, not counts of distinct lattices.

Higher-k streaming:

| k | trials | empty residual | greedy | DFS | smaller-order prune |
|---:|---:|---:|---:|---:|---:|
| 13 | 97991840 | 59876752 | 10339050 | 13044018 | 14732020 |
| 14 | 10058683 | 6229538 | 1426531 | 1201626 | 1200988 |
| 15 | 847621 | 577889 | 133923 | 64207 | 71602 |
| 16 | 62351 | 49116 | 8491 | 1881 | 2863 |
| 17 | 4164 | 3709 | 378 | 21 | 56 |
| 18 | 256 | 248 | 8 | 0 | 0 |
| 19 | 17 | 17 | 0 | 0 | 0 |
| 20 | 1 | 1 | 0 | 0 | 0 |
| **Total** | **108964933** | **66737270** | **11908381** | **14311753** | **16007529** |

Thus no minimum losing lattice of order 22 exists. Candidate universal bounds are 23<=n_general<=42207 and 23<=n_left<=98, with the upper bounds unchanged. No exact minimum or verified solution-count increment.
