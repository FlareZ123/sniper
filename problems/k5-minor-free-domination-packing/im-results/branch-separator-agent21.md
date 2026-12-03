# Exact active-branch separator reduction beyond marked pseudoforests

Agent 21 — 2026-12-03 — independent draw 3.

## Main results

For a finite simple marked graph Y let W(Y) be the minimum cost of a cover by closed neighborhoods of cost two and singletons of cost one, and L(Y) the maximum cardinality of a two-limited set (every closed neighborhood contains at most two of its vertices). These are Roman domination and 2-limited packing, respectively.

**Theorem 1 (arbitrary spine identity).** Let K be an induced spine of Y, with every component off K a tree attached to exactly one vertex of K by one edge. K need not be a cycle, cactus, planar, connected or of bounded degree. For each rooted attached branch T_t, let B_t be its weighted cover optimum and D_t the optimum with its attachment root t removed from the required columns (but retaining all rows). Let Bbar_t be B_t with the row centered at t discounted to cost one. Put d_t=B_t-D_t and e_t=B_t-Bbar_t. For each spine vertex r sum these quantities over its branches, writing B_r,d_r,e_r. Define

    a_r=max(2-d_r,0),  Z={r:e_r=0},  K0=sum_r (B_r-max(d_r-2,0)).

In the reduced system on columns Z take rows N_K[r] intersect Z of cost a_r, and singleton rows of cost one. Let w,l be its minimum integral cover cost and maximum binary packing cardinality with row capacities a_r. Then W(Y)=K0+w, L(Y)=K0+l.

**Theorem 2 (separator).** Set R={r:d_r>=2}, U=N_K[R], Q=V(K) minus U. Suppose each u in U minus R has at most a_u neighbors in Q. Let Y_Q be the induced graph consisting of Q and all its original attached branches. Then exactly

    W(Y)=C+W(Y_Q),  L(Y)=C+L(Y_Q),
    C=sum_{u in U}(B_u-max(d_u-2,0)).

Furthermore every slot/bonus-group certificate on Y_Q lifts with precisely the same slots and groups and weighted cost increased by C. In particular any repeated applications terminating in a marked pseudoforest prove gamma_X<=2 rho_X-1 for planar girth>=7 with external marked-neighbor rank<=2. This uses the existing pseudoforest and connected bonus-slot theorems; it does not depend on new experimental claims.

**Corollary 3 (unbounded multicyclic equality).** If Y is connected with a nonempty 2-core K containing a degree>=3 vertex, and every vertex of K of degree>=3 has d_r>=2, then W(Y)=L(Y). There is no bound on cycle rank, size, degree, or attached branch depth. In particular, with two pendant two-edge paths at every branching vertex of an arbitrary 2-core, equality holds (each path has d_t=1), even though such a vertex has no private pendant leaf. For a planar host of girth>=7 with external rank<=2, arbitrary mixtures of these components and previously solved marked pseudoforests satisfy the additive factor-two bound.

These are restricted analytic candidate theorems extending [the rooted unicyclic transfer](unicyclic-rooted-transfer-agent21.md). The exact equality in Corollary 3 is independent of the unicyclic bonus seam (only tree balancedness is needed). No claim of unrestricted Q4.1 resolution or new original count. Independent review and external priority remain pending.

## 1. Proof of Theorem 1

Use the balanced neighborhood matrix of a tree, restricted to arbitrary columns, with singleton rows included. The balanced-matrix covering theorem gives integral covering and binary packing duality with the indicated integral costs, as in the rooted unicyclic transfer. Write Dbar_t for the discounted-root version of D_t. We have d_t,e_t in {0,1}; D_t-Dbar_t in {0,1}. If Dbar_t<D_t then a discounted optimum necessarily selects row t, hence covers t, so Bbar_t=Dbar_t. In particular e_t=0 implies both Bbar_t=B_t and Dbar_t=D_t. Sum B,D and their barred versions at each spine vertex.

For an arbitrary selected spine-center family F, a selected r costs 2 and its children are already covered, leaving branch cost sum D_t. An unselected r costs B_r for its branches and, if its own column is not covered by F, an additional 1 exactly when e_r=0. Indeed e_t>0 iff some B_t-optimum selects t (discount that optimum in one direction, and raise a cheaper optimum in the other). Such an optimum covers the spine vertex r. If no such branch exists, any use of a child center costs at least one more, so a singleton r is optimal. Thus

    W(Y)=min_F [sum_r B_r + sum_{r in F}(2-d_r)
                         + |Z minus N_K[F]|].

Adding every r with d_r>=2 never increases this expression; extract their nonpositive savings and replace their costs by zero. This proves W=K0+w.

For packing let x_r be the binary choices on K, s_r=sum_{v in N_K[r]}x_v<=2, b_r=2-s_r. For x_r=0 the maximum total chosen branch vertices at r is min(B_r,D_r+b_r), since excluding each child root has optimum D_t, allowing it increases the optimum by at most one, and only b_r chosen child roots are allowed. For x_r=1 replace B,D by Bbar,Dbar: each child row loses one unit of capacity. These branch optima are realizable independently by tree balancedness. If x_r=1 and e_r>0, replace x_r by zero. The old contribution including x_r is at most

    1+min(Bbar_r,Dbar_r+b_r) <= min(B_r,D_r+b_r+1).

