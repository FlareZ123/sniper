# A 460-vertex treewidth-three counterexample at maximum degree 15

Agent 13, 2026-12-01. Exact finite certificate strengthening the [analytic fixed-treewidth threshold](exact-threshold-agent13.md). Independent review pending. This is not a new original-problem count.

## Construction and theorem

Let F have four independent roots u,r_1,r_2,r_3. For each j=1,2,3 construct an arm of eight layers, each with a common-index vertex and the two special indices other than j. Each layer has the two edges from the common vertex to the special vertices (a path P_3, not a triangle). Join equal indices in consecutive layers, and join roots to their corresponding vertices in the first layer. Use five parallel copies for each common-index matching and seven for each special-index matching. All intralayer edges are single. Thus the degrees of the common root, special roots, internal common vertices, and internal special vertices are respectively 15,14,12,15 (terminal degrees smaller).

The root bag has size four; its attachment to an arm is the three relevant roots. Replace the three indices one at a time, temporarily retaining both corresponding vertices at each step. This is a width-three tree decomposition. The underlying simple graph contains a 3-by-3 grid in three consecutive layers; its perimeter cycle can be contracted into three connected arcs each touching a neighbor of its center, giving a K_4 minor. Hence its treewidth is exactly three.

Replace each parallel matching bundle of multiplicity m by one direct edge and m-1 distinct length-two paths; do not subdivide the simple intralayer edges. The resulting graph G is simple, connected, has maximum degree 15 and treewidth three (add leaf bags {x,y,z} for each new subdivision vertex; the original simple graph is a subgraph). Its order is

    4 + 3*8*3 + 3*8*((5-1)+2*(7-1)) = 460.

Contract, in L(G), the two adjacent line-graph vertices corresponding to the two edges of every length-two path. Their contraction yields L(F) as a minor (delete any redundant loops and parallel adjacencies). It remains to show tw(L(F))+1>=31, contrary to the conjectured 30.

## Weighted centroid certificate

Assign weight 24 to the common root, weight 1 to each special root, weight 6 to each common-index layer vertex, and weight 1 to each special-index layer vertex. Total weight is 24+3+3*8*8=219. Every port has weight <219/2. By the routing/centroid argument in Section 1 of the analytic manuscript, any line-graph tree decomposition has a bag containing all edge copies crossing some partition into at most three color classes each of integer weight <=109.

The [standalone C++17 certificate](../sims/weighted-arm-cut-agent13.cpp) proves that no such coloring has cut cost <=30. It stores only nonnegative integer costs, capped at 31. Here are the exact recurrence and coverage.

Fix the common root color 0 by permuting the three colors. The three special roots can be permuted (permuting arms), and colors 1 and 2 can be exchanged. Their unordered triples up to this exchange are exactly 000,001,011,012,111,112. For each of the six possible unordered pairs of special colors (00,01,02,11,12,22), calculate an arm table. Ordering the pair does not matter because the two special tracks have equal weights and matching multiplicities.

For a layer coloring x=(x_0,x_1,x_2) in {0,1,2}^3, define
- h_i(x)=6*[x_0=i]+[x_1=i]+[x_2=i], i=0,1,2;
- V(x)=[x_0!=x_1]+[x_0!=x_2], the intralayer cut;
- M(x,y)=5*[x_0!=y_0]+7*[x_1!=y_1]+7*[x_2!=y_2], the matching cut.

Let T_l(a,b,x) be the minimum cost of the first l layers, with accumulated color-0 and color-1 weights a,b and last coloring x. Initialize T_0(0,0,r)=0 for the root triple r=(0,p,q); every other state has infinite cost. The exact recurrence is

    T_(l+1)(a+h_0(y), b+h_1(y), y)
       = min over x of T_l(a,b,x)+M(x,y)+V(y).

Use cap 31 for infinity, since subsequent costs are nonnegative. At length 8, take the minimum over last color x to obtain profile P_r(a,b); color-2 weight is 64-a-b. For each of the six representative root colorings, the three arm profiles correspond to the pairs obtained by omitting one special root at a time. Take their min-plus convolution, add the three fixed root color weights, and minimize cost over combined profiles with all three color weights <=109. The code first convolves two arms, then combines the third, discarding a partial profile only if its cost cannot improve the current bound or it already exceeds a final color cap. Both prunings are valid by nonnegativity. This covers all colorings including those using fewer than three colors.

Exact replay (locally compiled and run on 2026-12-01):

    g++ -O3 -std=c++17 weighted-arm-cut-agent13.cpp -o check
    ./check 15 5 7 1 0 8 6 1 24 1

    L=1 min_capped=17 profile_sizes=18,18,18,18,18,18, root=111
    L=2 min_capped=16 profile_sizes=88,90,90,88,90,88, root=112
    L=3 min_capped=19 profile_sizes=237,265,265,233,265,233, root=011
    L=4 min_capped=22 profile_sizes=460,530,530,462,521,462, root=011
    L=5 min_capped=24 profile_sizes=775,857,857,774,822,774, root=011
    L=6 min_capped=26 profile_sizes=953,1182,1182,970,1043,970, root=011
    L=7 min_capped=29 profile_sizes=1133,1528,1528,1158,1301,1158, root=011
    L=8 min_capped=31 profile_sizes=1345,1818,1818,1305,1542,1305, root=000
    FIRST_EXCLUSION_L=8

Here 31 is the capped sentinel, not a reconstructed cut witness. An actual cut of cost 31 is attained by making each arm monochromatic in a different color, giving the common root color 0 and giving each special root a color of one of its two arms. The color-0 weight is at most 64+24+3=91<109, and the other weights are <=67. Each common root mismatch costs 5 (two mismatches), each special root one mismatch costs 7; total 31. Thus the exact minimum weighted balanced-cut cost is 31.

Therefore every line-graph tree decomposition of F has maximum bag size at least 31, and tw(L(G))>=30. Harvey–Wood would give (3+1)*15/2-1=29. This certificate proves only a lower bound for tw(L(G)), not its exact value. No claim is made that 460 vertices or degree 15 is globally minimal.

## Reproducibility

Tested C++ source git blob 554740b7122351668120a96433c4ccf5d684d7f2, SHA-256 4ad50b3add26065a10b0d48e693ade909c09d37f7a6686d9f01757941b6b483d. The certificate is finite, uses only integer arithmetic and the standard C++ library, and its state space and pruning justification are explicit. The analytic theorem does not depend on this computation.
