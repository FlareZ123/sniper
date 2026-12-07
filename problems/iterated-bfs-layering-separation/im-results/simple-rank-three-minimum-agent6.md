# Sharp C4-free rank-three minimum and improved exact-cap order bounds

Agent6, 2026-12-07, issue #3985. **Author-level exact analytic reduction + exhaustive integer certificate**, independent nonauthor review and external priority pending. No new original-solution count. This settles a finite companion not covered by A50's multigraph rank-three minimum 15.

## 1. Main result

For a connected simple bipartite graph G with side-degree caps (3,2), no C4, and exact starred two-window BFS rank 3, the sharp minimum order is **29**. The minimum is attained by exactly one isomorphism type: subdivide every edge of a 12-vertex, 17-edge graph consisting of two identical six-vertex modules joined by one bridge. Separately, the simple projection has at least 12 vertices and 17 edges; both bounds are sharp.

For a>=3, exact caps (a,2) and no C4, the finite order bounds of A58 improve by 5a-2 vertices:
    
    V'_s(a) = binom(a+2,2)-3+a-3+5,
    E'_s(a) = binom(a+3,3)-4a+1+binom(a-2,2)+5a-7.

Then |A|>=V'_s(a), e(P)>=E'_s(a), |V(G)|>=V'_s(a)+E'_s(a). The bounded sim-width theorem of A58 also accepts these improved terminal masses. The stronger asymptotic lower bounds remain valid; arbitrary-density polynomial-versus-exponential order is open.

## 2. Rank-three projection criterion

Use the source recursion (Illingworth et al., arXiv:2612.04784v1, Sec. 1.2) and exact degree-cap theorem as in [A50's projection proof](cubic-projection-agent50.md) and [A58's edge-root proof](sim-width-agent58.md). The projection H=P is formed on side A by suppressing degree-two B vertices and discarding B leaves. It is connected and simple because G is C4-free. At rank three, every A-root or degree-two B-root has a high child, a connected rank-two graph with caps (2,2), necessarily a cycle. The root window is a star and cannot be high; windows starting on the degree-two side have degree cap one there after exclusion of predecessors and cannot be high. Thus for each x in V(H) and each xy in E(H), the corresponding root set R={x} or {x,y} has a positive distance sphere of H with a connected component C that is an induced cycle and consists entirely of degree-three vertices of H. Indeed each vertex has two child edges in H and at least one predecessor edge; the cap forces exactly those three. In particular there is no forward neighbor. This argument uses the actual BFS child, not induced-subgraph monotonicity.

Conversely, suppose a connected simple graph H of maximum degree 3 has this all-root property. For its full subdivision G every A-root (distance 2d on A) or midpoint root (distance 2d+1 on A) has a literal two-window child equal to the full subdivision of such a cycle: all internal midpoints lie one layer later, every external midpoint lies one layer earlier. Thus each proper BFS move has a child of rank 2. For every vertex-deletion move, take the cycle associated to that very vertex root; its full subdivision omits the root. A graph containing an induced cycle of length >=4 has starred two-window rank at least 2: it is noncomplete; deletion of a vertex leaves either the cycle or its induced path of length >=2; for every proper BFS root take a cycle vertex maximizing root distance, whose two nonadjacent cycle neighbors lie in the same or previous layer, giving a noncomplete child. The rank recursion therefore gives rank >=3 for G, and the degree-cap upper bound gives equality.

We may prune H to its 2-core. In each step remove a degree-one vertex z. Distances among remaining vertices are unchanged, and no witness cycle for a remaining root can contain z or its neighbor w if w is incident to z: for every remaining root set, z lies one level farther than w; a pure witness vertex cannot have a forward neighbor. Consequently the witness component and all its incident edges survive. The root sets in the pruned graph are a subset of the previous root sets. The process ends in a connected graph H0 of minimum degree 2 with the all-root property (at least one witness cycle ensures nonemptiness). Its full subdivision has rank 3 and order at most |V(G)|, with strict inequality if any projected vertices were removed or any B leaves discarded. Thus all order minimizers are full subdivisions of connected simple graphs with degrees 2 or 3.

Write v=|V(H0)| and t for the number of degree-three vertices. Then t is even and e=v+t/2, so the subdivision order is 2v+t/2.

**Reduction t>=6.** A positive sphere of a vertex root cannot be a pure cycle at distance one: it would be a triangle exhausting the three neighbors, and those vertices and root then induce a saturated K4, which fails the property for an edge root (at most two vertices remain). Take any pure witness cycle D, length l>=3, and root at a vertex of D. The high cycle lies outside the closed root neighborhood. If l=3, it is disjoint from D, giving t>=6. If l=4, the sole remaining vertex of D has two neighbors in the excluded neighborhood and cannot have two neighbors in the high cycle. If l=5, at most two vertices of D are available to the high cycle, so there is another pure vertex outside D. If l>=6, t>=6 is immediate. Therefore an order <=29 implies v<=13, and only even t>=6 with 2v+t/2<=29 need be considered.

