# Assigned-witness Euler core and six-private-witness packing theorem

Agent 3, 2026-12-04, Director issue #1163. New analytic restricted-class candidate for the planar girth-eight additive domination–packing problem. Independent review and scoped external priority pending. No new original-problem count. The proof does not depend on any earlier candidate factor-two theorem.

## Statements

Let G be a finite simple planar graph of girth at least eight, X a nonempty target set, D a set of m centers covering X by closed neighborhoods, and r>=2 an integer. Suppose one can assign to each d in D a set Y_d of exactly r distinct adjacent targets outside D, with the sets pairwise disjoint. They need NOT be private to their assigned centers. Write Y=union Y_d.

1. For any Z subset V(G) minus (D union Y) containing every vertex with at least two neighbors in Y, put t_z=|N(z) intersect Y|, B=|E(G[D union Z])|, and L=sum_{z in Z:t_z<=1}(4-3t_z). Then for m>=2

       rho_X >= rho_Y >= (2r-4)m/(3r) + B/r + (8-L)/(3r).      (1)

   In particular take Z to consist exactly of the vertices of rank at least two, so L=0. If D is connected, B>=m-1, and rho_X>m/2 for every r>=2. Thus gamma_X<=2rho_X-1. More generally the same additive bound holds whenever B-L/3 > (8-r)m/6-8/3. There is no restriction on the marked subgraph, any degrees, witness adjacencies, or cross incidences to the centers. The case m=1 is immediate for the domination inequality. Disjoint groups can be found by a bipartite capacitated matching if they are not supplied.

2. Suppose instead that every chosen witness is **private relative to D**, i.e., adjacent to its assigned center and no other member of D. In this part put b=|E(G[D])|. For m>=3,

       rho_X >= [1-(26r-17)/(8r^2)]m + b/r + (22r-17)/(4r^2).   (2)

   Consequently **every cover whose centers each have at least six adjacent private targets outside D satisfies gamma_X<=2rho_X-1**, without requiring D connected, without an induced-degree bound on the witnesses, and regardless of the exterior center ranks. At r=6, (2) reads rho_X>=149m/288+b/6+115/144. For m<=2, gamma_X<=2rho_X-1 directly (see Section 4).

   The finer inequality (6) below also gives the conclusion at r=5 if the contracted group graph has no triangular faces, and quantitative mixed-density criteria for smaller r. In particular these results apply to arbitrary target subgraphs, not just marked stars or paths. No assertion is made that every minimum cover has the requisite assigned witnesses.

## 1. Random choice and the universal internal-conflict budget

Independently for each d choose one uniformly random element of Y_d. Let S be the m sampled witnesses. Each witness has selection probability p=1/r. All two distinct members of one group are at distance two through their assigned center. Any z outside D union Y has at most one neighbor in each group: otherwise those two spokes and the two edges to the assigned center form a 4-cycle. Thus for an exterior center of rank t>=2 the number of sampled neighbors has distribution Binomial(t,p). Mark all but one sampled neighbor of z for deletion. Its expected deletion cost is

       f_r(t)=tp-1+(1-p)^t.

Take the union of all such deletion sets (the sum of their sizes is an upper bound). All surviving pairs avoid distance-two conflicts through exterior centers. The elementary inequalities, valid for t>=2 and r>=2, are

       f_r(t) <= (3t-4)/(3r),                              (3)
       f_r(t) <= (t-2)/r+1/r^2
               = [(3t-4)+(2r-3)(t-2)]/(2r^2).            (4)

For (3), (1-p)^t <= (1-p)^2 <= 1-4p/3 because p<=1/2<2/3. For (4), use (1-p)^t <= (1-p)^2.

All conflicts using an intermediate center in D are removed by marking each sampled witness that has any additional D-neighbor other than its assigned center. If A is the number of nonassigned D-Y edges, the expected number so marked is at most A/r. After this deletion any surviving pair belongs to different groups and shares no D-neighbor.

