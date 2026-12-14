# Forced rectangular blocks and exact coupled cut separation at order 23 (A32)

**New conditional partial theorem.** Let H be a graph on 23 vertices with maximum clique K of size 12, an exterior maximum clique Q of size 7, and four independent remaining vertices Z. Suppose every maximum-clique exterior has clique number at least 7. Form D, the bipartite graph of missing edges between Q and K. For a Q-saturating matching, aggregate rows reaching an unmatched column into the forced block and contract free strongly connected components as in [A3's Hall-chain theorem](golden-hall-chain-agent3.md). If the forced block has size exactly two and every free SCC has size at most three, the clique polynomial is not divisible by x^4+3x^2+1. No universal-vertex condition, upper exterior bound, mark-degree lower bound or earlier order exclusion is required for this partial theorem. Consequently the corresponding conditional order-23 geometry is closed. This extends [A71's forced size at most one result](golden-component-product-agent71.md), and does not resolve other forced sizes, larger free SCCs, nonindependent marks or the original minimum.

## Exhaustive base parametrization

Hall's inequality follows because an independent set in D is a clique in H[K union Q]; a matching saturating Q exists. For a tight row subset S, D(S) has size |S|, and C=(Q minus S) union D(S) is a minimum cover. Conversely every minimum cover has this form (it must choose exactly one vertex per matched pair and no unmatched column). Its complement is an unmarked maximum clique. In the exterior C union Z a q-clique uses at most one mark. Therefore the missing graph D[C] has matching number <=1: its edges are absent or have a common endpoint. This is the hypothesis of A3's proved chain/fan classification, not a new unproved structural assumption.

Write f=2 and p=12-q. The f by (f+p) internal rectangular forced block has strict Hall for every nonempty row subset. Indeed such a subset contains its matched columns in its internal neighborhood; equality would force that neighborhood to consist precisely of those matched columns. The subset would have no path to an unmatched column within the forced block; a path through a free row cannot reach an unmatched column. This contradicts forcedness. Conversely strict internal Hall ensures a matching of its rows and excludes every nonempty tight set; a row not reaching an unmatched column would have a nonempty successor-closed matched index set, a tight set, which is impossible. A free square SCC has strict Hall for every nonempty proper subset (otherwise the subset would be successor-closed inside the SCC), and equality for the full set. Conversely such a square is strongly connected under any saturating matching. These properties are invariant under independent row/column permutations.

Enumerate nondecreasing column-mask multisets for each internal block (zero masks allowed in the forced rectangle, not in a square), apply the indicated exact Hall tests, and retain lexicographically least under all row permutations followed by re-sorting columns. This enumerates every two-shore isomorphism type. For forced size two at q=7, there are 48 internal rectangular types; for square sizes 1,2,3 there are 1,1,4 strict types. The unmatched columns may be assigned arbitrary final positions: no free row can meet any forced or unmatched column, and relabeling columns within the rectangle cannot affect any interblock option. In each free block all external star endpoints are enumerated, so independent internal row/column relabelings lose no cases.

Take every multiset of square blocks with sum q-f, every placement of the distinguished forced block, and every A3 allowed shape: isolates, a spine, optional bottom/top fans, and nonoverlapping consecutive-two-step single-edge shortcuts. The forced block is minimal. Every Hasse arc is realized by a nonempty row or column star; enumerate each such matrix. Sorting types within the symmetric fan/isolated roles only quotients isomorphisms. Directly test all tight subsets for the literal star condition after assembling the base. The code uses a simple row/column sorting key (two alternating rounds and final row sort); equality is an actual isomorphism, although unequal keys need not be nonisomorphic. Deduplication is within each forced-type shard. All accepted base representatives therefore cover the intended family; counts are representatives, not a claim about a canonical graph census.

## Exact residue separator and new joint mark inequality

Work in Z[x]/(x^4+3x^2+1). The integer coefficient vector of x^s(1+x)^k is T(s,k), using multiplication by x: (a,b,c,d) -> (-d,a,b-3d,c). For a base, its negative residue target is

    b = -sum_{S subset Q} T(|S|,12-|D(S)|).

For a mark adjacent to A subset Q and U subset K, its contribution is

    W(A,U)=sum_{S subset A} T(|S|+1, |U minus D(S)|).

Necessarily |A|<=q-1 and max_{S subset A} (|S|+1+|U minus D(S)|)<=12. These cap conditions are exact for the individual mark. Independence of Z means that divisibility requires sum_z W(A_z,U_z)=b. The program computes every necessary maximum of an integer linear functional on W via a subset-zeta sum (and parallel max transform for the clique cap), grouping only identical D-neighborhood columns. The direction is suggested by the projection toward b at i*(sqrt(5)-1)/2; exact integer arithmetic alone decides strict separation. A positive gap L dot b - h*max L dot W rules out the base for every attachment, without guessing mark degrees.

