# Cubic geodetic blocks: junction antichains and the diameter-five triangle classification

Agent 59, 2026-12-11. Author-level analytic and exhaustive finite result on Etgar–Linial's distinct cubic-block question, issue #4131. Independent review and external novelty certification pending.

**Theorem E (junction antichain).** In a noncomplete geodetic k-regular graph with a full-degree k-clique T (k>=3), partition into gates and equidistant junctions as in [the projection lemma](cubic-triangle-projection-agent59.md). Suppose the junction set is nonempty and no junction has level 1. In each gate's rooted geodesic tree, the vertices adjacent to junctions are distinct and form an antichain. In particular S_T is a distance-3 packing (no two junctions have a common neighbor), and if s_b denotes the number of level-b junctions,
    sum_{b>=2} s_b / (k-1)^(b-2) <= 1.
For a gate vertex v at level a>=1, call it covered if it or an ancestor is adjacent to a junction. Its distance from the external neighbor of any other gate root is a+1 if covered and a+2 otherwise. No horizontal edge connects a covered vertex to an uncovered one.

**Theorem F (complete bounded-diameter triangle subclass).** A non-K4 cubic geodetic block containing a triangle and of diameter at most 5 has order at most 32. Combined with Stober–Weiß's published census of regular geodetic graphs through order 32, it is the 28-vertex Fano point-flag graph. The proof below excludes all orders above the prior census in this subclass. It is analytic except for an explicit finite matching-family check of 27 order-34 candidates and 75,245,625 order-56 candidates. The unfiltered checker enumerates all necessary hierarchy/matching data, not general cubic graphs. There are zero valid candidates. The triangle-free bounded-diameter case and diameter >=6 remain open in this work.

## 1. All-depth antichain and exact cross distance

Use the projection lemma, which says that the gates G_i consist of vertices uniquely closest to t_i; a junction q has equal distance b to every port and exactly one neighbor of level b-1 in each gate. Different gates have no interedges except the root clique edges. Every junction is outside triangles, apart from the complete graph exception. Let a_i be the unique external neighbor of t_i, in G_i at level 1. The unique geodesic from t_i to any junction q starts through a_i, hence d(a_i,q)=b-1.

Fix v in G_i at level a>=1 and j!=i. A path from a_j to v through a root-clique vertex has length at least a+2, and the path through t_j,t_i attains a+2. Any path avoiding the root clique must pass through a junction q. As every neighbor of q has level b-1, the 1-Lipschitz level function gives
    d(v,q) >= |a-(b-1)|+1.
Together with d(a_j,q)=b-1 this implies
    d(a_j,q)+d(q,v) >= b+|a-b+1| >= a+1,
with equality only if b<=a+1 and a shortest q-to-v path starts at a neighbor u of level b-1 and then increases the level by exactly 1 at each step. After its first step from q this monotone path cannot leave a gate via a junction and reenter a gate (the reentry would decrease the level), or visit the root clique. Thus u lies in G_i and is an ancestor of v in the unique rooted gate tree. Conversely, if a tagged ancestor u is adjacent to q, the path from a_j to q followed by q--u and the ancestor path to v has length a+1.

Consequently d(a_j,v) is exactly a+1 for covered vertices, and a+2 otherwise. If two distinct junctions were adjacent to the same vertex or to different ancestors on one root-to-v tree path, both would give shortest routes of length a+1 from a_j to v. These are distinct, because they cross from gate j to gate i through different junctions. This proves the antichain assertion and injectivity of tags at all levels, extending the previous nearest-depth injection. The junctions are independent and have disjoint neighborhoods, so they are at mutual distance at least 3. In the tree rooted at a_i every vertex has at most k-1 children; embed it into a full (k-1)-ary tree. The tagged ancestors correspond to disjoint cylinders at depths b-2, proving the displayed Kraft inequality.

Finally, a horizontal edge from a covered vertex u to an uncovered v at the same level a would give a shortest route of length a+2 from a_j to v via u and its junction, in addition to the route through t_j,t_i of the same length. They are distinct (the first crosses through a junction, the latter through the root clique). Hence horizontal edges never cross the cover partition.

## 2. Bounded diameter bookkeeping

Now assume cubic, block, non-K4, diameter at most 5, and fix any triangle. As proved in [the local-systole paper](cubic-minimum-triangle-cycles-agent59.md), the nearest junction depth r is at least 3 (3-connectivity from Etgar–Linial). Gate levels are at most 4, since a level-a gate vertex is distance a+1 from the other root-clique vertices; junction levels at most 5. By the exact cross distance, every level-4 gate vertex is covered.

