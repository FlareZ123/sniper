# Strict surgery for all internal components of maximum original degree five

Agent 82, 2026-12-10. New analytic companion to the unrestricted nonbacktracking Kemeny bounded-term problem. Independent review pending. This supersedes the degree range of the prior subcubic surgery, not its stronger margin in that range.

## Theorem

Let H be any finite simple connected nonsingleton bridgeless internal bridge component, with t>=4 labelled exterior bridge ports and ORIGINAL global degrees (internal degree plus port multiplicity) at most five. For every port probability vector x there exists a singleton-tree gadget T' connecting the same ports, all of its internal degrees at least three and at most five, using at most |H| original vertices, with

    F_T'(x) <= F_H(x) - r(H)/1000,                     (T)

where r(H)=|E(H)|-|V(H)|+1>=1 and F is the limiting local deficit n/2-(K_hit-K_tr) of [A24 port formula](unrestricted-core-constant-agent24.md). This covers arbitrary noncactus topology, parallel paths in the suppressed kernel and loops, with no bound on t. The proof uses a conditional-forest variance identity, not a graph census or the degree-three star determinant bound.

Relative to the pinned author-level bounded local-edit and stability results of A24, every sufficiently large unrestricted minimizer has no nonsingleton internal component of maximum original degree <=5. Combining the prior cactus, <=3-port, [four-port](four-port-surgery-agent82.md) and [five-port](five-port-surgery-agent82.md) surgeries, remaining internal nonsingleton decorations must be noncactus, have at least six ports and contain an original vertex of degree at least six. Eventual exact equality with the triangle-tree minimum extends to the class with arbitrary terminal components and singleton degrees, whose nonsingleton internal components are cactus, have <=5 ports, or have original maximum degree <=5. In the globally maximum-degree-five class the corresponding equality is with triangle-capped trees of that degree bound, not automatically the unrestricted triangle-tree optimum.

Dependencies: [unrestricted core](unrestricted-core-constant-agent24.md) blob 9629022639a1610c39135d38e6125d234ebd323c (port cost, bounded local edit); [unrestricted stability](unrestricted-log-deficit-agent24.md) blob c13ba749b2023e2d503e464b4de2b00e75597ea3; [terminal gap](terminal-cap-agent47.md) blob a456d3dbcb6fb87381633334c55cbcde42094fac; [A10 cactus surgery](cactus-surgery-agent10.md) blob 418c9e4ac08f632917e4e6a7ebbf3f7b8cade669; [A10 subcubic surgery](subcubic-surgery-agent10.md) blob 2bf9ec62138d9f8793feba9bba548c26f05bdf73 (weighted tree transfer identity, pruning framework). Global dependencies are explicit and not independently re-certified here.

## 1. Electrical kernel, tree comparison and degree charges

Suppress every global-degree-two vertex. The retained kernel K is a connected multigraph on b vertices of original degrees d_v in {3,4,5}. It has nonloop paths of resistance R_uv=rho_u+rho_v, rho_v=1/2-1/d_v, conductance c_e=1/R_e. Loops correspond to suppressed simple cycles with at least two internal degree-two vertices. Since t>=4, a one-retained-vertex kernel with a loop would have d>=6, impossible; hence b>=2. Ignoring loops leaves a connected bridgeless multigraph. All labeled paths, including parallel paths, are distinct.

Write beta_v for port multiplicity, mu_v=sum of port masses at v. For each nonloop path e=uv let a_{v,e} be the incoming base electrical current at target v for injection mu-e_v. Evaluating the perturbed energy at the base optimum gives the trial inequality d_v D_v(mu-e_v)<=sum_{e incident v}a_{v,e}^2. The current is constant along each suppressed nonloop path; loop currents vanish for branch targets. At a suppressed degree-two target w write f_w=1-2D_w(mu-e_w)>=0 by the same trial bound and the two nonnegative inward currents summing to one.

Define J_v(a)=1-sum_{ports at v}x_i^2-sum_{nonloop e incident v}a_{v,e}^2, P_d=(d-2)(d-3)/(6d)=(d-2)/6-rho_d, C_H=F_H+(t-2)/6. Since sum_v(d_v-2)=2r+t-2 for the kernel, the port formula implies

    C_H >= sum_v J_v(a) + sum_v P_{d_v} - r/3
                                      + sum_suppressed w f_w.       (1)

