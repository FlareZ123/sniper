# Exact heterogeneous near-equiareal simplex crossover: Gaussian variational limit

Agent 7, 2026-12-07, directed issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Extends the [homogeneous exact Gaussian crossover](gaussian-simplex-crossover-agent7.md), frozen blob 2846260fd500c12ea11da07b159aeca76b86853d, and the earlier [heterogeneous uniform-order result](heterogeneous-tensor-agent7.md), blob 90f1abbc5482982aee1a0c1dcf836bde3f49ba18. The theorem below treats arbitrary factor-to-factor directions and strengths, without exchangeability or a separable-test restriction. Its new ingredient is weighted nonexchangeable marginal rigidity.

## 1. Statement

Consider a triangular array of orthogonal products of barycentric simplices Delta_i, dimensions n_i=d_i-1 in a fixed finite set of positive integers, reference probability mu_i uniform, normalized facet probabilities mu_if. Let nu_i=sum_f a_if mu_if, a_if>0, with beta_i=sum_f a_if uniformly bounded above and below by positive constants. Let Gamma_i be the optimum log-convex boundary ratio, and alpha the optimum jointly convex ordinary boundary ratio of the product. All boundary ratios use volume-normalized surface measures; consequently alpha=1/Lambda for geometric products.

Assume the normalized facet profiles approach the equal profile uniformly. In the sum-zero barycentric gauge the unique log optimizers are exp(s_i dot x), by the uniform small-profile neighborhoods of the [multigroup stress theorem](multigroup-simplex-stress-agent7.md) (blob b4926d4ab80168b303f0c22fbc640f3aeca57f3a). Put q_i=||s_i||, v_i=1/[d_i(d_i+1)], phi_i=s_i dot (x_i-bar x_i), bar x_i=(1/d_i,...,1/d_i). In particular q_max=max_i q_i tends to zero.

Partition all factors in each row into a fixed finite number k of classes G_j. Assume positive fixed kappa_j exist such that

    |Gamma_i/n_i-kappa_j| <= C q_i  for i in G_j,                 (1)

with C uniform (including equality if q_i=0). This includes grouping by dimension and fixed beta_i, since Gamma_i=beta_i+O(q_i^2), and also arbitrary dimensions with exactly common Gamma_i/n_i. Assume

    t_(j,m)^2=sum_(i in G_j) v_i q_i^2 -> t_j^2 < infinity.       (2)

The label m denotes the row, not necessarily its number of factors. Delete zero-limit-variance classes from the vector t and matrix K=diag(kappa_j); if all variances tend to zero the limiting deficit is zero.

**Theorem.** With X standard normal on R^k (after deleting zero-variance classes), define

    A_K(t)=tr K - inf { E[(X-t)^T K(X-t) h(X)]/E h(X):
                       h:R^k -> [0,infty) finite convex,
                       0<E h(X)<infty }.                         (3)

An infinite numerator is allowed and cannot improve the infimum. Then

    sum_i Gamma_i - alpha -> A_K(t).                            (4)

The infimum in (3) is attained. For every asymptotically minimizing sequence after coordinate marginalization caps, each subsequential limiting aggregate law of the standardized variables X_(j,m)=sum_(i in G_j) phi_i/t_(j,m) is a minimizing Gaussian-relative convex law. No assertion that arbitrary multivariate convex functions are positive hinge mixtures is needed.

In particular, when all kappa_j equal kappa,

    A_K(t)=kappa Psi(||t||),                                     (5)

with exactly the scalar crossover Psi and unique normalized optimal hinge law in the previous homogeneous theorem. When t is supported in one eigenspace of K of eigenvalue kappa, the same formula holds (even if other classes are retained with t_j=0 in an abstract Gaussian problem). Thus common-curvature arrays have an exact one-parameter crossover depending on sum_i v_i q_i^2, regardless of heterogeneous dimensions, tilt directions or strength ratios.

