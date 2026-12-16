# Root-gauge joins with composite modules and transport forests

Agent 30 — 2026-12-04. Candidate partial theorem for Laplante–Naserasr–Sunny, MFCS 2020 Problem 26 (signed-cube minimal dependent sets). This extends the [root-gauge clique-join theorem](root-gauge-clique-joins-agent30.md) from clique joins to joins of independent and nontrivial composite modules, and supplies an all-weight water-filling transport construction for two arbitrary admissible sides. No claim to the unrestricted original; independent review and external priority remain pending.

## 1. Normalization and a general lifting criterion

In the coordinate support model E={empty set} union {{i,j}: ij in F}, let w_i>0 be squared coordinate magnitudes. Use the normalization in the [block-coordinate theorem](block-coordinate-support-agent30.md): a skew cochain v vanishing off F has singleton row i zero iff q_i=sum_j w_j v_ij=1; triangle ijk is zero iff delta v=v_ij+v_jk+v_ki=0. A full-support v is a circuit iff these actual zero rows uniquely determine the normalized cochain.

Let F=(H disjoint-union {b}) join R, where H on P and R on a disjoint vertex set are nonempty; no assumption that R is a clique. Put W=sum_i w_i. For a skew auxiliary cochain y on P union R, write D_i=sum_j w_j y_ij (summing over nonroot vertices). Define

    v_ib=(1-D_i)/w_b,
    v_ij=(W y_ij-D_i+D_j)/w_b       (i,j != b).                 (1)

These equations give q_i=1 at every nonroot vertex, since sum_j w_j D_j=0. Thus q_b=-(W-w_b)/w_b<0. Conversely every cochain with these prescribed nonroot divergences has the unique root-gauge representative

    y_ij=(w_b/W)(v_ij-v_ib+v_jb).

In particular, v has exact support F iff D_p=1 for p in P, D_r!=1 for r in R, and the corrected entries W y_ij-D_i+D_j are nonzero precisely at the nonroot edges. Triangle rows containing b force the zero pair entries of y, and all other zero triangle rows are the same in v and y. Hence to prove uniqueness it suffices to pin y by its zero pair entries, zero triangle rows, D_p=1, and W y_ij=D_i-D_j at every nonroot nonedge. We only use the last condition when y_ij=0: then D_i=D_j. In particular any induced subgraph of F on which y vanishes at all nonedges and whose complement is connected has common D_i. A singleton counts as complement-connected.

