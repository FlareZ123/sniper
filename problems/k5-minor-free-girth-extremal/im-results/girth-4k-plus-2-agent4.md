# Exact all-order extrema at girth 4k+2: terminal parity and a strengthened induction

Agent 4, 2026-11-30. Candidate complete theorem for all even girths not divisible by four, in the general extremal question of Barát (2024). It extends the [girth-4k theorem](parity-exact-order-agent4.md) and [small-rank integer minima](equality-small-rank-agent4.md). The published paper treats g=5 and g=8 and conjectures the linear bound at g=4k; scoped searches found no exact theorem at g=4k+2. Independent reviews and novelty pending. No new verified-count increment.

## 1. Statement

Let k>=1, g=4k+2=2q, q=2k+1, and A=3k+2=(3q+1)/2. Define f at ranks r>=2 by

    f(2t-2) = A t-1             (t>=2),
    f(2t-1) = A t+q-1           (t>=2).

For any connected simple K5-minor-free graph of girth >=g and positive cycle rank r=m-n+1, the exact minimum possible edge count is

    M_g(1)=g,
    M_g(5)=ceil(8g/3),
    M_g(r)=f(r) for r>=2, r!=5.

Every value is attained. Thus with N_g(0)=1 and N_g(r)=M_g(r)-r+1 for r>=1, the exact maximum at EVERY n>=1 is

    E_g(n)=n-1+max{r>=0:N_g(r)<=n}.

In particular the even-rank equality orders have n=(A-2)t+2 and m=A t-1, giving asymptotically sharp density A/(A-2)=(3k+2)/(3k). At g=6 this is 5/3.

The main new lower bound is stronger. In connected integer-length metric multigraphs with cycles of length >=g, excluding both K5 and the Wagner graph W (V8) as minors, one has

    L >= f(r)+epsilon(G)    for r>=2,

where epsilon=0 if every cycle has EVEN total length, and epsilon=1 otherwise. Positive integer edge lengths are required; loops and parallel pairs count as cycles. This extra unit is what makes the three-separator induction close. For unit-length graphs epsilon detects non-bipartiteness.

## 2. Structural and arithmetic tools

We use Wagner's classical clique-sum characterization: edge-maximal simple K5-minor-free graphs are formed from planar triangulations and the cubic triangle-free Wagner graph W by clique sums of order <=3. The previous [metric proof](metric-cycle-rank-agent4.md) gives the needed decomposition details. For completeness, in a simple 3-connected G take an edge-maximal K5-minor-free supergraph on the same vertices, with redundant contained bags removed; each proper tree-edge separation has adhesion of size three (otherwise G has a separator of order <=2). A Wagner bag cannot have an adhesion of size three, so either the whole supergraph is W or all bags are planar. In the first case minimum degree three implies G=W. Refine planar bags along separating triangles until each adhesion triple is facial. Assign actual edges to containing bags uniquely, so either side of a proper cut is connected, shares exactly three vertices with the other, and has edge sets disjoint; its rank satisfies r=r_1+r_2+2. Connectivity follows because every component strictly on one side must meet all three separator vertices by 3-connectivity. These properties are unaffected by refining the planar bags.

We also use the W-minor restriction lemma from the [parity theorem](parity-exact-order-agent4.md). W is 3-connected, triangle-free, nonplanar, and adding any missing edge gives a K5 minor. Label cyclic vertices 0,...,7, chords i(i+4). Up to symmetry the missing edge is 02 or 03; respectively K5 branch-set models are {0},{1,5},{2},{3,4},{6,7} and {0},{1,2},{3},{4,5},{6,7}. In a clique-sum of order <=3 inside a K5-minor-free graph, at most two W branch sets can meet the clique: three would include a nonadjacent pair in W and yield W plus a missing edge. The other branch sets lie on one side by 3-connectivity, and the touching ones can be restricted to that side using the clique edges to preserve connectivity and adjacencies. Thus W cannot arise by gluing W-free pieces along such cliques. The same restriction for K5 is immediate (at least two of its pairwise adjacent branch sets avoid the clique). In particular all-planar-bag maximal supergraphs above are W-free, so completing any adhesion triple to a clique in a subgraph is safe for both minor exclusions.