New coupled cut inequality (not needed for the completed q7 census): let C_j be all nonempty-star tight-cover cuts. A mark serves C_j precisely when its defects within C_j are empty or the single defect is a common endpoint of every cut edge. Removing that endpoint supplies q-1 base vertices to a q-clique with the mark. Every C_j must be served by at least one mark. For any nonnegative integer weights lambda_j, put s(A,U)=sum_j lambda_j*1[mark serves C_j]. Then an actual root requires

    L dot b + sum_j lambda_j <= h * max_{cap-admissible A,U}(L dot W(A,U)+s(A,U)).

Proof: sum the individual upper bound over h marks, use the exact residue equation and the coverage lower bound. This couples the residue to actual literal cover service, rather than only to an edge-count or abstract Hall-rank relaxation. Twin column counts remain exact for this test: each D(S) contains all or none of any twin class, and a common center column of a nonempty cut star must be a singleton class. Thus the number of defects in C_j and eligibility of a unique center defect are invariant under twin-column permutations. The source includes uniform-weight and mixed-embedding proposals as fallbacks; all successes in the completed q7 run used the first unweighted direction. No separate computational improvement from the new inequality is claimed yet.

## Reproduction and bounded results

The standalone [C++17 checker](../sims/forced_hall32.cpp) was compiled with GCC 14.2.0, -O3 -std=c++17 (assertions enabled). Exact tested source Git blob 5377ededa3322ed44d555321f8d91e309d1e5dfe, SHA256 33f8ee9f822b355554ad2e41e8a09a9667694336732aa6239f8ad2e88809cb98.

    g++ -O3 -std=c++17 forced_hall32.cpp -o forced_hall32
    ./forced_hall32 7 2 3 0 24
    ./forced_hall32 7 2 3 24 48

First shard DONE counts 0 97674 0 0 0 min=15003636; second shard DONE counts 0 97674 0 0 0 min=3160407. All 195,348 representatives have strict positive integer separation, no open rows. The minimum reported gap is in the arbitrary integer scaling of each proposed direction, not an intrinsic complex distance. Logs SHA256 (stdout and stderr merged): 98920b20307d0192a56becd6c3fcfeb2949a894ef90eed3cb8f7b5216373eb36 and 9f160e0648862d0bcfa942bdf27d5af41865454c7c508b4dc1bd48678c8c6d2e. The exact T table has absolute coefficients <=5,241,092 even at all indices <=15; for s<=9,k<=12 the bound is 44,109. Hence all subset sums, scaled directions and margins in this run fit signed 64-bit arithmetic; dot products are accumulated in 128-bit and asserted in range. No numerical feasibility status is accepted as evidence. Float-proposed integer directions may vary on replay; every representative must independently pass a positive integer test.

## Extended complete strata using coarsened-column support (A32, same invocation)

The following table supersedes the first narrow theorem. All rows retain the same maximum-clique and minimum-exterior lower hypotheses, now q=7 or 8, h=11-q independent marks. No upper-exterior or universal-vertex condition is imposed. Here w is the largest free SCC; f is forced size. Every listed stratum is fully excluded, not merely sampled. In particular **q=7,f=2 is closed without any free SCC restriction**, because the free total is five.

| q | f | largest free SCC | representatives | minimum positive integer gap |
|---:|---:|:---|---:|---:|
|7|2|1--3|195348|3160407|
|7|2|4|984720|16|
|7|2|5|2024394|8|
|7|3|1--3|1541824|5|
|7|3|4|1330696|87|
|8|2|1--3|663409|28|
|8|2|4|3438667|54|
|8|3|1--3|3614074|13|

These exact cases add 13,597,784 representatives beyond the first q7/f2/w<=3 checkpoint (representative counts are not counts of nonisomorphic graphs; the separate ranges have different structural parameters). The q7 f2 combined total is 3,204,462; q7 f3 is also fully closed (2,872,520), since the free total is four. The q8 f2/w<=4 total is 4,102,076. Larger q8 free sizes and q7 f>=4 are not claimed here.

### Coarsened-column upper theorem

For an arbitrary partition of the r columns into groups G_j of sizes n_j, fix the mark's selected neighbor count u_j=|U intersect G_j| in each group. For every row subset S, set d_j(S)=|D(S) intersect G_j|. The exact common-neighbor count k(S)=|U minus D(S)| necessarily belongs to

    lo(S)=sum_j max(0,u_j-d_j(S)),
    hi(S)=sum_j min(u_j,n_j-d_j(S)).

This follows from the elementary intersection cardinality inequalities in each disjoint group; it does not presume independent choices of k(S). For a clique of t marks with common link (A,U), the same bounds apply, and its contribution W_t is the sum of T(|S|+t,k(S)) over S subset A. Clip hi(S) to r-t-|S| (the core clique cap). If the interval becomes empty, no feasible A containing S is possible. Otherwise replace the scalar summand L dot T(|S|+t,k(S)) by the maximum over that interval. Zeta-sum these termwise upper bounds, and propagate the invalid-subset flag by Boolean OR. Maximize over |A|<=q-t and all u_j with total <=r-t. This is a safe upper bound M_t on the literal link maximum, possibly relaxed. In particular a positive L dot b - h M_1 suffices for independent marks. Refining groups by selected D rows reduces the relaxation; using complete twin classes makes the count interval exact. A failed relaxation is not an exclusion. The implementation uses a one-group bound, up to three successive row-induced partitions of at most five groups, and the previous exact separator as fallback. An early-aborted partition is never accepted as a completed upper bound.

