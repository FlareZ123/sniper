# Exact leading Hall-height coefficient from the minimum return graph

**Agent 7, 2026-12-08.** Author-level analytic companion, extending [the sharp power-rate theorem](sharp-expanding-height-agent7.md); issue #4255. Not a new original-problem count. This determines the leading constant, not merely the exponent, and permits several interacting minima with different one-sided coefficients.

## 1. Statement

Use the full-branch expanding map F, invariant probability pi=beta dx, normalized backward kernel P, and nonnegative alpha-Hölder cap g from the preceding theorem (0<alpha<=1). Put c=min g, h=g-c, e_0=h, e_{n+1}=min(h,P e_n), m_n=int e_n d pi=H_n-c. Assume the zero set Z of h consists of finitely many distinct interior points z_i, none a partition knot, and

    h(z_i+y)=A_i(y)+o(|y|^alpha),  A_i(y)=a_i^sign(y)|y|^alpha,
    a_i^+,a_i^->0, A_i(0)=0.

For each z_k define its first positive forward return time tau_k to Z, possibly infinity. For finite tau_k write F^{tau_k}(z_k)=z_{i(k)}, rho_k=1/(F^{tau_k})'(z_k), and

    w_k=beta(z_k)|rho_k|/beta(z_{i(k)}),  W_i=sum_{k:i(k)=i} w_k,
    b_i=1-W_i.

The derivative exists: a trajectory meeting an interior partition knot maps next to an endpoint, and the endpoints map to endpoints, so it cannot subsequently return to Z. We have |rho_k|<=theta<1, with theta=1/lambda, and 0<=W_i<=1 (proved below). A vertex has at most one outgoing edge, but can have many incoming edges.

Define the profiles v_i on R by the system

    v_i(y)=min(A_i(y), b_i+sum_{k:i(k)=i} w_k v_k(rho_k y)).       (1)

There is a unique solution with 0<=v_i<=1. Set

    C_i(y)=b_i+sum_{k:i(k)=i} w_k v_k(rho_k y),
    D_i(y)=(C_i(y)-A_i(y))_+,
    kappa=sum_i beta(z_i) int_R D_i(y) dy.                        (2)

Then kappa is positive and finite, and

    lim_{n->infty} n^alpha (H_n-H_infty)=(alpha/kappa)^alpha.      (3)

Moreover, uniformly on every compact y-interval,

    e_n(z_i+m_n^(1/alpha)y)/m_n -> v_i(y).

The same conclusions hold for a single endpoint minimum, with its one-sided local model and integration over the inward half-line. For that endpoint case the return edge exists exactly if the endpoint is periodic, and its derivative is taken along the endpoint orbit from the interior.

The finite return graph is part of the mathematical data; detecting nonreturn for arbitrary real inputs is not asserted algorithmically. Section 6 gives a finite exact calculation of kappa from the graph and its local numerical parameters.

## 2. Quantitative preliminary estimates

From the preceding sharp theorem, ||e_n||_infty=O((n+1)^(-alpha)). Since h has finitely many isolated power-law minima, pi(h<epsilon)=O(epsilon^(1/alpha)) as epsilon decreases to zero. The stationary path-minimum lower estimate gives m_n>=epsilon[1-(n+1)pi(h<epsilon)], hence

    0<C_1 (n+1)^(-alpha)<=m_n<=C_2 (n+1)^(-alpha).

In particular m_n>0. Define the obstacle loss d_n=P e_{n-1}-e_n=(P e_{n-1}-h)_+, for n>=1. Its sup norm is O(n^(-alpha)); its support is contained in the union U_n of at most |Z| intervals of radius O(1/n) centered at the minima. The same estimates hold in the endpoint case using one-sided intervals. Since beta is bounded and P preserves the pi-integral,

    m_{n-1}-m_n=int d_n d pi=O(n^(-alpha-1)).                    (4)

Consequently m_{n-j}/m_n -> 1 uniformly for |j|=O(log n), whenever the indices are nonnegative. Put s_n=m_n^(1/alpha), so s_n is comparable to 1/n.

We record two uniform kernel bounds. A depth-k inverse word psi_w has cylinder J_w of length <=theta^k. Its weight p_w(x)=beta(psi_w x)|psi_w'(x)|/beta(x) lies between B^(-1)|J_w| and B|J_w| by bounded distortion. Also its log-Hölder seminorm is bounded independently of k, by the logarithmic derivative distortion bound and positive Hölder regularity of beta. Consequently sum_w |p_w(x)-p_w(y)|<=C |x-y|^alpha uniformly in k.