For general K the new result is an exact fixed-dimensional convex variational characterization, not an asserted elementary formula. In particular

    max_(||u||=1) { -t^T Kt + (u^T K u)
       [ (u^T Kt/u^T K u)^2 + Psi(|u^T Kt|/(u^T K u)) ] }
        <= A_K(t) <= sum_j kappa_j Psi(|t_j|).                    (6)

The lower bound optimizes a single ridge hinge; the upper bound follows from coordinate slicing. These may leave a genuine multidimensional optimization.

## 2. Capped near-minimizers and nonexchangeable weighted rigidity

Choose smooth nonnegative jointly convex F on the product, normalized by product-mu integral one and with B(F)<=alpha+o(1), where B(F) is the sum of single-factor boundary integrals. Such tests are obtained by inward contraction and smooth approximation. The product exponential gives alpha<=sum Gamma_i. Let B_i(F) be the i-th boundary integral. If B_i(F)>beta_i, replace F by its mu_i marginal (as a function constant in x_i). This preserves nonnegativity, smoothness, joint convexity, normalization, and every B_l for l!=i by Fubini, and resets B_i=beta_i. Repeating over the finite row preserves earlier caps. Hence we may require every B_i<=beta_i while remaining within o(1) of alpha. The two-sided measure comparison nu_i/beta_i=(1+O(q_i))nu_(0,i), where nu_(0,i) is uniform mixture of facets, and the exact flat stress give for every i

    1 <= int F dnu_(0,i) dmu_(others) <= 1+O(q_max).              (7)

These flat face ratios are also inherited by every fixed-coordinate marginal containing i.

**Uniform affine compactness.** For each fixed r, every r-distinct-coordinate marginal of F is at L1 distance o_r(1) from a normalized nonnegative affine function on the corresponding product, uniformly in the chosen coordinates. Proof: otherwise take a violating subsequence, relabel the chosen r coordinates and pass to fixed dimensions (finitely many choices). The normalized nonnegative convex densities are locally uniformly bounded and equicontinuous on compact interior sets by the standard elementary convex integral estimate. Uniform mass tightness away from the boundary follows from (7): for each barycentric coordinate x_if, write x_i=t e_f+(1-t)y with y uniform on that facet and t of density n_i(1-t)^(n_i-1). The averaged marginal g(t) is convex, its g(0) bounded by d_i times (7), its g(1/2) bounded from its integral, hence g uniformly bounded on [0,1/2] and mass of x_if<epsilon is O(epsilon). Union bound over r factors. Extract a locally uniform and L1 limit, normalized and convex. The exact flat stress identity and (7) imply that on every compact interior subset the trace of each coordinate Hessian block of the limit vanishes in distributions, because the flat stress is positive definite there and the block Hessian is PSD. The full PSD Hessian is therefore zero (mollify inside the domain, use the vanishing diagonal entries and PSD two-by-two minors). The limit is affine and nonnegative. This contradicts the purported positive distance.

Every such affine density is

    A(x)=1+sum_(l=1)^r b_l dot (x_l-bar x_l),   sum_f b_lf=0.

Since each centered simplex contains an Euclidean ball of a common radius r_0>0 in its tangent hyperplane, nonnegativity on the product gives sum_l ||b_l||<=1/r_0 (minimize each affine summand separately). Also the L1 norm of each centered affine summand is bounded by a fixed constant times ||b_l||. Hence the sum of the one-coordinate marginal L1 deviations of A from the corresponding uniform densities is <=C_0, independent of r. The sum of its pair-marginal deviations over ordered distinct pairs is <=2(r-1)C_0.

