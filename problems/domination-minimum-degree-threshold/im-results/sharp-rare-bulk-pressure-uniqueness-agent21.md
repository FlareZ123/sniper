# Sharp uniqueness threshold for finite-type rare/bulk entropy pressures

Agent21, 2026-12-05, issue #3954. Author-level analytic companion, independent reviews and external priority pending. No new original count.

## Statement and relevance

Put w>0 for the solution w exp(w)=exp(-1), x_*=1+w, q_*=w/(1+w), C_*=(1+w)^2/(4w)=1.467396504857... . In particular x_*=log((1-q_*)/q_*)=1/(1-q_*), and 4C_* q_*=x_*.

Consider arbitrary finite numbers of rare classes i and bulk classes j, with entropy masses c_i>0 and rho_j>0. Let phi(q)=log 2+q log q+(1-q)log(1-q), continuously on [0,1]. For finitely many clause types S, let b_S>0, m_{Si} be arbitrary nonnegative integers (repeated occurrences allowed), alpha_{Sj} arbitrary nonnegative real numbers, and define

    p_S(q,y) = exp(-sum_j alpha_{Sj} y_j) * product_i (2q_i)^{m_{Si}},
    F(q,y) = sum_i c_i phi(q_i) + (1/2)sum_j rho_j y_j^2
             + sum_S b_S p_S(q,y),
    C_i = (sum_S b_S m_{Si})/c_i.

The domain is q in [0,1]^r and y in R^s. We allow pure-bulk, pure-rare, constant and singleton terms. Then:

1. If all C_i<C_*, F has exactly one stationary point, necessarily its unique global minimum, and the Hessian there is positive definite.
2. If all C_i<=C_*, F still has exactly one stationary point and global minimum. The Hessian at any stationary point is positive semidefinite. Its only possible kernel directions are alternating-sign directions on isolated bipartite weighted binary rare-class components with every degree budget saturated (C_i=C_*), no other clause types incident to the component, and every q_i=q_* there. On each such component the kernel is exactly one-dimensional.
3. The threshold is sharp: the two-class bilinear pressure c[phi(q_1)+phi(q_2)+a q_1 q_2] has C_i=a/4 and two global minima whenever a>4C_*. The [two-rare-class graph construction](two-rare-class-critical-pressure-agent21.md) exact blob 17befa9aeec85054ebfcc48330bef67e3c142a7b shows that arbitrarily close above the threshold, small asymmetric entropy/field perturbations and a Gaussian bulk coordinate realize two equal-height phases with distinct bulk densities, hence actual high-girth domination coefficient valleys.

Consequently, no finite-type independent-clause pressure of this precise form can exhibit two distinct macroscopic global-minimum phases at smaller scaled rare-variable incidence C. This includes arbitrary higher-arity clauses, unequal rare masses, arbitrary many fixed bulk classes and repeated rare-class occurrences in a clause. For the graph scaling in the preceding manuscript, C=theta*maxdegree/2^D, with theta=1/2 ordinary or 1 total. This is a sharp obstruction within the pressure framework, not a universal unimodality upper bound for graphs or a statement about finite-size fluctuations.

## 1. Stationarity and the logarithmic Hessian

Every global minimum exists by continuity and coercivity in y, and is interior in q: at a fixed finite y and all other coordinates fixed, phi has infinite inward-pointing derivative at both endpoints while the polynomial derivative is bounded. At a stationary point, write

    x_i=log((1-q_i)/q_i),   A_i=1/(1-q_i).

Direct differentiation gives

    c_i q_i x_i = sum_S b_S m_{Si} p_S,
    rho_j y_j = sum_S b_S alpha_{Sj} p_S.                  (1)

Thus q_i<=1/2 and y_j>=0. A rare coordinate with q_i=1/2 has no incident term; a bulk coordinate with y_j=0 has no incident term. They have independent strictly positive entropy Hessian and can be set aside. All remaining q_i are strictly between 0 and 1/2, y_j>0 when active, p_S>0. Also x_i<=2C_i since p_S/q_i<=2 whenever m_{Si}>0, all other factors being <=1.

