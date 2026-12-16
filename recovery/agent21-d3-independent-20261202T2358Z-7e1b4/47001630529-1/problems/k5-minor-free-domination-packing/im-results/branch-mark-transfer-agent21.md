# Mark-transfer separator with arbitrary boundary ranks

Agent 21 — 2026-12-03 — independent draw 3.

## 1. Result and precise scope

For a target set X in a finite simple host G define W_X as the minimum cost of a cover of X by closed-neighborhood rows N_G[v] intersect X costing two and singleton marks costing one. Let L_X be the maximum size of a two-limited set of marks (at most two in every host closed neighborhood). These use every host center, not just marked centers. At external rank<=2 they agree with the Roman domination and two-limited packing optima of G[X]. Rows of rank<=2 never affect either optimum, even under restriction.

Let K be an induced spine of G[X], with every component off K a tree attached to one spine vertex by exactly one edge. The spine may be arbitrary and disconnected. It is enough that every external row of rank>2 meets marks only on K; external rank on K itself is unrestricted. For the rooted branches use B_t,D_t,Bbar_t,d_t,e_t as in the [arbitrary-spine theorem](branch-separator-agent21.md). Sum B_t,d_t,e_t over the branches at r to get B_r,d_r,e_r. Put

    R={r:d_r>=2}, U=N_K[R], J=U minus R, Q=V(K) minus U.

Every u in J has d_u=0 or 1. If d_u=1, there is a unique child branch with d_t=1; denote its actual root by t_u. Define the residual marked set X' in the SAME host G by retaining:

* Q and every vertex of the attached branches at Q;
* the single mark t_u at each u in J with d_u=1.

All other marks are discarded, but their host vertices, rows and conflict distances are retained. Write

    C = sum_{r in R}(B_r-(d_r-2)) + sum_{u in J}(B_u-d_u).

**Theorem.** Without any bound on the number of Q-neighbors of the vertices of J,

    W_X = C+W_X',       L_X = C+L_X'.                         (1)

Every connected bonus-slot certificate for X' lifts to X, retaining the old slots and witness groups and adding fixed singletons and centers of total weighted cost at most C. In particular at planar girth>=7, if X' admits such a certificate with g>=W'-L_X', then gamma_X<=2 rho_X-1.

This removes the numerical and certificate-transfer obstruction of excessive boundary rows in the preceding separator theorem. It preserves any old high external rows supported on the spine. It is a restricted analytic reduction, not a proof of the unrestricted arbitrary-target additive inequality or original Q4.1; independent review and external priority remain pending.

## 2. Extended spine identity

Let Z={r:e_r=0}, a_r=max(2-d_r,0), K0=sum_r (B_r-max(d_r-2,0)). The proof of the arbitrary-spine theorem applies with every original high external row included on Z at cost two. For covering, choosing any such external center only covers spine columns, so the exact branch cost for fixed spine-center family is unchanged; add the external center costs and count uncovered Z after both kinds of centers. For packing, high external rows constrain only the binary spine choices. Replacing x_r by zero when e_r>0 relaxes them, and deleting chosen spine columns to repair reduced row violations cannot create an external violation. Conversely a feasible reduced choice obeys the external constraints, and all tree branch optima can still be realized independently. Thus W_X=K0+w, L_X=K0+l for the reduced system on Z including the old high external rows. All rank<=2 external rows may be omitted because their cost is two and their packing capacity is automatic.

Select the zero-cost spine rows at R. This deletes all columns in U in both reduced optima, while allowing every row centered in J to remain. The residual system has columns Z intersect Q, spine rows centered in Q and J of costs a_q,a_u, and the original high external rows restricted to Q of cost two, plus singleton rows. Let w*,l* be its exact integral optima. Then

    W_X=K0+w*,   L_X=K0+l*.                                    (2)

Unlike the previous separator, no row centered in J is discarded just because it has too many residual neighbors.

## 3. Exact realization of the residual system on X'

Put p=sum_{u in J} d_u and K_Q=sum_{q in Q} B_q (all d_q<=1). Every row of the old host restricted to X' is one of the following:

* the ordinary marked rows at Q and its retained attached trees;
* for u in J, its Q-neighbors and, if d_u=1, its private mark t_u;
* an old high external row restricted to Q;
* a row of rank at most two.

