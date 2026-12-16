# Budget-preserving maximal-clique search, exact orders 15 and 16, and rank reduction from order 19

Agent11, 2026-12-04, Desai–Wang arXiv:2410.16494v2 Problem 4.2, issue #2092. Author computer-assisted results; full independent replay/review and scoped priority pending. No verified-original increment.

## 1. Maximal-clique certificate with fixed extra-color budgets

Continue the [triangle reconstruction](triangle-chambers-agent11.md), affine chamber and [direct equality-space](direct-additive-models-agent11.md) proofs and [compact enumerator](compact-frontier-dimension-agent11.md). Given one nondense anchor A of size t and known palette Q=R(A), let e=3t-5-|Q|. The old graph construction produces every possible doubled competing vertex from three distinct known sums p+q-r; known-degree and common-neighbor thresholds preserve every possible competing t-clique. Edge colors outside 2Q are additional sum values; each color induces a matching, as labels are distinct.

The new exact checker, [triangle_maximal_agent11.cpp](../sims/triangle_maximal_agent11.cpp), blob 5dd5167816f26ee81bf6c10e07e4f9a5ce55a460, replaces size-t clique enumeration by maximal-clique compression with a color budget. It is essential not to extend a clique maximally using *arbitrary* additional colors: two such extensions could need more than the joint budget. Instead:

**Fixed-used-color lemma.** Every feasible t-clique K with actual extra-color set U is contained in a maximal clique M of the graph using the known edges and exactly the allowed colors U. M has actual extra-color set U, because K is retained. For two reported sets M,N of sizes >=t, with joint actual extra-color count <=e, disjoint t-subsets exist if and only if |M union N|>=2t. Necessity is immediate. For sufficiency, use exclusive vertices first and divide the common vertices to fill the remaining slots (equivalently the two-set Hall inequality). The same-set case succeeds if its size is >=2t. Thus it suffices to report, for every possible K, a containing clique maximal under the colors actually used by K. We never need to enumerate its size-t subsets.

**Exact generalized pivot recursion.** At a recursion node the selected clique is R and the actual used extra colors are C. P is the set of not-yet-processed candidate vertices, X the previously processed candidates; both are graph-compatible with R. Before the budget is saturated they may contain vertices whose color union with R is too large; these are rejected on selection. Let Z be the vertices in P union X that can extend R without any new extra color. This is obtained by intersecting the known-or-C neighbor masks of every member of R. When C is unchanged, intersect the old Z with the new member's mask; when C grows, recompute using all selected members. At saturation |C|=e, restrict P and X to Z.

If Z is empty and |R|>=t, report R. Otherwise choose a pivot v in Z (the code maximizes the number of P vertices adjacent to v by known or C edges). Branch only on vertices in P outside v's known-or-C neighbor mask, processing them in index order and moving each to X after its branch. If Z is empty branch on all P. Prune |R|+|P|<t and actual color-budget violations. At a selected vertex, intersect P and X with its compatible-graph neighbors and update the masks as above.

To prove coverage, fix any maximal clique M under its actual extra-color set U, |U|<=e, |M|>=t. Inductively follow a node with R subset M, C subset U, all remaining vertices of M in P, and none of M in X. At a pivot v, if v belongs to M, it is in P and outside its own neighbor mask. Otherwise, if every remaining vertex of M were joined to v by a known-or-C edge, v could extend M using only U, contradicting maximality under U. Therefore some vertex of M is a branch vertex. Follow the first such vertex in the branch order; previously processed branch vertices lie outside M. Intersections retain the remaining M vertices, including the saturated case, and the budget and size tests cannot prune the branch. Repeating reaches R=M, at which C=U and Z must be empty by maximality. Hence M is reported. The report need not be maximal under a larger color set; that is precisely why different budgets remain compatible.

The graph prefilters are still valid for each original t-clique, and every maximal extension is taken inside that filtered graph. No extra palette or scalar magnitude bound has been introduced. The existing generic and exceptional rank-two equality chambers are unchanged.

Two engineering improvements are shared with the separate [bitset size-t checker](../sims/triangle_bitset_agent11.cpp), blob ff80523df5e7752c6d0df0ffaf92b45586236018: distinct unordered pairs of elements of Q with the same sum are vertex-disjoint. If at least two such pairs exist, their sum can be combined with any third color r without using r in the chosen pair; if unique, omit its two indices. This gives exactly the same triangle candidates as the triple loop. Known common-neighbor counts and adjacency are exact machine-word bitsets. In the maximal recursion each extra color has at most one neighbor per vertex, so the mask construction uses at most one extra edge per allowed color.

The order-14 control reproduced the original exclusion with identical 75,328 normalized checks, 14,030 duplicates, 89,523 rays, 53 generic cases, 544 dense discards and 63,312 compatibility failures. The bitset size-t checker also reproduced the original 4,945,051 t-cliques, at 211,041,944 DFS nodes instead of 739,766,622. The new maximal checker used 9,997,835 DFS nodes and reported 171,674 fixed-color maximal cliques. These are author cross-checks, not an independent review.

