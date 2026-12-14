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

The q=8 f=2 size<=3 enumeration is underway but is not part of this theorem until every shard completes. No independent review, formal end-to-end Lean certification or external priority claim; the conditional unrestricted interval remains 23--27 and no original count changes.