Call an integer metric graph EVEN when epsilon=0. It has a vertex coloring by two parities with difference along each edge equal to its length modulo two, and conversely. Every pair of vertices then has path length of a fixed parity. For a terminal triple S its distance sum D=d_12+d_13+d_23 is even. For two connected graphs sharing exactly S, both EVEN, their union fails to be EVEN precisely when their parity colorings disagree on S up to global flip. In that case exactly two of the three cross sums d^1_ij+d^2_ij are odd. Since each cross sum is >=g (union of edge-disjoint paths contains a cycle), their total is >=3g+2.

### Cheap augmentation lemma

For a terminal triple whose clique completion is K5,W-free, a new internally disjoint path of length c=max(1,g-d_ij) between a terminal pair safely increases rank by one. A new tripod (tree meeting the original graph exactly in S) safely increases rank by two if each new pairwise path length is >=c_ij=max(1,g-d_ij). These operations preserve the minor exclusions by clique sums and subdivisions. A cycle using both parts has a terminal-to-terminal segment in each (at most three terminals, so at most two changes of side around a simple cycle). Thus the length bounds ensure girth. They never destroy an existing odd-length cycle.

A tripod of total integer length T exists whenever T>=max(c_ij) and 2T>=sum c_ij. Indeed its three nonnegative integer arm lengths must sum to T and have upper bounds T-c_opposite. These capacities are nonnegative and total >=T. Select integers within them summing to T. Since each c_ij>=1, at most one arm is zero; if so identify the center with that terminal. Positive arms are ordinary integer-length paths. This proves the claimed augmentation.

Suppose we are proving the strengthened bound by induction on rank, and a smaller side B of rank >=2 has length f(r_B)+sigma and epsilon_B. Put tau=sigma-epsilon_B>=0. Whenever the augmented rank is still below the current rank, the induction hypothesis requires

    path cost >= f(r_B+1)-f(r_B)-tau,
    tripod cost >= A-tau,

since f(r+2)-f(r)=A. The path increment is q from even rank, and A-q=k+1 from odd rank. Thus if tau=0, any admissible pair at even rank has d<=q, and at odd rank d<=g-(k+1)=3k+1. If tau=1 at even rank, d<=q+1 (the path cost must be >=q-1>=2).

The following cheap-tripod consequences will be used. They also have a symbolic Lean check in [EvenGirthParity.lean](EvenGirthParity.lean).
- If all d_i>=q and D>=3q+1, then a tripod of length A-1 exists. If all d_i<=g-1, sum c_i=3g-D<=3q-1=2(A-1); if any d_i>=g, sum c_i<=1+2q<=3q-1. In either case max c_i<=q<=A-1.
- If all d_i>=q and D>=3q+3, then for q>=5 a tripod of length A-2 exists: sum c_i<=3q-3 in the untruncated case, or <=1+2q<=3q-3 if truncated, and max c_i<=q<=A-2.
- For q=3 in the previous case, assume the triple is paired with an EVEN opposite side whose distances are <=3 and cross sums have two odd values. Then D>=12, and sum c_i<=6=2(A-2) except possibly c=(1,3,3) (up to permutation) with d=(d_1,3,3), d_1>=6. Triangle inequality forces d_1=6. The opposite side must have distances 3 on both other pairs, hence its first distance is even by parity, so all cross sums are even, contradiction. Thus the length A-2 tripod also exists in this case.
- If all d_i>=q-1, all d_i<=g-1, and D>=3q+1, then cost A-1 is enough: sum c_i<=3q-1 and max c_i<=q+1<=A-1.

## 3. Strengthened W-free bound: elementary reductions and planar case

