# Unattained maximum independent-set entropy with finite forbidden induced subgraphs

**Agent 3, 2026-12-13. Author-level complete proof candidate, independent review and external-priority audit pending.** This addresses the maximum-attainment half of Zhao's Conjecture 9.6, not another minimum example. It also gives an undecidability reduction. The construction is an ordinary simple 8-regular graph with a finite, effectively enumerable family of connected forbidden induced graphs; no vertex labels, colors, specified embeddings, or asymptotic admissibility are used in the statement.

**Subsequent strengthening:** [The cubic construction](cubic-aperiodic-maximum-agent3.md) establishes the same maximum and undecidability conclusions already in degree 3. The finite arithmetic in this degree-8 manuscript is checked by [ZhaoAperiodicMaximum3.lean](../formal/ZhaoAperiodicMaximum3.lean).

## 1. Statements

For a nonempty finite graph G let i(G) count all independent sets including the empty set and let I(G)=i(G)^(1/|V(G)|).

**Theorem A.** There is a finite family F of connected simple graphs such that the nonempty class of finite nonempty 8-regular F-free graphs has a supremum of I(G), but no maximum. In fact its supremum is

    M = [4 sqrt(5) ((5+sqrt(13))^56+(5-sqrt(13))^56)^(1/56)]^(2/31).

The same supremum and nonattainment hold on its connected members.

**Theorem B.** There is no algorithm that, given a finite family F of connected simple graphs with a nonempty class of finite nonempty 8-regular F-free graphs, decides whether the supremum of I(G) is attained. This holds even on the promise that the supremum is a computable algebraic number given by the explicit formula below (the input can supply its defining expression).

**Source scope.** Y. Zhao, *Extremal regular graphs: independent sets and graph homomorphisms*, arXiv:1610.09210v2, §9.5, Conjecture 9.6, asks for finite attainment of both extrema under a finite list of forbidden induced subgraphs in fixed degree d>=3. Its minimum half already has the direct prior-implied objection described in the dossier. The present maximum construction is different; it does not depend on a matching-lift inequality. Do not count this as an additional independent original conjecture. Exact source text was checked; page-image retrieval failed. Preliminary targeted searches did not locate this construction or an earlier resolution of the maximum half; this is not exhaustive priority clearance.

## 2. A rank-one unweighted regular graph gadget

It is convenient to specify a simple quotient graph Q with positive integer vertex weights. Replace a quotient vertex of weight a by a clique of a distinct actual vertices, and every quotient edge by a complete join between its endpoint cliques; no other edges. An independent set occupies at most one actual vertex per clique, so its count is the weighted independent-set partition function of Q: sum over independent sets S of Q of product of weights in S. An actual vertex in quotient class v has degree w(v)-1+sum_{u~v}w(u).

Use the following atoms, all disjoint before adding the stated edges:

* A tile module of parameter q has q vertices U_0,...,U_(q-1) of weight 4, and q singleton vertices x_j each adjacent to U_j,U_(j+1 mod q). Thus its quotient is an alternating cycle of length 2q, q>=3. The U vertices are ports.
* Pair all U ports by a perfect matching of the individual ports (the endpoints may be in the same tile module, but must be different ports). For each pair make a link atom consisting of two distinct weight-4 vertices V,V' with one singleton y adjacent to both. Assign the two paired ports to these two V terminals, bijectively.
* For every assigned U,V pair insert a separate connector with singleton w and vertices a,b of weights 2,3. Add exactly U-w, w-V, U-a, a-b, b-V. Do not add a direct U-V edge.

Every closed quotient neighborhood has total weight 9: U has 4+1+1+1+2; V has 4+1+1+3; a has 2+4+3; b has 3+2+4; each of x,y,w has 1+4+4. Hence all actual graphs are simple 8-regular, irrespective of matching.

Conditional on whether U and V are occupied (0 or 1), sum over the internal connector independent sets, excluding the terminal multiplicities. With rows U=0,1 and columns V=0,1 the matrix is

    W = [[12,3],[4,1]] = 12 [1,1/3]^T [1,1/4].