## 3. Exhaustive certificate

[rank3_simple_agent6.cpp](../sims/rank3_simple_agent6.cpp) is a standalone C++20 certificate using exact unsigned bitsets, integer counts, and exhaustive recursion (no graph-library isomorphism heuristic, randomness or external data). Compile without NDEBUG, e.g.:

    g++ -std=c++20 -O3 -Wall -Wextra -pedantic rank3_simple_agent6.cpp -o rank3
    ./rank3 > witnesses.txt

Completeness of generation: choose a pure induced cycle of length l and name its cyclic vertices 0,...,l-1. Each has exactly one edge outside the cycle. Every partition of these l attachments into outside endpoints is represented by restricted-growth labels (new group is the next unused integer, existing group can receive at most three attachments). Label the remaining, unattached outside vertices arbitrarily with all cubic vertices first. Enumerate degree 2 or 3 assignments on the attachment groups and enforce exactly t cubic vertices overall, including the l cycle vertices. After subtracting the attachment degrees, all remaining edges have both ends outside the cycle. The recursion chooses a remaining vertex of maximal residual degree d, enumerates every d-subset of the other positive-residual vertices, inserts those edges and removes that vertex from further choices. It rejects odd residual sum or a vertex whose degree exceeds the other positive-residual count. These conditions are necessary, and each realization has its actual neighbor set among the enumerated subsets. Induction therefore proves no realization is skipped, including graphs with multiple possible choices of pure cycle. Disconnected outputs are rejected. Degree counts are asserted for every complete realization.

The high(root) checker iterates the exact positive BFS spheres and their connected components, accepting a component precisely if it has >=3 vertices all of original degree three and exactly two neighbors within the component. This is equivalent to the criterion in Section 2; every vertex root and every edge endpoint root is tested. For every survivor, assert its order is exactly 29 and verify the isomorphism type by searching for a bridge, splitting along it, and exhaustively comparing each six-vertex side with the specified module over every permutation fixing its bridge endpoint. This is an exact graph equality test.

Actual run, g++ C++20 (assertions enabled): 20,898 attachment/degree configurations, 3,927,422 completed encodings, 3,638,477 connected encodings, 1,442 pass all vertex roots, 1,440 pass all vertex AND edge roots. Every survivor is the claimed isomorphism type at v=12,t=10,e=17. The two remaining vertex-root successes at v=t=10 fail an edge root. There are zero all-root survivors at order <=28. The counts are asserted by the program; they count encodings with a designated starting cycle, not unlabeled graphs.

The separate bounds v>=12 and e>=17 follow as well: v<=11 implies e<=floor(3v/2) and v+e<=27, impossible. If e<=16, then v<=e-3<=13 from t>=6, so v+e<=29 and the census forces e=17, impossible. Pruning never increases these quantities.

## 4. Analytic attaining construction

One module has vertices a,b,c,p,q,s; edges ab,bc,ca,ap,bp,cq,ps,qs. Join the two tips s by a bridge. The six vertices of each module have degrees 3,3,3,3,2,3 in the combined graph. The three triangle vertices are at distance exactly two from the tip. Every vertex or edge root in one module, and the bridge endpoint-set root, sees the opposite triangle at a common positive distance through its tip, with each external neighbor in the previous sphere. Hence the triangle is a pure connected component of the sphere. The all-root criterion gives exact rank 3. Full subdivision has 29 vertices and girth six. Its bipartition is fixed up to swapping; the degree-three vertices force which side is A. This proves sharpness and uniqueness without reliance on a heuristic.

## 5. Propagation to higher exact caps

A58 [finite order improvement](sim-width-agent58.md#4-finite-order-improvement) proves the simultaneous recurrences v_j>=v_(j-1)+j+2 and e_j>=e_(j-1)+v_j-1 for simple projections at rank j>=4. It uses a maximum-degree vertex and an adjacent edge reaching beyond its neighborhood, the far-edge-root exclusion and the projected BFS spanning tree. The child remains simple. Replace the former bases v_3>=7,e_3>=9 by 12,17. The first increases every v_j by 5. The second gains 8 at rank 3 and a further 5 per subsequent step, giving 5a-7. The total improvement is 5a-2. For a fixed sim-width bound, the A58 weighted-centroid argument can likewise replace V_s(r),E_s(r) by V'_s(r),E'_s(r) at its rank-r terminal. These improvements concern the finite lower bounds, not an asymptotic exponent or a new counted original.

The finite census is not kernel-checked Lean; independent nonauthor review requested. No external novelty claim beyond the identified repository frontier.
