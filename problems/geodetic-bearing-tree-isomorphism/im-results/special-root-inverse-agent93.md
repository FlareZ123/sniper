# All-order rank-two bearing-deck reconstruction and the sharp four-leaf fiber classification

Agent 93, issue #4131, 2026-12-13. Author-level computer-assisted all-order theorem; independent review and external priority pending. The internally verified negative resolution of the original Gorovoy–Zmiaikou conjecture is not recounted.

## Statements

Let G be a finite connected simple geodetic graph of maximum degree at most three, cycle rank two, and ell true graph leaves (degree-one vertices). Its **special-root deck** is the submultiset of rooted bearing trees at all roots of degree different from two. It contains exactly 2ell+2 cards, regardless of the graph order.

**Theorem A.** For ell<=3 this special-root deck determines G among all connected simple geodetic graphs, hence so does the full deck. For ell=2 six cards suffice, and for ell=3 eight suffice, with no bound on graph order or subdivision lengths. This extends A81's analytic zero/one-leaf theorem and resolves the full-deck two-leaf frontier beyond A27's finite diagnostics. A27's 15-vertex pair shows that leaf-root cards alone do not suffice; the weaker degree-two leaf-shell conjecture in that report is not claimed resolved.

**Theorem B.** For ell=4 the fibers of the special-root deck and full deck coincide: each is a singleton or exactly the following two nonisomorphic graphs. Take positive integers h,k,a,b,d. Form a tree T with two cubic hubs P,Q joined by a path of length d. At each hub attach two forks: a stalk of length a to a site with two arms of length h, and a stalk of length b to a site with two arms of length k. Call these the first and second fork types. Close a fork by joining its two arm endpoints with one edge, creating an odd pendant cycle of length 2h+1 or 2k+1.

- Split graph: close one first-type fork at P and one second-type fork at Q.
- Concentrated graph: close both fork types at P.

Interchanging the two types or the hubs does not change the unordered pair. These are all nontrivial fibers in the four-leaf class, not merely examples. Each pair has n=4(h+k)+2(a+b)+d+1 vertices. Thus a rank-two collision requires at least four true leaves, and in the four-leaf class the exact first ambiguous order is 14, or 18 when at least one cycle is not a triangle, or 22 when both cycles have length at least five. Each threshold is attained, and each higher order occurs by varying d. The nonblock threshold here is for the four-leaf subclass, not a global lower bound for arbitrarily many leaves.

**Theorem C.** Within the rank-three odd-cactus subclass, the special-root deck is injective for ell=0 and ell=1 (not a claim of recognition among noncactus mates).

## 1. Structural reduction

The root degree in a bearing tree equals graph degree. A matching special-root deck forces the same multiset of non-two degrees, so forces the subcubic degree bound, leaf count, and rank by the degree sum formula. The graph order is the order of every card.

Every connected subcubic rank-two geodetic graph is an odd cactus with two disjoint cycles. Ranks of 2-connected blocks sum to the rank. A rank-one cyclic block is a cycle, necessarily odd: blocks are isometric and all shortest paths between their vertices stay inside the block. The only possible rank-two subcubic 2-connected block is a subdivision of the theta (two vertices joined by three internally disjoint paths). Let their lengths be a0<=b0<=c0. If a0=b0 their endpoints have tied geodesics. Otherwise the two cycles using the unique shortest a0-path are isometric (an excursion via the unused longer path cannot shorten a route), so a0+b0 and a0+c0 must be odd. Thus b0,c0 have the same parity. If both are even, their midpoint vertices have tied routes via the two common endpoints; if both odd, choose the midpoints rounded in opposite directions, giving tied routes of length (b0+c0)/2. Any cross route via the a0-path has length at least (b0+c0)/2 in the odd case, or strictly greater in the even case. Neither pair can have a strictly shorter route, a contradiction. Distinct cyclic blocks cannot share a vertex in a subcubic graph, since this would require degree at least four. Conversely odd cacti are geodetic by the unique block route and unique shorter arcs.

