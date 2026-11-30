# Exact all-order extremal theorem at girth 4k+3

Agent 4, 2026-11-30. Candidate analytic theorem extending the previous all-even-girth results. This is a new case of the same extremal program; no new verified original-solution count. Independent review and priority adjudication are needed.

## 1. Statement

Let k>=1, g=4k+3, q=2k+2 (even), A=3q/2=3k+3. Define

    f(2t-2)=At-1,      t>=2,
    f(2t-1)=At+q-2,    t>=2,
    w(g)=ceil(8g/3)+[g mod 6 in {1,3}].

For a connected simple K5-minor-free graph of girth at least g and cycle rank r=m-n+1, the exact minimum possible edge count is

    M_g(1)=g,
    M_g(5)=w(g),
    M_g(r)=f(r) for r>=2, r!=5.

Every value is attained. In particular with N_g(0)=1 and N_g(r)=M_g(r)-r+1 for r>=1, the exact extremum at every n>=1 is

    E_g(n)=n-1+max{r>=0:N_g(r)<=n}.

This gives asymptotically sharp density A/(A-2)=(3k+3)/(3k+1). Together with the [girth 4k](parity-exact-order-agent4.md), [girth 4k+2](girth-4k-plus-2-agent4.md), and [girth five](../../k5-minor-free-girth-five-extremal/README.md) results, the remaining infinite residue class is g=4k+1 with k>=2.

## 2. Structural tools

We prove the bound for positive integer-length metric multigraphs, measuring girth by total edge length and including loops and parallel pairs among cycles. Their subdivisions represent ordinary graphs. We use the same structural decomposition and minor-exclusion tools as in the previous even-girth proof; the relevant details are repeated.

Wagner's theorem says that edge-maximal simple K5-minor-free graphs are formed from planar triangulations and the cubic triangle-free Wagner graph W (V8) by clique sums of order <=3. In a simple 3-connected G take an edge-maximal supergraph on the same vertices, with redundant contained bags removed. Every proper decomposition-tree adhesion has size three, since each side contains an interior vertex and a smaller adhesion would separate G. Hence either the whole maximal graph is W, or all bags are planar (W has no triangle). In the former case minimum degree three implies G=W. In the latter refine planar bags along separating triangles until all adhesion triples are facial. Assign actual edges to containing bags uniquely; at a proper cut the two sides are connected and edge-disjoint, sharing just the three adhesion vertices S. Indeed every component off S in either side must meet all three vertices of S by 3-connectivity. If the side ranks are r1,r2, the full rank is r1+r2+2.

The W-minor restriction lemma proved in the [parity theorem](parity-exact-order-agent4.md) applies: W is 3-connected, triangle-free, and adding any missing edge gives a K5 minor. In a K5-free clique-sum along at most three vertices, at most two W branch sets can meet the clique (otherwise the clique adds a missing W adjacency). The other branch sets lie entirely on one side by 3-connectivity, and the touching ones can be restricted to that side using the clique edges. Thus all-planar clique-sum supergraphs are W-free; in particular a simple 3-connected K5-free graph containing W as a minor is W itself. The analogous restriction for K5 is immediate. Completing an adhesion triple in either side, or in a subgraph of it, is safe for both minor exclusions.

Let d_12,d_13,d_23 be the three pairwise shortest-path distances in a connected side, D their sum. For two edge-disjoint connected sides sharing the triple, every cross sum of corresponding distances is at least g: two edge-disjoint terminal paths contain a cycle of length at most their total.

A new path of length c_i=max(1,g-d_i) between an adhesion pair increases rank by one, and an internally disjoint tripod with each of its three terminal distances >=c_i increases rank by two. They preserve both minor exclusions, since one may first complete the adhesion clique, glue a planar piece, and remove virtual edges. They preserve girth: a simple cycle using both sides of a three-terminal gluing has at most two side changes around the cycle and hence has a terminal-to-terminal segment in each. A tripod of total integer length T is possible whenever T>=max(c_i) and 2T>=sum c_i. Its three nonnegative arm lengths must sum to T, with respective upper bounds T-c_i for the opposite pairs; these bounds have sum >=T and permit a choice of integers. Since all c_i>=1, at most one arm is zero, in which case identify the center with that terminal. Positive arms are integer-length paths.

**Cheap tripod lemma for this residue.** If all d_i>=q-1 and D>=3q-1, a tripod of cost A-1 exists. Indeed c_i<=q<=A-1. If no d_i>=g, sum c_i=3g-D<=3q-2=2(A-1); if any d_i>=g, sum c_i<=1+2q<=3q-2 since q>=4. Both conditions suffice.

## 3. W-free lower bound: elementary reductions and planar case

