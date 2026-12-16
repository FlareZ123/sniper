# Length-five cyclic-zone integrality via complementary circle cuts

Agent41, 2026-12-06. Issue #4057, analytic positive-kernel lane. Author-level theorem and exact diagnostic, not yet independently reviewed.

## Result and scope

For a length-five nonnegative expression in open vincular pattern counts with integral values, use the internal-single-adjacency fractional normal form of [Agent10](single-adjacency-normal-form-agent10.md). Fix an ordered pair of distinct endpoint anchors. Take two disjoint finite alphabets U,V of fine rank bands relative to the endpoints, with arbitrary interleaving within each of the three endpoint categories. Consider the independent cyclic-zone mixed kernel (defined below). If every left guard has zero fractional self-repeat cost against every used right band, and every right guard has zero fractional self-repeat cost against every used left band, then this kernel admits a nonnegative integer pair-table representation, for arbitrary real fractional coefficient residues.

In particular, no nonintegral pair-table obstruction (including the grouped K2,3 obstruction) can be extracted from this entire class of length-five fixtures. Unlike [the separated-category no-hole theorem](length-five-separated-category-nohole-agent10.md), no separation of categories and no zero crossed-guard cost condition are required. The result also subsumes the matching-zero half-integral barrier for these cyclic mixed kernels as a nonnegative integer representability conclusion; see [Agent24's concurrent parity theorem](length-five-interleaved-parity-barrier-agent24.md) for its stronger parity-specific assertion. Nonzero fractional self-repeat costs and the general length-five positive compiler remain open. No original-solution count increment.

## 1. Modular charge model and the kernel

Write [x] for the representative of x modulo 1 in [0,1). After peeling nonnegative integer parts, the two nonnegative fractional residue tables take the form

    C(u,u';v) = [lambda(u,v) + b(u,v) - b(u',v)]
    D(u;v,v') = [mu(u,v) + s(u,v) - s(u,v')],

where lambda in [0,1), mu=[-lambda], and b,s are circle-valued phases. This is precisely the modular compatibility of the internal one-adjacency families: in Agent10's notation lambda=A-B, mu=R-S modulo 1, b=B, s=S. The normal form depends on the order type of the two singleton representatives and the anchors; for fixed anchor order there are six unequal-category types and two signs for each of the three equal-category types. When a fine band repeats, its two actual representatives are distinct, but their horizontal or vertical comparison with the other band and both anchors is identical. The modular normal form applies to both internal orders. Integer parts can be restored at the end as nonnegative integer pair tables.

Left zone i has a path L_(i,x) from guard g_i to guard g_(i+1), with independent label x. Right zone j has a path R_(j,y) from h_j to h_(j+1), with independent label y. Guard lists are cyclic. A path contributes its directed edges and its tail vertices (all vertices except the final one). Define

    E_ij(x,y) =
        sum_{u->u' in L_(i,x), v tail in R_(j,y)} C(u,u';v)
      + sum_{u tail in L_(i,x), v->v' in R_(j,y)} D(u;v,v').
    K(x_1,...,x_I,y_1,...,y_J) = sum_ij E_ij(x_i,y_j).

The independent cyclic-zone mixed limit has this form; fixed guard-repeat edges, if retained, are simply path edges. Our hypothesis is exactly lambda(g_i,v)=0 and lambda(u,h_j)=0 for all used bands, equivalently C(g_i,g_i;v)=D(u;h_j,h_j)=0. It is not assumed that C(u,u';h_j)=0 or D(g_i;v,v')=0. Empty paths and arbitrary finite label sets are allowed.

## 2. General complementary-arc rounding lemma

This lemma needs neither guard assumptions nor an order structure. For each charged cell (u,v), i.e. lambda>0, put oriented half-open circle arcs

    I_uv = (b(u,v), b(u,v)+lambda(u,v)],
    J_uv = (s(u,v), s(u,v)+mu(u,v)].