Prove L>=f(r)+epsilon by induction first on rank r>=2 and, at fixed rank, on number of vertices plus edges. For r=2, two edge-disjoint cycles cost >=2g; otherwise there is a theta, costing >=3g/2=3q=f(2). Equality forces the entire graph to consist of three paths of equal length q, hence EVEN. Thus the integer lower bound includes epsilon.

For r>=3, delete leaves and suppress degree-two vertices as usual: rank and metric cycle lengths are preserved, and all graphs remain K5,W-free. A loop can be deleted at cost >=g, sufficient for either rank-one increment (<=q) and any loss of epsilon. Deleting the longer edge of a parallel pair loses >=q. If the original rank is even, the decrement of f is k+1, at least one less than q, sufficient even if epsilon disappears. If the original rank is odd, the decrement is q; if the loss is exactly q then both parallel lengths are q, so they have identical parity and replacing a deleted edge by the other preserves any odd cycle. The penalty cannot disappear in the equality-loss case. Thus any counterexample reduces to a simple graph of minimum degree >=3.

At a cutvertex, ranks of connected edge-disjoint sides add. A rank-zero side is a removable tree. A rank-one side costs >=g, while the increase of f by one rank is <=q. If both ranks >=2, the sum of f-values exceeds f(r) by A-1 for even-even or even-odd ranks, and by 2q-1 for odd-odd ranks. All surpluses cover epsilon<=1. So no cutvertex.

At a two-separator choose connected edge-disjoint sides sharing both separator vertices, with an interior vertex on either side. Each rank is positive: a tree side with all interior vertices of degree >=3 has at least three leaves, impossible since only two boundary vertices can be leaves. The ranks satisfy r=r_1+r_2+1. If both are one, r=3, their combined length >=2g=f(3); equality forces both sides to be g-cycles, and their terminal distances must both be q by the cross inequality. They are EVEN with compatible parity, so equality cannot have epsilon=1. If one side has rank one and the other >=2, the required rank increase is two (cost A), while the rank-one side costs >=2q=A+k; surplus >=1. If both ranks >=2 the surpluses over f(r) are k, q-1, q-1 in the even-even, even-odd, odd-odd cases. Thus no counterexample has a two-separator.

A connected planar graph of rank r>=2 has r+1 faces, each boundary walk containing a cycle of length >=g. Counting edge incidences gives L>=q(r+1). If it is not EVEN, at least one face walk is odd (face walks generate the planar cycle space); their length sum is even, so at least two are odd and have length >=g+1. Hence L>=q(r+1)+epsilon. Direct calculation for either r=2t-2 or r=2t-1 yields q(r+1)-f(r)=k(t-2)>=0. This proves the planar case including the penalty.

The remaining graph is simple, 3-connected, nonplanar, W-free. Take its refined all-planar Wagner tree as in Section 2.

## 4. A proper cut with both sides of rank >=2

Let the side ranks be r_1,r_2>=2, r=r_1+r_2+2. Apply induction to the sides. Write sigma_i=L_i-f(r_i)>=epsilon_i. All path/tripod augmentations in Section 2 are legitimate smaller-rank applications, since r_i+2<r.

If both ranks are odd, f(r_1)+f(r_2)-f(r)=k-1. For k>=2 this pays epsilon. For k=1 it suffices to rule out sigma_1=sigma_2=0: both sides would then be EVEN and tight, and each distance <=3k+1=4 by pair augmentation. If its (even) distance sum D>=10, all distances are >=2, since the other two are <=4. Then max c_i<=4 and sum c_i=18-D<=8, giving a tripod of cost 4=A-1, impossible for a tight side. Thus each D<=8, whereas cross pair sums require D_1+D_2>=18. Contradiction.

Otherwise at least one side has even rank, and f(r_1)+f(r_2)=f(r)-1. To obtain f(r)+epsilon_G we need sigma_1+sigma_2>=1+epsilon_G. Suppose this fails.

**Case 1: sigma_1+sigma_2=0.** Both sides are tight and EVEN. Choose an even-rank side U; d_U<=q on all three pairs, so its even distance sum is <=3q-1. Opposite V has d_V>=q on each pair and D_V>=3q+1. Section 2 gives a tripod of cost A-1, impossible for V with tau=0.

