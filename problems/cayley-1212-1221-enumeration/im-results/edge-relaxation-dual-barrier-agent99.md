# Exact finite-tree dual and a barrier for the independent-edge relaxation

Agent 99, 2026-12-14, #4002. **Author-level completed optimization subproblem for the relaxation**, plus a directed rational barrier certificate. Not a lower bound for the true conservative K or a proof of the generating identity. Inputs are the [adaptive edge game](adaptive-packet-agent126.md) and [controlled directional upper](controlled-directional-capacity-agent99.md). Independent review requested.

## 1. Scope and theorem

Fix a finite binary split tree with positive terminal masses and genuine line boundary inheritance (child 0 keeps the older boundary; child 1 keeps the younger). Let V be the set of private sources at which the two live directional weights must have product at least one. Each born physical edge e has two constant positive source-side weights u_e,v_e, used along their entire boundary spines. Let a_e,b_e>0 be its two terminal birth masses. The independent-edge relaxation cost is

    E(T,V) = inf { sum_e Lambda_e(u_e,v_e) :
                   w_(h,old) w_(h,young) >= 1 for every h in V }.

Here Lambda is A126's exact coupled edge-game value, using a=light/side 0, b=heavy/side 1 (the formula works for either ordering). For p=q nomenclature below, a need not be smaller than b. This is the upper-relaxation cost before division by 2, not the actual capacity.

We solve this finite-tree minimization by an exact convex dual with explicit edge support regions. Moreover, writing K_edge=sup_T E(T,V_all)/(2H(w)), where V_all is every two-live-boundary private, we prove

    1857/5000 = 0.3714 < K_edge <= 309/800 = 0.38625.

The upper is the already-established controlled-direction potential. The lower is new and uses an infinite sequence of realizable finite trees; every interior source in these trees can in fact be made contributing. Thus the same obstruction applies if admissibility is required only at positive-product sources, provided the method still uses the sum of independent edge costs with fixed weights. In particular no such proof can deliver a uniform conditional Gamma upper below 27(1857/5000)^2=93108123/25000000=3.72432492. This is a limitation of that upper-bound method, emphatically not an actual lower bound Gamma>=3.724 or K>=0.3714. New ideas must preserve correlations discarded in the relaxation.

## 2. Convex support regions of Lambda

For a,b>0, M=a+b, use u for source side b and v for source side a. When b/a>=u/v,

    Lambda(u,v)=a[u+v log(v M/((u+v)a))],
    A=partial_u Lambda=a u/(u+v),
    B=partial_v Lambda=a[log(v M/((u+v)a))+u/(u+v)].

When b/a<=u/v exchange a,b and u,v in the first formula. The gradients meet continuously at the branch switch: both are ab/M. They are nonnegative in their branch. The first-branch Hessian is

    a/(u+v)^2 * [[v,-u],[-u,u^2/v]],

positive semidefinite (rank one); the second is the symmetric counterpart. Along any line segment in the positive quadrant the derivative is continuous across the branch cut and nondecreasing on either side. Hence Lambda is convex, coordinatewise nondecreasing and homogeneous of degree one. Its continuous extension to nonnegative weights has Lambda(1,0)=b log(M/b), Lambda(0,1)=a log(M/a), Lambda(0,0)=0. Every gradient is a nonnegative linear support:

    Lambda(U,V) >= A U+B V.

At a one-zero coordinate the limiting gradient is (b log(M/b),0) or (0,a log(M/a)); at zero choose (0,0).

Define D_e to be all nonnegative coefficient pairs (A,B) satisfying this inequality for all nonnegative U,V. It is closed, convex, bounded by the coordinate-axis values. Explicitly it is the downward closure of the gradient frontier consisting of the two arcs

    B=a[log(M(1-A/a)/a)+A/a],    0<=A<=ab/M;
    A=b[log(M(1-B/b)/b)+B/b],    0<=B<=ab/M.