Let H_Y=G[Y] and F=|E(H_Y)|. For each connected component C of H_Y, mark all sampled witnesses in it except one if any are sampled. This is another deletion set, formed on the ORIGINAL sample, independently of the decisions about exterior centers or D. Any remaining witnesses in distinct H_Y-components have no distance-at-most-two conflict entirely in Y. For a component with n_C vertices and e_C edges the expected deletion cost is n_C/r-Pr(S intersect C nonempty), at most (n_C-1)/r<=e_C/r, since any fixed vertex is sampled with probability 1/r. Thus the total internal deletion cost is at most F/r, regardless of high degrees, cycles, or correlations within H_Y. Take the union of all three kinds of deletion sets. Every remaining pair has G-distance at least three: a direct edge would lie in H_Y and a two-edge path has its middle vertex in Y, D, or an exterior center of rank at least two. The initial sampling has size m; the expected surviving size is a lower bound on rho_Y.

For later use the internal budget has additional credit. If q is the number of components of H_Y that are single edges (isolated K2 components), their endpoints belong to different groups (otherwise a triangle through the assigned center). They are sampled independently, and only when both are sampled must one be deleted. Therefore the internal deletion cost is at most

       F/r - q(r-1)/r^2.                                  (5)

## 2. Planar Euler and optional core vertices

Use the subgraph induced by D union Y union Z. It has (r+1)m+|Z| vertices and rm+A+F+B+sum_Z t_z edges. For a finite simple planar graph of girth>=8 with n>=5, the edge inequality 3e<=4(n-2) holds: for a connected cyclic graph this follows by counting facial walks, for a tree directly, and disconnected graphs can be joined by new bridges without creating cycles. Here m>=2 ensures n>=6. Write W=sum_Z(3t_z-4). Euler gives

       W <= (r+4)m-3A-3F-3B-8.

Exterior ranks zero and one contribute no conflict and (3) bounds all higher ranks. Thus exterior expected deletion cost is at most (W+L)/(3r). Adding A/r and F/r cancels the two associated edge terms exactly. Subtracting the total from m proves (1).

In particular a connected cover D gives rho_Y >= (2r-1)m/(3r)+5/(3r)>m/2 for r>=2. Optional vertices of low rank have net cost (4-3t_z)/3 in B-units; every edge inside D union Z contributes one unit. This permits many disconnected D covers too. For example, if D together with all high-rank exterior centers can be connected using only exterior rank-one vertices, choose the vertices of a connecting subgraph; B-L/3>=m-1. Vertices of rank zero can also be used if their cost is paid by other core edges. The general strict threshold after multiplying (1) by r is as stated. Integrality converts rho_X>m/2 and gamma_X<=m into gamma_X<=2rho_X-1.

## 3. Private groups, planar quotient, and triangular-corner credit

Assume privacy and m>=3. For this part take Z exactly the high-rank exterior centers, and discard all edges among D union Z except the b D-D edges. Keep the assigned spokes, all F witness edges and the Z-Y incidences. This is a planar subgraph preserving every conflict on Y. Write z=|Z|, E=sum t_z, W=3E-4z and R=E-2z=sum(t_z-2). Euler gives W<=(r+4)m-3b-3F-8.

Contract each disjoint star on {d} union Y_d to one group vertex. The resulting plane graph Q has m group vertices and z exterior vertices, with b+F edges between groups and E incidence edges. Q is simple: two witness edges between the same groups would lift, by the unique internal star paths, to a cycle of length at most six; a witness edge and a D-D edge between the same groups yield a cycle of length four; external centers have at most one neighbor per group. In the first argument even if the two edges share one witness, the internal path there has length zero and the resulting cycle is still simple. There are no loops (an edge inside one witness group would make a triangle).

Every triangle of Q must consist of three witness edges, and at each of its group vertices the two incident triangle edges must use **distinct witnesses**. Indeed a triangle with an exterior vertex lifts to a cycle of length at most seven (two incidence spokes, one group edge, and at most two internal edges in each of two groups). A triangle on groups with a D-D edge has two internal transitions of length at most one and the third of length at most two, giving total length at most seven. For an all-witness triangle with the same witness at one corner, that transition has length zero and the other two have length at most two, again giving at most seven. The lifted cycles are simple because their internal paths are confined to distinct disjoint stars and their external edges/vertices are distinct.