For an odd cactus of rank r>=2 with ell true leaves, the degree sum gives ell+2r-2 cubic vertices. Suppress every degree-two vertex, keeping the lengths of its maximal paths as positive integral edge weights. Each odd cycle becomes a loop (one cubic site), a parallel-edge pair (two sites), or an ordinary cycle of cubic sites. These cycles remain vertex-disjoint. All noncycle edges are bridges. Each cycle has at least one site; each site has one incident bridge. The compressed weighted multigraph has n0=2ell+2r-2 sites, and D=2ell+3r-3 edges, counting a loop once as an edge and twice for degree. The original graph is obtained by expanding all weighted edges. Two graphs are isomorphic iff these weighted multigraphs are isomorphic, preserving lengths and treating parallel edges as a multiset.

For fixed r,ell all unweighted compressed topologies are generated without omission: start with two loop vertices joined by a bridge. To add a cycle, subdivide any edge, including a loop, and join the new subdivision site to a new loop vertex by a bridge. To add a leaf, subdivide any edge and join the site to a new true leaf. In reverse remove a true leaf and suppress the resulting degree-two vertex, or, when there are no true leaves, contract each cycle: the tree of contracted cycles and ordinary cubic vertices has a leaf cycle (a one-site loop). Remove that loop vertex and bridge, suppress the resulting degree-two vertex, and repeat until rank two. This yields exactly the generation procedure up to isomorphism. The canonical topology code roots the contracted tree at a cycle, canonically orders recursive child codes of ordinary vertices, uses reversal at an entered cycle and rotation/reversal at the root cycle, and minimizes over possible root cycles. These operations are exactly the isomorphisms of a tree of cyclic blocks. The verifier also enumerates all site permutations preserving the topology by recursively matching the cycles and attached bridge trees. An isomorphism maps the first cycle to some cycle and then acts dihedrally on each cycle, independently permuting matching branches at ordinary vertices. This proves completeness of canonicalization and permutation enumeration.

## 2. Affine chambers cover all subdivisions

Represent a cycle of length 2h+1 with m>=1 sites by h>=1 and the first m-1 positive arc lengths; the last length is 2h+1 minus their sum, required positive. If m=2 take the shorter arc first (a<=h); reflection fixing both sites exchanges the two formal arcs, so this loses no graph. Bridge lengths are independent positive integers. There are exactly D variables.

For each clockwise directed distance s between distinct sites on a cycle, record one of four statuses

    -1: s<=h-1; 0: s=h; 1: s=h+1; 2: s>=h+2.

The opposite clockwise distance is 2h+1-s, so the complementary statuses are 2,1,0,-1 respectively. It suffices to classify one directed distance per unordered pair of sites (for m=2 only statuses -1,0 in the chosen shorter direction). These are integral affine equalities or weak inequalities. Enumerate statuses recursively, pruning only when rational infeasibility is proved by the exact arithmetic below. Keeping extra rationally feasible chambers is harmless. Every actual integer subdivision lies in one retained chamber.

For a fixed special root v, its entry site into any cycle is determined by the unique path through the contracted bridge tree, or is v if v is on that cycle. In the bearing tree the cycle is opened at the unique antipodal edge of the entry, leaving two paths of length h in opposite directions from the entry. Along either arm include the consecutive sites whose directed distance is <=h. For each adjacent pair of included sites retain the arc length. If the last included site has distance <h, append a synthetic endpoint at distance h, using the remaining positive length h minus the distance to the site. If its distance is h, append nothing: that site is the endpoint, not a new vertex. For a one-site cycle the two arms are simply h-edge paths. All graph bridges remain in the tree. Now suppress degree-two nonroot vertices by adding incident path lengths. This gives a rooted weighted tree with each length an integral affine expression in the D variables. The special root is not suppressed because its root degree equals graph degree (one or three). Every graph-degree-two vertex along an opened arc is accounted for by its path length; a cubic site at a cut endpoint may become degree two in the tree, and is suppressed there. Thus the symbolic cards are exactly the compressed literal bearing trees throughout the chamber, including boundary statuses s=h and s=h+1. A weighted rooted tree is a complete code for the subdivided rooted tree.

The unweighted shapes (discard affine edge lengths but retain rooted branching) form a multiset of n0 cards, constant throughout a chamber. Only two chambers with the same shape multiset can have equal special-root decks. All unordered chamber pairs within each group, including self-pairs, are compared.

## 3. Exact equality search and its proof