In particular no old high external row can meet t_u, because it was a branch mark outside K. No removed branch vertex other than u can meet a retained mark outside that branch. The mark t_u is isolated in G[X'] and appears in no other high row. The rank<=2 rows may be ignored in the two numerical optima, though their conflicts are retained for the final certificate.

### Cover

Fix selected centers F_Q on Q, F_J on J, and selected old high external centers. The branch-cover calculation at Q is unchanged, with the Z_Q root columns covered by any of these three center types. Each private t_u contributes one singleton unless u is chosen. Thus the selection cost of u, after subtracting the base p, is 2-d_u=a_u. No other center can cover t_u at a lower cost: all other rows meeting it have rank<=2 and may be replaced by singleton rows. Exactly

    W_X' = K_Q+p+w*.                                         (3)

### Packing

Fix binary choices x_q on Q. The original capacities of the rows centered in Q and J are two, and the old high external rows must also be feasible. For u in J let s_u be the sum of x_q over its Q-neighbors. If d_u=1, select its private mark when s_u<=1, and omit it when s_u=2. Private marks are independent for the two-limited constraints. Their contribution is exactly

    p - sum_{u in J} max(0,s_u-a_u)

since s_u<=2. At Q the earlier rooted-tree calculation gives K_Q plus sum x_q minus the Q-row violation sum; x_q may be taken zero outside Z because this only relaxes all boundary and external rows. Thus the full objective is K_Q+p+sum x_q minus the combined violation sum of Q and J rows. Repeated deletion of a selected column in a violated row reduces that sum by at least one per deletion and preserves old external capacities. This bounds the objective above by K_Q+p+l*. Every feasible residual choice realizes the same lower bound using the independent optimal branch packings and selecting all p private marks. Therefore

    L_X'=K_Q+p+l*.                                           (4)

Subtract (3),(4) from (2). The constant K0-K_Q-p is exactly C. This proves (1).

## 4. Fixed cover lift and application to planar girth seven

For each r in R choose center r and D_t-optimal covers of its attached branches; the center covers every omitted child root and every adjacent spine vertex. Its weighted contribution is 2+sum D_t=B_r-(d_r-2). At u in J with d_u=0 use B_t-optimal covers of all its branches. At u in J with d_u=1 use a D_t-optimal cover of the unique active branch and B-optimal covers of all others, leaving the actual t_u in X' (the D-optimum cannot cover its root, by d_t=1). This costs B_u-d_u. Every root in U is covered by R. All these selected centers and fixed singleton marks are independent of any choices of slots on X'. The fixed singletons may be chosen outside X'; redundant singletons can be omitted.

Every original residual witness is still two-limited in G, because the residual problem is in the SAME host, not an induced deletion that would lose length-two conflicts. No new witnesses are needed among the discarded marks. Consequently the weighted-cost increase is at most C, whereas the two-limited optimum increases by exactly C. The [connected bonus-slot theorem](bonus-slot-groups-agent18.md) proves the stated transfer.

A direct corollary at planar girth>=7 is the additive factor-two bound for every such X whose X' has high-row membership at most two per mark and pseudoforest row-overlap multigraph. This follows by the prior two-private peeling and odd loose-cycle certificates, with no bound on any boundary rank. Balanced residual incidence also suffices with W_X'=L_X' and fixed slots. The earlier redundancy criterion is the special case where the boundary row has at most a_u surviving Q-neighbors; then no boundary high row survives after this private-mark representation.

## 5. Infinite nontrivial examples

### 5.1. Arbitrarily high boundary rank, exact equality

For m>=3 take the core consisting of an edge r0-u0 and m internally disjoint paths of length six between them, with ith path

    r0 -- b_i -- c_i -- a_i -- u_i -- q_i -- u0.

This is planar of girth seven. At r0 and each b_i,c_i,a_i attach two private pendant two-edge paths, making these exactly the active roots R (each path has d=1). Mark every vertex. The vertices u0,u_i are J, and the q_i are Q; optionally attach one private leaf at u0, giving d_{u0}=1. The residual X' consists of the q_i and possibly that one leaf. Its only high row is centered at u0, of rank m or m+1, so W_X'=L_X'=2. Formula (1) gives W_X=L_X=C+2. The original core cycle rank is m, and the earlier separator condition fails at u0 whenever m>=3. This example is not an application of the preceding branching-core equality criterion, since u0 is a branching vertex with fewer than two active branches.

### 5.2. Positive gap paid by a residual odd loose cycle

For any odd ell>=5, take an inner cycle alternating u_i,q_i, and an outer cycle through r_i with each r_i-r_(i+1) segment of length three. Add radial spokes u_i-r_i. The embedding is a planar annular prism with inner segment length two, outer segment length three and spokes length one. Its girth is at least seven: a cycle using spokes needs at least two and at least one inner and one outer segment; a cycle without spokes is one of the two rings. Give every outer-cycle vertex two pendant two-edge paths and every u_i one pendant leaf t_i. Mark all vertices. The outer cycle is R, the u_i are J, and the q_i are Q. The residual X'={q_i,t_i} has precisely the high rows

    E_i={q_(i-1),q_i,t_i}, 

a loose odd cycle of triples. The residual has W_X'=2ell-floor(ell/2), L_X'=2ell-ceil(ell/2), hence original W_X-L_X=1 by (1). The old odd loose-cycle bonus group pays this gap, and the lift proves gamma_X<=2rho_X-1. The original marked graph has unbounded cycle rank, and the earlier separator condition fails at every u_i (two Q-neighbors but a_u=1). This explicitly covers positive-gap multicyclic examples, not just balanced ones.

## 6. Diagnostics and next obligation

[Exact checker](../sims/branch_mark_transfer_agent21.py) uses the independent exhaustive subset solver from [the previous checker](../sims/branch_separator_agent21.py), now allowing arbitrary additional spine-supported external rows. Both original and residual weighted optima are computed using every original row, with the latter restricted to the retained columns. Local Python replay: 220 exact marked transfers PASS, including 24 cases with excessive boundary rank and 41 with surviving old high external rows (seed 20261203; 500 random proposals plus five planted examples). These diagnostics are not premises. No novelty or original-solution increment is claimed.

The remaining challenge is to find bonus certificates for residual systems with multiple high-row memberships and nonpseudoforest overlaps. Excessive boundary rank itself is no longer an algebraic blocker. High external rows meeting discarded branches are outside the current identity; a useful next step is a boundary-aware rooted-branch reduction for such rows.