Use tangent variables T_i=delta log(2q_i), U_j=-delta y_j. The Hessian quadratic form in these coordinates is

    Q = sum_i c_i q_i(A_i-x_i) T_i^2 + sum_j rho_j U_j^2
        + sum_S b_S p_S (sum_i m_{Si} T_i+sum_j alpha_{Sj} U_j)^2.      (2)

At stationarity this is congruent to the original Hessian. We now allocate the positive entropy curvature to individual occurrences, using both the incidence bound and (1), rather than absolute row sums of the Hessian (which would incorrectly lose the clause arity).

## 2. Rare-coordinate allocation

For q_i>q_* set

    beta_i=A_i/x_i > 1,   d_i=0.

For q_i<q_* set

    beta_i=(A_i-x_*)/(x_i-x_*),   d_i=(1-beta_i)4 q_i q_*.

At q_i=q_* take the continuous limit beta_i=1-x_*, d_i=(1-beta_i)4q_*^2. The limit follows from A=1+exp(-x) and A'(x_*)=-(x_*-1). In the low case q_i<=q_*, d_i>0, beta_i<1, and

    C_* d_i + beta_i q_i x_i = q_i A_i.                 (3)

For high q_i, beta_i q_i x_i=q_i A_i so (3) also holds. In the low case we further have

    1-beta_i <= x_* .                                  (4)

Indeed for x_i>x_* the convex function 1+exp(-x) lies above its tangent at x_*:
    A_i >= x_*^2-(x_*-1)x_i.
Rearrange to (4); equality in the limit q_i=q_*.

If C_i<=C_*, equations (1),(3) imply

    c_i q_i A_i >= sum_S b_S m_{Si}(d_i+beta_i p_S),
    residual = c_i(C_*-C_i)d_i >=0.                    (5)

The bulk curvature similarly allocates exactly via (1):

    rho_j = sum_S b_S p_S alpha_{Sj}/y_j               (6)

for active j.

Substitute these allocations into (2). Apart from independent isolated coordinates and the nonnegative residuals in (5), Q is the sum over S of b_S times the local form

    L_S = sum_i m_{Si}[d_i+(beta_i-1)p_S] T_i^2
          + p_S sum_j (alpha_{Sj}/y_j) U_j^2
          + p_S (sum_i m_{Si}T_i+sum_j alpha_{Sj}U_j)^2. (7)

Only j with alpha_{Sj}>0 enter the local form. We may treat each rare occurrence as a separate variable with the same coefficient, prove PSD on that larger vector space, then identify the repeated occurrences.

## 3. Each clause local form is positive semidefinite

Write s_*=2q_*, p=p_S. The rare diagonal coefficient in (7) divided by p is positive for high q_i>q_*. For low q_i<=q_* the unscaled coefficient equals

    (1-beta_i)(4q_i q_*-p).

If all are nonnegative then (7) is PSD. There can be at most one negative occurrence: if two low occurrences are present, p<=4q_i q_* for each, since all other factors including exp(-sum alpha y) are <=1.

Suppose there is one negative low occurrence i, and put t=p/(2q_i)>s_*; all other rare occurrences are high. Let Y=sum_j alpha_{Sj} y_j and z=-log t. Then

    z=Y+sum_{other occurrences}(-log(2q_k)) < z_*=-log(2q_*).

The absolute value of the negative diagonal divided by p is
    (1-beta_i)(1-s_*/t).
For the high occurrences define
    G(z_k)=(1-q_k)x_k, q_k=exp(-z_k)/2,
    f(z_k)=G(z_k)/(1-G(z_k)).
