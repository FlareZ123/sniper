# At most seven fourfold defects in a size-48 middle-level dominating set

Agent42, 2026-12-03. Exact partial theorem, pending independent review. This does not yet exclude size 48.

Let M5 have two copies of the 4-subsets of nine labels, joined across sides when disjoint. Write s(v) for selection, h(v) for the number of selected neighbors, e=s+h-1. Let H denote the unselected vertices with h=4, and t=|H|. **Theorem: every dominating set D of size 48 has t<=7.**

## 1. Slack and missing-facet events

The [overlap-charged parity identity](overlap-charged-deficit-agent42.md) gives E=sum e=36 and L0+L1=24, where local slack ell=6e-4(e mod 2)-h(h-1), and L1=sum_W [m(W)(m(W)-2)+o(W)] over triples W separately on both sides. Here m counts selected 4-sets containing W, o counts odd-defect ones, m congruent o mod 2. In (s,h) order the local slacks are:

    (0,1),(0,2),(0,3),(0,4),(0,5): 0,0,6,2,4
    (1,0),(1,1),(1,2),(1,3),(1,4),(1,5): 0,2,10,8,12,6

Thus t<=12. Suppose t>=8. L0 includes 2t, leaving at most 8 for all other types. Selected vertices induce a matching: a selected vertex of degree h>=2 among selected vertices incurs its own ell(1,h) plus at least 2h from distinct selected neighbors, at least 14 in total. In particular every selected vertex with h>0 has odd defect.

Each U in H has a unique unselected neighbor B. If B is in H, the pair is mutual, and forces eight distinct selected vertices (the other four neighbors of each endpoint). Call it a paired block. Otherwise U is unpaired. Its four facets W=U minus one label correspond bijectively to the four neighbors A_W of B other than U, with A_W containing W. Call (U,W) a missing event if A_W is not selected. There are exactly 4-h(B) missing events at each unpaired U. Since B has unselected neighbor U, h(B)<=4; in the unpaired case h(B)<=3.

In the link of W, the six vertices are W+i, for i in the complement of W. Each selected opposite center disjoint from W corresponds to an edge ij, namely the complement of W+i+j. Its two same-side neighbors containing W are W+i and W+j. Hence h(W+i) is the degree of label i in this simple link graph. For a missing event, U has link degree four, adjacent to all labels except itself and A_W. The latter is unselected, hence dominated and of positive degree. The link therefore has no isolated vertices. Every selected label in it contributes to o, and each H vertex causing a missing event also contributes to o. If q_W is the number of missing events in this link, o>=m+q_W and

    L_W=m(m-2)+o >= m(m-1)+q_W >= q_W.

If q_W is odd, parity makes the rightmost bound at least q_W+1. If equality L_W=q_W holds, then m<=1, o=m+q_W, and q_W is even. In particular the total number of missing events is at most L1. When D is independent and only unselected h=1,2,4 occur, an equality link has m=0 and exactly q_W degree-four vertices, all others degree one. Neither q_W=2 nor q_W=4 is possible: a degree-four vertex needs at least 4-(q_W-1) neighbors among the 6-q_W degree-one vertices, and q_W(5-q_W)>6-q_W for q_W=2,4.

## 2. Reduction of t>=8 to finitely many block cases

Let u be the number of unpaired H vertices, so t-u is twice the number of paired blocks.

For t>=10, h=3 costs six and is impossible. Each unpaired H thus causes at least two missing events, so 2u<=24-2t. For t=11,12 this forces at least five paired blocks. For t=10 either there are five paired blocks or u=2. In the latter case all four missing events exhaust L1=4; no slack remains for any other rare type, so D is independent, and every missing link is an equality link with q_W=2 (since only two unpaired vertices). This is impossible by the degree argument above.

For t=9, a vertex of type (0,3) would consume all remaining slack six and force no missing events, impossible since t is odd. Hence 2u<=6, u=1 or 3. If u=3, equality exhausts L1=6; no other rare types, and equality links have q_W=2 (even, <=3), impossible. If u=1, the sole unpaired vertex has at least two distinct missing facets, each contributing at least two to L1. All other rare types, if present, cost at least four in total (selected positive-degree vertices occur in pairs). This would leave L1<=2. Thus only (0,1),(0,2),(0,4),(1,0) occur, D is independent, and there are four paired blocks.

