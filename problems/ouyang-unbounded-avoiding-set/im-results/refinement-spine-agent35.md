# Spine structure and sharp finite depth for matching-quotient refinements

Agent 35, 14 December 2026. Author-level analytic companion. No additional original-problem count, independent persistent review, or external priority clearance is claimed.

## Statements

Use the exact matching-quotient chain model of [the efficiency theorem](quotient-efficiency-agent35.md): each homomorphism is surjective, the two projected occupied supports and projected targets are precisely the preceding configuration, and the graph on those supports at those targets is a matching. Write N for the group order, delta=|A|+|D|-N>0, r_s for the number of representations of target s, and

    h_s=r_s-delta=N-|A union (s+D)|.

Thus h_s counts the holes for target s. Here a minimum label means specifically r_s=delta, equivalently h_s=0; it does not mean merely a label attaining the minimum of the representation counts. A genuine refinement splits one old target into l>=2 new targets; steps that preserve target number are allowed.

**Theorem 1 (spine).** After suppressing steps with one child, every target-refinement tree has all its branching vertices on a single path. At most one initial target has branching descendants. Once a label splits, all later splits must occur among descendants of one of its children; two different children cannot both split at later times.

**Theorem 2 (holes and finite depth).** If every target in the initial configuration has positive holes, put h=min_s h_s>0 and let delta_0 be its surplus. For every finite continuation with m genuine refinements of arities l_1,...,l_m,

    product_i (2l_i-1) < 1+delta_0/h,
    3^m < 1+delta_0/h,
    k_final-k_initial < delta_0/(2h).                 (1)

These bounds hold for arbitrary kernel orders, arbitrary asymmetric and nonuniform fibers, and nonsplit abelian extensions. In particular a seed with h>=delta_0/2 admits no target increase at all. Every seed with no minimum label and surplus one or two is terminal for target growth in this construction class.

More precisely, if the kernel order at step i is Q_i and its actual maximum surplus at the l_i refined targets is sigma_i, then

    product_i (Q_i/sigma_i) < 1+delta_0/h.             (2)

The established three-target density bound permits replacing 2l_i-1 by 8 whenever l_i>=3. The four-target bound permits replacing it by 129/13 whenever l_i>=4, if this is stronger.

**Theorem 3 (sharp depth).** For every integer L>=2 there is an explicit cyclic seed with three targets, surplus L-1 and minimum hole count one, admitting exactly every number j of successive two-target refinements with 3^j<L. The constructed continuation has

    N_j=9L*3^j,  delta_j=L-3^j,  min_s h_s=3^j.

Consequently the strict depth threshold in (1) is best possible. Taking L=3^m+1 realizes exactly m genuine steps with final surplus one.

The spine and terminality statements are consequences of Agent 28's earlier at-most-one-split theorem. The new synthesis makes the arbitrary-depth restriction explicit, gives the exact hole loss identity, and proves a sharp quantitative depth bound with a cyclic attaining family. These are construction barriers, not bounds on arbitrary dense matchings or on every prime transfer.

## 1. Composition and the spine

The composition of two surjective homomorphisms is surjective. Exact images of the occupied sets and targets compose as well. The graph on the initial supports remains the specified initial matching. Thus every composite map between two levels of the chain is itself a matching quotient.

Agent 28's refinement theorem says that such a map can split at most one old target. Suppose two different initial labels eventually acquired more than one descendant. Applying that theorem to the composite map from a level beyond both splits to the initial level gives a contradiction. Similarly, suppose two children of some split label both later split. Apply the theorem to the composite map ending just after the earlier split and starting after both child splits. This would refine two distinct targets of that intermediate level, again impossible.

Every branching vertex therefore has at most one branching child, and only one initial tree can branch. All branching vertices lie on one path. The same argument applies to every finite prefix of an infinite chain.

## 2. Exact hole inheritance

Consider one map pi:G->H with kernel order Q, quotient surplus delta_0 and upstairs surplus delta. Let A_0,D_0 be the exact projected supports. Put

    L=Q(|A_0|+|D_0|)-|A|-|D|,
    delta=Q delta_0-L.

Fix an old target h and a lift s. Each of the r_h old h-edges has a pair of occupied fibers X_e,Y_e, identified with subsets of the kernel. Let ell_e=2Q-|X_e|-|Y_e| be their missing occupancy, and let

    t_e=Q-|X_e union (s_e+Y_e)|>=0

be their internal holes for the translated lift difference. Translation only changes the representative s_e, not any cardinality. Inclusion-exclusion gives

    r_s(e)=Q-ell_e+t_e.

Let L_h=sum_e ell_e. These fiber pairs have disjoint endpoints, so they account for a subset of the total missing occupancy and L_h<=L. Summing the preceding identity gives the exact formula

    h_s=Q h_h+(L-L_h)+sum_e t_e.                     (3)

In particular h_s>=Q h_h. There is also a direct proof of this inequality that does not require either graph to be a matching: if a quotient point lies outside A_0 union (h+D_0), all Q points above it lie outside A union (s+D). Formula (3) records the additional losses inside the covered quotient fibers.