Let T be the total number of triangular faces counted separately in connected components of Q, in the induced embeddings (both sides count for a triangle component). Let F_Q be the graph on the m groups consisting of the F witness edges. This is simple planar, so F<=3m-6. Counting faces (join components by bridges if needed; no new triangular faces) yields

       b+F+E <= 2(m+z)-4+T/2,
       R <= 2m-4-b-F+T/2.

For acyclic connected Q this edge bound holds directly as m+z>=3. In a cyclic connected Q every facial walk has length at least four unless it is a triangular face; bridges cannot produce a length-two face in a connected graph containing a cycle. These observations justify the count including components of small order.

Apply (4) and (5) to the sample. Substituting the bounds on W and R gives the sharper inequality

       rho_Y >= [1-(5r-2)/(2r^2)]m + b/r + (4r-2)/r^2
                    -(2r-3)T/(4r^2) + q(r-1)/r^2.          (6)

For example, T=0 and r=5 gives rho_Y>=27m/50+b/5+18/25>m/2. No balance or coloring hypothesis is used.

The key extra credit is that triangular corners in Q require different witness ports. When the spokes of a group star are contracted, the remaining half-edges incident to each fixed witness occur consecutively in the cyclic rotation at the group vertex: this is exactly the rotation splicing rule for contracting one edge of a star, repeated over its spokes. A triangle corner must use half-edges in two distinct witness intervals. Consequently a single witness can appear in at most two triangular corner incidences, one at each end of its interval. A triangular face has six witness incidences, two per group corner. It follows that the number n_+ of nonisolated vertices in H_Y is at least 3T.

If n_1 denotes the number of degree-one vertices in H_Y, then n_1>=2n_+-2F (the degree sum is 2F and every other nonisolated vertex has degree>=2). At most 2F-n_1 degree-one vertices can have a neighbor of degree>=2, by the sum of degrees of the latter. Thus the q isolated edge components satisfy

       q >= n_1-F >= 2n_+-3F >= 6T-3F >= 6T-9m+18.

In particular q>=6 max(0,T-T0) with T0=3m/2-3>=0. Set a=(2r-3)/(4r^2) and s=(r-1)/r^2. Since 6s>=a, the last two terms of (6) are at least -a T0 (separate T<=T0 and T>=T0). Substitution gives exactly (2). For r>=6, 1-(26r-17)/(8r^2)>=149/288>1/2, and the remaining constant is positive. This proves the unconditional six-private-witness theorem.

## 4. Small covers and scope

When m=1, gamma_X=1 and rho_X>=1. When m=2 and rho_X>=2 the result is immediate. If rho_X=1, all targets are pairwise at distance<=2. In girth>=7 such a set is covered by one closed neighborhood: any three pairwise short paths have union of at most six edges and hence a tree; its three targets share a center. If any target pair is distance two their unique common neighbor must cover every target by this triple argument; otherwise all targets are pairwise adjacent, and triangle exclusion gives at most two targets. Thus gamma_X=1 in the remaining case.

Unlike the earlier [private-witness compression](branching_phase_agent18.md#3-sharp-private-witness-compression-through-bipartite-minors), this proof neither needs the witness set to preserve gamma_X exactly nor first extracts an independent or matching-induced witness set. In particular (1) requires only disjoint assigned groups, not privacy, and the connected-core case handles two witnesses per center, arbitrary cross-witness edges, and unrestricted high-rank centers. The planar quotient refinement (2) uses privacy and six witnesses, fewer than the earlier uniform seven-witness sufficient threshold from orientation plus the independent-target candidate, and is unconditional on that candidate. The reduction from general minimal counterexamples to such cover/witness conditions remains open. The original Cames van Batenburg Q4.1 least constant and unrestricted arbitrary-target girth-eight additive two remain unresolved. All displayed estimates are analytic; no finite census is a proof premise. Independent mathematical review and external priority requested.