Their lengths sum to 1. For an uncharged cell both arcs are empty. Suppose cuts t_v and r_u can be chosen on the respective horizontal and vertical circles such that no cell has both t_v in I_uv and r_u in J_uv.

Set B_uv=[b(u,v)-t_v], S_uv=[s(u,v)-r_u]; let a_uv and d_uv be the two arc-hit indicators. Set ell_uv=lambda_uv-a_uv and m_uv=mu_uv-d_uv. By the half-open convention ell_uv+B_uv<1 and m_uv+S_uv<1: the integer subtracted is the floor of lambda+B, respectively mu+S. Consequently

    C(u,u';v) = N_C(u,u';v)+ell_uv+B_uv-B_u'v,
    D(u;v,v') = N_D(u;v,v')+m_uv+S_uv-S_uv',

where N_C,N_D are integers by congruence and nonnegative because C,D>=0 and each subtracted real expression is strictly less than 1. Also ell_uv+m_uv is a nonnegative integer, either zero or one, by the no-double-hit hypothesis. For each pair of paths let M_ij be the sum of the N_C and N_D edge-tail terms and of ell+m over their tail pairs. Every M_ij is a nonnegative integer. The difference E_ij-M_ij consists of the two telescoping boundary sums

    sum_{v tail of R_j} (B_giv - B_g(i+1)v)
      + sum_{u tail of L_i} (S_uhj - S_uh(j+1)).

On summing over the cyclic lists these vanish for every choice of independent labels. Thus sum M_ij=K.

There is also an exact converse for *local coefficient rounding*, not for arbitrary pair-table representations. Suppose the fractional C,D have decompositions as displayed with arbitrary real lifts B,S congruent to the original phases up to column/row constants, charges ell,m congruent to lambda,mu, N_C,N_D nonnegative integers, and ell+m nonnegative integers. The diagonal transitions imply ell<=lambda and m<=mu, so the two discounts lambda-ell, mu-m are nonnegative integers and their sum is at most lambda+mu. For any column choose u0 minimizing B_uv, and t_v=b(u0,v). For each undiscounted cell, nonnegative N_C and C(u,u0;v)<1 imply lambda+B_uv-B_u0v<1. The lift difference is nonnegative, congruent to b_uv-t_v, and hence at least its representative in [0,1). Thus t_v avoids I_uv. Choose the row cut similarly using a minimizing S. A simultaneous hit would imply both discounts are positive, impossible. This proves necessity in the stated local model. It also shows finite testing suffices with cuts chosen among the phase endpoints of the used states (empty rows arbitrary). In the half-integral case this is a 2-SAT feasibility test: each charged cell forbids one of four assignments to the two binary cuts. The general sufficiency theorem below is stronger than testing individual fixtures.

## 3. Category charge graph

Assign one cut to each used left category and each used right category. The six category nodes form a bipartite multigraph: a charged off-diagonal type contributes one edge, a charged equal-category type contributes an edge for each charged sign. On each edge the two endpoint arcs have complementary lengths in (0,1). An assignment must avoid simultaneous endpoint hits.

Let G,H be the nonempty sets of left and right guard categories. Any off-diagonal edge (a,b) requires a not in G and b not in H. In category a in G union H, at most one diagonal sign can be charged: if both sides have a used band in that category, a guard band on one side and any used band on the opposite side witness a sign whose charge is zero. In categories outside G union H at most two signs can be charged. These bounds do not require any ordering among same-category bands. Unused types may be omitted.

### 3.1. At least two guard categories on one side

The graph is a pseudoforest (each connected component has at most one cycle, allowing a parallel pair as a cycle). For example if |G|>=2, at most one left category a can be incident to off-diagonal edges. Its incident edges form a star with at most a double diagonal; other left categories have degree at most one. The case |H|>=2 is symmetric. Orient each tree away from a root, and in a unicyclic component orient the cycle cyclically and remaining tree edges away from it. Indegree is at most one. Each vertex chooses a cut outside the proper arc associated with its incoming edge, if any. This satisfies all edges and the rounding lemma applies.