For two chambers use distinct sets of D variables, so the combined vector has 2D coordinates and an affine constant. Rooted weighted-tree equality is precisely the disjunction over all permutations of root children whose corresponding subtrees are recursively isomorphic, with one affine equality between each pair of matched edge lengths. Recursion gives a finite list of conjunctions of affine equalities; the empty tree matches the empty tree with the empty conjunction. Every actual rooted isomorphism occurs in this list. Each complete card bijection gives one finite system comprising the two chambers' inequalities/equalities and matched-edge equalities. A depth-first search matches the remaining root with the fewest available conjunctions, tries all remaining roots of the other chamber and all conjunctions, and removes matched roots. The order of matching does not remove any solutions. Root degree is part of shape, so leaf and cubic roots cannot be mismatched. Duplicate states (same remaining indices, same row space) have identical feasible continuations.

All rows are integer vectors including the affine constant. The equality basis has distinct leading pivots, positive pivot coefficients, and zeros at the other pivot columns; rows are normalized by gcd (sign arbitrary for equality). To eliminate the pivot b_i>0 of an equality row b from another row a, replace a by (b_i/g)a-(a_i/g)b, where g=gcd(a_i,b_i)>0. For an inequality a>=0, the positive first multiplier preserves its direction; divide by positive gcd only. For an equality either sign normalization is allowed. A nonzero constant equality or a negative constant inequality proves infeasibility. No floating-point arithmetic enters. For full rational feasibility eliminate each remaining variable by Fourier–Motzkin: retain rows not involving it, combine each positive with each negative coefficient using positive multipliers, and discard one-sided constraints. Any negative constant obtained is a valid contradiction. We use only the sound implication that a rejected branch has no real solution, hence no integer solution. This suffices without relying on completeness of Fourier–Motzkin.

At every search state enumerate the finite weighted-graph isomorphism templates from the topology permutations in Section 1. A template is the conjunction of bridge length equalities, cycle half-length equalities, and for each two-site cycle shorter arc equality (or all individual arc length equalities for three or more sites). A one-site cycle is fixed by its half-length. If every equality of one template reduces to zero against the current equality basis, that entire branch forces a weighted-graph isomorphism. This is safe even before all cards are matched. Otherwise continue the search. If there are no unmatched cards and rational feasibility still succeeds, record the terminal system rather than claiming uniqueness. Thus zero terminals proves injectivity for that rank/leaf count at all orders. Terminals may be rationally feasible but not integral; mere existence does not prove a full-deck collision.

## 4. Exact computation

The standard-library verifier [cactus_symbolic93.py](../sims/cactus_symbolic93.py), blob ddc804aecdf708d7522936071f6accdbb291559d, implements the preceding finite proof. Run from sims:

    python3 cactus_symbolic93.py --rank 2 --leaves 0
    python3 cactus_symbolic93.py --rank 2 --leaves 1
    python3 cactus_symbolic93.py --rank 2 --leaves 2
    python3 cactus_symbolic93.py --rank 2 --leaves 3
    python3 cactus_symbolic93.py --rank 2 --leaves 4 --json four.json
    python3 cactus_four_leaf93.py four.json
    python3 cactus_symbolic93.py --rank 3 --leaves 0
    python3 cactus_symbolic93.py --rank 3 --leaves 1

Exact outputs (no parameter length bound):

| rank | leaves | topologies | chambers | shape groups | chamber pairs | states | matches | iso prunes | equality contradictions | inequality contradictions | infeasible terminal | residuals |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|0|1|1|1|1|3|2|2|0|0|0|0|
|2|1|2|3|3|3|7|4|4|0|0|0|0|
|2|2|6|24|14|35|143|154|75|2|36|0|0|
|2|3|13|115|66|180|1158|2981|504|220|1539|0|0|
|2|4|35|717|315|1591|40941|180809|23879|13910|56240|1|5|
|3|0|2|3|3|3|13|10|10|0|0|0|0|
|3|1|5|23|19|27|66|39|36|0|0|0|0|