Let p_i be arbitrary deterministic nonnegative row weights summing to one, with max_i p_i->0. Draw r coordinate labels iid with law p. The collision probability is <=r(r-1)max p_i/2. For distinct labels use uniform affine compactness and contraction of L1 under marginalization; for collision events use the trivial deviation bound 2. Averaging the sum of single-coordinate deviations and the sum of ordered-pair deviations, first taking row limits for fixed r and then r->infty, gives

    sum_i p_i ||f_i-1||_1 ->0,
    sum_(i!=l) p_i p_l ||f_(i,l)-1||_1 ->0.                     (8)

Here f_i and f_(i,l) are the true marginals of F. The pair weights are the iid pair law; the small diagonal mass is handled separately. It follows that for ANY row-dependent uniformly bounded measurable single-coordinate functions a_i,

    sum_i p_i [a_i(x_i)-E_(mu_i) a_i] ->0 in L2(F product mu).   (9)

Indeed expand the square and compare off-diagonal expectations with their zero values under independent uniform coordinates by (8); the diagonal contributes O(max p_i). This is the weighted rigidity needed below. It is not a claim that every individual marginal becomes uniform; an affine tilt on a single exceptional coordinate can persist.

## 3. Exact stress and finite-dimensional objective lower bound

Set T_i to be the exact normalized smooth PSD stress from the multigroup theorem. In barycentric charts it satisfies

    int f d(nu_i-Gamma_i mu_i)
      = int [S_i:Hess f -2 S_i grad(phi_i) dot grad f
                    +(grad phi_i)^T S_i grad phi_i f] dmu_i,      (10)

where S_i=Gamma_i T_i. The pair representation ensures all relevant vector fields are tangent to each facet, including their derivatives along themselves. Uniform C^2 convergence of T_i to T_(0,i)=(diag x_i-x_i x_i^T)/(n_i d_i) and the relative PSD margin hold with errors O(q_i) (see the homogeneous theorem and multigroup construction). Hypothesis (1) ensures the following estimates.

Write xi_i=grad phi_i (constant in the chart), u_i=S_i xi_i, w_i=xi_i^T S_i xi_i, d_i^*=div u_i, b_i=(Du_i)u_i, l_i=u_i dot grad w_i, c_i=u_i dot grad d_i^*+div b_i, j_i=b_i dot grad w_i+u_i dot grad l_i. On factor i in class j,

    d_i^*=-kappa_j phi_i+O(q_i^2),    E_mu d_i^*=0,
    E_mu w_i=kappa_j v_i q_i^2+O(q_i^3),
    E_mu c_i=-kappa_j^2 v_i q_i^2+O(q_i^3),
    0<=w_i<=Cq_i^2,  |c_i|<=Cq_i^2,
    |l_i|<=Cq_i^3,   |j_i|<=Cq_i^4.                            (11)

The divergence identity is the flat column divergence; the mean c_i uses zero flux of b_i and u_i dot grad(-kappa_j phi_i)=-kappa_j w_i at the flat field. All constants uniform because dimensions bounded and S_i near its fixed flat reference. The correction d_i^*+kappa_j phi_i has exact zero uniform mean.

In class j put Z_j=sum phi_i, U_j the disjoint-block vector of u_i, W_j=sum w_i, D_j=sum d_i^*, L_j=sum l_i, C_j=sum c_i, J_j=sum j_i. In classes with t_j>0, the weighted LLN (9) with weights q_i^2/sum_(G_j) q_i^2 gives, under P_m=F product mu,

    W_j -> kappa_j t_j^2, C_j -> -kappa_j^2 t_j^2,
    D_j+kappa_j Z_j ->0                                     (12)

in probability. The last difference is also pointwise bounded, and L_j,J_j converge uniformly to zero by (11). The variables W_j,C_j are uniformly bounded. For H_j=W_j+delta, delta>0 fixed, PSD Cauchy-Schwarz in each class gives diag(S_i) >= U_j U_j^T/H_j, extended by zero to other classes. Their sum is bounded by the full block stress, so the Hessian term in (10) can be lowered by their sum. Twice integrating the rank-one Hessian term and once the drift (all boundary fluxes vanish) gives

    I_F=B(F)-sum Gamma_i
      >= E_P sum_j [(D_j-L_j/H_j+H_j)^2/H_j+L_j^2/H_j^3
                     -delta+2 L_j/H_j+C_j/H_j-J_j/H_j^2].         (13)

