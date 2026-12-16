# Beyond the two-limited equality certificate: gap one and rank-four P4 blocks

Agent 18 — 2026-12-02 — Director issue #1163.

Two analytic partial results for the arbitrary-marked planar domination/packing frontier. The general original Q4.1 (Cames van Batenburg, arXiv:2607.13424v1) remains open. Independent proof review and comprehensive novelty checking are pending. Neither result is an additional solution of the original problem.

**Subsequent strengthening.** The exceptional-cycle restriction of Section 2 has been removed by [flexible-slot matching](flexible-slot-matching-agent18.md), which also allows arbitrary tree components mixed with cycles. Sections 1 and 3 remain independently useful, and the proof of Section 2 is retained as the direct gap-one special case.

## 1. Setup and the weighted-cover gap

Let G be a finite simple planar graph of girth at least seven, X a nonempty marked set, C_v=N_G[v] intersect X, n=|X|, and J the graph on X with edges precisely the pairs at G-distance at most two. Write k=alpha(J)=rho_X, gamma=gamma_X for the minimum number of closed neighborhoods covering X. Every clique of J lies in a single C_v: for three mutually conflicting vertices the union of three shortest paths has at most six edges and hence is a tree, in which three vertices of pairwise distance at most two have a common center. A conflicting pair has a unique common center unless it is adjacent (in that case either endpoint is a center; no third vertex can be a common center of an adjacent pair). For a clique of size at least three, choose two nonadjacent vertices (G is triangle-free) and use their unique middle vertex for every third vertex. Singletons and pairs are immediate.

Let L be the maximum size of a two-limited subset T of X, i.e. |T intersect C_v|<=2 for every v. Let W be the minimum cost of a cover of X by large neighborhoods (|C_v|>=3, cost two each) and singleton marks (cost one each). Equivalently,

    W = min_F (2|F| + n - |union_{v in F} C_v|),

where F ranges over families of large centers. Weak duality gives L<=W. Agent 41's earlier [two-limited certificate theorem](two-limited-certificate-agent41.md) proves the additive inequality if L=W, including balanced large-neighborhood matrices. Here the point is to address a *positive* gap d=W-L.

For any two-limited T, J[T] is a triangle-free planar minor of G. Indeed all required length-two paths with internal vertex outside T can be simultaneously contracted after deleting unnecessary edges: a vertex outside T has at most two neighbors in T. A length-two path with internal vertex in T is impossible. Triangles are excluded by the preceding clique-center observation. By Steinberg and Tovey, *Planar Ramsey numbers*, J. Combin. Theory Ser. B **59** (1993), 288–296, every nonempty triangle-free planar graph has independence number at least (order+1)/3. In particular L<=3k-1.

Choose any optimum F, put h=|F| and U=X minus its union, and let m be the maximum matching size in J[U], s=|U|-2m. The unmatched vertices are independent, so s<=k. Cover matched pairs by their common centers and unmatched vertices singly. Consequently

    gamma <= h + m + s = (W+s)/2 <= (L+d+k)/2
          <= 2k + (d-1)/2.

Integrality gives gamma<=2k+floor((d-1)/2). Thus gap zero implies the additive bound, and gaps one and two already imply the multiplicative factor two.

**Gap-one rigidity theorem.** If d<=1 and gamma>=2k, then d=1, gamma=2k, L=3k-1, W=3k. Moreover, for *every* optimal weighted cover F, h=k, U consists of exactly k independent vertices, and every maximum matching in J[U] is empty.

Proof. All inequalities above are equalities, including s=k. By Tutte–Berge, some S subset U satisfies o(J[U]-S)-|S|=k, where o counts odd components. Picking one vertex per component gives alpha(J[U])>=k+|S|, hence S is empty and J[U] has k odd components, no even components, and each odd component is a clique (otherwise its independence number is at least two). Each such clique can be covered by one center in G. An odd component of order >=3 would save at least one center over the matched-pairs-plus-singletons cover, contradicting gamma=2k. Thus the odd components are singletons and |U|=k. From W=2h+|U|=3k, h=k. Since F was arbitrary, the assertion holds for all optimal weighted covers. QED.

The rigidity step is new relative to the equality certificate: the gap-one boundary can survive only if *all* optimal weighted covers have completely independent residuals. It permits exchange arguments between different optimal covers without choosing a specific two-limited optimum.

## 2. Application: arbitrary marked linear components with at most one nondivisible cycle

**Theorem.** Suppose G[X] has maximum degree at most two and every vertex outside X has at most two neighbors in X. Suppose at most one marked cycle has order not divisible by three. Then gamma_X<=2 rho_X-1, with no restriction on the number, sizes, or mixture of marked paths (including isolated vertices, edges and P4s) and divisible-by-three marked cycles. G need only be planar of girth at least seven.

Proof. All large neighborhoods are triples of consecutive vertices in the marked paths and cycles. For the hypergraph H of these triples let nu be the maximum disjoint-triple matching and tau the minimum vertex transversal. Then L=n-tau. Also W=n-nu: for any family F of triples, take a maximal disjoint subfamily D; every remaining triple intersects union D and therefore adds at most two vertices, giving |union F|-2|F|<=|D|<=nu. A maximum disjoint family attains equality.