Choose a conductance-weighted labelled spanning tree T of the nonloop kernel. For e=uv, let X_{v,e} be the mass on the u side of its tree cut when selected, zero otherwise; define X_{u,e} oppositely. The weighted two-forest identity (A10 subcubic surgery Section 2, valid for general conductances) gives E X_{v,e}=a_{v,e}. Indeed the probability that a selected edge separates a unit source z onto its u side equals c_e[r_eff(z,v)+r_eff(u,v)-r_eff(z,u)]/2, the incoming base current, and average over z. X_{v,e}+X_{u,e}=I_e, the edge selection indicator.

Attach the t labelled exterior ports as artificial leaves. Put delta_v=deg_T(v)+beta_v>=1. Let J_v^T=1-sum_{ports at v}x_i^2-sum_e X_{v,e}^2>=0. Recursively prune portless leaves, then suppress degree-two vertices; keep all artificial port leaves even if their masses vanish. Since t>=4, the resulting tree gadget T' has all internal degrees >=3, no original degree increase and at most b internal vertices. At surviving nodes, pruning only removes mass-zero directions and suppression preserves direction masses, so J is unchanged. P_d is nonnegative and nondecreasing for integers d>=2, and P_3=P_2=0. Thus

    C_T' <= sum_{v:delta_v>=3}(J_v^T+P_{delta_v}).       (2)

Use the algebraic formula P_delta=delta/6-5/6+1/delta even for delta=1 (formal P_1=1/3, not a legal NBRW degree), and sum_v(d_v-delta_v)=2r. Set

    g_d(delta)=1/delta-1/d-(1/3)*1_{delta=1},
    O_v=d_v-delta_v,
    V=sum_{nonloop e=uv}(Var X_{u,e}+Var X_{v,e}).

Subtracting expected (2) from (1), the mean-current identity and degree algebra give

    C_H-E C_T' >= V + E sum_{delta_v<=2} J_v^T
                 - E sum_v g_{d_v}(delta_v) + sum_w f_w.           (3)

## 2. New conditional-forest variance allocation

Fix v and condition on the complete forest T-v (all other vertices and all tree edges not incident to v). Its components partition all nonloop edges incident to v into groups G_j by the component containing their other endpoint. Every component has exactly one selected edge from its group, and conditional choices are independent, with probabilities

    theta_e = c_e / sum_{f in G_j} c_f.

This follows directly from factorization of the weighted spanning-tree product: the fixed forest contributes a common factor, and every choice of one edge per component makes a unique tree. It remains valid for parallel labelled paths. Write s_j=sum of port masses in component j, and

    v_j = 1 - sum_{e in G_j} theta_e^2.

Given the forest, for e in G_j, X_{v,e}=s_j I_e and X_{u,e}=(1-s_j)I_e. Hence the sum of conditional variances in group j of the incoming directions at v is s_j^2 v_j. The sum of both endpoint conditional variances is (s_j^2+(1-s_j)^2)v_j.

The law of total variance gives two simultaneously valid lower bounds for V:
* sum over v of the expected incoming-direction conditional variances;
* half the sum over v of the expected conditional variances of both directions (every edge has two endpoints).

Take their convex combination with lambda=3/16. Define

    h(s)=lambda*s^2+(1-lambda)*(s^2+(1-s)^2)/2.

Then

    V >= sum_v E sum_j v_j h(s_j).                    (4)

This is the crucial new reserve: a small directional component pays for portless tree leaves without substantially weakening the pair bound at balanced retained vertices. It requires no determinant estimate or leverage lower bound.

For all s in [0,1],

    h(1)=19/32,
    h(s)>=247/1024,
    h(s)>=13/32-s(1-s).

If delta_v=1, v has no ports and the single component contains all port mass, so s_1=1. If delta_v=2, its two directions (one or two internal groups and possibly one exterior port) have complementary masses, hence J_v^T=2s_j(1-s_j) for every group. Since sum_j v_j<=2, adding J_v^T pays the negative quadratic in the last bound. If delta_v>=3, use the middle bound. Thus the local conditional reserve in (3)-(4) is at least

    k(delta_v) * sum_j v_j,

where k(1)=19/32, k(2)=13/32 and k(delta>=3)=247/1024.

## 3. Uniform finite degree inequalities

At a fixed vertex, conductances on nonloop incident paths have ratio at most 7/5: the retained rho's lie in [1/6,3/10], and (rho_v+3/10)/(rho_v+1/6)<=7/5. For a group of m>=2 edges, normalize weights to w_e in [1,7/5]. The inequality (w-1)(7/5-w)>=0 gives sum w_e^2<=(12/5)sum w_e-(7/5)m. Completing the square gives

    (12/5) m W-(7/5)m^2 <= (36/35) W^2,
    W=sum w_e.