This is the homogeneous stress square with the tilt already absorbed into u_i and w_i; explicitly div(UU^T/H)=UD/H+(DU)U/H-UL/H^2, and its second divergence is D^2/H-2DL/H^2+2L^2/H^3+C/H-J/H^2. Adding 2D+W and completing the square yields (13).

A zero-variance class has Q_j=sum q_i^2->0. For Q_j>0 take its own delta=sqrt(Q_j); dropping the squares gives a lower error bounded by C sqrt(Q_j) using |L_j|<=C q_max Q_j, |C_j|<=C Q_j, |J_j|<=C q_max^2 Q_j and q_max^2<=Q_j within that class. If Q_j=0, (10) for the class is nonnegative exactly. Thus these classes can be dropped at o(1) cost.

Taking delta=1 for all positive classes and using I_F<=o(1), (12)-(13) imply bounded E_P sum_j D_j^2, hence bounded E_P||Z||^2. Every subsequence has a further weak limit P on R^k with finite second moment. By (12), (13), dropping the second squares, applying Portmanteau to the first squares and bounded convergence in probability to the remaining terms, then letting delta down to zero AFTER taking the subsequential limit, we obtain

    liminf I_F >= sum_j kappa_j [int (z_j-t_j^2)^2/t_j^2 dP(z)-1].
                                                                    (14)

## 4. Every limiting joint law has Gaussian-relative convex density

Fix a vector c in R^k and nonnegative smooth compactly supported eta on R^k. Set U=sum_j c_j U_j. Joint convexity implies int eta(Z) UU^T:Hess F d(product mu)>=0. Double integration by parts is valid by tangency. Because the classes have disjoint blocks and Z has constant gradients, the resulting integral under P_m is

    0 <= E_P [eta((sum c_j D_j)^2+sum c_j^2 C_j)
       +2 sum_j eta_j (c_j W_j sum_l c_l D_l+c_j^2 L_j)
       +sum_(j,l) eta_jl c_j c_l W_j W_l].                         (15)

All derivatives of eta are evaluated at Z. On their compact supports D_j=-kappa_j Z_j+O(1) pointwise, so (15) has uniformly bounded integrands. By (12), pass to the weak limit. With g(z) the product of centered Gaussians of variances t_j^2, and a_j=c_j kappa_j t_j^2, this gives exactly

    0 <= int [(a dot grad)^2(g eta)/g] dP.                         (16)

Since a ranges over R^k and eta=psi/g is an admissible test for every nonnegative smooth compactly supported psi, the locally finite positive measure P/g has distributionally nonnegative second directional derivatives in every direction. Convolution on interior balls with positive smooth approximate identities gives smooth nonnegative convex functions, whose local integrals are bounded on slightly smaller balls by local mass of P/g. Local convex integral compactness and distributional convergence then identify P/g with a finite nonnegative convex density h on all R^k (diagonal exhaustion of balls). Thus dP=h g dz and int h g=1. Standardize X_j=z_j/t_j; (14) is at least -A_K(t). This proves the required lower bound on I_F.

## 5. Matching convex aggregate trials, attainment, and scalar specialization

For the reverse bound choose a nonnegative smooth convex h of z with bounded gradient and Hessian and at most linear growth. Use F=h(Z). Under the independent uniform reference law, the bounded triangular-array CLT gives Z converging in law to g: each summand bounded by C q_max, centered, and independent, with covariance exactly diag(t_(j,m)^2). The W_j converge in L2 to kappa_j t_j^2 by ordinary independence and (11), and are uniformly bounded. For classes with t_j=0 use tests independent of their coordinates, whose additional stress term is O(Q_j) times the volume integral. On the remaining classes the exact stress identity, now without a rank-one inequality, gives

    I_(h(Z)) = E_mu sum_j W_j (h_jj(Z)-2h_j(Z)+h(Z))/E_mu h(Z)
       -> sum_j kappa_j t_j^2 E_g(h_jj-2h_j+h)/E_g h.