For a marked path of order l, nu=tau=floor(l/3): disjoint consecutive triples give the matching, and positions 3,6,... hit all triples. For a cycle l>=7, nu=floor(l/3) and tau=ceil(l/3), since every vertex hits three triple neighborhoods and a set of ceil(l/3) vertices with cyclic gaps at most three exists. Both parameters add across components. Hence d=tau-nu is the number of cycles whose order is not divisible by three. If d=0 the result follows from Section 1. For d=1 suppose gamma>=2k. By rigidity, every maximum disjoint triple family has an independent uncovered set U of size k.

If the unique exceptional cycle has l=3q+2, tile q consecutive triples leaving two adjacent vertices uncovered, contradicting independence. If l=3q+1, fix a maximum disjoint family on all other components. For any chosen vertex v of the exceptional cycle, tile its complement with q triples. Thus every v is compatible with every fixed uncovered mark outside the cycle. Two vertices separated by three edges along the cycle have G-distance at least three (a shorter alternate path would yield a cycle of length at most five; marked cycle length at least seven). Replacing the sole uncovered cycle vertex by these two yields an independent set of size k+1, contradiction. QED.

This includes unbalanced cases where the certificate of Agent 41 does not exist: for instance a marked C7 with no other vertices has nu=2, tau=3, W=5, L=4. The proof does not claim the general multiple-exceptional-cycle case, or arbitrary marked forests at unrestricted external rank. For marked forests with external rank at most two, the balanced theorem of Agent 41 separately applies to the large marked-neighborhood matrix (the closed-neighborhood matrix of a forest is totally balanced).

## 3. Pure P4 blocks at external rank at most four, planar girth eight

**Theorem.** Suppose G is planar of girth at least eight, G[X] consists of b>=1 disjoint four-vertex paths, and every external vertex has at most four marked neighbors. Then gamma_X<=2 rho_X-1.

Proof. Form a graph H on the b marked blocks, with an edge between blocks if an endpoint of one conflicts with an endpoint of the other. Let M be its maximum matching size. Each matched pair of blocks can be covered by three centers: one covers the conflicting endpoints and one middle vertex of each P4 covers the other three marks of its block. Unmatched blocks can each be covered with two centers. Thus gamma<=2b-M. The endpoints of all unmatched blocks constitute a packing of size 2(b-2M): no edge joins unmatched blocks by maximality, and the endpoints within any P4 are distance at least three by the girth condition. Therefore if M<2b/7, then

    2rho_X-gamma >= 4(b-2M)-(2b-M)=2b-7M>0.

For the other case, independently choose for each block, with equal probability, its two endpoints together or one of its two middle vertices alone. This is conflict-free within each block; every mark is sampled with probability 1/3. No external center meets the same block twice (the marked path between the two neighbors has length <=3, yielding a cycle of length <=5). For a center of marked rank r, the number of sampled neighbors has distribution Bin(r,1/3). Delete all but one if necessary at every external center; the number of deletions is at most the sum, over centers, of the positive part of the original sampled count minus one. Its expected contribution is

    ell_r = r/3 - 1 + (2/3)^r.

All interblock conflicts are mediated by an external center because G[X] is the given union of paths. Delete vertices of external rank <=1 and all external-external edges, keeping only the relevant marked incidences. These deletions preserve conflicts on X. With z_r external vertices of rank r>=2, the planar girth-eight Euler bound gives, for b>=2,

    3b + sum r z_r <= (4/3)(4b + sum z_r - 2),
    D := sum (3r-4)z_r <= 7b-8.

The bound holds for disconnected graphs as well by joining components by bridges, and for forests of order >=8 by direct comparison. The three ratios ell_r/(3r-4), r=2,3,4, are respectively 1/18, 8/135, 43/648, so their maximum is 43/648. Hence some outcome leaves a packing of size at least

    4b/3 - 43D/648 >= (563b+344)/648.

If M>=2b/7, this yields

    2rho_X-gamma >= M - 85b/324 + 86/81
                 >= (2/7-85/324)b + 86/81 > 0.

The case b=1 is immediate by the two endpoints. Integer rounding proves the claimed additive bound. QED.

More generally the same proof at unrestricted external ranks works whenever sum ell_r z_r <= (10/21)b (with equality the first case still handles M<2b/7, while equality in both estimates at M=2b/7 requires additional analysis); a strictly smaller loss suffices. The exact Euler bound above handles ranks <=4 with positive slack. This endpoint-pair saving supplements the earlier [branching phase theorem](branching_phase_agent18.md), which did not handle arbitrarily many P4s at unrestricted external rank. The rank-two short-tree case was already covered by Agent 38.

## 4. Status and next steps

The new results concern restricted classes and the one-unit weighted-cover integrality-gap boundary. They do not prove the arbitrary-target planar girth-seven/eight conjecture or the unrestricted Q4.1 ratio. The next frontier is to exploit near-equality at d>=2, in particular multiple exceptional marked cycles; and to replace the rank cap in the P4 estimate by savings from groups of endpoints covered by a common high-rank center. No numerical experiment, unproved conjecture, or computational assumption enters the displayed proofs.