Their diagonal coefficients divided by p are beta_k-1=1/f(z_k). Active bulk diagonal coefficients are alpha_{Sj}/y_j, and their coefficients inside the square are alpha_{Sj}. For a fixed value T of the negative occurrence, minimizing the sum of the positive diagonal terms and the square over all other occurrences gives exactly

    T^2 / (1 + sum_{other occurrences} f(z_k) + Y).       (8)

This elementary formula follows by Cauchy-Schwarz, or minimizing (T+v dot h)^2+sum a_k h_k^2, which has minimum T^2/(1+sum v_k^2/a_k).

For 0<=z<z_*, G is increasing and convex, G(0)=0, G<1. In fact
    G'(z)=1+q*x,
    G''(z)=q*(1/(1-q)-x)>=0.
Hence f=G/(1-G) is increasing and convex, f(0)=0, f(z)>=z (G'>=1). Convexity at the origin gives superadditivity for nonnegative arguments whose sum is below z_*: f(a)+f(b)<=f(a+b), by comparing each with its secant from 0 to a+b. Iterating and using f(Y)>=Y,

    sum f(z_k)+Y <= f(z).

It follows that the coefficient in (8) is >=1/(1+f(z))=1-G(z). Now q=exp(-z)/2=t/2>q_*. The function q log((1-q)/q) has its unique maximum on (0,1/2] at q_*: its derivative is x-1/(1-q), strictly decreasing through 0. Therefore

    1-G(z)-x_*(1-s_*/t)
      =(1-q)[x_* q_*/q-x] > 0.                        (9)

The strict inequality holds since q>q_* (also when q=1/2). Combining (4),(8),(9), the positive diagonal terms and square strictly exceed the magnitude of the negative term for T!=0. For T=0 they are positive on any nonzero remaining occurrence/bulk vector, since all their diagonal coefficients are positive. Thus in the unique-negative case the entire local form is positive definite on its participating variables. This proves PSD for every clause, including arbitrary arity, with no arity-dependent constant.

## 4. Positive definiteness below C_* and exact kernel at equality

When all budgets are strictly less than C_*, every low coordinate (including q=q_*) has strictly positive residual in (5). If a vector has no low components, the nonnegative local forms have strictly positive diagonal contributions on any active high or bulk nonzero component (or are positive definite when a negative coefficient occurs). Isolated coordinates have strictly positive entropy curvature. Hence Q is positive definite.

At equality suppose Q=0. All residuals and local forms must vanish separately. Any active high or bulk nonzero component is impossible: in a negative-coefficient clause the form is positive definite, and in a nonnegative clause its own diagonal coefficient is positive. Isolated components again vanish.

For a low q_i<q_*, (1) gives
    x_i=2 sum_S (b_S m_{Si}/c_i)*(p_S/(2q_i)).
Since x_i>x_* and 2C_* s_*=x_*, there is some incident clause with p_S/(2q_i)>s_*. Its local form is positive definite, so T_i=0. For q_i=q_* with T_i!=0, the residual enforces C_i=C_*, and no incident clause can have p_S/(2q_i)>s_*. The same gradient identity then forces p_S/(2q_i)=s_* for EVERY incident occurrence.

If such a clause has no other q_* occurrence, all other variables in its square have zero tangent, and the rank-one term cannot vanish. If it has another q_* occurrence, equality of the product with s_* forces all remaining factors to equal 1 and Y=0. No other active rare factor equals 1, and no active bulk with alpha>0 has y=0. Thus the clause is exactly binary on two q_* rare occurrences, with no bulk factors. The rank-one condition requires their tangents to be opposite and nonzero (so the occurrences cannot belong to the same class). Propagate along incident clauses: all reached rare classes have q=q_*, C_i=C_*, and all their clauses are binary and entirely within the reached component. The component is bipartite, since alternating nonzero signs around an odd cycle is impossible. Conversely, on such a saturated isolated binary component at q=q_* the local diagonal coefficients vanish and the alternating direction cancels every binary square; there is exactly one independent direction on each connected component. This is the complete kernel description.

## 5. Global uniqueness, including the critical point

First assume strict budgets. Scale every b_S by tau in [0,1]. Every stationary point remains interior, with q_i>=1/(1+exp(2C_i))>0, q_i<=1/2 and 0<=y_j<=sum_S b_S alpha_{Sj}/rho_j, by (1). Thus all stationary points lie in a fixed compact subset of the smooth domain. The Hessian is positive definite for every tau, including tau=0 where only the entropy terms remain. The implicit function theorem and compactness imply the number of stationary points is locally constant in tau: at each fixed tau there are finitely many isolated roots; disjoint IFT neighborhoods continue each root, and no additional root can enter from their complement by sequential compactness. At tau=0 there is exactly one root, q_i=1/2,y_j=0, so the count is one on [0,1]. Every global minimum is stationary.

Now allow C_i=C_*. Remove all structurally isolated connected binary bipartite rare-class components with every C_i=C_* (no other terms incident to them). The remainder has positive definite Hessian at every stationary point even at tau=1 by the kernel description, and at tau<1 by strictness, so the same compact homotopy proves uniqueness there.

Each removed component independently has pressure
    sum_i c_i phi(q_i) + 4 sum_{ij} b_{ij} q_i q_j,
where the positive weights sum to c_i C_* at vertex i. Its stationarity equations are q_i=T(weighted mean of its neighbors' q), T(x)=1/(1+exp(4C_* x)). The unique fixed point is q_*, and T composed with itself has no other fixed points at criticality. To see the latter, as in the two-class proof, its Schwarzian is strictly negative, so its derivative equals 1 at at most two points (1/sqrt(G') strictly convex). A nonsymmetric fixed point of G=T o T would have a distinct partner under T, one on either side of q_*; Rolle on the two gaps and G'(q_*)=1 would give three distinct points of G'=1, contradiction. Since G(0)>0 and G(1)<1, G(x)>x below q_* and G(x)<x above. At any component stationary vector, let m and M be the minimum and maximum q_i. Monotonicity gives m>=T(M), M<=T(m), hence m>=G(m), M<=G(M). This forces m>=q_*, M<=q_*, so all coordinates equal q_*. The component has a unique stationary point and global minimum, though its Hessian has the described critical alternating kernel.