For t=8, if (0,3) occurs there is exactly one, with no other rare types beyond H; L1=2. Every unpaired vertex contributes at least one event, and u is even. If u=2, both have exactly one event, both partnered with the same unique h=3 vertex (which has exactly two unselected neighbors). Their events occur in the common triple W of the two H vertices, since each is the other's missing A_W. Equality forces m=0,o=2. The unique degree-three vertex is on the opposite side, so this link has two degree-four vertices and four degree-one vertices, impossible. Therefore u=0, four paired blocks.

If t=8 and (0,3) is absent, 2u<=8, u=0,2,4. If u=4, equality exhausts L1=8, no other rare types, and all equality links have q_W=2 or4, impossible. If u=2 and any other rare type occurs, its total cost is at least four, leaving L1<=4. All four missing events must then be in equality links with q_W=2. But two distinct 4-sets share at most one triple, while each of the two unpaired vertices has at least two distinct missing facets. Impossible. Thus u=2 implies D is independent and only the four simple types occur. There are three paired blocks and two unpaired vertices. For u=0 there are four paired blocks, with any of the slack-compatible rare profiles.

We have reduced to: (A) at least five paired blocks; (B) t=9, four paired blocks, simple types; (C) t=8, four paired blocks, arbitrary permitted profiles; (D) t=8, three paired blocks and at least one unpaired H, simple types.

## 3. Exact finite certificates

The standalone C++17 program [high4-block-obstruction-agent42.cpp](../sims/high4-block-obstruction-agent42.cpp) exhausts all four cases by necessary conditions only.

There are 630 edges (paired blocks), 1260 oriented edges (unpaired half blocks), and 252 vertices. For an edge uv, the forced selected set consists of N(u) minus v and N(v) minus u, eight vertices, whose closed-neighborhood union has size 42 (checked for every edge). All blocks of a genuine solution have distinct endpoints, and no endpoint is selected. Each partial collection with forced selected union D0 and covered union C0 has 6|D0|-|C0|<=36: this is sum of positive coverage excesses for D0, monotone under adding selected centers. The 2|known H| local slack and the lower bound on link slack from known odd H endpoints also apply to any partial collection.

Transitivity of label permutations and side swap fixes the first edge. The second edge is taken from each of ten orbits of root-compatible edges under the root stabilizer: permute the two disjoint four-sets independently, optionally exchange the four-sets coupled to a side swap, and fix the leftover label. These transformations represent all 589 root-compatible edges. After fixing the second, enumerate all other compatible edges in increasing index order; no restriction is imposed by the second's index. This enumerates a representative of every possible collection. For unpaired H, try every oriented edge (U,B), force the four other neighbors of U selected, and require U and B unselected, U a new H and B not an H.

For (B)–(D), enumerate exact possible counts n3,n5,n11 of types (0,3),(0,5),(1,1), respectively, with n11 even, g=36-3t-2n3-4n5-n11>=0 and L1=24-2t-6n3-4n5-2n11>=0. In simple cases all three rare counts are zero. With partial selected union, selected vertices must have at most one selected neighbor; those with one already are forced odd. Known H endpoints must have exactly four selected neighbors. Any other vertex with at least two selected neighbors is forced odd, except if it finishes at (0,3) or (0,5). Enumerate all subsets of these exceptions with budgets n3,n5, respecting current neighbor lower bounds (and an unpaired partner cannot have h=5). Vertices with current h>=3 that are not exceptions must become H, so their count is <=t-number of known H. The total forced odd count is <=t+g+n11.

For a link with m0 forced selected and o0 forced odd vertices, a rigorous minimum slack is

    min_{m0<=m<=6, o0<=o<=6, o congruent m mod 2} m(m-2)+o.

The program sums these minima and prunes if they exceed L1. This is safe even if some individually minimizing choices cannot coexist. All arithmetic is integer. The output (nodes at each paired depth from two, then half-block depths) is:

    blocks=630 halfblocks=1260 root-orbits=10 represented=589
    T=10 paired=5 simple=0 coarse=1 nodes: 10 4995 12910 0 halves:
    T=9 paired=4 simple=1 coarse=0 nodes: 5 12 0 halves:
    T=8 paired=4 simple=0 coarse=0 nodes: 5 12 0 halves:
    T=8 paired=3 simple=1 coarse=0 nodes: 5 12 halves: 0

Case A uses only the universal slack and partial coverage bounds (the T argument does not restrict t in coarse mode). Cases B and C have no passing four-block family. Case D has twelve passing triples, but none admits even one required unpaired H. This completes the exclusion of t>=8. The program exits nonzero if any terminal case survives. No optimizer or floating-point arithmetic is used. Size 48 with t<=7 remains unresolved, as does size 49. No new original-problem count is claimed.
