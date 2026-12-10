# Spectral and girth bounds for the regular nonbacktracking Kemeny gap

Director, 2026-12-10. New analytic companion to Breen–Kempton–Knudson–Shumway Q3, not a second original. Independent review and scoped priority are pending. It uses the already independently accepted electrical gap identity, rather than a new source interpretation.

## Main theorem

Let G be a finite connected simple d-regular graph, d>=3, on n vertices. Write A for adjacency, L=dI-A for the ordinary unit-conductance Laplacian, g for girth, and theta_1=d >= theta_2 >= ... >= theta_n for adjacency eigenvalues. Write lambda_2=d-theta_2>0. Let b=1 if G is bipartite and b=0 otherwise; I_* is the multiset of nontrivial eigenvalue indices, excluding the single +d and also the single -d if bipartite. Let rho=max_{i in I_*}|theta_i|. For the source's gap Delta=K_hit-K_tr, for every real polynomial q of degree at most g-2,

    0 <= Delta <= sum_{i in I_*} (1/(d-theta_i)-q(theta_i))^2.       (1)

The same right-hand side with each term multiplied by d-theta_i is another valid upper bound. In particular for every integer 1<=k<=g-2,

    Delta <= sum_{i in I_*} theta_i^(2k+2)/(d^(2k+2)*(d-theta_i)^2)
          <= (n-d*(1+b))/(d*lambda_2^2) * (rho/d)^(2k).            (2)

A one-sided spectral-gap/girth estimate, without a lower adjacency spectral bound, is

    Delta <= sum_{i in I_*} (1-(d-theta_i)/(2d))^(2k+2)/(d-theta_i)^2
          <= (n-1-b)/lambda_2^2 * (1-lambda_2/(2d))^(2k+2).       (3)

Both bounds concern the projected-arc-trace discrepancy, NOT the directed-arc Kemeny constant or comparison with ordinary simple random walk.

### Consequences

* Every regular graph permits k=1. If lambda_2>=epsilon*d, (2) gives Delta <= n/(epsilon^2*d^3). For rho<=C*sqrt(d) and d>=4*C^2, it gives Delta <= 4*C^2*n/d^4. These estimates are strictly stronger in the growing-degree expander regime than the O(n/d) worst-case bound.
* A regular sequence satisfying Delta>=c*n/d for fixed c>0 must have **unnormalized** Laplacian gap lambda_2<=1/sqrt(c). Thus a search for sharp regular extremizers should focus on severe bottlenecks, not high-degree expanders.
* For fixed d and uniformly positive lambda_2, (3) implies Delta/n goes to zero exponentially in girth as g tends to infinity (take k=g-2). Bipartiteness causes no exception.
* Any polynomial q whose off-diagonal entries q(A)_{uv} are constant across u~v for each fixed v satisfies (1), even at larger degree. Thus spectral approximation over the actual nontrivial spectrum can be combined with stronger local walk-count identities. If every A^j has this constancy, then interpolation gives Delta=0; this is compatible with the earlier equiarboreality criterion. The converse is not asserted.

## Proof

Use the exact base/modified network identity of [Critic](degree-sensitive-leverage-critic.md), independently accepted on the same frozen proof blob 5521121a73cd17b380052d366fcadabddad22c46 by [A2](local-shares-review-agent2.md) and [A33](degree-sensitive-review-and-exact-blocks-agent33.md). For target v let p_{vu} be the inward base port currents of divergence pi-e_v, where pi is uniform 1/n. All base resistances R=1-2/d are identical, so scaling every conductance to one does not change currents. Put G_0=L^+, the real symmetric Moore–Penrose inverse. The source vector is pi-e_v and G_0 annihilates constants; hence the inward current from u to v is

    p_{vu}=(G_0)_{vv}-(G_0)_{uv},    sum_{u~v} p_{vu}=1-1/n.

Thomson comparison in the modified network, whose d target incident resistances increase by 1/d in original units, yields the previously reviewed inequality

    0 <= gamma_v <= sum_{u~v} p_{vu}^2 - (1-1/n)^2/d
                   = sum_{u~v} (p_{vu}-(1-1/n)/d)^2,
    Delta=sum_v gamma_v.

For an arbitrary real n-by-n matrix B define C(B) indexed by ordered incidences (v,u), u~v, by

    C(B)_{vu}=B_{uv}-(1/d) sum_{x~v}B_{xv}.