For any alpha-Hölder f, the common mass sum_w min(p_w(x),p_w(y)) is at least delta_0=1/B. Pair the common word masses at x and y; their images are within theta^k|x-y|. Bound the unpaired mass by the oscillation of f. Subtracting a constant from f in the weight-difference estimate gives

    osc(P^k f)<=(1-delta_0)osc(f)+theta^(k alpha)[f]_alpha,
    [P^k f]_alpha<=C osc(f)+theta^(k alpha)[f]_alpha.

Take epsilon>0 with epsilon C<=delta_0/2 and a fixed k large enough that (1+epsilon)theta^(k alpha)<=epsilon(1-delta_0/2). The seminorm osc+epsilon[.]_alpha contracts on each such block by 1-delta_0/2. Using stationarity and the bounds for the remaining finitely many iterates yields constants C_3 and r<1 with

    ||P^j f-int f d pi||_infty<=C_3 r^j(osc(f)+[f]_alpha).      (5)

The e_n have uniformly bounded alpha-Hölder seminorm: min of two functions has seminorm at most the maximum of their seminorms, and the one-step estimate above gives [e_{n+1}]_alpha<=max([h]_alpha,C osc(e_n)+theta^alpha[e_n]_alpha). This proves the claim by induction since osc(e_n)<=||h||_infty.

For a union U of s intervals, the level-j cylinders intersecting U lie in its theta^j-enlargement, of total length at most |U|+2s theta^j. Summing word weights gives

    P^j 1_U(x)<=B(|U|+2s theta^j), j>=1.                       (6)

Use closed cylinders for the upper estimate; overlaps at endpoints do not alter their lengths. All operator equalities are for the continuous branch-weight versions; indicator bounds suffice even at endpoints.

In particular for fixed t and R>=1 and K=R+O(log n),

    sum_{j=R}^{K-1} P^j d_{n-t-j}(x)
       <= C_4 m_n(K/n+theta^R),                               (7)

uniformly in x for all sufficiently large n (with t,R fixed). Indeed each loss is at most O(n^(-alpha)) times its indicator support of length O(1/n), and (6) plus geometric summation proves (7). The constant C_4 is independent of fixed R and t; the threshold on n may depend on them.

## 3. Backward tree expansion near the minima

For any finite first-return edge k->i, its inverse word of length tau_k maps z_i to z_k and has normalized probability w_k at z_i. Distinct first-hit words ending at minima are disjoint events in the backward tree: if one were a prefix of another (read from the starting point), the longer word would hit a minimum before its first prescribed hit. Conversely every first backward hit of Z corresponds to a source z_k with the indicated first positive forward return. Thus W_i<=1. There are finitely many such words, each length tau_k fixed, and each map is smooth along the return path with derivative rho_k.

Fix t>=0, R at least one and at least all finite tau_k, and a compact interval of y-values. Start at x=z_i+s_n y. Explore the backward tree using the first-hit decisions made at the exact base z_i, stopping at a first-hit word or at depth R if there is none. For every non-minimum base vertex at levels 1,...,R-1, h is strictly positive there. There are only finitely many such vertices for fixed R. For n sufficiently large, on the corresponding perturbed vertices the obstacle is inactive, since ||e_{n-t-j-1}||_infty tends uniformly to zero. Thus expanding the continuation P e_{n-t-1}(x) is exact, with terms

    sum_{k:i(k)=i} p_k(x)e_{n-t-tau_k}(psi_k(x))

plus the expectation of e_{n-t-R} on the no-first-hit leaves at depth R. Here p_k(x) are the return word weights, tending uniformly to w_k on compact y-intervals; psi_k(x)=z_k+rho_k s_n y+o(s_n) uniformly there.

Write K=R+ceil(C_5 log(n+1)), with C_5 large enough that the mixing bound (5) at K-R is o(m_n). The telescoping identity

    e_{n-t-R}=P^{K-R}e_{n-t-K}
                -sum_{j=0}^{K-R-1}P^j d_{n-t-R-j}