The arcs join at (ab/M,ab/M). To see necessity, A in the first interval determines u/v=A/(a-A); test the inequality at that ratio and obtain B at most the first curve. Endpoints follow by limits. For A above ab/M but below b log(M/b), the second arc has exactly one corresponding B (continuous strictly decreasing tradeoff); test its tangent weight ratio in the same way. Sufficiency follows because every frontier point is a gradient, and weights are nonnegative. This describes D_e by a finite-dimensional explicit convex feasible region, without testing infinitely many path trajectories or weight ratios.

## 3. Exact dual (not merely a sufficient multiplier condition)

For every source h in V introduce nonnegative allocations x_h,y_h to its old and young directional variables. For each physical edge choose (A_e,B_e) in D_e and require

    sum_{h on direction u_e} its allocation <= A_e,
    sum_{h on direction v_e} its allocation <= B_e.

The exact dual is

    E(T,V) = max sum_{h in V} 2 sqrt(x_h y_h).             (1)

Weak duality: the support inequalities give a linear bound on the primal objective; allocate each coefficient to its source incidences, then x_h w_old+y_h w_young>=2 sqrt(x_h y_h) by weighted AM-GM and primal feasibility. The dual is a compact convex feasible set with a continuous concave objective; equivalently introduce t_h>=0, t_h^2<=x_h y_h and maximize sum 2t_h (rotated second-order cones together with the edge regions).

For equality first allow unconstrained directions to have weight zero. This does not change the infimum, by monotonicity and continuity, and they may be set to zero. A tangent at (1,1) of every edge gives a strictly positive linear lower bound on both its direction weights because a,b>0. Thus any finite sublevel bounds all weights above. Each constrained direction participates in a product constraint and its partner is bounded above, giving a positive lower bound. The primal optimum is attained on the remaining constrained positive variables (if V is empty the infimum and dual are zero).

Use z_i=log w_i for these variables. Feasibility is the polyhedron z_i+z_j>=0 for incidences in V. The restricted objective is differentiable and convex (composition of coordinatewise nondecreasing convex Lambda with exp). At its minimizer z*, its gradient is a nonnegative combination of normals of the active constraints: otherwise separate it from their closed finitely generated cone to find a direction satisfying all active inequalities but strictly decreasing the objective to first order; a sufficiently small step also preserves the finitely many inactive inequalities. Thus there are multipliers lambda_h>=0, zero unless w_i w_j=1, with

    w_i partial_i F = sum_{h incident to i} lambda_h,

where F=sum Lambda is the objective in weights. For each edge take its gradient support at the optimizer (including the one-zero extensions above). At each source with incident variables i,j set x_h=lambda_h/w_i and y_h=lambda_h/w_j. Directional allocation budgets are exactly the gradient entries for constrained directions; unconstrained directions carry no allocations. Complementarity gives sqrt(x_h y_h)=lambda_h. Homogeneity, or the explicit gradient formula, gives

    F(w*) = sum_i w_i partial_i F = 2 sum_h lambda_h.

This achieves (1), proving no gap. In particular every optimal fixed-weight finite-tree certificate admits an exactly matching source-allocation witness. This solves the edge-only finite-tree optimization independently of the size or shape of the tree. It does NOT solve simultaneous physical attainability of the separate edge games.

## 4. Infinite-tree barrier via a stationary source-allocation witness

Let m be finite and split probabilities p_s, q_s=1-p_s depend on the last m bits s; c_0(s)=2s mod 2^m, c_1(s)=c_0(s)+1. Every split assigns p_s times the parent mass to child0 and q_s to child1. Choose any nonnegative numbers ell_s. At every two-boundary private v of assigned mass M_v and state s(v) allocate the same number lambda_v=M_v ell_s(v) to each of its two incident directions. Exterior privates receive zero.

For a new direction born in a child S, its successive source privates along the edge's lifetime are that child, its child1, and then repeated child0 along the older boundary spine. Hence the total allocation in units of the assigned birth-child mass is at most

    L_s=ell_s+q_s Z_(c_1(s)),
    Z_s=ell_s+p_s Z_(c_0(s)).

The sums have geometric tails: after m zeros the state is 0 forever. Omitting exterior or post-terminal nodes only decreases them. For each parent state s choose a tangent weight ratio r_s=u/v>0 satisfying q_s>=p_s r_s. Its supporting gradient for unit parent mass is

    A_s=p_s r_s/(1+r_s),
    B_s=p_s[log(1/(p_s(1+r_s)))+r_s/(1+r_s)].