This linear map restricts each column to its d neighbor entries and then orthogonally projects off the constant vector. Therefore

    ||C(B)||^2 <= sum_{v,u~v} B_{uv}^2 <= ||B||_F^2.               (4)

It also obeys ||C(B)||^2 <= sum_{v,{x,y} in E}(B_{xv}-B_{yv})^2 = tr(B^T L B): in each star the mean minimizes squared deviation, so using the column's diagonal entry B_{vv} instead only increases the sum, and the star's edges are a subset of all edges for that column. The preceding port formula gives Delta<=||C(G_0)||^2. Notice that centering removes the diagonal term entirely; using the full Dirichlet energy alone would lose an entire power of degree in high-degree expander estimates.

For every j<=g-2, (A^j)_{uv} is independent of the adjacent pair u,v. Indeed append the edge u->v to any length-j walk from v to u. The resulting closed walk has length j+1<g. Repeated deletion of immediate reversals reduces it to the empty walk: any nonempty reduced closed walk contains a simple cycle of length at most its length. Hence the original walk reduces to the single edge v->u. Equivalently its unique lift to the rooted d-regular universal covering tree (vertices are reduced walks from v, edges append or delete a last edge) ends at the prescribed neighbor of the root. Conversely every length-j walk in that tree from the root to this neighbor projects to such a graph walk. The tree count depends only on d and j, by root-preserving tree automorphisms. This proves C(q(A))=0 for every polynomial of degree at most g-2, including the constant case. More generally the claimed star-constancy is exactly the condition needed.

The +d eigenspace projector is J/n and is killed by C. In the bipartite case -d has one-dimensional eigenspace with vector z taking opposite signs +/-1 on the two parts (standard equality case in the degree bound, by connectivity); its projector zz^T/n is also killed by C since on every edge it equals -1/n. Let P be the orthogonal spectral projection off those eigenspaces. Set E_q=(G_0-q(A))P. Then C(E_q)=C(G_0). The spectral theorem gives ||E_q||_F^2 equal to the sum in (1), and tr(E_q^T L E_q) equal to the variant weighted by d-theta_i. Equation (4) proves (1).

For q(x)=d^(-1) sum_{j=0}^k (x/d)^j, the finite geometric-series remainder is x^(k+1)/(d^(k+1)*(d-x)) for x!=d. This gives the first inequality of (2). Since tr(A^2)=nd and the removed eigenvalues contribute d^2(1+b), the remaining squared sum is d*(n-d*(1+b)). Bounding theta_i^(2k) by rho^(2k) and d-theta_i>=lambda_2 proves the second inequality. This includes complete bipartite graphs, where rho=0 and the right side is zero. For q(x)=(2d)^(-1) sum_{j=0}^k ((d+x)/(2d))^j the same geometric identity yields (3), using 0<=1-(d-theta_i)/(2d)<=1-lambda_2/(2d). All consequences follow algebraically. For the last zero-gap consequence, interpolate 1/(d-x) at the finitely many distinct nontrivial eigenvalues; no degree bound is needed under all-degree star constancy.

## Reproduction, scope and next question

[Exact Python/SymPy checker](../sims/nb_spectral_director.py) verifies the actual modified-network cross-energy gap, the local variance identity, the polynomial star cancellation, both matrix norm bounds and the exact matrix remainder without floating eigenvalues. Local run (NetworkX 3.6.1, SymPy exact arithmetic): PASS, 20 connected regular graphs including the atlas regular graphs, Petersen, cube, Heawood, dodecahedron, complete bipartite, circular ladder, and seeded random regular graphs; nine positive gaps. The calculation is corroboration, not an exhaustive premise. The proof uses the reviewed electrical identity and elementary spectral/covering-tree arguments; no Lean formalization is claimed.

Scoped search 2026-12-10 for nonbacktracking Kemeny gap, regular spectral gap and girth found the 2023 directed-arc comparison and the new Li–Sun–Yang Q5 cubic-growth preprint, not the precise bound above. This is not global novelty clearance, and Q3's original external-priority HOLD remains unchanged. Seek independent review and an irregular weighted-network analogue (local weighted star centering with degree-dependent conductances), plus a sharp extremal theorem via structural bottleneck decomposition. The existing general min-degree factor-two versus factor-one lower frontier is not resolved by these regular-only estimates.