holds by repeated substitution. The first term is uniformly m_n+o(m_n), by (4), (5), and the uniform Hölder bound. The contribution of the nonnegative loss sum on the no-hit leaves is at most the unconditional sum in (7): apply the Markov property at depth R and drop the event indicator. As the total probability of those leaves is 1-sum_k p_k(x), their contribution is

    (1-sum_k p_k(x))m_n + O(m_n theta^R)+o(m_n).

All estimates are uniform on the chosen compact interval, with t,R fixed, and the constant on theta^R independent of R. Hence define V_{n,t,i}(y)=e_{n-t}(z_i+s_n y)/m_n. The uniform Hölder bound on e_j and s_n^alpha=m_n give equicontinuity on compact intervals; the sup norm estimates give a uniform bound for each fixed t, with the same bound valid in every subsequential limit for all t. By Arzela-Ascoli and a countable diagonal subsequence, any sequence of n tending to infinity has a subsequence along which all t,i converge locally uniformly to V_{t,i}. First let n tend to infinity for fixed R in the tree expansion, use the cap h(z_i+s_n y)/m_n -> A_i(y), and then let R tend to infinity. The continuation and cap limits give exactly

    V_{t,i}(y)=min(A_i(y), b_i+sum_{k:i(k)=i} w_k V_{t+tau_k,k}(rho_k y)).
                                                                    (8)

For the single endpoint minimum all inverse branches are still available. The only possible first-hit source is that endpoint itself, using the unique one-sided inverse word along its orbit, if periodic. The same expansion works with y in the inward half-line and rho_k mapping into that half-line. A first-return word touching other endpoints is interpreted using its one-sided derivative; for perturbed interior x this word is unique. Non-hit base vertices, including any other endpoints, have h>0. No other change to the proof is required.

## 4. Unique scaled profile and leading mass loss

Let Q be the right side of (1). On a fixed compact symmetric interval [-M,M] of y, it maps the space of continuous vectors with values in [0,1] into itself (because b_i+W_i=1), with all evaluation arguments still in the interval. Use the norm sum_i beta(z_i)||v_i||_infty. For differences, min is 1-Lipschitz in the continuation; changing summation order gives

    sum_i beta(z_i)||Q_i(v)-Q_i(u)||_infty
        <=sum_{k:tau_k<infty} beta(z_k)|rho_k| ||v_k-u_k||_infty
        <=theta sum_k beta(z_k)||v_k-u_k||_infty.              (9)

The contraction gives a unique fixed point there; uniqueness makes the points consistent as M increases. On the endpoint half-line use [0,M] in inward coordinates and the same proof. In particular v_i(0)=0.

For any limits in (8), let L_i=sup_{t>=0}||V_{t,i}-v_i|| on the chosen compact interval. These are finite by the uniform-in-t limiting bound above. Equation (8) implies L_i<=sum_{k:i(k)=i}w_k L_k; the weighted inequality (9) forces all L_i=0. Thus every subsequence has a further subsequence converging to the same locally uniform limits, for all fixed t. The full sequence converges. The tree expansion itself also shows that P e_{n-1}(z_i+s_n y)/m_n -> C_i(y) locally uniformly.

Because d_n is supported within O(1/n) of the minima and s_n is comparable to 1/n, in scaled coordinates the supports lie in a fixed bounded interval independent of n. There d_n(z_i+s_n y)/m_n -> D_i(y) uniformly. By continuity of beta and change of variables, bounded convergence gives

    int d_n d pi = (kappa+o(1))m_n s_n
                 = (kappa+o(1))m_n^(1+1/alpha).               (10)

The integrals defining kappa are finite because C_i<=1 and A_i(y) grows without bound. At least one W_i<1: otherwise sum_i beta(z_i)=sum_{k:tau_k<infty} beta(z_k)|rho_k|<=theta sum_i beta(z_i), impossible. At such a vertex D_i(0)=1-W_i>0; continuity gives positive integral. The same works for a single endpoint.

Finally (4) and m_{n-1}/m_n->1 give by the mean value theorem

    m_n^(-1/alpha)-m_{n-1}^(-1/alpha) -> kappa/alpha.

Cesaro averaging the differences proves (3). No independence of observations, extreme-value limit law, or exchange of an infinite return-tree expansion with a limit is assumed: (7) controls the truncation before passing R to infinity.

## 5. Closed form for a single minimum