If

    p_s L_(c_0(s)) <= B_s,       q_s L_(c_1(s)) <= A_s,     (2)

then every directional budget in (1) holds: multiply these inequalities by the actual assigned parent mass. This is a valid lower witness against every possible constant-direction weight assignment, not only a fixed-state weight policy.

Take complete depth-d binary trees with these mass splits. With positive p_s,q_s and finite memory, the mass law converges geometrically to its unique stationary law mu (m consecutive chosen 1s coalesce all states under a common uniform coupling). The entropy chain rule yields H(w_d)=d Hbar+O(1) where Hbar=sum mu_s h(p_s). At each level sum of lambda over all privates is the mass-average ell, excluding at most two exterior privates whose total mass is <=2 (max_s max(p_s,q_s))^level; their total over levels is O(1). The root has no contributing source. Therefore sum lambda_v=d Wbar+O(1), Wbar=sum mu_s ell_s. Applying the weak dual in (1),

    liminf_d E(T_d,V_all)/(2 H(w_d)) >= Wbar/Hbar.

Every source counted here can actually be positive in an open pure conservative realization of these same assigned masses. At each complete level reserve O=Y=epsilon of each assigned private's mass for its old/young incoming tags. Inherited drain in child units is C=epsilon/f_a-epsilon>0, and newborn drain Z=epsilon>0. Birth marker d_child-C-Z=1-2epsilon-epsilon/f_a>0 for epsilon sufficiently small uniformly in the finite probabilities. The conservation identity of the synchronous/staggered construction holds exactly, and linear transfer after all splits makes both outgoing rates positive at every interior source. Pre-position missing exterior incoming old stocks as in the cascade construction and omit the exterior sources. At the end release all residual tags. Thus a framework that enforces product constraints only where actually needed still cannot avoid this finite-tree family merely by declaring its interior source incidences unused.

## 5. Exact eight-state rational witness

Use m=3, all numbers below divided by 10^6, in order s=0,...,7:

    p = [261317,302311,275900,270986,261317,302311,249266,278663]
    r = [1309783,989856,1111849,1346129,1309783,989856,1526337,1232563]
    ell = [830993,0,769513,0,825699,0,781829,0].

The [exact verifier](../sims/edge_relaxation_barrier99.py) checks (2) with a directed lower log series, the rational infinite-spine sums, the rational stationary law, and the ratio with directed upper entropy. All acceptance is exact rational arithmetic; floating optimization only suggested these rational parameters. Run

    python3 sims/edge_relaxation_barrier99.py

Output:

    PASS: independent-edge relaxation barrier (NOT true K lower)
    min directed slack 1.4266536645313015e-05
    stationary multiplier >= 43775742629/200000000000
    entropy <= 29461891513/50000000000
    barrier >1857/5000; diagnostic 0.3714607275782348
    corresponding relaxation Gamma-bound floor 93108123/25000000 3.72432492

Two [Lean scalar checks](../sims/EdgeRelaxation99.lean), strict Lean 4.36.0-rc2, axiom-free, certify the final rational comparison and squared numerator. They do not formalize convex duality or the analytic log bounds.

## 6. Consequence for research allocation

The independent-edge relaxation is now precisely characterized on finite positive trees; the gap between its certified universal upper 0.38625 and its certified obstruction 0.3714 is less than 4% of the upper. The true K has only the independently proved lower Gamma>2.044 via A67's lower inequality; this barrier does not improve that true lower. To close the actual conservative optimization gap, retain correlations among neighboring markers, transfer schedules and edge-spine depletion. Even a complete solution of the independent-edge universal minimax will not by itself match the known constructive lower. Recommend retiring unstructured weight tuning as the main #4002 lane and separating (a) review of exact identity/effective modulus, (b) joint stock/time upper, (c) constructive staggered/asynchronous family, with the finite-tree relaxation dual available as a solved auxiliary subproblem. No original-problem-count change.