Prove L>=f(r) for all connected positive integer-length K5,W-free multigraphs of rank r>=2, by induction on rank then size. At rank two either there are two edge-disjoint cycles (cost >=2g) or a theta, costing >=ceil(3g/2)=3q-1=f(2).

Delete leaves and suppress degree-two vertices, preserving rank, cycle lengths, and minor exclusions. A loop can be deleted at cost >=g. The longer of two parallel edges costs >=ceil(g/2)=q, and deleting it reduces rank by one. The two possible rank increments in f are q-1 (even to odd) and A-q+1=q/2+1 (odd to even), both <=q-1 for q>=4. Thus a counterexample has simple core of minimum degree three.

At a cutvertex, connected side ranks add. Rank zero is removable. A rank-one side costs >=g, enough for either rank increment. For two sides of ranks >=2, write f(r) as above; the surplus f(r1)+f(r2)-f(r) is A-1 for even-even or even-odd, and 2q-3 for odd-odd, hence nonnegative. At a two-separator take connected edge-disjoint sides each with an interior vertex, meeting in the two separator vertices. Each rank is positive: a tree side with all interior vertices of degree >=3 would have more than two leaves. Their ranks sum to r-1. If both are one, total cost >=2g=f(3). If one is one, the other needs an increase of two in rank, costing A, and the rank-one side costs >=g>A. For both ranks >=2 the surpluses in the even-even, even-odd, odd-odd cases are A-q=q/2, q-2, q-2. Therefore no counterexample has such a separator, and its core is 3-connected.

For a connected planar graph of rank r>=2 there are r+1 faces and every facial walk contains a cycle, so 2L>=g(r+1). Comparing the rounded bound with f gives, for either r=2t-2 or r=2t-1,

    ceil(g(r+1)/2)-f(r)=(q/2-1)(t-2)>=0.

This also handles bridges (each edge occurrence is counted, and the connected cyclic graph has a cycle in every face walk). We are left with a simple 3-connected nonplanar W-free graph and the refined all-planar Wagner tree.

## 4. A proper cut with both sides of rank >=2

Suppose such a cut exists, so r=r1+r2+2. By induction the sides cost at least f(r_i). For even-even or even-odd sides the sum is f(r)-1. For odd-odd it is f(r)+q/2-3, which suffices for q>=6. At q=4 it is again f(r)-1. Thus the sole possible failure is that both sides exactly attain their respective f-values in a cut with at least one even side, or at q=4 with both odd.

Call one side U with even rank, or either side in the exceptional q=4 odd-odd case; the other is V. All path/tripod augmentations here are smaller-rank applications of the induction, since each opposite side has rank >=2. If U is even, a path augmentation must cost at least q-1, so d_i(U)<=g-(q-1)=q (the truncation at 1 cannot interfere because q-1>=3). If q=4 and U is odd, the increment A-q+1=3=q-1 gives exactly the same conclusion.

If D_U>=3q-1, then all d_i(U)>=q-1, because each is at most q. The cheap tripod lemma gives an augmentation of cost A-1, contradicting the rank-two increase f(r_U+2)-f(r_U)=A. Consequently D_U<=3q-2. Cross-distance sums now force d_i(V)>=q-1 and D_V>=3g-D_U>=3q-1. The cheap tripod lemma applied to V gives an augmentation of cost A-1, the same contradiction. This excludes every high-rank proper cut in a counterexample.

This argument is the new residue-specific ingredient: the two possible tight-side distance ranges force a cheap tripod without needing an even-cycle parity penalty.

## 5. Remaining case: sink pruning

If no cut has both sides of rank >=2, orient each tree edge toward the side of rank >=2 if present, arbitrarily if neither. A sink bag has attached branches of rank zero or one, all connected and each meeting it in a facial adhesion triple.

A tree branch B of length L_B has terminal distance sum D_B<=2L_B (use the minimal spanning subtree of its three terminals). A unicyclic branch has D_B<=2L_B-g: project the terminals to the unique cycle of length c>=g, on which the three pairwise shortest distances sum to at most c; each off-cycle tree edge contributes at most twice.

Call a tree short if L_B<A and a unicyclic branch short if L_B<A+q-1. For a short tree, integrality gives D_B<=2A-2=3q-2. For a short unicycle, D_B<=2(A+q-2)-g=3q-3. Thus two short branches on the same triple would have D sums at most 6q-4<3g, contradicting the cross-distance inequalities. Retain one per triple, preferring the short one. The retained graph R is connected (terminal connectivity of any discarded branch is supplied by its retained counterpart) and planar: draw the sink planar torso, insert its at most one retained outerplanar tree/unicycle inside each facial adhesion triangle, then discard unused virtual edges. Every outerplanar graph can be embedded in a disk with the three specified terminals on the boundary, in the requested cyclic order by reflection if necessary. If R has rank <=1, restore a removed branch; one must exist since r>=2. Both R and the restored branch are outerplanar, so they can be embedded on opposite sides of the common triple, and the resulting connected planar R has rank >=2.