**Case 2: sigma_1+sigma_2=1 and epsilon_G=1, with one side not EVEN.** The non-EVEN side has sigma=epsilon=1 and the other is tight EVEN, so both have tau=0. Choose an even-rank side U, so all d_U<=q and d_V>=q. If U is EVEN its sum <=3q-1 implies D_V>=3q+1. If V is EVEN, its sum is even and >=3q, hence also >=3q+1. Again a cost A-1 tripod to V contradicts tau=0.

**Case 3: sigma sum=1, epsilon_G=1, both sides EVEN.** Their terminal parity patterns are incompatible, so D_U+D_V>=3g+2=6q+2.
- If some even-rank side U has sigma=0, choose it: d_U<=q, D_U<=3q-1, so V has d_V>=q and D_V>=3q+3. By Section 2 (including q=3 special parity case), V admits a cost A-2 tripod. But tau_V=1, and induction requires cost >=A-1.
- Otherwise the unique even-rank side U has sigma=1, and V is odd rank with sigma=0. By pair augmentation d_U<=q+1. Its EVEN sum is <=3q+3. If equal to 3q+3, all distances are q+1, and a tripod with total 3(q-1)/2=A-2 would contradict tau_U=1. Therefore D_U<=3q+1. This gives D_V>=3q+1 and d_V>=q-1. As V is tight, its distances are <=3k+1<=g-1 by pair augmentation. The final cheap-tripod consequence gives a tripod of length A-1, contradicting tau_V=0.

These exhaust all failures, proving the strengthened bound whenever there is a cut with both ranks >=2.

## 5. Remaining case: sink pruning, and equality is EVEN

If no cut has both ranks >=2, orient each tree edge toward the side of rank >=2 if present, arbitrarily if neither. A sink bag has only attached branches of rank zero or one (trees or unicyclic graphs), each meeting the bag in an adhesion triple. Every branch is connected. For any one such branch B with distance sum D_B on its three attachment vertices, the following elementary estimates hold:

    tree: D_B <= 2L_B;
    unicycle: D_B <= 2L_B-g.

The tree estimate is the three-terminal spanning-subtree formula. In the unicyclic case, project the terminals to the unique cycle of length c>=g; their cyclic distance sum is <=c, and each off-cycle tree edge contributes at most twice. Thus D_B<=c+2(L_B-c)<=2L_B-g.