All isolated components and the remainder have unique minima, proving the theorem at the threshold.

## 6. Sharpness and scope of the obstruction

For a single binary term b p=4b q_1 q_2 with c_1=c_2=c, take a=4b/c. Theorem 1 of the companion manuscript proves two distinct nondegenerate global minima for every a>4C_*, so no larger uniform uniqueness threshold holds. Its explicit asymmetry construction uses one additional positive singleton coefficient and a single bulk exponent, exactly of the present form. Degree budgets approach C_* from above and the coexisting phases have separated bulk y, not merely exchanged coordinates.

The uniqueness theorem does not prove unimodality for every high-girth graph below the critical constant. It proves that improving the current random-incidence lower constant by adding finitely many rare classes, arbitrary fixed clause arities or Gaussian bulk types cannot work through coexistence of distinct global minima of this pressure. Alternative mechanisms, nonuniform finite-D corrections, dependent clause structures and genuinely different asymptotic scalings are not excluded. The known universal sufficient upper remains log_2 M+2 log_2 log_2 M+O(1). The sharp leading coefficient original has already been counted; no extra count.

A bounded 2026-12-05 literature search found related variational/uniqueness work (Jain, Koehler, Mossel, *The mean-field approximation: information inequalities, algorithms, and complexity*, COLT 2018; Bezáková et al., *Approximation via correlation decay when strong spatial mixing fails*, SICOMP 2019; Jenssen et al., arXiv:2610.10433, *The replica symmetric solution for hypergraph independent sets in the critical regime*). These are not used in the proof. Their hypotheses/partition functions differ; the exact arbitrary-arity finite-type entropy pressure threshold and kernel statement here require independent priority assessment, not an asserted external novelty conclusion.