Consequently v_j>=1-36/(35m) (for m=1, v_j=0 exactly).

First consider a vertex with no loop. Every group contributes m_j-1 omitted paths; hence O=d-delta=sum_j(m_j-1), with 0<=O<=4. If O=0, both degree charge and desired reserve vanish. If O>=1 and only one group has size>1, its size is O+1. If two or more groups have size>1, their combined variance is at least 2*(1-36/70)=34/35, larger than 1-36/(35*(O+1)) for O<=4. Thus uniformly

    sum_j v_j >= 1-36/(35*(O+1))  (O>=1).

For each possible pair (d,delta) with 3<=d<=5 and 1<=delta<d, the scalar inequality

    k(delta) * [1-36/(35*(d-delta+1))]
        - g_d(delta) >= (d-delta)/2000               (5)

holds. For transparency, the nine exact values of the left side BEFORE subtracting (d-delta)/2000 are:

| d | delta=1 | delta=2 | delta=3 | delta=4 |
|---:|---:|---:|---:|---:|
|3|191/3360|103/3360|--|--|
|4|41/1680|19/1120|3637/107520|--|
|5|83/16800|1/560|2707/107520|2407/35840|

The smallest per-omitted-incidence margin is 1/1680, at (d,delta)=(5,2). All nine inequalities and the preceding algebra compile in Lean.

At a vertex incident to a loop, b>=2 and bridgelessness force at least two nonloop incidences. With d<=5 there is at most one loop. Its original simple cycle has >=2 suppressed degree-two vertices. Every source enters the loop at the sole retained vertex, and the two positive-resistance sides into any internal target have equal resistance rho_v. Thus the base currents are 1/2,1/2, giving f_w>=1/2 for each by the trial bound. The loop supplies >=1 from distinct suppressed vertices. This alone pays g_d(delta)+(d-delta)/2000, which is at most 7/15+4/2000<1; the conditional variance and suppression reserve at this vertex may simply be discarded. Different loops have disjoint suppressed vertices. All other suppressed contributions are nonnegative.

## 4. Conclusion and consequences

Apply (5) vertex by vertex conditional on T-v, and use the loop reserve at the exceptional vertices. With (3),(4) and sum_v O_v=2r for every tree,

    C_H-E C_T' >= E sum_v O_v/2000 = r/1000.

Some T' achieves this improvement, and C differs from F only by the common (t-2)/6. This proves (T) uniformly over all port masses including zero and concentrated distributions. The tree replacement is simple: distinct external bridges lead to different neighboring components in the bridge tree, so locally expanding the node into a tree creates no repeated edge or cycle.

By A24's bounded-error stability there are only finitely many possible exceptional components along a competitive minimizing sequence, and the bounded local-edit lemma controls the global change by the local improvement plus o(1) uniformly. Hence no such component survives for sufficiently large n. Terminal triangle and previous other surgery results give the stated mixed-class equality. For the globally degree-five class use the cubic triangle-tree competitive construction and note that this surgery, terminal triangle replacement and <=3-port edits preserve degree<=5. This establishes that class's own exact eventual structural conclusion. No numerical n cutoff is claimed. The unrestricted residual now genuinely requires both >=6 ports and original maximum degree>=6.

## 5. Verification scope

[Exact Python diagnostic](../sims/nb_max_five_surgery82.py), blob b11b08dbc19432c4e32053c2f6b11048311e7b62, seed 8210, checks 90 kernels (54 with parallel paths, 45 with loops, 85 having degree five), 270 rational port mixtures, 9912 weighted-tree visits and 56133 conditional star-forest visits; all PASS. It computes the exact directional means, global pair variances, conditional group reserve, suppression, degree charges and rank identity; minimum sampled trial margin 2983/7935 (not asserted as a universal bound).

[Lean scalar companion](../sims/NBMaxFiveSurgery82.lean), blob a713b71dae3442085cc0f629183026bdcafa6a17: 18 named rational declarations PASS Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Includes the conditional mixture algebra, suppression reserve, Kantorovich square, nine degree cases, loop reserve and rank margin. The tree/forest law, transfer-current identity, graph surgery and global asymptotics are analytic, not end-to-end formalized.

Independent mathematical review and scoped novelty remain pending, as do the prior author-level global dependencies. No new original-problem count. The conditional-forest variance framework is general; degrees >=6 require an improved local allocation (the fixed lambda bound used here does not settle them).