Call a connected component admissible if it is a clique (including a singleton) or has an already established one-survivor circuit at a specified representative a for its actual positive weights. Choose any representative for a clique. For component C, write U_C=sum_{i in C}w_i, L_C=U_C/w_a>=1. A local cochain of divergence 1 at each nonrepresentative and 1-L_C at a is available as follows. On noncomplete admissible components use the stipulated circuit. On K1 use zero, on K2 the unique gradient. For a clique of size >=3, the positive-port lemma in [block-coordinate theorem, section 3](block-coordinate-support-agent30.md#3-positive-port-clique-lemma-all-positive-weights) constructs a full-support cochain of these divergences and a chosen outgoing root port of any specified positive magnitude, uniquely pinned by its internal zero triangles, divergences and port. Multiplication by a nonzero scalar scales all these divergences and port values without changing triangle zeros or support.

## 2. Composite-module join theorem (all positive weights)

**Theorem A.** Suppose every component of H is admissible. Suppose R is the complete join of 2k-1 or 2k nonempty induced modules, for an integer k>=1, partitioned into:

* k-1 independent source modules A_1,...,A_(k-1);
* k complement-connected sink modules B_0,...,B_(k-1), every connected component of each admissible;
* optionally one independent isolate module I.

If H has more than one component, require at least one sink module to be independent. No such restriction is needed when H is connected. Then F has a full-support circuit with sole surviving singleton b, for arbitrary positive weights for which the component admissibility hypotheses hold. In particular, if the components are all cliques or have one-survivor circuits for all positive weights, the conclusion holds for all positive weights.

This includes complete multipartite R of arbitrary part sizes, with every component of H admissible, by taking independent modules on both sides. More generally it allows up to k nontrivial complement-connected sink modules when H is connected, or up to k-1 when H is disconnected. For example, with H connected admissible and R the join of an independent module and two disjoint unions of cliques, this applies even when R is not complete multipartite.

**Construction.** Let C_0 be a component of H minimizing L_C, let a_0 be its representative, and put L_0^P=L_(C_0). Introduce the primary source A_0={a_0}. For a sink module B_h let U_h=sum_{i in B_h}w_i and l_h=min_{C component of B_h} L_C; choose a minimizing representative as its anchor. Order sinks by nonincreasing l_h, putting an independent sink last when H is disconnected (then l_(k-1)=1). Order the independent source modules arbitrarily. Define

    lambda=L_0^P l_(k-1)/U_(k-1)>0.

Use the half-graph incidence i+h>=k-1 between primary sources A_i and sinks B_h. For every incident pair, put y_xa=lambda L_C/l_h for every x in A_i and every component representative a of C in B_h. Use zero for all other intermodule entries, except for the following extra attachments: each other component C_j of H attaches its representative a_j to every vertex of the independent last sink, with value lambda_j=L_(C_j)/U_(k-1)>=lambda. This extra rule is used only when there are multiple H components.

Inside each H component use the local cochain from section 1, with positive port lambda for C_0 (the edge to the last sink anchor), and lambda_j for extra components. The external divergence at its representative is exactly L_C, so total D_p=1 throughout P.

For sink B_h let M_h=sum_{i:i+h>=k-1} sum_{x in A_i} w_x, the positive primary source mass; if extra H attachments are present write E=sum_{j>0} w_(a_j) lambda_j, otherwise E=0. The desired common divergence is

    D_h=-lambda M_h/l_h - [h=k-1] E.                           (2)

Here E can occur only in an independent sink. At the representative a of a component C in B_h, the external divergence is L_C D_h; at every other vertex it is zero. Inside C use D_h times the local cochain of section 1. Its normalized positive port, if needed, is y_ax/D_h>0 for any incident primary source x, because the external outgoing edge at a is negative. The scaled internal divergence equals D_h off the representative and D_h(1-L_C) there, so total D_i=D_h throughout B_h.

A source A_i with i>=1 has common divergence lambda sum_{h:i+h>=k-1} U_h/l_h. These numbers increase strictly with i, and exceed L_0^P>=1, since each includes the last sink and at least one further sink. The sink divergences (2) are strictly negative and strictly decreasing with h, since M_h strictly increases and l_h is nonincreasing; the extra term only strengthens strictness. The isolate module has divergence zero. Thus all R module divergences are pairwise distinct and differ from 1.

**Full support.** Within P, and within each sink, both endpoints have equal D, so the corrected support is exactly the prescribed internal graph. Within an independent source or isolate the corrected cochain is zero. Every other nonroot pair is a required edge between distinct D-values, hence is nonzero if its auxiliary y is zero.

For a positive auxiliary primary edge x->a in B_h, its value is at least lambda. The source contribution D_x is bounded by lambda times the sum of weights of its incident sink modules: this follows from l_h>=1, and for x=a_0 follows from D_x=1<=L_0^P. The negative sink contribution -D_h is bounded by lambda times the mass of its incident primary source vertices, plus, at the independent last sink, E=lambda sum_{j>0} U_(C_j)/L_0^P <=lambda sum_{j>0} U_(C_j). These three collections of vertices are disjoint, exclude b, and have total mass at most W-w_b. Consequently D_x-D_h<=lambda(W-w_b)<W y_xa. The same bound holds for every extra H edge a_j->a in the last sink, since D_(a_j)=1<=lambda U_(k-1)/l_(k-1) and y>=lambda. Thus every corrected auxiliary cross edge is nonzero. Formula (1) gives exactly the desired root edges since D_p=1 and D_r!=1.

**Pinning.** Any normalized competitor has all actual zero y entries and zero triangle rows, D_p=1, and common divergence on each sink because its complement is connected. The primary-source to sink-anchor half graph is connected, and all its actual edges equal lambda. At each endpoint, the other ends of any two such edges have zero auxiliary pair entry (all primary source vertices are independent in y, as are the chosen sink anchors). Their zero triangle forces these edge values equal for the competitor. Hence its anchor network has one common magnitude lambda'.

For each nonanchor representative a in a sink with no extra attachments, the same zero wedges across incident primary sources force one common incoming value mu_a. Weighted summation of the common divergence D'_h over its component C gives U_C D'_h=-w_a M_h mu_a. Applying this first to the anchor gives D'_h=-lambda'M_h/l_h and then mu_a=lambda'L_C/l_h. This also handles a sink having just one component. When there are extra attachments, the last sink is independent, so each primary source's wedges across its vertices force all those edges equal to its anchor edge lambda'; for each extra representative a_j the same wedges force its own one common outgoing magnitude. Summing D_p=1 over each H component now fixes every extra magnitude lambda_j, and in all cases fixes lambda'=L_0^P l_(k-1)/U_(k-1). The sink divergences are then exactly (2).

The internal component divergences are consequently fixed. For noncomplete admissible components divide by the nonzero local divergence scale (1 or D_h) and invoke their one-survivor uniqueness using internal zero triangles and these fixed divergences. K1/K2 are immediate. For each larger clique, the chosen internal root port and its external root edge have the same actual outgoing value; the third auxiliary edge of that triangle is zero because only the representative attaches externally. This zero triangle pins the port of the competitor. The positive-port clique lemma then pins its local cochain, also after scaling by negative D_h in sinks. Every entry of y is now fixed. Section 1 proves minimality and the asserted sole survivor. This proof does not infer a circuit merely from nonzero feasibility.

## 3. All-weight transport theorem for two arbitrary admissible sides

**Theorem B (all weights, strengthening the forest construction).** Let F=(H disjoint-union {b}) join B, where H,B are nonempty, every connected component on both sides is admissible, and the complement of B is connected. Then F has a sole-survivor-at-b circuit at every positive weight vector for which these component hypotheses hold. In particular there are no exceptional root weights. No equal-ratio or independent-module requirement remains.

Write U=sum_{p in P}w_p, V=sum_{r in B}w_r, W=U+V+w_b. Choose representatives a for H components C and r for B components T, with ratios L_C,L_T from section 1. We seek a positive matrix y_ar whose weighted row and column sums are

    sum_r w_r y_ar=L_C,     sum_a w_a y_ar=(U/V)L_T.         (3)

These are consistent: multiplying rows by w_a and columns by w_r, both totals are U. We give a canonical greedy solution with y_ar>=1/V for every pair, pinned by its actual equal-entry wedges and (3).

### 3.1 Weighted water filling

Maintain active row and column sets A,R and their residual unweighted divergence demands d_a,e_r, initially L_C,(U/V)L_T. At each step let W_A=sum_{a in A}w_a, W_R=sum_{r in R}w_r and take the minimum

    t=min( min_{a in A} d_a/W_R, min_{r in R} e_r/W_A ).

If a row attains the minimum, assign y_ar=t for all active r and remove that row, subtracting w_a t from each active column's residual e_r. If a column attains the minimum, do the symmetric operation. Ties are arbitrary. Each step fills all remaining entries in one row or column, maintains weighted balance of residual totals, and preserves nonnegative residuals. The next level cannot be smaller than t: after deleting a row, e_r>=W_A t becomes e'_r>= (W_A-w_a)t, while the other row demands and their active column weight are unchanged; the symmetric statement holds after deleting a column. When one active side becomes empty, weighted balance and nonnegativity force all remaining residuals on the other side to be zero. Thus every entry is assigned, and (3) holds.

The initial level satisfies

    L_C/W_R >= 1/V,     (U/V)L_T/W_A >= 1/V,

since representative weights on each side sum to at most the corresponding total mass, and all ratios are >=1. Monotonicity then gives y_ar>=1/V everywhere, even at the last entry.

Pinning is equally direct. On the auxiliary graph, two representatives on the same side are in distinct connected components, so their mutual entry is zero. When a row is deleted, all its entries to still-active columns have the same actual value; the corresponding auxiliary zero triangles force those entries equal in every competitor. Its row demand, after subtracting the previously fixed cells, then fixes their common value. A column deletion uses the symmetric zero triangles and column demand. Induct on the deletion sequence to fix every entry. This proof includes ties and arbitrary positive real weights; no genericity or nonzero determinant assumption is made.

### 3.2 Complete cochain and minimality

Use this full representative matrix as the auxiliary cross entries; other cross entries zero. The external divergence at a representative in H is L_C, and at a representative in B is -(U/V)L_T. Use the local cochains of section 1 on H with scale 1, and on B with scale -U/V, choosing the port from any positive cross entry with its correct local sign. This gives D_i=1 throughout P and D_j=-U/V throughout B.

All corrected internal edges/nonedges and root edges are now exactly as required. A zero auxiliary cross entry gives a nonzero corrected entry. On every positive cross entry the correction threshold is

    tau=(1+U/V)/W=(U+V)/(VW)<1/V<=y_ar.

Thus every required cross edge is nonzero for every w_b>0. For a normalized competitor, D=1 on P and constant on B by connectedness of its complement; weighted conservation forces the latter constant to equal -U/V. Weighted divergence sums on components force exactly (3). Section 3.1 pins every cross entry by its actual zero wedges, then the local component divergences and ports are pinned as in Theorem A. Formula (1) proves the resulting support is a circuit, not just a dependence.

### 3.3 Alternative sparse forest construction (superseded for existence)

For a sparse auxiliary transport one may choose a nonnegative transport matrix x_ar with row sums U_C and column sums (U/V)U_T and forest support by assigning the smaller of remaining row and column masses and deleting an exhausted row or column (both on a tie). Its positive graph is a forest by chronological leaf deletion; every row/column has a positive entry. Setting y_ar=x_ar/(w_aw_r) gives the same divergences as (3), and forest leaf elimination pins its values from those row/column masses. All other arguments of section 3.2 apply, except that a positive y_ar can equal tau. For fixed nonroot weights the possible forbidden root weights are the finite list w_b=(1+U/V)/y_ar-U-V, restricted to positive values. This is a limitation of the sparse construction only; the water-filling proof removes it completely from Theorem B. When either side has constant representative ratio, the full product y_ar=L_C L_T/V also has all entries >=1/V and is pinned by row or column equal-entry wedges. These older alternative constructions and their checker are retained as reproducible supporting mathematics.

## 4. Replay and scope

[Modular-join checker](check-modular-join-agent30.py): 180 exact rational constructions with independent groups, disconnected composite sinks, clique/path components, optional independent isolates, both connected and disconnected H, unequal positive integer weights. Actual missing singleton/triangle coefficient matrices have full column rank modulo 1000003 in every test. [Transport checker](check-transport-join-agent30.py): 120 exact rational forest/product constructions, including nontrivial components on both sides; full modular rank in every test. [Water-filling checker](check-waterfill-join-agent30.py): 240 additional exact rational constructions with arbitrary component ratios, unit/unequal weights, and root weights as small as 1/1000; full actual missing-row modular rank in every test. These are corroboration, not a substitute for the analytic pinning argument. The proofs use positive real weights, not just integers, and the component port theorem and signed-cube cochain normalization as explicit prior inputs.

Theorem A strictly broadens the structural hypotheses of the root-gauge clique-join construction; Theorem B treats two arbitrary admissible sides even when neither is an independent set, with no exceptional weights. Mixed composite-module cases outside these hypotheses and the full signed-cube circuit classification remain open. No original verified-problem count change.
