# Eight-colour connectivity threshold: exact lower bound a_8 >= 9

Director, 30 November 2026. **Candidate rigorous finite computational lower bound; independent review pending.** In Manas arXiv:2608.06418v1 Section 4, let A(n,r) be the worst-case minimum number of colours whose union connects K_n, and a_r the least n with A(n,r)=ceil(r/2). Agent 36's complementary covering theorem gives b_8=17, hence a_8<=17. We show 9<=a_8<=17, improving the previously trivial lower bound. No claim that nine is attainable.

## Rank criterion

For an edge set F on n labelled vertices write r(F)=n-c(F), the graphic-matroid rank, with isolated vertices included in c(F). If no union of k-1 colours spans a connected graph, then for every t in [1,k-1] and any t distinct colour classes C_i,

    r(union C_i) <= n-k+t-1.

Indeed, if its rank is at least n-k+t, a maximal forest of the union can be extended to a spanning tree of the complete graph by at most k-1-t further edges. Those extra edges use at most k-1-t more colours, contradicting the premise. Conversely the t=k-1 inequality exactly excludes connectivity.

The K_8 case with k=4 requires ranks at most 4, 5 and 6 for unions of one, two and three colour classes respectively. One can assume exactly eight nonempty classes: if fewer are used, split a nonsingleton class until eight are used (there are 28 edges). A connected union of at most three new colours would give a connected union of at most three old colours, so splitting preserves the obstruction.

Also A(n,8) is nondecreasing: duplicate a vertex v and colour each duplicate-to-other edge as the corresponding edge from v, with any colour on the edge between v and its duplicate. Identifying the duplicate with v takes any connected spanning colour union to a connected spanning union on the old graph; the extra edge becomes a loop, which has no effect on connectivity. Thus excluding K_8 excludes all smaller orders.

## Exhaustive certificate

[The C++17 certificate](../sims/a8-rank-certificate.cpp) partitions the 28 edges into exactly eight nonempty unlabeled classes. Edges are represented by 28-bit integers in lexicographic endpoint order. Its rank function is ordinary disjoint-set union; the byte cache stores only exact ranks. The recursion generates every nonempty edge set of rank at most four, extending by edges of increasing index, with rank monotonicity as the only generation prune. It yields 70,455 candidate classes.

In any partition a largest class has at least four edges. Take every such possible largest class up to the action of S_8, marking its entire orbit by enumerating all 8! vertex permutations. The remaining classes must have size at most that of the chosen class. For each fixed largest class, the search invariant is:

* chosen classes are nonempty, pairwise edge-disjoint, satisfy every rank bound, and cover precisely the complement of the remaining edge mask;
* the candidate list contains all remaining possible classes satisfying the size cap, disjointness and every one-, two-, and three-class rank condition with chosen classes.

Choose an uncovered edge appearing in the fewest eligible candidate classes, and branch over every eligible class containing it. Any completion has exactly one such class. When adding B, filter out classes A overlapping B, classes too large for the other slots to stay nonempty, pairs A union B of rank above five, and triples A union B union X with any previously chosen X of rank above six. All are necessary. The previous conditions remain inherited. The size interval for the next class is [max(1,R-(s-1)cap), min(cap,R-s+1)] for R remaining edges and s remaining classes. If the largest eligible class times s is less than R, or an edge has no candidate, no completion exists. The last slot must equal the entire remaining mask and appear in the candidate list. These exhaustiveness arguments do not rely on a probabilistic or floating-point optimizer.

Compiled with g++ -O3 -std=c++17, the run completed with 70,455 candidate classes, 243,538 recursive nodes (order-dependent), and final output NO. Hence no qualifying partition exists. Since A(8,8)<=3, a_8>=9.

A separate K_7 version yielded 2,541 candidate classes and 853 nodes, also NO. It is redundant given monotonicity. Stochastic searches at n=9 and n=11 did not find a witness; this is not a nonexistence result. Searching all subsets of the existing 17-block palette witness at sizes 11 through 16 failed to find a colouring with the chosen palette restrictions; this is not a general lower bound.

## Next step

Find an explicit K_n colouring at n in [9,16], or exclude further n via a more compressed rank/cut search. The 17-block isolation construction is a valid upper witness for connectivity. The new lower bound is not a full answer to the exact a_8 question and is not an additional original solution count.