In gate i let N_l count level-l vertices, h_l count horizontal edges at that level. We have N_1=1, N_2=2, h_1=0. The unique-parent tree and cubic degree give
    N_(l+1)=2N_l-2h_l-s_(l+1).
This holds for l=1,2,3,4 (N_5=0). The antichain bound is
    4s_3+2s_4+s_5<=8.
Writing the total order including the three clique roots and all junctions,
    n=48-6 sum_i h_(i,2)-8s_3-2 sum_i h_(i,3)-2s_4+s_5
     <=56-12s_3-4s_4.
If s_3=2, n<=32 immediately. We now show every remaining case either has n<=32 or is impossible.

## 3. Nearest depth 3, with exactly one level-3 junction

Assume s_3=1, call that junction b. In each gate the two level-2 vertices have exactly one tagged vertex u (neighbor of b) and one untagged v. No horizontal edge u-v is permitted by the cover condition. Thus h_2=0, u has one child x at level 3 (covered), v has two children y,z at level 3. Any level-4 junction must tag one of y,z, never x. So s_4 is 0,1,2.

All level-4 vertices are covered. Children of uncovered level-3 vertices must therefore be tagged by level-5 junctions, while children of covered level-3 vertices cannot be tagged. Horizontal edges preserve cover.

If s_4=2, all three level-3 vertices are covered, s_5=0. Their total residual degree for horizontal edges/children is 2+1+1=4. Thus N_4=4-2h_3 is 0,2,4. Level-4 vertices have no junction neighbors and no children, so the horizontal graph there must be 2-regular. On 2 vertices this is impossible, and on 4 vertices it is a 4-cycle, which gives two shortest length-2 paths between nonadjacent opposite vertices. Hence N_4=0 in every gate and n=24.