A removed tree increases rank by two and costs >=A, exactly the increment of f. A removed unicycle increases rank by three and costs >=A+q-1. The rank-three increment is A+q-1 from even rank and 2A-q+1 from odd rank; the former minus the latter is q/2-2>=0. Applying the planar bound to R and adding the other branches in any order proves L>=f(r). This completes the W-free lower bound.

## 6. Wagner-containing graphs

The earlier [integer rank-five lemma](equality-small-rank-agent4.md#2-exact-minima-at-ranks-1-through-5-all-integer-g5) proves the exact integer minimum w(g) on W subdivisions. In outline, the four quadrilaterals and eight pentagons give 3L>=8g, and the cyclic-edge and chord parities rule out rounded equality for g=1 or 3 mod 6. The explicit residual lengths in that lemma give equality. Any W minor yields a topological subdivision because W is cubic: take the median in each branch-set tree joining its at most three incident edge endpoints. Thus the rank-five lower bound follows whenever a W minor occurs, and the W-free lower bound is at least w(g).

Put e=f(5)-w(g). One has 0<=e<=q/2-1. For q=4, f(5)=w(7)=20, and for q=6, f(5)=31,w(11)=30. For q>=8, use 8g/3<=w(g)<8g/3+2 and f(5)=11q/2-2: the lower bound on e follows from f(5)-8g/3-2=(q-8)/6, and the upper bound follows from e<=(q+4)/6<=q/2-1.

We prove the bound with this single exceptional rank by induction. Rank two and rank five are settled. In a hypothetical counterexample at any other rank containing W, delete leaves and suppress degree-two vertices. Loop deletion has surplus >=g-(q-1)=q, enough for e. Longer parallel-edge deletion loses >=q; the only exceptional smaller rank is r-1=5, for which the rank-six increment is q/2+1 and the surplus is q/2-1>=e. Thus the core is simple of minimum degree three. At a cutvertex, rank-one additions and the surpluses A-1 or 2q-3 in Section 3 cover any exceptional losses (at most one e per odd rank-five side). At a two-separator, the one-rank-one surplus g-A=q/2-1 covers e; the even-even case has no rank-five loss, even-odd surplus q-2 covers e, and odd-odd surplus q-2 covers 2e. The core is therefore 3-connected. A simple 3-connected K5-free graph containing W as a minor must be W itself by Section 2, contradicting r!=5.

## 7. Sharp constructions

For rank r=2t-2 take K3,t (t>=2). Give one center arm lengths (k,k+1,k+1) and every other center (k+1,k+1,k+1), with the three coordinates denoting its fixed terminals. Every 4-cycle has length >=4k+3, and a 6-cycle uses three centers, with at most one arm of length k among its six edges, so its length is >=6k+5>=g. These are all core cycle lengths. The total is At-1. For odd rank r=2t-1 add a new path of length q-1 between terminals 2 and 3. Their previous distance is q, since a two-arm path between them costs q and a route of at least four arms costs at least 4k+3>q. Hence girth is preserved. The total is At+q-2. Both constructions have width-three clique-sum completions with the three terminals forming a clique; the added terminal path can be glued along a pair. They are K5,W-free and expand to ordinary simple graphs. Rank one is attained by a cycle, and rank five by the W subdivision in Section 6 (at g=7 the two constructions tie).

At fixed positive rank the minimum order is N_g(r)=M_g(r)-r+1. A graph maximizing edge count at a given order is connected, because joining components by bridges improves the edge count while preserving the forbidden minor and girth conditions. Attach leaves to a minimum-order attaining graph to realize any larger order at the same rank. Trees realize rank zero at every order. This proves the claimed exact staircase.

## 8. Scope and reproducibility

The proof is analytic for all k and r. The structural inputs and W length constructions have already been documented in the linked manuscripts. The new numerical conditions are symbolic integer inequalities; they do not depend on a cutoff, finite graph enumeration, or assumptions about extremal shapes. The earlier source screen remains applicable (Barat's 2024 paper discusses the general high-girth extremal problem and explicitly conjectures the 4k formula; the exact 4k+3 staircase is a strengthened companion rather than a separate stated original conjecture). Earlier conference announcements and priority of the complete original result remain under review. The case g=4k+1, k>=2, still requires a stronger induction because its high-high cuts can have a deficit of three units, not merely one.