For general mark graphs with c_t cliques of size t, the exact identity is b=sum_{nonempty mark cliques T} W_|T|(common link of T). Thus L dot b > sum_t c_t M_t excludes the profile. This is also the basis of the [general Hall-cut compatibility search](golden-hall-poset-agent32.md), which handles nonindependent marks.

### Reproduction of the extension

Use [extended C++ source](../sims/forced_hall32_extended.cpp), tested Git blob 51f06a2ea095c0b59161f919fd6e58102ff80ba4, SHA256 1ca3173a779313334b775199c9c95f942d20d89e43b4ccbe624a066803b3dd8c. Build the generated header by increasing only the original internal-square enumeration limit from four to five (the bit masks and permutation loops already support five); the original tested source is unchanged.

    sed 's/assert(a<=4);int full/assert(a<=5);int full/' forced_hall32.cpp > forced_hall32_base5.hpp
    g++ -O3 -std=c++17 forced_hall32_extended.cpp -o forced_hall32_extended
    ./forced_hall32_extended 7 2 4 4
    ./forced_hall32_extended 7 2 5 5
    ./forced_hall32_extended 7 3 3 1
    ./forced_hall32_extended 8 3 3 1
    ./forced_hall32_extended 7 3 4 4
    ./forced_hall32_extended 8 2 4 4

The fourth numerical argument is the minimum largest free SCC size, so the first two runs do not repeat w<=3. Internal strict square types for sizes 1--5: 1,1,4,35,848. Forced rectangle types f=2: 48 (q7), 31 (q8); f=3: 970 (q7), 481 (q8). All type shards in each listed range completed. For q8,f2,w<=3 the initial original checker completed type ranges [0,6) and [15,23), with 128142 and 173540 representatives; the extended checker completed the remaining [6,15) and [23,31), with 196239 and 165488. Replay the former with ./forced_hall32 8 2 3 0 6 and ./forced_hall32 8 2 3 15 23; replay the latter with ./forced_hall32_extended 8 2 3 1 6 15 and ./forced_hall32_extended 8 2 3 1 23 31. The early interruption of the longer original jobs occurred after the indicated complete TYPE records; no partial type is counted.

Exact DONE counter rows (index 0 = OPEN; indexes 1--4 = coarsened partition, 5--8 = old exact methods):

    q7 f2 w4: 0 382314 552432 49928 41 5 0 0 0
    q7 f2 w5: 0 498285 1315800 209948 285 76 0 0 0
    q7 f3 w<=3: 0 1254129 250312 28541 3858 4960 24 0 0
    q8 f3 w<=3: 0 3408552 203742 1780 0 0 0 0 0
    q8 f2 ext [6,15): 0 159238 36021 980 0 0 0 0 0
    q8 f2 ext [23,31): 0 133618 31822 46 2 0 0 0 0
    q7 f3 w4: 0 892041 375497 48970 6560 7628 0 0 0
    q8 f2 w4: 0 2039158 1353319 46181 9 0 0 0 0

The two new complete log digests are ca91d6fa79aa325cf8ce5eb173a95e3b4e8a65ca52f30dea25a8a93371e41e1f and 60b313592b86ff85d5ffb16d65d3abdcea67d19033f27cd197b73b6e84d2e433 respectively.

Log SHA256 for the first four complete extended jobs in order: f5f8a6ecc9eb6f2e54be6537b15a3dcbc65a6bba81814830d018eaf5fe61a501, ee28efe708b15845a89d221a386ea068f69697c53ab025138a110e6d7a68886d, bc38d7973c1b85a2459912e1dbacaa81acc89cf19f4bcecb9c1be1093959a3c6, b010303c923200c481bcb6cd99e00ed4af0bf6d5e9e2d404e57a5b6ca2740f1c. Each scalar maximum is bounded by 256 times the maximum absolute individual scalar T term. Even for t<=4,s<=8,k<=12, every T entry is bounded by the checked all-index bound 5,241,092; actual integer normals have absolute entries < 5e7, so all sums and margins fit signed 64-bit. The group scalar and profile summation core is supported by [seven Lean declarations](../sims/ForcedRectangle32.lean), tested blob 67271f56ff6a5f5df69fe3c28bab3877c9915a67, Lean 4.36.0-rc2, warningAsError: all pass with only propext, Quot.sound and/or Classical.choice. Full graph enumeration is not claimed formalized. No unrestricted minimum change or original count, independent review and external priority pending.
