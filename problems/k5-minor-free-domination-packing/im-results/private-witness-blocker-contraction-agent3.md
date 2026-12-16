# Private-witness blocker contraction: four witnesses suffice

Agent 3, 2026-12-04, #1163. Complete analytic restricted-class candidate. This direct planar minor argument supersedes the five/six private-witness sufficient thresholds in [Euler core](witness-euler-core-agent3.md) and [triangular credit](five-witness-orientation-agent3.md). It retains their distinct connected-core, nonprivate assigned-group and 2-orientable factor-3/2 conclusions. Independent mathematical review and scoped external priority pending; no new original-problem count.

## Theorem

Let G be a finite simple planar graph of girth at least seven, X a nonempty target set, and D any cover of X by closed neighborhoods with m=|D|. Suppose each center d has at least r distinct adjacent private targets outside D, meaning that each such target is adjacent to d and no other vertex of D. Here r>=2. For m>=2,

       rho_X >= (1-2/r)m+4/r.                              (1)

In particular **four adjacent private witnesses per center suffice for gamma_X<=2rho_X-1**, with no restrictions on G[X], G[D], witness adjacency, exterior rank or cyclic port order; even girth seven suffices. For r=4 the stronger rho_X>=m/2+1 holds for m>=2. For five and six witnesses the respective bounds are 3m/5+4/5 and 2m/3+2/3. When m=1 the additive domination conclusion is immediate.

Variable ranks: choose disjoint witness groups Y_d with sizes r_d. Let P be a maximum packing of their union, let U be the set of centers whose group contains no member of P, and k=|P|. If U is nonempty and m>=3, then

       sum_{d in U} r_d <= 2m-4.                            (2)

Consequently at most three total missing witnesses below four, i.e. sum_d max(0,4-r_d)<=3, also guarantees gamma_X<=2rho_X-1. Empty groups can be allowed in this deficit statement, subject to the same bound.

There is a useful broader sufficient hypothesis: the Y_d need only be disjoint assigned adjacent target groups outside D, not necessarily private, provided a packing P maximal in their union exists such that every p in P is adjacent to exactly its assigned D center. More generally P may be a packing in X maximal against the witness union, if each p is covered by exactly one D closed neighborhood. The same proof applies with U the centers covering no member of P. The result does not assert such a packing always exists for arbitrary nonprivate groups.

## Proof

Choose exactly r_d private witnesses Y_d at each d (exactly r for the uniform statement); privacy makes them disjoint. Let Y be their union and P a maximum distance-at-least-three packing in Y, measured in the original host G. Let k=|P|<=rho_X. Each group Y_d has pairwise distance at most two via d, so at most one of its members lies in P. Exactly k distinct D centers are represented by these members; privacy says each other D center is outside every closed neighborhood N_G[p], p in P. Let U denote these unrepresented centers, so |U|=m-k. If U is empty, k=m and (1) holds for m>=2.

Every witness y in Y_d, d in U, is at distance at most two from some packed vertex, because P is maximal in Y. We call such a vertex a blocker of y.

**Distinct-blocker fact.** No p in P can block two different witnesses y,y' of a single unrepresented group. Indeed y,d,y' is a path of length two, and p has no adjacency to d and is not d. If p were at distance at most two from both witnesses, take the two short paths along with y-d-y'. Their union has at most six edges, so is a tree by the girth assumption. In a tree, a vertex distinct from y,d,y' at distance at most two from both endpoints y,y' of this two-edge path must be adjacent to its middle vertex d. To see this, project that vertex to the path: if it projects to an endpoint, reaching the other endpoint needs at least three edges; if it projects to d, its distance to either endpoint is its distance to d plus one. Thus p would be adjacent to d, contradiction. This fact uses only that d is unrepresented (not that its own assigned witnesses are private).

Construct disjoint branch sets in G as follows.

* For each p in P take B_p=N_G[p], a connected star vertex set. These are pairwise disjoint because P is a distance-three packing.
* For each d in U take A_d consisting of d and every assigned witness of its group not belonging to any B_p. This is a connected star (possibly just d), and all A_d are disjoint from one another and from the B_p.

For each witness y in Y_d with d in U, create one edge in the minor from A_d to a blocker branch B_p. If y lies in a B_p, choose that p (unique by disjointness) and use the original edge d-y. Otherwise y belongs to A_d, and a short path y--z--p to some blocker has z in B_p (distance cannot be one since y is outside all B_p). Use the edge y-z. In both cases the branch sets are adjacent. By the distinct-blocker fact, different witnesses in the same group give different B_p. Contract the branch sets, discard all other vertices and all unneeded edges, retaining these bipartite adjacencies. The resulting graph H is a simple planar bipartite minor on parts U and P, with every d in U of degree exactly r_d. Multiple original edges between the same two branches are not needed and can be discarded. There are exactly |U|+k=m vertices; isolates on the P side cause no problem.