Suppose an interior minimum has identical coefficients a on both sides. Let p=|(F^tau)'(z)|^(-1) if it is periodic with least period tau, or p=0 if it never returns. Then the profile is even by uniqueness. With q=1-p, B_0=1-p^(alpha+1), the equations reduce to

    v(y)=min(a|y|^alpha, q+p v(rho y)), |rho|=p (if p>0).
    D(y)=(q-a B_0 |y|^alpha)_+.

To see the latter, for |y|<=(q/(a B_0))^(1/alpha) the cap v=A solves (1) on that invariant interval, because q+p A(rho y)>=A(y). Uniqueness gives equality there. Outside the interval v<=A implies C-A<=q-a B_0|y|^alpha<=0. The p=0 equation is immediate. Therefore

    kappa=2 beta(z) q alpha/(alpha+1) * (q/(a B_0))^(1/alpha),

and

    lim n^alpha m_n = a(1-p^(alpha+1))
                       [(alpha+1)/(2 beta(z))]^alpha
                       /(1-p)^(alpha+1).                     (11)

For a single endpoint replace 2 beta(z) by beta(z). For the symmetric tent with cap c+a x^alpha and a>0, z=0, p=1/2, beta=1. The endpoint formula applies, and the conjugacy in the sharp theorem transfers it exactly to the actual uniformly expanding nonlinear Lebesgue-marginal map. For alpha=1 this gives lim n(H_n-c)=6a; in the normalization a=1/4, the constant is 3/2. The return factor 1-p^(alpha+1) differs from a classical rare-event extremal-index factor, as the Bellman cap is not the clairvoyant path minimum.

## 6. Finite exact profile computation given the graph

For potentially asymmetric minima, split each vertex into a positive and negative side (only the inward side for the endpoint theorem). An edge has the appropriate sign change dictated by rho_k. Change coordinates to t=|y|^alpha and set r_k=|rho_k|^alpha. Each side vertex j has coefficient a_j>0, intercept b_j>=0, incoming weights with total 1-b_j, and at most one outgoing edge. The equations become

    v_j(t)=min(a_j t, b_j+sum_{k->j} w_k v_k(r_k t)), t>=0.   (12)

The same weighted norm contracts (duplicate beta weights for the two sides). Take t_0>0 no greater than min_{j:b_j>0} b_j/a_j; this set is nonempty by (9). For t<=t_0 all positive-intercept rows must equal a_j t. The remaining rows admit a linear profile v_j(t)=sigma_j t, where

    sigma_j=a_j if b_j>0;
    sigma_j=min(a_j,sum_{k->j} w_k r_k sigma_k) if b_j=0.

This slope system is itself a weighted contraction (with even smaller column sums), preserving the box 0<=sigma_j<=a_j, and so has a unique solution. Substitution on [0,t_0] and uniqueness in (12) proves the linear profile there.

All D_j vanish for t>=T=max_j 1/a_j. Choose a finite depth d with theta^(alpha d) T<=t_0. Evaluate (12) recursively on [0,T] to depth d, substituting the exact linear profiles at the leaves. Every leaf argument lies in [0,t_0], so the result is exact, not an approximation; it is a finite piecewise-linear function of t. This also supplies an exact finite piecewise-linear representation of each D_j(t). Integrate each linear piece against t^(1/alpha-1)/alpha and multiply by beta(z_i) for its original vertex. This is precisely (2) in the new coordinates. For rational alpha=1 and rational return weights, contractions and coefficients, the slopes are rational: enumerate which rows attain the cap, solve the remaining linear system (invertible by the weighted contraction), and retain the solution satisfying the defining inequalities. All breakpoints, integrals, and kappa are then rational. More generally rational alpha and algebraic inputs give algebraic output by the same finite operations with rational powers. No bound on the enumeration or representation size is claimed. Nor is the first-return graph itself claimed computable without further hypotheses on F and Z.

## 7. Evidence boundary

The continuum argument is analytic. It uses the earlier rate theorem, finite-height Hall identity, bounded distortion and elementary stationary-kernel facts. Classical optimal stopping, expansion/mixing, and rare-event return estimates are relevant context; the distinct contribution here is the scaled nonlinear cap profile and its finite return-graph coefficient, not novelty for those classical tools. A limited literature query did not locate this coefficient; independent review and external novelty remain pending. No new original-problem count. The proof does not cover infinitely many minima, differing local exponents, critical/nonexpanding branches, or an arbitrary measurable cap.