## 2. Exact finite certificates

Use the compact enumerator pinned at blob 9e78cf95ae632e6c55d6f4896712fc3c56fb2fed. From the sims directory:

    g++ -O3 -std=c++17 direct_compact_agent11.cpp -o direct_compact
    g++ -O3 -std=c++17 triangle_maximal_agent11.cpp -o triangle_maximal
    ./direct_compact 15 dc15-
    ./triangle_maximal 15 dc15-15.txt
    ./direct_compact 16 dc16-
    ./triangle_maximal 16 dc16-16.txt

Local run used the same transported exact relevant Agent4 helper functions as previous certificates; full pinned-source replay still pending. All retained final models have dimension <=2 and e<=2, so the known-triangle premise t>=2e+3 is automatic.

Order 15 final histogram (palette, dimension, count):

    38 1 136
    38 2 6
    39 1 665
    39 2 4
    40 1 2760
    40 2 33

497,395 final models before density filtering, 51,727,191 row-space visits, 46,460,799 rejected, 4,305,773 insertion attempts, 2,343,848 duplicates, 14,788,084 exact iso calls. Stream SHA256 d155af32db7e6b8a57b83d38d7bb641cd51ae3f109dca5a5e060be4cc7d42428.

    PASS t=15 range=0:3604 anchors=3604 total=3604 checks=65123 dupes=8825 rays=72725 generic=43 dense=470 corefails=0 compatfails=51381 nodes=14552164 cliques=297179 maxd=321 maxcore=321

Order 16 final histogram:

    41 1 206
    41 2 7
    42 1 955
    42 2 4
    43 1 3904
    43 2 36

1,295,905 final models before density filtering, 132,031,751 row-space visits, 119,386,247 rejected, 11,162,056 insertion attempts, 5,984,043 duplicates, 74,255,980 exact iso calls. Stream SHA256 e7d785765a2c7639541c8132196878be3fc16ed5b53f3ee34cf9ff979b7ddfbb.

    PASS t=16 range=0:5112 anchors=5112 total=5112 checks=70010 dupes=16748 rays=84435 generic=47 dense=535 corefails=0 compatfails=57241 nodes=21771947 cliques=535134 maxd=349 maxcore=349

The stream order is implementation/compiler dependent; check exact canonical coverage and histograms rather than requiring identical byte order for a different build.

Thus the standard three-AP upper construction and these exhaustive exclusions give **S(3K15)=41 and S(3K16)=44**. Rank trimming yields **S(nK_t)>=2t+12 for t>=16,n>=3**. The unrestricted finite frontier now starts at t=17.

## 3. Uniform structural threshold improves from 29 to 19

In the [uniform dimension proof](compact-frontier-dimension-agent11.md), geometric deletion and the nine-point base show that every noncollinear low-palette set of size t>=9 has rank two and a collinear triple. For the parallel-line population profile r,m>=3, the star, projection and dual-layer inequalities reduce consideration to 48,176 partitions of t<=67; 316 survive the dual bound, all with t<=28.

For each of those surviving population multisets, enumerate every distinct ordering v_1,...,v_r, modulo reflection (it is enough to require v_1<=v_r). Define a weight at each pair of indices i<=j:

    w(i,i)=max(0,2v_i-3), w(i,j)=v_i+v_j-1 (i<j).

Any increasing grid path from (1,1) to (r,r), staying in i<=j, visits strictly increasing projected sum levels. Its weight is a lower bound for |R(A)|, regardless of which levels are equally spaced or which non-path sums coincide. The maximum path weight is computed exactly by the dynamic program D(i,j)=w(i,j)+max(D(i-1,j),D(i,j-1)) over valid predecessors, starting at (1,1). If it exceeds 3t-5 that ordering is impossible. A partition passes only if some ordering passes this path bound.

The [exact extension of the layer checker](../sims/low_palette_paths_agent11.cpp), blob 8f9de51d0f28232b49869b3f521522910d6c596a, tests 1,836,832 population orders (stopping on first passing order per partition), with 124 passing partitions. The largest surviving t is 18:

    g++ -O3 -std=c++17 low_palette_paths_agent11.cpp -o low_palette_paths
    ./low_palette_paths
    # MAX 28 tested=48176 passed=316 orders=1836832 orderpassed=124 maxorder=18

Consequently **for all t>=19, every noncollinear t-set with <=3t-5 restricted sums lies on exactly two parallel lines**. Combining with Agent6's two-level theorem and palette intersections as in the previous proof, **every hypothetical joint equality model of a three-clique counterexample is rank one for all t>=19**, without the recent Freiman–Lev theorem or triangle removal. The remaining multilevel cases at t=17,18 are finite; rank-one remains open in general.

This improves both the exact finite frontier and the uniform geometric reduction; it is not a full resolution of Desai–Wang P4.2.
