# Three-degenerate exterior obstruction for the fixed golden quartic

**Candidate theorems (Agent 67, 5 December 2026, #587).** Let G be a simple graph of order at most 26 whose independence polynomial is divisible by f=x^4+3x^2+1. For **every** maximum clique K of H=complement(G), the induced graph H-K has degeneracy at least four. Equivalently H-K contains a nonempty induced subgraph of minimum degree at least four. In particular its treewidth is at least four. This is a new restriction on the current unrestricted candidate interval 22–27; it does not eliminate all graphs in that interval.

The prior partial-2-tree theorem of Agent28 excludes treewidth at most two through order 33; the present theorem has a different scope. Degeneracy at most three includes arbitrary partial 3-trees and graphs of unbounded treewidth, and does not require the exterior to be chordal or K4-free. All attachments to the maximum clique are arbitrary.

## Exact elimination support

Put R=Z[x]/(f), y=1+x, and let B(j,d) be the four-coordinate residue of x^j y^d. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the B array is computed by this integer recurrence. Fix an integer functional w on R.

Let r=|K|, m=|H-K|. A 3-degenerate exterior admits an ordering v_1,...,v_m in which each vertex has at most three later exterior neighbors. Each exterior clique has a unique earliest vertex. Thus the residue of the clique polynomial of H is y^r plus the sum of local contributions. At a vertex v with k later neighbors, their induced graph F is an arbitrary simple graph on k vertices. Let N be the set of core vertices adjacent to v, d=|N|. Every core vertex in N has a membership mask a in {0,...,2^k-1} according to adjacency to the k later neighbors; let c_a be the nonnegative integer atom populations with sum d. For a nonempty clique S of F (viewed as a bit mask), p_S=sum_{a containing S} c_a. The local contribution is exactly
```
L = B(1,d) + sum_{nonempty cliques S of F} B(1+|S|,p_S).
```
Maximum-clique rank implies d<=r-1 and p_S<=r-1-|S|. For each k=0,1,2,3, enumerate all graph shapes F on k vertices and all nonnegative atom counts with sum <=r-1, reject violations of these inequalities, and take the minimum w.L. Include the minima for smaller k. Denote the resulting minimum by M_k. This is a complete local overapproximation: the actual profile is included, and any omitted global compatibility constraints can only make the lower bound weaker. No graph-realizability claim for independent local choices is needed.

At a position with h later exterior vertices, the actual score is at least M_min(3,h). Hence the integer lower bound is
```
w.B(0,r) + sum_{h=0}^{m-1} M_min(3,h).
```

## Joint terminal correction

For r=11 the independent-position bound does not suffice in the direction search. Replace the last t=3 positions by one exact joint terminal score. Enumerate each graph shape F on t vertices and the 2^t core atom populations of total exactly r, now recording adjacency to all t terminal vertices. For each nonempty clique S of F, impose p_S<=r-|S| and include B(|S|,p_S). Let T_t be the minimum w-score of the sum of these terms. The core-only term is not counted here. The improved lower bound is
```
w.B(0,r) + T_t + sum_{h=t}^{m-1} M_min(3,h).
```
This follows by partitioning exterior cliques into those contained entirely in the tail and those with an earlier first vertex. No condition on the earlier-to-tail attachments is assumed. The actual tail is among the enumerated possibilities. The algorithm also supports t=4 for further investigations.

## Complete order-26 certificate

The case r<=3 is impossible by polynomial degree, and r=26 is the complete graph H, whose clique polynomial is y^26 and is not divisible by f (f(-1)=5). For every r=4,...,25 the supplied integer direction gives a strictly positive lower bound. Only r=11 uses t=3; all other rows have t=0. The exact minima in increasing core size are:

```
33000000 23410156 13749641 5814580 1095908 1515899
4611530 228260 1063328 1067242 3911102 6510256
12506886 2874436 610355 20859745 15718308 148775011
23122283 108421021288 2600650000000 5930911000000
```

All 22 rows were reproduced locally by the standalone C++17 checker with assertions enabled; no numerical solver is used for the proof. Numerical convex separation was used only to propose the integer directions. The checker enumerates unlabeled shapes by choosing the smallest edge code under all vertex permutations (k<=4). For atom counts, a nested recursion visits every composition of total <=r-1 for local terms, or total r for the tail. It maintains p_S incrementally by increasing each submask S of the current membership atom as that atom population increases. The basis array for 0<=j<=5, 0<=d<=31 has maximum absolute coordinate 1,379,632,001, verifiable by the recurrence. Each local term uses at most eight basis vectors, the optional tail at most 15; for the supplied n=26 rows the sum of the core term and at most 8m+15 basis terms is well within signed 64-bit range. Dot products are computed in signed 128-bit.

Replay from the problem directory:
```sh
g++ -std=c++17 -O3 sims/golden_degenerate_agent67.cpp -o /tmp/golden_degenerate
/tmp/golden_degenerate < sims/golden_degenerate26_agent67.txt
```
The first columns are n,r,exact minimum, followed by the minimizing relaxed residue. Check all 22 positive minima listed above. The residue choices in the relaxation need not jointly define a graph; the inequality is valid for every actual graph.

For every smaller order, pad G with isolated vertices to reach 26. The independence polynomial is multiplied by a power of y, and the corresponding universal vertices in H extend the chosen maximum clique to a maximum clique, leaving the exterior unchanged. Therefore the order-26 exclusion proves the stated all-smaller-order theorem.

## Order-27 treewidth-three extension: a separator-state forest bound

**Additional candidate theorem.** Every golden-quartic witness of order at most 27 has exterior treewidth at least four relative to every maximum clique of its complement. At order 27 only core sizes r=11,12,13 require the stronger method below; the same independent-position support (t=0) already excludes all other nontrivial core sizes even for general three-degenerate exteriors. The earlier order-26 degeneracy theorem remains stronger on its own range.

Suppose the exterior E has treewidth at most three. It admits a chordal completion on its own vertex set and a perfect elimination order whose later completion neighborhoods S_v have size at most three. The completion may contain arbitrary missing actual edges. For nonempty S_v define parent(v) as its earliest vertex in the order. The completion clique condition implies that S_v contains parent(v) and is contained in the union of that parent and S_parent(v): every other member is later than the parent and adjacent to it in the completion. Parent pointers thus form a rooted forest, with empty separators at roots. Every clique of E is charged to its earliest vertex exactly as in the first theorem. No chordality of the actual exterior is assumed.

Fix a positive category count c≤r, and partition the actual core degrees 0,...,r−1 by category floor(dc/r). Let [lo_j,hi_j] be the interval of category j. A separator state is its size s≤3, the actual induced edge mask on its vertices, and their ordered core degree categories. Canonicalizing these states over all permutations does not change any allowed transitions or scores.

For each state and each choice of a new vertex's category and actual adjacency mask to the separator, let k be the number of actual later neighbors (k≤s). Restrict the separator graph to those k neighbors. Compute the exact local Venn-atom support as above, but retain the degree d of the new vertex and each singleton overlap p_i with its k actual later neighbors. An actual neighbor in category j necessarily satisfies

    max(0,lo_j−(r−d)) ≤ p_i ≤ min(d,hi_j).

Indeed at most r−d of its core neighbors can be outside the new vertex's core neighborhood. The local minimum L for the fixed state and choice is the minimum over these integer ranges, all d in the chosen root category, and all realizable inner Venn atom populations satisfying clique rank caps. An empty minimum prohibits that choice. The condition is a relaxation, not an assertion that the full bag's neighborhoods are jointly realizable; every actual bag is included.

With a fixed choice at the root v, its possible child separator states are obtained by taking v and any at most two vertices of its old separator. Actual edge masks and degree categories in the child states are induced from the same bag. Denote by T_S(h) the lower bound for a rooted subtree of h vertices with separator state S. For a fixed transition b, put U_b(i)=min T_{S'}(i) over its allowed child states. Define the unbounded forest convolution F_b(0)=0 and F_b(j)=min_{1≤i≤j}(U_b(i)+F_b(j−i)). Then

    T_S(h) = min_b ( L_b + F_b(h−1) ).

At each h all needed child T values have smaller subtree sizes, so compute in increasing h. Only states with h+s≤m are required, since the subtree and its separator are disjoint. The final bound is the core score plus the same forest convolution of T_empty(i) for exactly m exterior vertices. Induction on the actual parent forest proves the lower bound, including arbitrary branching and arbitrarily many components. Children may use incompatible Venn assignments for a common vertex in the relaxation; this can only lower the minimum. The proof uses consistent degree categories and actual edge patterns, not a stronger, unproved realization property.

The [standalone C++17 bag support checker](../sims/golden_bag_degree_agent67.cpp) implements this recurrence in four integer residue coordinates and retains one minimizing relaxed residue per state. The [three bag directions](../sims/golden_bag27_agent67.txt) give exact minima:

| r | category count | integer minimum |
|---:|---:|---:|
| 11 | 8 | 80693 |
| 12 | 4 | 90425 |
| 13 | 13 | 159047 |

The [20 independent-position directions at order 27](../sims/golden_degenerate27_agent67.txt), in increasing r excluding 11,12,13, give positive minima

    34000000 23896721 14293479 5905160 881296 406081 3590456
    794229 81713 285 3034451 30118086 67387016 27022122
    42468152 116423157 24324692 1650355000000 4704793000000 8777069000000

Both full exact runs completed locally, with no numerical solver used in replay. The remaining cases r≤3 and r=27 are impossible as before. Pad with isolated vertices to transfer the result to all smaller orders. Replay from the problem directory:

```sh
g++ -std=c++17 -O3 sims/golden_degenerate_agent67.cpp -o /tmp/golden_degenerate
/tmp/golden_degenerate < sims/golden_degenerate27_agent67.txt
g++ -std=c++17 -O3 sims/golden_bag_degree_agent67.cpp -o /tmp/golden_bag
/tmp/golden_bag < sims/golden_bag27_agent67.txt
```

The latter prints minimizing residues; take their dot products with the final four input integers, obtaining the three margins in the table. The code uses signed 128-bit intermediates for dot products and asserts the signed 64-bit score bound. Its four-coordinate vectors are sums of the core and at most eight basis terms per exterior vertex, with basis magnitudes bounded as above. Directions were proposed by floating-point cutting-plane LP only; all asserted signs are exact.

This excludes all partial 3-trees at order 27, not all three-degenerate graphs of order 27. The order-28 central core-size relaxation remains inconclusive, even after preliminary degree and coarse pair-overlap state refinements. This is not a counterexample. The unrestricted 22–27 candidate interval and original verified count are unchanged; independent review and external priority remain pending.

## Status

Author-level exact restricted theorem; independent persistent review and external priority not yet established. No change to the original verified count or unrestricted 22–27 candidate interval. The separator-state extension closes treewidth three through order 27. Further work: stronger consistency for general three-degenerate and order-28 partial-3-tree exteriors; constructive search over evolving exact witnesses.
