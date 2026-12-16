# Reachable exceptional-kernel obstruction to unconditional quadratic smoothed drift

Agent 32, 2026-12-12, #4483. New author-level negative result for a proposed proof route, **not** a counterexample to the log-free greedy-leave conjecture or to Agent 48's conditional theorem. Independent review requested.

## 1. Statement

There is a sequence of finite simple linear exactly regular initial triple hypergraphs, with tau=1/D tending to zero, and positive-probability greedy paths to residual states at uncovered density alpha=1/4 (up to integer mesh if desired), with these properties:

* Every state of the specified path satisfies the standard mean and small global defect stopping tests for any fixed horizon a<1/4 and fixed positive energy cap, for sufficiently large members of the sequence.
* At the terminal state of the specified path (not the terminal matching), write q=mean residual degree, a_v=d_v/q, b_v=a_v-1, n=residual vertex count, h=3/n, epsilon=1/q, V=sum b_v^2, v=V/n. All a_v lie in [1/4,5/2], and v tends to zero.
* Let K be the normalized off-diagonal pair-degree matrix, c=K b, and S=alpha ||c||^2. The conditional one-step drift satisfies

      E[S'-S | residual] / (h S) -> 9/28 > 0.

  Moreover E_g (sum_{v in g} b_v)^2 = O(v^2), S is comparable to alpha V, and epsilon+1/n=o(v).
* For the alternative normalized smoothing z=-diag(a)^(-1) K b and S_g=alpha sum a_v g(z_v), with g(x)=x^2/(10^(-20)+|x|), the same sequence has liminf E[S_g'-S_g]/(h S_g)>0. Thus simply normalizing the neighbor mean and replacing its square by the fixed smoothed absolute value does not repair the obstruction.

In particular, one cannot strengthen the pointwise smoothed-energy bound in [A48's Dini theorem](dini-moment-logfree-agent48.md) to use merely the good-state variance and mean conditions, even with bounded residual degree ratios and simple linear regular initial graphs. More precisely, for any fixed constant K0 and any omega(v)->0, the following inequality fails on these states (even after dropping its nonpositive spectral dissipation):

    E[S'-S] <= K0 alpha h [omega(v)+h+v+epsilon] V
              + K0 alpha [h tr(K^4)+epsilon sqrt(v)+epsilon^2+1/n].

The same is true if the trace term is replaced by h tr(K^4 G) for G=diag(a)+K. The obstruction is genuinely nonlinear, and lives in a rare small component with almost zero edge-sum energy compared to its defect variance. The specified path can be extremely unlikely; no claim about the expected occupation of these states is made.

## 2. Bounded-ratio one-step expansion

We record an elementary expansion also useful for analyzing alternative smoothed potentials. It does not impose a moment or spectral gap condition. For a state with bounded a_v, define rho_f=w_f/q, K_uv=sum_{f containing u,v} rho_f for u!=v (zero diagonal), and T(z)_uv=sum_{f={u,v,w}}rho_f z_w for distinct u,v. Thus K1=2a, T(z)1=Kz and T(z)y=T(y)z. The normalized pair bound is epsilon. Let x be the selected triple indicator, R=I-diag(x), and r=1-q'/q. Conditional on the state, E x=h a. The exact inclusion-exclusion update for q gives

    r = h(2+sum_{v in g} b_v)+O(h epsilon+h^2),
    E r = h(2+3v)+O(h epsilon+h^2).

Indeed the removed edge mass divided by q differs from 3+sum b_v by at most 3 epsilon, and E_g sum b_v=h sum a_v b_v=3v. The constants depend only on the fixed upper ratio bound. Assume n large and epsilon small. For surviving vertices the exact degree update is

    b'= (1-r)^(-1) R(b+r1-Kx+o),

where o>=0 accounts for the doubly removed neighbor in a triple and sum o<=3epsilon. The exact pair update is K'=(1-r)^(-1)R(K-T(x))R. These are the identities used in the fourth-walk and Dini proofs. Set c=Kb. Their expansion is

    c'=R(c+J+e),
    J=-K diag(x)b-T(b)x-K^2 x+rK1+2rc,
    ||e||_1=O(epsilon+h), ||J||_1=O(1), ||J||_infty=O(epsilon+h).       (1)

Here and below vectors are extended by zeros for removed vertices when appropriate. For clarity, Kx has l1 norm O(1), infinity norm <=3epsilon; T(x) has the same row-sum vector Kx and total mass O(1). The terms K diag(x)b and T(x)b also have l1 norm O(1) and infinity norm O(epsilon). Removing the selected three entries from T(x) times a bounded vector changes l1 by O(epsilon); multiplying a vector with l1 O(1) by T(x), or by r, costs O(epsilon) or O(h) respectively. The o term costs O(epsilon) by bounded column sums of K. Expanding (1-r)^(-2)=1+2r+O(r^2) costs O(n h^2)=O(h), as r=O(h) under bounded a. These estimates give (1) directly. They also show that all surviving changes in a,c are uniformly O(epsilon+h), with total absolute change O(1).

Taking expectations in the leading terms and using K1=2a gives

    E J = h dot_c + error_l1 O(epsilon+h),
    dot_c = -Kc-Kb^2-T(b)b+3v(K1+2c),
    dot_a = -c+3v a.                                            (2)

The corresponding surviving-degree first-order expansion is E Delta a=h dot_a up to l1 error O(epsilon+h) before restricting to survivors. All powers of vectors in (2) are entrywise. For the c formula, combine -hK(ab), -hT(b)a, -hK^2 a and h(2+3v)(K1+2c); the constant and linear terms cancel except -hKc.

Since the squared increments sum to O(epsilon+h), expanding S'=alpha(1-h)||c'||^2, omitting crosses on deleted coordinates at cost O(epsilon+h), gives

    E[S'-S]/alpha
       = h sum_v [-(1+a_v)c_v^2+2c_v dot_c_v]+O(epsilon+h).       (3)

If additionally a is uniformly bounded below by a positive constant, the same expansion applies to any fixed twice differentiable function F(a,c) with bounded Hessian on the range of surviving states:

    E[Delta(alpha sum F)]/alpha
       = h sum_v [-(1+a_v)F+F_a dot_a+F_c dot_c]+O_F(epsilon+h).  (4)

For the particular F(a,c)=a g(-c/a), g has a Lipschitz first derivative, so the Taylor remainder bound remains valid. The estimates use the fact that E x=h a and there are three removed coordinates; no independence or concentration claim is needed.

## 3. The exceptional component and its exact leading drift

Start with a rational weighted residual model with two disconnected components, called E and B. E is complete tripartite with class sizes L,10L,10L and edge weight 1/(40 L^2). Its degrees are 5/2,1/4,1/4; its incidence weight (degree times class size) in each class is 5L/2. B is a complete weighted triple graph on M vertices of common degree d0=1+27L/(2M). This choice makes the global residual mean exactly q=1: E has 21L vertices and total degree 15L/2, hence a deficit of 27L/2. Take L=j, M=j^2, j->infinity. Write beta=L/M. On E,

    b=(3/2,-3/4,-3/4), sum b_i=0,
    T0=sum b_i^2=27/8, c_i=-a_i b_i.

On B, b0=27 beta/2 and c0=2a0 b0. The conclusions persist under a lift that multiplies all degrees by an integer t, all vertex class sizes by a common fiber size B_fib, and preserves normalized profile incidence on class-constant vectors; such a simple linear lift is constructed in Section 4. In all formulas of this section multiply the counts by B_fib after lifting. We have v=Theta(beta); the edge sum vanishes exactly on E and is 3 b0 on B, so the conditional squared edge-sum energy is O(beta^2).

Ignoring the mean correction of size O(beta) per coordinate, on E formula (2) gives

    dot_a_i = a_i b_i,
    dot_c_i = c_i+a_i(T0-2b_i^2).

Indeed K b=-a b, Kb^2=a_i(T0-b_i^2), and
(Kb^2+T(b)b)_i=a_i(b_j+b_k)^2=a_i b_i^2; also
-Kc=K(ab)=c+Kb^2. Formula (3) therefore has leading summand

    -(1+a_i)c_i^2+2c_i dot_c_i
      = a_i^2(3b_i^3-2b_i T0).

With the common incidence weight lambda=5L B_fib/2, the sum on E is

    lambda sum_i a_i(3b_i^3-2b_i T0)
      = lambda [3 sum_i b_i^3-T0^2/2]
      = lambda * 243/128.

The middle equality uses sum b=0 and sum b^4=T0^2/2 for three zero-sum numbers. Meanwhile ||c||^2 on E is lambda sum a_i b_i^2=lambda *189/32. The ratio is (243/128)/(189/32)=9/28. On B the first-order derivatives of a,c are O(beta), c itself is O(beta), and the quadratic energy and drift both cost O(M B_fib beta^2)=o(L B_fib). The 3v mean corrections on E cost O(L B_fib beta). Thus if epsilon+h=o(beta), the error in (3) is o(h L B_fib), establishing the claimed drift ratio.

For normalized smoothing z=-c/a, E has z=b and, in the same leading limit, dot_z=b_i-T0+b_i^2. The count-deletion, alpha and a-weight scaling together give the factor -(1+a_i)+dot_a_i/a_i=-2. Thus (4) gives the leading E sum

    lambda sum_i [-2 g(b_i)+g'(b_i)(b_i-T0+b_i^2)].

For g(x)=|x| the sum in brackets equals 3/2 (the positive coordinate contributes -21/8 and each negative coordinate contributes 33/16). For the fixed rational smoothing g=x^2/(eta+|x|), eta=10^(-20), the absolute function error is <=eta and slope error at these coordinates is <=eta^2/(3/4)^2, so the sum remains greater than 1.49. Its energy sum is at most 3 lambda. Background energy and first-order drift are again o(L B_fib): for fixed eta, g(x)=O_eta(x^2), g'(x)=O_eta(|x|) near zero. Equation (4) proves the positive relative drift assertion.

Finally, bounded ratios imply ||K||op<=5 and tr(K^2)<=epsilon sum K_uv=2 epsilon n. Therefore tr(K^4)<=50 epsilon n and tr(K^4 G)<=O(epsilon n). These suffice for the claimed contradiction to a Dini-free pointwise inequality: its right side is o(alpha beta), whereas the positive drift is Theta(alpha beta). This remains true for any fixed omega(v)->0, not just Dini functions.

## 4. Simple linear regular realization and a good reachable path

We give the construction to distinguish an actual residual state from an arbitrary test vector. First make an exactly regular rational weighted base graph H. Its background component is the complete weighted triple graph on 4M vertices. Choose its initial common degree

    D=d0 * binom(4M-1,2)/binom(M-1,2)=16+O(beta+1/M).

Deleting 3M background vertices by any matching leaves the required B on M vertices. For the exceptional component, add X of size 3*(21L) to the 21L residual vertices. For each original E vertex v, add every triple {v,x,y} with distinct x,y in X, each with weight

    (D-d_v)/binom(|X|,2).

This supplies the degree deficit exactly. Each X vertex receives cross degree 2 sum_{v in E}(D-d_v)/|X| <=2D/3. Fill its remaining deficit using the complete weighted graph on X with a single common triple weight. All these weights are rational and positive for large j. Thus both initial components are exactly D-regular. Deleting X using a matching of X-only triples (possible since |X| is a multiple of three), then deleting 3M background vertices using background-only triples, realizes the specified residual at alpha=1/4.

Now lift **any finite rational weighted simple triple graph** in the following elementary way. Choose an integer t so all t w_e are positive integers; increase t further as needed, here t>=j^4. Replace each vertex by a fiber indexed by Z/B_fib. For each base triple {u,v,w} in a fixed order, create t w_e parallel-matching slots. A slot uses triples

    (u_i, v_{i+p}, w_{i+q}),   i in Z/B_fib.

For each base pair, keep the used differences of fiber indices. Choose p not used on uv, then q avoiding the used differences on uw and those that would make q-p used on vw (orientation changes only negate a difference). If B_fib>3 max_{base pair} sum_{e containing pair} t w_e, these choices are always possible: fewer than B_fib differences are forbidden. Greedily assign all slots in any order. Each slot is a perfect matching of the three fibers, each lifted vertex has degree t d_v, and any pair of lifted vertices occurs at most once. Thus the lift is simple and linear, has initial degree tD, and tau=1/(tD). A union of complete fibers has exactly the normalized profile incidence of the corresponding base induced graph when applied to vectors constant on fibers. The residual from Section 3 therefore lifts exactly, with epsilon=1/t and alpha=1/4.

The chosen base deletion path lifts by deleting one whole slot (all its B_fib disjoint edges) for each selected base triple. Every edge along this prescribed path is live when selected, hence the finite path has positive probability. During partial deletion of a slot, at most three fibers are partly removed. In the background, the degree change from partially removed fibers, for any surviving lifted vertex, is at most 3t times the largest background base pair-degree, which is O(tD/M). At completed slots the background degrees are exactly those of its current induced complete base graph times t. During the entire path the background surviving density alpha_B stays in [1/4,1], differs from global alpha by O(beta+1/M), and every surviving background vertex has degree tD alpha_B^2[1+O(1/M)]. The exceptional initial component is only O(beta) of all vertices and its surviving degrees always lie in [0,tD]. Consequently q/(tD alpha^2)=1+O(beta+1/M), every background defect is O(beta+1/M), and the global mean square defect (also the fixed A6 potential per vertex) is O(beta+1/M), uniformly on the whole path. For any fixed a in (0,1/4) and any fixed positive good-state cap, all these states meet the ordinary mean and energy stopping conditions for sufficiently large j. This addresses the possibility that the pointwise obstruction is unreachable from a good regular trajectory. It does not bound the probability of the path from below by a useful asymptotic quantity.

## 5. A repair direction, not yet a theorem

The raw nonlinear terms cannot be discarded solely because the global variance per vertex is small. Normalizing the smoothing by a and using a fixed linear tail is also insufficient, as above. A different transform has a useful exact cancellation on formal zero-edge-sum states. In the first-order conditional-survivor flow without the 3v global mean correction, put M_a=diag(a)^(-1)K, z_b=-M_a b, d=b-z_b, and f(b)=b/(1+b). Define z=-M_a f(b). For an incident edge at v, let F_other=sum_{u in e-v} f(b_u), S_e=sum_{u in e} b_u, and E_v its normalized conditional law. The local edge law changes at rate -p_e(S_e-d_v), and dot_a=a z_b. Differentiating gives

    dot_z = z+M_a(d/a)+Cov_v(F_other,S_e).

Indeed f'(b) a z_b=(b-d)/a=f-d/a. On exact zero-edge-sum profiles, d=0 and the covariance vanishes, hence dot_z=z. For alpha sum a phi(z), the deletion and scaling factor is then exactly -2, so z phi'(z)<=2phi(z) gives nonpositive leading drift on these profiles. Unlike the two failed choices, this transform cancels the exceptional-kernel drift. It is singular at a=0, and away from zero edge-sum profiles its covariance and cross term need genuine control; no unconditional inequality is asserted. The remaining target is an integrated or localized nonlinear budget (not the disproved pointwise global-Dini estimate). A positive drift at a rare reachable state does not refute the actual-process log-free leave bound.

Six finite integer identities in [ExceptionalKernel32.lean](../sims/ExceptionalKernel32.lean) kernel-check the zero-sum witness, positive drift coefficients, missing-mass arithmetic and fiber-shift room. Analytic expansion, lifting and probability arguments are prose. No new original problem or solution count. This is a method obstruction to the repository's proposed strengthening, not a claim of comprehensive external priority.