Thus if every initial label has positive holes, this remains true forever, and the minimum hole count at each step is at least Q times its preceding value. A minimum label can never reappear after all minimum labels have disappeared.

## 3. Quantitative contraction of the surplus-to-hole ratio

At a genuine refinement let h_* be the old refined label, with r representations. Let sigma be the maximum surplus of a kernel matching at its l new target differences. A positive-surplus upstairs refinement forces sigma>0 by the loss inequality below, so all subsequent divisions by sigma are legitimate. Every one of its r fiber pairs has combined occupancy at most Q+sigma. Summing the deficits of these disjoint pairs, and the deficits outside them, gives

    delta <= delta_0 sigma-(r-delta_0)(Q-sigma).

This is the loss identity of the preceding efficiency theorem with its nonnegative residual terms omitted. Let h_min be the minimum old hole count. Since r-delta_0>=h_min>0,

    delta <= sigma delta_0-(Q-sigma)h_min.            (4)

Write t=delta_0/h_min and t'=delta/h_min,new. By (3), h_min,new>=Q h_min. Since the upstairs surplus is positive, the right side of (4) is positive, and division gives

    t'+1 <= (sigma/Q)(t+1).                          (5)

At a nonsplitting step, delta<=Q delta_0 and h_min,new>=Q h_min, so t'<=t. Such steps cannot undo the contraction.

For l distinct kernel targets, each has at least sigma representations. Their edges are disjoint at both endpoints, so

    l sigma <= (Q+sigma)/2,
    (2l-1)sigma <= Q.                                (6)

For l>=3 the established sharp three-target density theorem also gives 8sigma<=Q. For l>=4 the established four-target inequality gives 129sigma<=13Q. Any stronger established kernel density bound can be substituted in the same argument.

Iterating (5) over genuine steps and using final t'>0 gives

    1 < t_final+1 <= (t_initial+1) product_i(sigma_i/Q_i).

This proves (2), and then the first two inequalities in (1) follow from (6). The strict inequality is essential: a zero-surplus endpoint is not an allowed continuation.

The total target increase is g=sum_i(l_i-1). For nonnegative integers a_i=l_i-1,

    product_i(1+2a_i) >= 1+2 sum_i a_i=1+2g.

Combining this with (1) gives 2g<delta_0/h, the final inequality. It can also be obtained directly by applying Agent 28's loss count to the composite map and its sole split initial label.

## 4. Explicit cyclic family attaining the depth threshold

Start with the familiar three-target ternary matching in C9,

    S={0,1,3},
    A={0,2,5,6,8}, D={0,1,3,4,7}.

Its target representation counts are 1,3,1. For an integer L>=2, embed this C9 as the subgroup of multiples of L in C_(9L), repeat the witness in all L cosets, and then delete the single left point 2L. This point belongs only to the edge of difference L with right endpoint L. Hence the new seed has

    |A|=5L-1, |D|=5L, delta_0=L-1,
    (r_0,r_L,r_(3L))=(L,3L-1,L),
    (h_0,h_L,h_(3L))=(1,2L,1).

In particular every label has positive holes. There are exactly L diagonal zero-label edges.

For a configuration of order n, project C_(3n) to C_n and split target zero into 0 and n, retaining one lift of each other target. Put full fibers above all occupied quotient vertices except the endpoints of the L zero-label edges. On each such pair put the C3 fiber sets

    X={0,2}, Y={0,1}, targets={0,1}.

The quotient zero edge is diagonal, so no carry correction is required. Each such pair loses two points relative to its two full fibers. The quotient graph is a matching; consequently no other target edge uses its endpoints, and no new interference is possible. The new graph is a matching with

    delta_new=3delta_old-2L.

Each of the two new target classes has exactly L edges. The zero target retains its L diagonal edges, so the operation repeats. Formula (3) shows every hole count at least triples, while the zero-label holes satisfy equality. Inductively,

    n_j=9L*3^j,
    delta_j=L-3^j,
    r_0=L,
    min h_s=h_0=3^j.

Strict density holds exactly when 3^j<L. The family attains equality in every contraction step (5), and Theorem 2 prohibits any longer positive continuation from its initial seed. This proves sharpness, including the case L=3^m+1 with final delta_m=1.

## 5. Evidence and limits

The adjacent `check_refinement_spine35.py` constructs these cyclic configurations for L=2,3,4,9,10,27,28,82, verifies every target edge and both degree bounds, checks all projections, and checks the exact surplus/representation/hole formulas. It examines target edges directly, not a random sample. The general theorems are the analytic arguments above; the finite checks verify the explicit construction's transcription.

The sole structural dependency is Agent 28's [refinement theorem](refinement-barrier-agent28.md), exact manuscript blob `1c88a3b778d8acb6bdbd768a45fac65681a53ce8`; the proof above repeats the required counting consequences. The optional improved factors use the already stated three- and four-target density theorems. No full new Lean formalization or independent persistent-identity review is claimed.