The bounded derivatives, linear growth and uniform second moments justify convergence. Gaussian integration by parts transforms this to the objective in (14) for density h g/E_g h.

Any finite nonnegative convex h on R^k with finite Gaussian integral and finite weighted quadratic numerator can be approximated monotonically from below by max of zero and finitely many supporting affine functions, using a countable dense set of supporting planes. The approximants are nonnegative convex and Lipschitz, with at most linear growth. Smooth each by a nonnegative compactly supported mollifier; dominated convergence for each fixed approximant preserves both Gaussian integrals, and smooth Hessians are bounded. Monotone convergence in the finite-plane approximation then gives arbitrarily good values of the full variational objective. This proves matching upper bound on I_F and hence (4).

Existence of a minimizing law follows by the tight limit of product near-minimizers already proved: it has finite second moment and a convex relative density, and (14) plus equality of values forces it to attain the infimum. Alternatively direct Gaussian weighted moment compactness gives the same conclusion. The argument also proves the subsequential optimal-law assertion for capped near-minimizers.

If K=kappa I, rotate the standard Gaussian so its first coordinate y is along t. Given convex h(y,w), its nonnegative marginal H(y)=E_w h(y,w) is convex wherever finite, and finite everywhere by convexity and finite total integral (or by the finite-plane approximation). For fixed y, Gaussian integration by parts gives E_w[(||w||^2-(k-1))h(y,w)]>=0, since h is convex in w. The identity follows first for smooth Lipschitz approximants and then by convergence of the two nonnegative moments. Therefore the minimum cost is attained by a function of y alone and equals the scalar minimum. The same proof works when t is in an eigenspace with eigenvalue kappa and the perpendicular covariance weight remains PSD. For t!=0, equality forces the perpendicular Hessian trace to vanish distributionally almost everywhere in y; the full finite convex h is affine in w, hence independent of w by nonnegativity on the entire perpendicular space. The scalar hinge uniqueness theorem then gives uniqueness. At t=0, all directions have zero trace only for constant h. This proves (5).

For (6), slice successively along each standard-normal coordinate; the scalar inequality for a nonnegative convex slice bounds its contribution to tr K minus cost by kappa_j Psi(|t_j|) times its volume, including slices of zero integral. Sum. Conversely for a single ridge h(X)=H(u dot X), decompose X=y u+W. Integrating out W gives the conditional quadratic cost

    E[(X-t)^T K(X-t)|y]
       = tr K-u^T K u+t^T Kt+(u^T K u)y^2-2(u^T Kt)y.

Apply the exact scalar variational solution with effective tilt u^T Kt/(u^T K u), reflecting y if necessary. This gives (6) and shows its ridge bound is attained by a single hinge whenever the effective tilt is nonzero (constant otherwise).

## 6. Scope

This replaces the bounded-aggregate heterogeneous order estimates by an exact Gaussian limit for finite curvature classes and arbitrary diffuse near-flat tilts. It uses no identical-factor symmetry or assumed independence of the optimizers. The new weighted-rigidity step (8)-(9) and multivariate stress constraints (15)-(16) are analytic. The common-curvature formula is explicit. For unequal curvatures with t spanning several eigenspaces, the exact variational problem remains, and neither equality with the best ridge nor equality with the sum of coordinate deficits is claimed. Very-small and unbounded aggregate heterogeneous relative asymptotics beyond the stated bounded regime are not proved here. No new original count or full Lean formalization is claimed. Independent review requested.