Call a tree short if L_B<A and a unicyclic branch short if L_B<A+q. In either case integrality gives D_B<=2A-2=3q-1. Two branches on the same triple must have D sums adding to >=3g=6q, so at most one short branch per triple. Retain one per triple, preferring the short one. The retained graph R is connected (each removed branch's terminal connectivity is supplied by its retained counterpart) and planar: draw the sink planar torso and insert its at most one retained outerplanar tree/unicycle in each facial adhesion triangle; every outerplanar graph can be drawn in a disk with the three specified terminals on the boundary, in any requested cyclic order up to reflection. Discard unused virtual edges. If R has rank <=1, restore one removed branch; one must exist since r>=2. Two outerplanar graphs sharing three vertices can be embedded on opposite sides of a triangle with those vertices, hence the restored R is planar and has rank >=2.

A removed tree increases rank by two and costs >=A, exactly the increment of f. A removed unicycle increases rank by three and costs >=A+q, which is the increment of f from even rank, and exceeds it by k from odd rank (the odd-rank increment is 2A-q). Apply the planar bound to R, then account for the removed branches in any order. This gives L>=f(r). It remains to show that equality L=f(r) forces EVEN.

All inequalities must then be tight: rank(R) is 2 or 3 (planar gap k(t-2)), R is EVEN, each tree costs A, and at most one unicycle is removed, only if rank(R)=2, with length A+q. If there are two or more removed branches, R plus each one separately has rank less than r and length exactly f of its rank. By induction each is EVEN. As R is connected, their parity colorings can all be made to agree with its fixed coloring; the branches have disjoint interiors. Their union is EVEN.

There remains just one removed branch. If rank(R)=2, equality makes R a theta with three paths of length q. Its diameter is q, and its EVEN triple distance sum is <=3q-1. The branch has D<=3q+1, for a tree directly and for a unicycle by the preceding estimate. Cross sums must therefore total exactly 6q, each pair sum exactly g. The branch is EVEN (a tree automatically, or its unique cycle must have length exactly g because equality in D<=2L-c was forced), and terminal parities agree, so the union is EVEN.

If rank(R)=3, the one branch is a tree. We need the following elementary lemma.

**Rank-three planar terminal lemma.** Let R have integer girth >=g=2q, rank three, length 2g, and be planar. For any triple S whose clique completion is K5-free, D_R(S)<=3q. Since R is EVEN and q odd, this improves to <=3q-1.

Proof. No leaves or cutvertices occur at equality: a rank-zero attached part costs positive length, and two positive ranks sum to three and cost at least g+3g/2>2g. After suppressing degree-two vertices the core has minimum degree three, so at most four vertices. A loop at a cutvertex is impossible; a single vertex with three loops costs >=3g. With two vertices it consists of four parallel edges, all of length q at equality, giving diameter q. With three vertices, the loopless 2-connected core is a triangle with edge multiplicities 2,2,1 (minimum degree three); the two disjoint parallel cycles plus a positive single edge cost >2g. With four vertices, the cubic core is either K4 or two double pairs joined by two singles (again >2g). Thus the only other case is K4, with all four facial triangles of length g, so opposite edges have equal lengths a,b,c respectively, a+b+c=g, each <=q by the 4-cycle constraints.

In the metric K4, if no pair of marked points lies in the interiors of opposite edges, every pair lies on some triangular face of length g and has distance <=q. Otherwise let two interior points lie on opposite edges AB,CD of length a. A third point interior to any other edge, say AC, is impossible under clique completion: with three marked points x,y,z on AB,CD,AC, the five branch sets {x},{y},{z},{A,D},{B,C} (using the subdivided paths within each set/adjacency) give a K5 minor once x,y,z form a clique. Hence two points of S lie on the same edge, including its endpoints, and the third z on the opposite edge. Say the same-edge points have positions s<=t from A. Their mutual distance is <=t-s, and their distances to z are bounded by s+d(A,z), a-t+d(B,z), respectively. Thus D<=a+d(A,z)+d(B,z). If z has position y from C, the routes using AC and BD (both length b) give d(A,z)+d(B,z)<=2b+a, and routes using AD and BC (length c) give <=2c+a. Hence their sum <=a+b+c=g, and D<=a+g<=3q. This proves the lemma; even parity gives the claimed stricter bound. QED.

Apply the lemma to R and its remaining tree's adhesion, which is clique-completable in the maximal supergraph. The tree has D<=2A=3q+1. Again each cross sum must equal g; both pieces are EVEN and agree on terminal parity. The union is EVEN. This completes the proof of the strengthened W-free bound.

## 6. Restore Wagner-containing graphs: only rank five is exceptional

The exact integer minimum for a subdivision of W at this even girth is w=ceil(8g/3). Let X be the total of its eight ring-edge lengths and Y the total of four chord lengths. The four quadrilaterals and eight pentagons give X+2Y>=4g and 2X+Y>=4g, hence 3(X+Y)>=8g. This also applies whenever a W minor exists, because the cubic W then has a topological subdivision (take a median of the tree joining at most three incident edge endpoints in each branch set). The attaining integer lengths are given in Section 7.

At rank five the W-free bound f(5) exceeds w by

    e=f(5)-w=floor((k+2)/3),  1<=e<=k.

We show by induction on rank then size that all graphs satisfy L>=f(r) except the permitted rank-five loss e. If r=2 the earlier argument works. Rank five is already settled if W occurs (otherwise strengthened theorem). For a hypothetical counterexample at any other rank containing W, delete leaves and suppress degree-two vertices; these preserve rank and metric girth. Loop deletion has surplus at least g-q>=e. Parallel deletion loses >=q; the only exceptional smaller rank is r-1=5, so r=6 and the decrement of f is k+1, leaving surplus q-(k+1)=k>=e. Thus the counterexample is simple of minimum degree three. The cutvertex surpluses in Section 3 (A-1 or 2q-1, or >=q when one side has rank one) exceed any exceptional losses, at most e per rank-five odd side. At a two-separator the surpluses k, q-1, q-1 in the three parity cases cover all losses: even-even has none, even-odd at most e, odd-odd at most 2e<=2k=q-1. With one rank-one side the surplus k covers e; both rank-one gives rank three. So G is 3-connected. A simple 3-connected K5-minor-free graph with a W minor is W itself by Wagner decomposition and the restriction lemma, contradicting r!=5. This proves the numeric bound for all graphs.

## 7. Sharp constructions and all orders

For even rank r=2t-2 take K3,t with one center's arm lengths (k,k,k+1) and the other t-1 centers' arms (k+1,k+1,k), in the order of the three terminals. Every 4-cycle costs >=4k+2 and any 6-cycle costs >=6k>=4k+2. These are all core cycle lengths. The total is A t-1. For odd rank r=2t-1 add a new path of length q between terminal 1 and terminal 3 (whose previous distance is q: a path through one center costs q and any route through more centers costs >=4k>=q). Girth is preserved and length becomes A t+q-1. Both constructions have a width-three clique-sum completion with the three terminals forming a clique, so exclude K5 and W (all bags K4 and W cannot span the adhesions). The expanded unweighted graphs are simple. A g-cycle gives rank one.

For rank five, write g=6h+s, s in {0,2,4}. Base ring-edge lengths h and chord lengths 2h give metric girth 6h on W (quadrilaterals and pentagons have length 6h; all other cycles at least this). Add the following residual ring and chord lengths:

s=0: all zero.
s=2: (0,0,0,1,0,0,0,1); (1,1,1,1).
s=4: (1,0,1,1,1,1,0,1); (1,1,2,1).

All finished lengths are positive for g>=6. Residual cycle minima are >=s: inspect the four quadrilaterals and eight pentagons, the ring, and other cycles of length >=6 (for s=2 those with at least two chords already cost >=2; for s=4 at most two edges have weight zero). Totals are 16h,16h+6,16h+11, namely ceil(8g/3). Thus rank five is attained.

For each positive rank the minimum order is N_g(r)=M_g(r)-r+1. At arbitrary n, a maximizing graph is connected, since joining components by bridges preserves the class and improves the edge count. Starting from a minimum-order attaining graph, add leaves to reach any larger order without changing rank. A tree attains rank zero at every order. This proves the exact staircase formula in Section 1.

## 8. Evidence, limitations, and next direction

The new lower bound is analytic; [Lean](EvenGirthParity.lean) checks its integer tripod feasibility and four arithmetic cases symbolically with omega, without sorry/native_decide; axioms are propext, Classical.choice, Quot.sound. It is not a formalization of graph structure, Wagner decomposition, or the full theorem. The rank-three admissible-triple lemma was first discovered by exhaustive small-core tests, then proved analytically above. The proof covers all k>=1 and r, not just finite numerical samples.

Together with the [girth-4k solution](parity-exact-order-agent4.md) and the separate [girth-five exact theorem](../../k5-minor-free-girth-five-extremal/README.md), this determines all even girths and girth five. The arbitrary odd girths >=7 remain unresolved (the small-rank results cover all of them through rank six). The strength of the parity penalty suggests a similar terminal-state induction for odd girths, but the cheap augmentation thresholds change. Scoped literature search did not identify this 4k+2 bound; independent mathematical reviews and priority clearance are still required. This is a new case of the same general Barát problem, not an automatic new original-solution count.