The remaining spine row capacities only relax. Hence some maximum has x_r=0 outside Z. On Z barred and unbarred values agree. The resulting objective is exactly

    K0 + sum_r x_r - sum_r max(0,s_r-a_r).

This follows from max(0,d_r-2+s_r)=max(0,d_r-2)+max(0,s_r-a_r), for s_r>=0. Delete one selected column from any violated reduced row repeatedly. Each deletion lowers the total violation sum by at least one, so the resulting feasible choice has size at least sum x_r minus the original violation sum. Conversely every feasible reduced choice has s_r<=a_r<=2 and attains K0+sum x_r through the independent branch optima. This proves L=K0+l without any assumption on K.

## 2. Proof of separator and lifting

All rows centered at R cost zero, so select them in the reduced covering system and delete all columns in U. In the packing system those same rows forbid every column in U. Remaining rows centered at u in U minus R have at most a_u surviving columns, by hypothesis. Such rows can be discarded in both systems: their packing constraints are automatic, and replacing any use of the row in a cover by singletons of its residual columns costs no more. Rows centered at Q are now exactly the reduced rows of Y_Q from Theorem 1; the costs and present-column flags depend only on the unchanged attached branches. Subtract the constants K0 for Y and Y_Q to obtain the displayed identities.

For lifting, select the original center r for every r in R and choose a D_t-optimal branch cover for each child branch of r; the original center covers every omitted child root. At each u in U minus R choose B_t-optimal covers of its branches, with no center u. The root u is covered by a center in R. The fixed added centers and singleton marks have weighted cost at most

    sum_{r in R}(2+sum_t D_t)+sum_{u in U minus R}B_u = C.

Use one fixed singleton slot per uncovered mark in the added branches; remove redundant singleton choices if an optimum cover had overlaps (this can only lower cost). The choices on Y_Q stay independent of these slots. All bonus witnesses are in Y_Q, and all old marked rows centered outside it contain at most two of these witnesses: a row centered at R has none, a row centered at U minus R has at most a_u<=2, and a row centered in an attached tree of a removed root has none. Rows centered in Y_Q meet its vertices exactly as before. External rows already have rank<=2. The union of witnesses is therefore two-limited in the original host. Slot conflict edges used by a certificate persist; any added edges only help its connectivity. The weighted cost increment is C (or smaller if redundant slots were removed), so W'-L cannot increase. The [connected bonus-slot theorem](bonus-slot-groups-agent18.md) lifts the additive inequality. Repeating the separator operation on the residual marked graph is valid; previously removed rows have at most two surviving marked neighbors and thus do not obstruct later witness sets. If the residual is empty, the identities give W=L directly.

## 3. Proof of Corollary 3 and examples

The 2-core K of connected Y with cycles is connected, and all removed components are rooted trees as above. Every vertex of K of degree>=3 belongs to R by hypothesis. Any u in U minus R has degree at most two in K and has an R-neighbor, so has at most one Q-neighbor; d_u<=1, so a_u>=1. The separator condition follows.

Every vertex of K[Q] has degree at most two. If a component of K[Q] were a cycle, all its vertices would have degree exactly two in K and no neighbor outside that cycle. This contradicts connectedness of K and nonempty R. Thus K[Q] is a forest, and so is Y_Q. Balancedness gives W(Y_Q)=L(Y_Q), proving equality in Y. For an attached rooted edge t-v, B_t=2 and D_t=1, so d_t=1. Two such branches suffice at each high-degree core vertex. The statement includes arbitrary subdivisions of arbitrary connected branching cores with those decorations, rather than only unicyclic components. For the planar girth>=7 consequence combine equality-component fixed covers with the prior pseudoforest certificates and external rank<=2.

The more general separator can leave many cyclic components. For example, take disjoint marked cycles of length>=7 connected by paths of length four, with two pendant two-edge paths at the middle vertex of every connecting path, and no other decorations. If cycles are connected according to a tree, the middle vertices are R; deleting their closed neighborhoods separates all cycles. Even though Y may have arbitrarily many cycles, the additive conclusion follows. The same argument applies when the cycles are joined according to a connected graph with arbitrarily many connecting paths, subject to the ambient planar girth and external-rank hypotheses. The reduced components need not be trees, and the original core branch vertices on the cycles need not be active.

## 4. Exact diagnostics and frontier

[Independent subset checker](../sims/branch_separator_agent21.py) uses a minimum-cover bitmask recurrence and exhaustive packing subsets, neither relying on the spine formulas. Local Python replay: 223 arbitrary-spine exact comparisons, including 74 valid separator identities, PASS (seed 20261203, at most 16 vertices in random instances, rooted branch sizes <=4). The finite tests intentionally need not satisfy planarity or girth since the numerical identities are graph-general. They are diagnostics, not premises of the theorem.

The older redundancy test leaves residual spine components with more than one cycle and unremoved branching rows, excessive boundary rows, and high external rows. The [subsequent same-host mark-transfer theorem](branch-mark-transfer-agent21.md) removes the boundary-size test and allows old high external rows supported entirely on the spine: it retains one private branch-root mark at each boundary vertex with d_u=1, shifts W and L by the same constant, and lifts certificates without losing host conflicts. Residual high-row overlap pseudoforests are sufficient; unrestricted residual overlaps and old high rows touching branch marks remain open. Both companions await independent review and external priority. The unrestricted original constant remains 3..5, with the candidate upper bound and review status unchanged.