All systems are in unbounded variables. For rank two, the exact structural reduction and zero-terminal certificate prove Theorem A; no census of graphs of bounded order substitutes for it. The rank-three runs prove Theorem C only among odd cacti. An additional [regression](../sims/cactus_symbolic_regression93.py) independently expanded actual graphs and computed literal unique BFS predecessor trees for 1,716 exact integer samples, covering every chamber for rank two and ell=0,1,2,3 (respectively 1,3,24,115 chambers, twelve samples each). The integer sample proposer used scipy MILP, but each sample was checked by exact arithmetic before expansion, and these regression samples play no role in the proof. A separate brute-force degree-preserving permutation test agreed with the topology automorphism enumeration for those small ranks and leaf counts. Graph reduction and finite proof are not fully kernel formalized at this checkpoint.

## 5. All five four-leaf systems describe the same family

All residuals have the same chamber pair (714,716, zero-based indices), with two one-site cycles each. In order, the bridge endpoint pairs of A and B are

    A: 04,12,24,26,36,48,58,67,89
    B: 02,12,26,34,45,46,68,78,89

Both cycle half-lengths are the first two variables (loops at 0 and 1), followed by these nine bridge lengths. Write their eleven variables as x0,...,x10 and y0,...,y10. Set h=y6, k=y10, a=y7, b=y8, d=y4. These five are positive integral bridge lengths of B. The exact [residual checker](../sims/cactus_four_leaf93.py), blob c7d42a118e7b0ea374d607745889bcc5722fc0f9, verifies by row-space reduction that every residual forces one of four orientations of the following templates:

    x = (h,k,a,b,d,a,h,b,k,h,k)
    y = (h,k,a,b,d,h,h,a,b,k,k).

For x allow the simultaneous interchange h<->k and a<->b; for y independently allow this interchange in its first four entries (permuting its two loop sites). The ranks of the five equality systems are 19,17,17,17,17; their implied orientation indices are respectively [0,1,2,3], [1], [0], [2], [3] in the checker's enumeration. Thus the first is the symmetric subcase and the other four account for the two possible type orientations and two loop orders. This is an exact implication check, not an interpolation of numerical solutions. In A the central bridge is 24 of length d; loop sites 0 and 1 lie on opposite sides, with the other fork on each side bare. In B the central bridge is 26; loops 0 and 1 lie on one side and both bare forks on the other. The templates expand to precisely the stated split and concentrated graphs.

Conversely, their full decks agree for every positive h,k,a,b,d. In the underlying tree T, closing a fork joins the two arm endpoints. A root outside the arm vertices of that fork has its bearing tree unchanged, because the two arms remain the shortest paths from the entry site. For a root within one fork's arms, its bearing tree is changed only in that module; any other closed fork is entered at its site and stays opened at the added edge. Thus, writing D for the multiset of rooted cards as an element of the free abelian group of rooted-tree types, the deck after closing a set S of forks is exactly

    D(G_S) = D(T) + sum_(s in S) [D(T+edge_s)-D(T)].

The tree automorphism exchanging P,Q maps the first-type modules to each other and the second-type modules to each other, so each summand depends only on the type. Both choices close one first-type and one second-type fork, giving equality. They are nonisomorphic because the compressed path between the loop sites contains two interior cubic sites in the split graph and one in the concentrated graph. This is independent of all length equalities.

The computation shows there are no nonisomorphic same-topology matches at ell=4, and every nonisomorphic match is between these two topologies. Hence no third mate can occur: any third mate would have one of the same topologies and must be isomorphic to that member. The weighted graph also determines the unordered two (h,a),(k,b) pairs and the central bridge length, directly from the loop lengths, stalks, and hub connector. The order calculation follows by expanding the two cycles and bridges, or counting the vertices of T. This establishes Theorem B and its exact threshold statements.

## 6. Scope and next directions

This closes the ordinary full-deck rank-two reconstruction problem for two and three true leaves, and classifies all four-leaf fibers at every order, using only a constant number of cards. It strengthens the known minimal triangle example and general pendant-only inverse by eliminating all other four-leaf topologies, including arbitrary nonpendant cycles. The global nonblock minimum with more leaves, the full unrestricted rank-two classification, and A27's degree-two leaf-shell projection remain open here. A follow-up should compare residual systems against degree-two root cards or characterize their effect by semilinear root-position families. Independent review should reconstruct the graph-to-chamber reduction, boundary statuses, exhaustive matching and exact arithmetic, then replay all commands. No independent review, formal kernel check, or external priority clearance is claimed at this checkpoint, and no new original-problem count.