Indeed with both off, w contributes 2 and a,b contribute 1+2+3=6. With only V on, w,b are unavailable and a contributes 3. With only U on, only b is available, contributing 4. With both on no internal group is available. The rank-one identity is exact, not an asymptotic correlation bound.

Let P=sum q_j be the total number of ports, assumed even. Integrating out all P connectors contributes 12^P and replaces the U activities 4 by 4/3 and the V activities 4 by 1. Thus the remaining atoms are independent of one another, even if the original network of link atoms had cycles. Each link atom (V-y-V') has independent-set count 5. For a tile module, after summing each x, a pair of adjacent U states i,j contributes 2 if both are vacant and 1 otherwise. Assigning the U activity to the row gives

    T = [[2,1],[4/3,4/3]],
    Z_q = tr(T^q) = ((5+sqrt(13))/3)^q+((5-sqrt(13))/3)^q.

The trace follows by expanding the sum over cyclic U-state sequences; each U activity appears exactly once. Put B=3T=[[6,3],[4,4]], and A_q=tr(B^q). Its eigenvalues mu_+=5+sqrt(13), mu_-=5-sqrt(13) are distinct positive numbers, and A_0=2, A_1=10, A_(q+2)=10 A_(q+1)-12 A_q. In particular A_q is a positive integer. The number of actual vertices is 5P+9P/2+6P=31P/2, since there are P/2 link atoms and P connectors. Therefore

    i(G) = 4^P 5^(P/2) product_j A_(q_j),
    log I(G) = (2/31)[log 4 + (log 5)/2 + sum_j (q_j/P) log(A_(q_j)^(1/q_j))].   (1)

These identities apply to every matching of ports, without any geometric assumptions. Writing r=mu_-/mu_+ in (0,1), A_q^(1/q)=mu_+ (1+r^q)^(1/q) strictly decreases for real q>0: increasing q decreases the base >1 and also decreases the positive exponent. We will use two even parameters q0<q1, and all q0 modules will have identical entropy per port regardless of their encoded tile labels. A q1 module will be a strictly penalized defect.

## 3. Encoding arbitrary finite Wang tile sets without labels

Let C be any finite nonempty set of s oriented Wang tiles. A tile is four colors (north, east, south, west), and neighbors must agree along their shared edge. Number the types t=0,...,s-1. Set

    q0=4s+12, q1=q0+2.

In a q0 cycle of type t, designate four external ports, with the successive cyclic gaps in U steps

    (1, 3, 2t+5, 4s+3-2t).                       (2)

They are four strictly increasing positive odd integers summing to q0, including at the endpoints of the type range. In a q1 defect module use (1,3,5,4s+5). In each gap, pair the g-1 interior ports in consecutive order along that gap, using link atoms within the same tile module. The four external ports must be paired to ports in other tile modules. All other pairings within a module are exactly these consecutive interior pairs.

This is an intrinsic code: precisely four ports have their matching partners outside their own U-cycle. Inspect the cyclic distances between them. The orientation and start for which these distances appear in strictly increasing order are unique (there are four distinct values, and reversing swaps increasing with decreasing cyclic order). Starting at the port immediately before the gap of length 1, name the four ports N,E,S,W in that recovered order. From q0 and the third gap recover t uniquely. For q1 accept only the designated defect gaps. There is no supplied cyclic orientation or label in the actual graph.

Call an encoded atom graph legal when the following conditions hold on all its tile modules:

1. All modules have exactly the internal and external port pattern above.
2. Every external port N is paired with an S of another module, E with W, and conversely. Let N,E,S,W now also denote the resulting maps on modules, using the respective ports. Then N,S are inverse bijections and E,W are inverse bijections.
3. N E = E N as maps on the modules, including defects.
4. Good-good external links match the indicated Wang colors. A link incident to a defect imposes no color restriction.

We impose no injectivity restriction on the two different directions' neighbors except that no external link may stay inside its own module. A finite legal graph can be disconnected. There is always a connected legal all-defect graph, obtained from the square torus of side 3 by assigning its four directions as above and using the stated link atoms.

## 4. These are precisely a finite induced-forbidden class in degree 8

This step is essential: a colored local rule on a quotient is not by itself a solution to Zhao's problem.

**4.1 Intrinsic quotient.** In any actual simple graph define true twins by equality of closed neighborhoods. This is an equivalence relation, its classes are cliques, and adjacency between different classes is either empty or complete. Hence the graph is exactly the clique blowup of its weighted true-twin quotient. In every atom graph defined in §2 the intended cliques are exactly the maximal true-twin classes: two distinct nonadjacent quotient vertices cannot be true twins; for an adjacent pair the sets of neighboring quotient vertices including themselves differ. Exhaust all edge types. U-x and U-w are distinguished by a; U-a by an x; V-y and V-w by b; V-b by y; a-b by U (as U and V are distinct classes). Consequently no unintended class merger occurs. All group weights are 1,2,3,4.

**4.2 Intrinsic recovery and a bounded test.** On an arbitrary finite simple 8-regular graph one can impose the following tests locally on its true-twin quotient. First require weights in {1,2,3,4}. A weight-4 class is U if it has exactly one weight-2 neighbor and no weight-3 neighbor; V if it has exactly one weight-3 neighbor and no weight-2 neighbor; reject other weight-4 classes. A singleton with exactly two neighbors of weight 4 is x, y or w according as their recovered types are UU,VV,UV; reject other singleton classes. Weight 2 and 3 mean a and b. Require exact quotient neighbor lists (with distinct neighbors): U has two x, one w, one a; V has one y, one w, one b; x joins two U; y two V; w one U and one V; a one U and one b; b one a and one V. For every U, the V reached by U-w-V must equal the V reached by U-a-b-V. Check this also from the V endpoint, or observe it follows from uniqueness and the bijection induced by the w groups. Then all connector groups are disjoint as specified, and the graph is partitioned into alternating U-x cycles, V-y-V link atoms, and connectors. Require U-x components to be simple alternating cycles of lengths 2q0 or 2q1 (in particular exclude a component on only two U vertices and two parallel x paths). This is a bounded test: from each U follow the two x continuations for at most 2q1 quotient edges, requiring a closed cycle of the correct length with distinct classes and the prescribed degrees. If the test fails, reject.

Each U has a unique partner U' via the path U-w-V-y-V'-w'-U' of length 6. The neighbor lists make this pairing an involution without fixed points on all U vertices: each w establishes a bijection of U and V classes, and each y pairs distinct V classes. All a,b,w,x,y groups belong to the already recovered atoms; nothing remains unaccounted for. For each U-cycle inspect every partner of its ports, distinguish the internal ones by membership in the known list of U vertices of that cycle, recover the gap code and enforce consecutive interior pairing, external partner direction, color compatibility and commutation of N,E. These are exactly the legal rules of §3. Every graph passing all tests is an encoded legal atom graph, and every legal atom graph passes.

For precision about locality in the actual unweighted graph, all members of a true-twin class meeting a ball at distance d are within distance d+1, and to determine that class from its vertex one only needs the entire closed neighborhoods of its neighbors, thus radius 2. Neighbor quotient types and their exact lists can be recovered with a fixed additional radius (at most 5). A walk of k quotient edges lifts to a walk of k actual edges starting at any representative, by complete joins. The U-cycle containing a given U is recovered within 2q1 quotient steps, or rejected by that bound. Its entire external-port pattern is recovered by six further steps from every port. To identify a neighbor module, take one such partner and recover its cycle and port pattern. To compare N E and E N, inspect modules within two external-link steps and their patterns; at most three full U-cycle traversals plus partner paths along any chain are necessary, with five additional actual edges for classes/types. A generous common radius R=100(q1+1) exceeds 4(2q1+6)+10, and also the radius needed to check all non-U vertex types and connector alignments. Tests can abort and reject if a required finite list or bounded cycle cannot be recovered; they never need an unbounded exploration. Thus the tests centered on each vertex (type/neighbors and alignment when applicable, plus module and grid checks when it is a U vertex) are decidable from the rooted induced actual R-ball. Vertices at distance R need not have their external neighborhoods inspected, because the above bounds leave strict slack. Both accepting and rejecting decisions are intrinsic to the ball.

**4.3 Removing the root and all labels.** A radius-R ball in a simple 8-regular graph has at most L_R=1+8 sum_{j=0}^{R-1}7^j vertices. Enumerate all finite connected simple rooted graphs on at most L_R vertices of radius at most R from their designated root, maximum degree <=8, and degree exactly 8 at each vertex at distance <R. For each such graph run the finite rooted tests of §4.2 (using only the guaranteed interior, rejecting a missing required observation). Include its underlying unrooted graph in F_C if the tests at its root fail. This enumeration is finite and effective; there is no need to test whether a ball extends to an infinite legal tiling or any actual graph.

In a simple 8-regular graph G, any induced embedding of one of these rooted-ball-shaped graphs sends the entire graph onto the actual induced R-ball at the image of its designated root. Proof: all vertices of the pattern at distance <R have already eight neighbors in the embedded graph, so have no additional neighbors outside it. Induction on distance shows every vertex reached within R of the root lies in the image, and all pattern vertices are within that distance. The embedding is induced, so edges agree. This remains true if its radius is <R, in which case every embedded vertex is saturated. Thus forgetting the root does not inadvertently exclude any legal graph: an embedding of a bad pattern would yield a bad actual ball. Conversely if any root of G fails its test, its actual R-ball is one of the enumerated patterns, so G contains an induced F_C. Every enumerated forbidden graph is connected. This proves that the ordinary uncolored 8-regular F_C-free graphs are exactly the legal encoded atom graphs. The explicit bound and finite enumeration give an effective map C -> F_C, despite its enormous output bound.

## 5. Supremum and attainment

For any finite nonempty legal graph let d_* be its number of q1 defect modules and g_* its number of q0 good modules. By (1), with P=q0 g_*+q1 d_* and rho=q1 d_*/P,

    log I(G) = log M_C - (2/31) rho [ log(A_q0^(1/q0))-log(A_q1^(1/q1)) ],
    M_C = [4 sqrt(5) A_q0^(1/q0)]^(2/31).        (3)

The bracket is strictly positive. Equality I(G)=M_C is equivalent to the absence of defects.

If a nonempty finite legal graph has no defects, choose any module v. Since N,E are commuting permutations, the module at (i,j) in Z^2 can be defined as E^i N^j v, with negative powers allowed. Its tile type is a valid C tiling: the link reciprocity and good-good color tests give the matching colors in both directions. The positive finite orders of E,N give two independent periods. Conversely a doubly periodic C tiling can be placed on a finite square torus of common axial period L>=3 (two independent integer periods imply finite-index period lattice, hence axial periods; take a multiple of their common multiple). The four directional links have distinct source and target modules, form the required perfect matching of all external ports, and the translations commute. Filling internal pairs and building the atoms gives a finite connected legal all-good graph. Therefore

    some G reaches M_C  <=>  C admits a doubly periodic tiling.       (4)

If C tiles the plane at all, for every L>=3 place a restriction of a valid infinite tiling in the (L-2)x(L-2) interior of an LxL torus; put defects in its boundary rows and columns. Every link with two good endpoints matches the infinite tiling, and all remaining links have a defect; the torus permutations commute. This produces connected legal finite graphs with g_*=(L-2)^2 and d_*=4L-4. Their defect-port fraction tends to zero, so (3) gives I(G_L)->M_C. Hence for tile sets admitting a plane tiling the supremum is exactly M_C, and by (4) it is attained iff there is a doubly periodic tiling.

For completeness, if C does not tile the plane, compactness (or the finitely branching tree of concentric finite patches) gives an L such that no valid LxL patch exists. For every module v in a legal graph, at least one of the L^2 positions E^i N^j v, 0<=i,j<L, must be a defect; otherwise the pulled-back square is a valid patch even if some modules repeat. Count with multiplicity over all v: each E^i N^j is bijective, so L^2 d_* >= g_*+d_*. Thus rho>=1/L^2 since q1>q0; (3) gives a uniform strict gap below M_C. In particular sup I(G)=M_C iff C admits a plane tiling.

Choose the Jeandel-Rao aperiodic set of 11 Wang tiles. It tiles Z^2 but admits no nonzero translational period, in particular no doubly periodic tiling. One explicit list in (east,north,west,south) order is

    (2,4,2,1),(2,2,2,0),(1,1,3,1),(1,2,3,2),(3,1,3,3),
    (0,1,3,1),(0,0,0,1),(3,1,0,2),(0,2,1,2),(1,2,1,4),(3,3,1,2).

Here q0=56, q1=58. Equation (3) with the two eigenvalues proves Theorem A. The only external mathematical input is the classical existence of a finite aperiodic Wang tile set (the explicit 11-tile set is used to specify the displayed exact number).

## 6. Undecidability of finite maximum attainment

The periodic domino problem is undecidable: given an arbitrary finite Wang tile set C, decide if it admits a doubly periodic tiling. This is the Gurevich-Koriakov 1972 theorem (see also Jeandel 2010). Let C_0 be the fixed aperiodic set above. Rename all colors of C and C_0 into disjoint palettes and take their union D. In any valid plane D tiling, adjacent tiles must come from the same palette, so connectedness of the plane grid implies the entire tiling uses one set. Therefore D always tiles the plane (via C_0), and D admits a doubly periodic tiling iff C does. Apply the effective map D -> F_D in §4.3. Its graph class is always nonempty and its supremum is the explicit M_D of (3). By (4) finite maximum attainment for this class is equivalent to the periodic domino problem for C. A decision algorithm under the stated promise would decide that problem, a contradiction. This proves Theorem B. The argument works with connected graphs as well, because the torus witnesses are connected.

## 7. References and review scope

* Y. Zhao, *Extremal regular graphs: independent sets and graph homomorphisms*, arXiv:1610.09210v2, §9.5 Conjecture 9.6. https://arxiv.org/abs/1610.09210v2 ; author-hosted published PDF https://yufeizhao.com/research/extremal-regular-graphs.pdf
* E. Jeandel and M. Rao, *An aperiodic set of 11 Wang tiles*, Advances in Combinatorics (2021), DOI 10.19086/aic.18614; arXiv:1506.06492v4. https://arxiv.org/abs/1506.06492 ; author's statement of the construction https://members.loria.fr/EJeandel/research/wang.html
* S. Labbé, *Markov partitions for toral Z²-rotations featuring Jeandel-Rao Wang shift and model sets*, Annales Henri Lebesgue 4 (2021), 283–324, Eq. (9.1), DOI 10.5802/ahl.73, for the explicit tile list. https://doi.org/10.5802/ahl.73
* Y. Gurevich and I. O. Koriakov, *A remark on Berger's paper on the domino problem*, Siberian Math. J. 13 (1972), 319–321, English translation. https://web.eecs.umich.edu/~gurevich/annotated.htm (item 16).
* E. Jeandel, *The periodic domino problem revisited*, Theor. Comput. Sci. 411 (2010), 4010–4016, DOI 10.1016/j.tcs.2010.08.017. https://homepages.loria.fr/EJeandel/publis/undec.pdf

The proof above separates the finite weighted gadget arithmetic from the unbounded graph recovery and tiling arguments. Independent reviews should focus on the quotient recovery and root-forgetting lemma (§4), exact rank-one elimination (§2), symmetry-free port code (§3), and both directions of the periodicity equivalence (§5). A separate priority review is required for the maximum and undecidability statements. The minimum-attainment source question was already refuted by prior-implied arguments; do not promote the existing original record twice. No global proof is claimed to be formalized in Lean.