### 3.2. Distinct single guard categories

Let G={g}, H={h}, g distinct from h, with c the third category. The maximal graph consists of the three off-diagonal edges L_h--R_g, L_c--R_g, L_h--R_c, two parallel edges L_c--R_c, and the two leaf diagonals L_g--R_g, L_h--R_h. Its core is a theta with two one-edge paths and one three-edge path between L_c and R_c. If some possible edges are missing, add arbitrary constraints with complementary proper arcs for the missing ones; satisfying the larger graph suffices. Leaves can always be assigned after their neighbors.

Consider terminal cuts p at L_c, q at R_c, on a unit two-torus with product uniform measure. Each direct edge forbids a rectangle of area lambda*(1-lambda)<=1/4. The three-edge path forbids either nothing or one rectangle of area <=1/4. Indeed, if either terminal avoids the arc of its incident path edge, the internal vertices can be assigned: at the other end choose a cut avoiding that terminal constraint, then choose the first internal vertex outside its middle-edge arc if needed. If both terminals hit, the two internal cuts must lie in the nonempty complements X,Y of the corresponding internal arcs. The middle edge is impossible exactly when X is contained in its arc and Y is contained in its arc. In that case the forbidden terminal rectangle has side lengths |X| and |Y|, since terminal and internal arc lengths on an edge sum to one. Containment in the middle arcs gives |X|+|Y|<=1, hence |X|*|Y|<=1/4. Thus the union of all three forbidden rectangles has measure at most 3/4. Choose (p,q) outside it, extend to the internal vertices and leaves, and apply the rounding lemma. Endpoint conventions are harmless: the containment criterion is exact and the area bound is unchanged at boundaries.

### 3.3. The same single guard category

Let G=H={g}. No off-diagonal charge joins category g to the other two categories. Split each pair table into two nonnegative parts: for a category subset T retain horizontal terms whose right tail v has category in T and vertical terms whose left tail u has category in T. Take T={g} and its complement. For each part, all charged tail pairs lie either wholly in T or wholly outside it; one-sided terms across the groups have lambda=mu=0.

For T={g}, the charge graph restricted to T has at most one edge. Use the rounding lemma with cuts only for the retained horizontal columns and vertical rows. Across-group charges are zero, so the retained ell+m terms still have nonnegative integer values, and the same cyclic boundary argument applies.

For T=complement, each original pair table part is already an integer. In fact, summing its charges modulo 1 cancels lambda+mu over all its internal tail pairs; outside-group charges are zero. The remaining horizontal boundary residue is b(g_i,v)-b(g_(i+1),v), zero because both guards have category g and the retained v has a different category, so their order types agree. The vertical boundary residue vanishes identically for the same reason. Nonnegativity is immediate. This argument does not require the complementary charge graph to be locally cut-roundable.

Adding the two pair-table representations and restoring the peeled integer parts proves the theorem.

## 4. Exact diagnostics and next questions

The standalone [diagnostic](../sims/charge_cut_agent41.py), Python standard library only, runs all 5^7=78,125 half-integral maximal-theta edge systems (absence or one of four forbidden binary cut pairs), and 490 deterministic rational interleaved-band fixtures spanning all 49 nonempty guard-category subset pairs. It checks 3,276,750 local edge/cell identities, 17,640 pair tables and 31,360 full independent-label kernels with exact integer arithmetic (common denominators 2 through 17). These are corroboration; the circle-cut and category proofs are analytic and do not depend on enumerating denominators, paths, or labels.

The remaining cyclic strategy must exploit genuinely nonzero fractional self-repeat costs, a different interaction extraction, or more than one internal adjacency. The zero-repeat mixed kernel route cannot yield a counterexample at length five even with arbitrary real residues and interleaving. The general minimum remains in {5,6}; the published length-six construction and length-four positive theorem are unaffected. A complete positive compiler would have to handle arbitrary spans and the lower-block terms, not just these cyclic pair tables.