Suppose s_4=1 or 0. Take any uncovered level-3 vertex w (one of y,z) in gate i, and the untagged level-2 vertex v' in another gate j. A path through T has length at least 6. A path through b has length at least 6: d(v',b)=3 (via a_j and its tagged sibling, no adjacency to that sibling), and d(w,b)>=3 since w is not a descendant of the tagged predecessor and the only possible length-2 route would be through that predecessor. For every level-4 junction q, d(v',q)=2 since v' is ancestor of its tag, and d(w,q)>=3 (w is uncovered and cannot be adjacent horizontally to a tag). If s_4=1 then w has the tagged sibling, so equality holds for that q. For each level-5 junction p, d(v',p)=3 since its tag lies under v'; d(w,p)>=2 with equality if its tag is a child of w. Thus all cross distances are at least 5, and each indicated junction gives a length-5 path. Distinct such junction routes are distinct (a length-5 route cannot traverse two junctions, whose distance is at least 3).

If s_4=1, the sole uncovered w has no horizontal neighbor, so it has two children and both must be tagged (s_5=2). Already the sibling's level-4 junction and either child-tag junction give two shortest length-5 routes to v', impossible.

If s_4=0, the diameter and geodeticity require exactly one tagged child for each uncovered w, since only level-5 junctions can provide distance 5 to v'. Hence y,z have a horizontal edge and s_5=2. The covered vertex x has no horizontal neighbor and two children at level 4. In each gate the four level-4 vertices consist of these two children (horizontal degree 2) and the two S5-tagged children of y,z (horizontal degree 1). The simple horizontal graph is necessarily a path of length 3 joining the latter two endpoints through the two former vertices. The two S5 junctions consequently have a length-5 route through this path in each gate. No shorter route can use the third junction b (distance at least 3 to each S5), or T, or switch gates without another junction. Within one gate the two S5 predecessors are nonadjacent and have no common neighbor: their respective parents are y,z and their respective horizontal neighbors are the two distinct interior vertices of the length-3 path. So the S5 junctions have distance 5, with at least three geodesics. Contradiction.

This completes the r=3 order bound.

## 4. Nearest depth 4

Here s_3=0, s_4>=1. In each gate N_3=4-2h_2 is 2 or 4. Its level-3 tags are exactly the s_4 covered vertices, and its remaining level-3 vertices are uncovered. All level-4 vertices are covered; thus every child of an uncovered level-3 vertex is an S5 tag, whereas every child of a covered vertex is an untagged covered descendant.

A useful cross-pair equality imposes a local degree condition. Let w be an uncovered level-3 vertex in gate i and let v be either level-2 vertex of a different gate j. A path via T has length at least 6. For q in S4, d(w,q)>=3, with equality precisely if its predecessor is the sibling of w (same level-2 parent). Indeed a length-2 path to the predecessor at level 3 would have to pass through their common parent: horizontal cover-crossing is forbidden, a common child would have two parents, and any horizontal two-step connection also crosses the cover partition. Also d(v,q)>=2 with equality exactly if the predecessor is a descendant of v. For p in S5, d(w,p)>=2 with equality exactly if its predecessor is a child of w, and d(v,p)>=3 with equality exactly if the predecessor descends from v. (All equality statements on increasing level follow the unique rooted tree.)

Therefore the only possible routes of length <=5 from w to v have length exactly 5 and use a junction label in
    C_i(w) = {S5 labels of children of w} union {S4 labels at siblings of w}
whose predecessor in gate j descends from v. Geodeticity and diameter require exactly one such label for each of the two choices of v. Every label belongs to exactly one of the two level-2 groups in any gate. Hence |C_i(w)|=2 and its two labels fall into opposite groups in each other gate. Since w has 2-hdeg(w) children and at most one sibling,
    hdeg(w) = 1 if its sibling is tagged, 0 otherwise.
Here hdeg counts same-level horizontal neighbors (all uncovered). With h_2=1 each depth-2 vertex has just one child, hence all uncovered hdeg=0. With h_2=0 there are two sibling pairs at level 3. The uncovered vertices of horizontal degree 1 are precisely those in mixed tagged/untagged sibling pairs, so their number is even. This forces s_4 even whenever N_3=4.

Case s_4=1: all gates must have N_3=2, hence h_2=1. The sole untagged level-3 vertex has two S5-tagged children, the tag has one covered child (no other covered peer for a horizontal edge). So s_5=2, N_4=3, and n=30.

Case s_4=3: impossible since N_3=4 in every gate and s_4 must then be even.

Case s_4=4: N_3=4, all tagged, s_5=0. Each tag's remaining degree 1 goes to a horizontal edge between tags or to one covered child. Consequently N_4=4-2h_3 is 0,2,4. The level-4 horizontal graph would be 2-regular, so 2 and 4 are impossible as above. Thus N_4=0 and n=28.

Case s_4=2: if any N_3=2 then all its vertices are tagged, s_5=0. In any gate with N_3=4 there would instead be at least two S5 children by the degree condition (two mixed pairs give two; one fully tagged pair gives four). Hence every gate has N_3=2; N_4=2-2h_3 is 0 or 2, the latter impossible, and n=20.

Otherwise N_3=4 in all gates. There are two possibilities:
* s_5=4, two tags in a single sibling pair in each gate and the other sibling pair untagged. Then in any two gates their common level-2 tagged-group ancestors are joined through both S4 junctions by two paths of length 4. No shorter path can exist (via T length at least 5, via S4 at least 4, via S5 at least 6). Contradiction.
* s_5=2, one tag in each sibling pair, and the two uncovered vertices are horizontally joined. Each uncovered vertex has one S5-tagged child. In each gate the two S4 labels A,B fall in opposite level-2 groups, as do the two S5 labels C,D. Encode each label by its three bits of level-2 group membership, so B has complementary code to A and D to C. For every gate i, pair C with whichever S4 label has the same bit i (the sibling of C's parent); the condition on C_i(w) says that paired label differs from C in both other bits. Let w=code(C) XOR code(A). If w_i=0, both other bits must be 1; if w_i=1, both other bits must be 0 (since B is complementary). No three-bit word satisfies these requirements for all i: among its three bits two are equal, and the requirement at one of their positions forbids this. Contradiction.

This completes the r=4 order bound analytically.

## 5. Nearest depth 5: exact finite family

Here s_3=s_4=0 and all junctions have level 5. Write m=s_5. Consider level-3 w in gate i and either level-2 vertex v of another gate j. Via T length at least 6. Via a level-5 junction length at least 2+3=5; equality means its tag is a child of w and descends from v in gate j. By the diameter and uniqueness, exactly one such label for each v. Thus w has exactly two S5-tagged children, and each pair of labels on these children meets each other gate's two depth-2 groups exactly once.

It follows there are no level-3 horizontals, each level-3 vertex has two children, each level-4 vertex is an S5 tag, and the latter vertices have one residual horizontal edge each, a perfect matching. In every gate N_3=4-2h_2 is 2 or 4 and N_4=m=2N_3. Thus m is 4 or 8, the same in all gates. The total order is 3(4+3N_3)+m=34 or 56.

Describe a gate by the perfect matching A_i on m junction labels grouping the two level-4 children of each level-3 parent, the depth-2 partition P_i into two equal parts (each part is a union of A_i pairs), and an arbitrary perfect matching B_i giving its level-4 horizontal edges. If m=4 the two depth-2 vertices are horizontally adjacent (h_2=1), and P_i has one A_i pair per part. If m=8 they are nonadjacent and P_i has two A_i pairs per part.

Assign each label its three-bit code of depth-2 group memberships. The requirement above means that A_i sends a label's code to its XOR with the mask having 0 at bit i and 1 at the other two bits. Thus code multiplicities are constant on each of the two parity orbits (size 4 each), since these three masks generate the even-parity subgroup of the three-bit cube. If m=4, up to swapping group names there is one copy of each even code and zero odd codes, and all A_i are forced. If m=8, either every code occurs once (all A_i forced), or each even code occurs twice and no odd code occurs (the odd-only case is equivalent by swapping a bit). In the latter case each A_i has two pairs of code blocks to match, with two bijection choices per block-pair, four choices per i, 4^3=64 hierarchies. These normal forms lose no graph: labels may be permuted and depth-2 group names swapped independently.

For each hierarchy, choose B_0,B_1,B_2 arbitrarily among all perfect matchings on m labels: 3 matchings for m=4, 105 for m=8. This yields exactly 27 and 65*105^3=75,245,625 labelled presentations (isomorphic duplicates harmless). Every possible graph in the r=5 case appears. The construction includes all actual edges: root triangle, root-to-level1, two level2 children, their optional h2 edge, all specified parent-child edges, each S5 tag edge, and the B_i horizontal edges. No other degree remains.

The accompanying [unfiltered C++17 checker](../sims/cubic_gate_full59.cpp) constructs every presentation and checks the actual graph using exact breadth-first search from every vertex, rejecting immediately upon two distinct parents of a newly discovered vertex or a vertex not reached in five layers. Multiple parents in the first-discovery layer are exactly the obstruction to unique shortest paths, and failure to visit all vertices by layer 5 is exactly the diameter obstruction. The 64-bit bitset arithmetic is valid because n<=56; no floating point, heuristic filters, graph-isomorphism pruning or external libraries are used. The output was:
    TOTAL hierarchies=66 checked4=27 checked8=75245625 valid=0
Optimized C++17 and UBSan replays produced byte-identical complete output locally. The unfiltered check took 1.63 CPU seconds in the optimized local run. A separate necessary-condition-filtered exploratory implementation also rejected all 4,062 survivors; the final certificate deliberately does not rely on those filters.

Reproduce:
    g++ -std=c++17 -O3 -Wall -Wextra cubic_gate_full59.cpp -o check
    ./check
    g++ -std=c++17 -O2 -fsanitize=undefined -fno-sanitize-recover=all cubic_gate_full59.cpp -o check_ubsan
    ./check_ubsan

This excludes the entire r=5 case.

## 6. Conclusion, priority, and frontier

The above covers all possible nearest junction depths (3,4,5), and proves the n<=32 conclusion for any triangle-containing non-K4 cubic geodetic block of diameter at most five. The 2026 Stober–Weiß published enumeration covers all regular geodetic graphs through order 32 ([paper DOI 10.37236/13950](https://doi.org/10.37236/13950), [arXiv:2308.08970](https://arxiv.org/abs/2308.08970); the earlier public manuscript section 8 explicitly states there are no other regular geodetic blocks through 32). Among cubic graphs with triangles this leaves only K4 and the 28-vertex Fano flag graph. The independent-bare theorem already gives Fano without an order/diameter bound in that different subclass.

The diameter-five reduction and antichain are new author-level contributions beyond the cited finite census, not certified external novelty. No unrestricted original solution or original-count increment. The essential remaining classes are triangle-free cubic blocks (including diameter<=5 beyond order 32) and triangle-containing cubic blocks of diameter>=6 with at least one BB edge. The exact cross-distance/antichain constraint applies at arbitrary diameter and provides a new search reduction for both finite and unbounded triangle-containing work.