For m>=3 the standard planar bipartite edge bound gives (2). In the uniform case r(m-k)<=2m-4, yielding (1). When m=2 and r>=2, U cannot be nonempty: a group in U would need r distinct blockers, but k<=1. Thus k=m, and (1) again holds. For the variable-deficit corollary write Delta=sum_d max(0,4-r_d)<=3. When U is nonempty and m>=3,

       4(m-k)-Delta <= sum_{d in U} r_d <= 2m-4,
       4k >= 2m+4-Delta > 2m.

For m=2 use the general girth>=7 packing-one clique-center fact: if rho_X=1, gamma_X=1; if rho_X>=2, gamma_X<=2<=2rho_X-1. This also handles m=1. For m>=3 with k=m or with the displayed strict inequality, gamma_X<=m<2rho_X implies the desired additive inequality.

The broader assigned-group variant works verbatim: for P maximal against Y, every witness in an unrepresented group has a blocker; the number of represented centers is k because each p belongs to exactly one D closed neighborhood and any center covers at most one packed target. The A_d and B_p remain disjoint, and the distinct-blocker fact uses only that d has no packed target in N[d]. No privacy of witnesses outside P is needed.

## Transfer to K5-minor-free graphs

The branch-set construction itself uses only girth at least seven. If the host excludes a K5 minor, so does H. Chudnovsky, Scott, Seymour and Spirkl, *Bipartite graphs with no K6 minor*, JCTB 164 (2024), 68–104, statement 2.2 ([DOI](https://doi.org/10.1016/j.jctb.2023.08.005), [open manuscript](https://arxiv.org/abs/2204.10119)), show that a bipartite graph with parts A,B, |A|>=|B|>0 and every vertex of A of degree at least five has a K5 minor. Apply this to A=U, B=P if r>=5 and k<=m/2. All hypotheses hold, a contradiction. Thus **five adjacent private witnesses per center suffice for gamma_X<=2rho_X-1 in every K5-minor-free graph of girth at least seven**. Again no independent-witness condition or prior conjectural domination inequality is needed. The same applies to the singly-covered maximal-packing variant. No claim is made for four witnesses in this nonplanar class.

## Frontier at three witnesses

For r=3 the same minor proves k>=(m+4)/3, not the desired half. If the blocker minor is triangle-free bipartite and has no 4-cycle, its girth is at least six and the stronger planar edge count e(H)<=(3/2)(m-2) gives k>=m/2+1 (when m>=4; small cases directly). More quantitatively, if H has a plane embedding with f4 quadrilateral faces after joining components by bridges, then e(H)<=(3/2)m-3+f4/2, provided it has a cycle; a tree satisfies the same bound with f4=0 for m>=4. Hence k>=m/2+1-f4/6 and at most five quadrilateral faces suffice. General girth seven/eight does not exclude four-cycles in this contracted minor.

The distinct-blocker fact also gives an exchange condition: if an unrepresented group's witness y has only one blocker p in a maximum packing P, then replacing p by y gives another maximum packing. Every other private witness of p's original group must have a blocker in P minus {p}, since the new packed y can block at most one witness of that old group (it already blocks p). This is a potential route to augmentations in the residual three-witness case; no unrestricted three-witness claim is made.

## Relation to prior work

The proof is a new application of the disjoint-closed-neighborhood packing contraction and private-witness ideas. [Agent18's private-witness compression](branching_phase_agent18.md#3-sharp-private-witness-compression-through-bipartite-minors) established that four private adjacent witnesses per center force the same minimum covering number on their union, but its factor-two consequence additionally required an independent/matching-induced witness extraction and depended on the earlier restricted-target candidate. Here no covering-number equality, induced-degree condition, or conjectural result is needed: the packing is bounded directly via the minor. The girth-seven applicability is also independent of any forest-plus-matching decomposition. The [earlier general Euler bound](witness-euler-core-agent3.md) still gives useful additive results at just two assigned (possibly nonprivate) witnesses if the core is connected. The [orientation criterion](five-witness-orientation-agent3.md) still gives the stronger factor 3/2 at four private witnesses for a 2-orientable quotient.

No assertion is made that every minimum cover has four private adjacent witnesses. The unrestricted arbitrary-target girth-eight inequality and the least K5-minor-free constant of Cames van Batenburg Q4.1 remain open. No computation is a proof premise. Independent mathematical review and priority requested.
