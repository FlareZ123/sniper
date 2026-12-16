# Fixed-cardinality and functional fluctuation theorems for random sumsets

Agent 12, 2026-12-15. Author-level analytic companion, independent review and external priority pending; no additional original-problem count. Depends on the uniform graph and pair expansion in [the sparse-transition proof](sparse-transition-agent12.md), frozen blob b1f62be635136e15bbc5fbe773090e0ec5e02eac.

## 1. Statements

Put n=N+1. For A subset [0,N], let W(t) count absent sums s with 0<=s<=min(2N,floor(t/p^2)), and let D(t) count *twice* the absent positive differences d with 1<=d<=min(N,floor(t/p^2)). At their full endpoints these are W=2N+1-|A+A| and D'=2N+1-|A-A|-1_(A empty). Always center by the exact means in the stated model.

**Theorem F (functional critical limit).** For p->0 and Np^2->tau in (0,infinity), the Bernoulli model and the uniform fixed-cardinality model (m=np an integer, p=m/n) both have joint functional Gaussian limits for p^(3/2)(W(t)-EW(t),D(t)-ED(t)). The interval of t is any fixed [0,T] with T>2tau; extending the counts constantly after their final label is understood. The step processes may be linearly interpolated on their mesh; they then converge in law in the uniform topology on continuous functions.

For x in [0,tau], define the kernels

    S_t(x)= integral_x^(x+tau) 1_(y<=t) exp(-min(y,2tau-y)/2) dy,
    D_t(x)= 2 integral_0^(tau-x) 1_(u<=t) exp(-(tau-u)) du
          + 2 integral_0^x 1_(u<=t) exp(-(tau-u)) du.

For either pair F_t,G_s of these kernels the Bernoulli covariance is

    C_B(F_t,G_s)=integral_0^tau F_t(x) G_s(x) dx.

For the fixed-size model the covariance is

    C_M(F_t,G_s)=C_B(F_t,G_s)
       - (1/tau)(integral_0^tau F_t)(integral_0^tau G_s).

In particular, this is a Brownian-bridge rather than Brownian-motion Gram covariance. Both statements include convergence of finite-dimensional covariances. At the full endpoints the fixed-size 2-by-2 matrix is positive definite for every tau>0.

**Theorem M (remaining fixed-size regimes).** Let m->infinity, p=m/n->0, and let A be a uniform m-subset. If Np^2->0, then

    (W-EW,D-ED)/m^(3/2) -> (0,0) in L^2.

The first-order Bernoulli rank-one fluctuation disappears when size is fixed; this is not a statement about the next, smaller fluctuation scale. If Np^2->infinity, then

    p^(3/2)(W-EW,D-ED) -> Normal(0, [[8,16/3],[16/3,4]]).

The last assertion is convergence in law with fixed-size exact centering, not an assertion of covariance convergence or total variation approximation. Here D includes a possible zero hole; in the fixed-size model it never occurs for m>0.

## 2. Block residual estimate, including exact conditioning

In the Bernoulli model write X_i=1_(i in A). Use the graph notation of the prior proof: I_l is an absent-label indicator, e_l its edge count and d_l(i) the simple graph degree. For a finite block or any subset B of ell distinct sum/positive-difference labels with real weights |a_l|<=C_0, put

    F_B=sum_(l in B) a_l I_l,
    g_B(i)=sum_(l in B) a_l exp(-p^2 e_l)d_l(i),
    c_B(i)=E[F_B|X_i=1]-E[F_B|X_i=0],
    L_B=sum_i c_B(i)(X_i-p),
    R_B=F_B-EF_B-L_B.

Projection is linear in the labels; R_B is centered and orthogonal to each X_i-p. Assume np^2<=C_1. The proof of (4) in the prior manuscript gives, for distinct nonexceptional labels, covariance error O(p^2) relative to p^3 exp(-p^2(e_l+e_j)) sum_i d_l(i)d_j(i). Each label has at most two exceptional distinct partners (double/half step differences). Thus inside B there are O(ell) exceptional or diagonal ordered pairs, each with covariance and comparison term bounded by a constant. Summing,

    |Var(F_B)-p^3 sum_i g_B(i)^2| <= C(ell+p^2 ell^2).       (9)

The pointwise influence formula (2) and the uniform marginal estimate give

    c_B(i)=-p g_B(i)+r_i,
    |r_i|<=C(p^2 ell + 1_(i forced vacant by a label in B)).

Indeed each unlooped contribution has error O(p^2), since np^2 is bounded; there is at most one sum label with forced vacancy at a given site and no positive-difference loop. At most ell sites have this exception. Therefore

    sum_i |r_i|<=C ell,
    sum_i r_i^2<=C(p^2 ell^2+ell),    |g_B(i)|<=C ell.

Using pq sum c_B(i)^2 for Var(L_B), the contribution from replacing q by 1 is at most Cp^4 n ell^2<=Cp^2 ell^2; the cross term is at most Cp^2 ell sum_i |r_i| and the square error at most Cp sum_i r_i^2. Consequently the same right side of (9) bounds the difference between Var(L_B) and p^3 sum_i g_B(i)^2. Orthogonality now proves

    E R_B^2=Var(F_B)-Var(L_B)<=C(ell+p^2 ell^2)<=C' ell,    (10)

since ell<=3n and np^2 bounded. Constants depend only on C_0,C_1.

Order either family of labels by increasing label and denote its prefix residuals by R(k), 0<=k<=b, with weights 1 for sums and 2 for positive differences. Pad with zero labels to the next power of two h<=2b. Each prefix decomposes into at most 1+log_2 h disjoint standard dyadic intervals. Cauchy-Schwarz, then summing over *all* dyadic intervals, yields

    max_k |R(k)|^2 <= (1+log_2 h) sum_(dyadic B) |R_B|^2.

Every dyadic level has total block length h, so (10) gives

    E max_k |R(k)|^2 <= C b (1+log(2b))^2.                (11)

The same bound for the joint process follows by summation over the two families. In the critical window, multiplication by p^3 gives O(p log^2(1/p)).

For fixed-size conditioning, choose p=m/n. A Bernoulli sample conditional on K=sum X_i=m is exactly uniform among m-subsets. Stirling's formula gives Pr(K=m) >= c/sqrt(m) for m->infinity and p->0. For a nonnegative random variable V, E[V|K=m]<=E[V]/Pr(K=m). Thus (11) gives

    E[p^3 max_k |R(k)|^2 | K=m] <= C sqrt(p) log^2(1/p) -> 0

in the critical window. This uses a quantitative residual bound, rather than conditioning a weak limit on an event whose probability tends to zero. Since E[X_i|K=m]=p, E[L_B|K=m]=0. Consequently fixed-size centering changes R(k) only by subtracting E[R(k)|K=m], whose maximum scaled magnitude tends to zero by Jensen. The same reasoning applies to individual finite linear combinations; in particular the residual is negligible in second moments.

## 3. Functional first-order limits

Write tau_N=p^2 N and x_i=p^2 i, and use the kernels of Section 1 with tau_N in place of tau, extended by constant clipping of the t integration limits. The literal sum and difference degree formulas in the prior proof give uniformly in i and t in [0,T]

    p^2 g_W(t)(i)=S_t^(tau_N)(x_i)+O(p^2),
    p^2 g_D(t)(i)=D_t^(tau_N)(x_i)+O(p^2).

These are ordinary Riemann sums on intervals, whose exponential integrands are bounded, piecewise Lipschitz with a uniformly bounded number of breakpoints, including the single moving cutoff. The rounding of e_l, endpoints, and the omitted diagonal sum has error O(p^2). Since |c_B(i)+p g_B(i)|<=C at critical density, the scaled projection process differs uniformly from

    Z_F(t)=-sqrt(p) sum_i (X_i-p) F_t^(tau_N)(x_i)

by at most Cp^(3/2) sum_i |X_i-p|. This tends to zero in L^2 in either model: in the fixed-size model the sum is <=2m deterministically, and in the Bernoulli model it is <=K+np with second moment O((np)^2). Together with (11), the same uniform approximation applies to the actual centered count processes.

For the Bernoulli process, the finite-dimensional CLT for independent triangular arrays follows from the uniform O(sqrt(p)) bound on individual centered summands, convergence of their covariance Gram sums p^2(1-p) sum_i F_t(x_i)G_s(x_i), and the Lindeberg theorem (or zero variance in a degenerate direction). The kernels are bounded and uniformly Lipschitz in the time variable t, so

    E |Z_F(t)-Z_F(s)|^2 <= C |t-s|^2

uniformly. The processes have continuous paths and vanish at t=0. Kolmogorov's tightness criterion gives tightness in the continuous uniform topology; finite-dimensional limits identify the unique continuous Gaussian law. The joint vector follows by componentwise tightness and the joint finite-dimensional CLT. Mesh interpolation changes the actual centered scaled counts by at most 4p^(3/2), because a jump is at most two before centering. This proves the Bernoulli part.

For fixed size, a direct sampling argument handles the projection. Sample U_1,...,U_m independently and uniformly from the n sites. Construct an ordered distinct sample V_1,...,V_m by setting V_j=U_j if unused among V_1,...,V_(j-1), and otherwise replacing by an independent uniform choice from the remaining sites. Conditional on the corrected past, V_j is uniform among remaining sites: for any such v the probability is 1/n+(j-1)/(n(n-j+1))=1/(n-j+1). The number H of replacements has expectation m(m-1)/(2n)=O(1) at critical density. The projection in the distinct sample equals

    -sqrt(p) [sum_(j=1)^m F_t^(tau_N)(x_(V_j))
              - m (1/n) sum_i F_t^(tau_N)(x_i)].

Changing V_j to U_j gives uniform error <=C sqrt(p) H, tending to zero in probability by Markov. The independent-sampling process has the same Lindeberg and Lipschitz increment arguments as the Bernoulli process, with p m ->tau, and covariance p m times the centered population covariance, which converges to C_M. Tightness and the fixed-size functional limit follow. For finite-dimensional second moments one need not use the coupling: the exact covariance for uniform sampling without replacement of m site values is m(n-m)/(n-1) times their population covariance (with divisor n). This follows by the probabilities m/n and m(m-1)/(n(n-1)) of single and pair inclusion. After scaling, this gives C_M; the conditional L^2 residual and projection approximation above imply convergence of actual count covariances by Cauchy-Schwarz.

At full endpoints the kernels are f_S,f_D in the previous manuscript. A zero direction in the centered-population Gram matrix would make a nonzero combination of f_S,f_D constant a.e. Put U=e^(-x/2)+e^(-(tau-x)/2); the kernels are 2(U-2e^(-tau/2)) and 2(U^2-2e^(-tau/2)-2e^(-tau)). Since U takes an interval of values for tau>0, no nonconstant polynomial of degree at most two in U is constant. This proves positive definiteness.

## 4. Subcritical fixed-size degeneracy

The sharper full-family bound (5) in the prior manuscript is O(m^2) for np^2 bounded and m=np->infinity, and the stated projection-variance error there is O(m^2) as well. Hence for either full count, E R^2=O(m^2). Conditioning on K=m gives E[R^2|K=m]/m^3=O(m^(-1/2)).

If np^2->0, the degree sums are exactly N for each unweighted family, so uniformly in i, g_W(i)=n(1+o(1)), g_D(i)=2n(1+o(1)). The influence formula gives c_W(i)=-m+o(m), c_D(i)=-2m+o(m) uniformly (including O(1) loop errors). Under fixed size the constant portion of each projection vanishes identically since sum_i (X_i-p)=0. The remaining coefficients, after subtracting their population average, are o(m), so the exact without-replacement covariance formula gives projection variance o(m^3). Subtracting the conditional residual expectation preserves the bound. The zero-difference hole is identically zero at fixed m>0, which proves the first assertion of M.

## 5. Dense fixed-size law via quantitative monotone coupling

Here p=m/n->0, np^2->infinity. Let A_k be the first k entries of a uniform permutation of the sites and independently let K have Bin(n,p) distribution. Then A_m is the desired sample and A_K is exactly Bernoulli(p). W and D (and D') are monotone nonincreasing under the coupling. We bound their mean change per additional site.

For a degree-bounded simple graph G with e edges on n sites and a uniform k-subset, write I_G for its independent-set indicator, with any additional forced-vacancy restriction allowed. Put r=k/n. For k>=2 and k<=n/2,

    Pr(I_G=1) <= C exp(-c r^2 e),
    Pr(I_G=1, u occupied) <= C r exp(-c r^2 e)             (12)

for any vertex u, with absolute constants depending only on the degree bound. To see the first bound, couple the uniform k-subset with the independent Bernoulli(r/2) subset obtained by stopping a uniform permutation at a binomial count B. The event B<=k has probability at least 1/2 by Markov; avoidance is decreasing, hence Pr(I_G at Bernoulli(r/2)) >= (1/2)Pr(I_G at k). Dropping loops only increases avoidance; a greedy matching has size >=e/(2Delta-1) and yields the exponential bound. For the second estimate, conditional on u occupied the remaining k-1 sites are uniform in n-1; ignore all constraints involving u and use the first estimate on the induced graph, which loses at most Delta edges, and density (k-1)/(n-1)>=r/2. Multiply by r. The k=2, k-1=1 case of the first estimate follows by the same binomial argument (valid for k>=1). Constants absorb the bounded deletion.

At step k->k+1 a previously absent graph label becomes present only if the new site v is a forced loop or if some graph edge joins v to a previously occupied u. Conditional on A_k, the new site is uniform outside it. A union bound over the at most one loop and oriented edges, followed by (12), gives the expected decrement of this indicator at most

    C/(n-k) (1_(label has loop) + r e) exp(-c r^2 e).

In each family an edge count e occurs with bounded multiplicity (at most four for sums, one for positive differences). Summing the geometric estimates sum_e exp(-c r^2 e)=O(r^(-2)) and sum_e e exp(-c r^2 e)=O(r^(-4)), including weight two for D', shows

    E[F(A_k)-F(A_(k+1))] <= C/(n r^3)                    (13)

for F=W,D', uniformly for m/2<=k<=2m and all sufficiently large n. The possible zero-difference indicator is bounded by one and is negligible, so no change estimate is needed for it.

Conditional on K in the central interval, monotonicity and telescoping (13) give E|F(A_K)-F(A_m)| <= C |K-m|/(n p^3). On the complementary event use |F(A_K)-F(A_m)|<=2n and the binomial Chernoff bound O(exp(-c m)). Integrating and using E|K-m|<=sqrt(m), we obtain

    p^(3/2) E |F(A_K)-F(A_m)|
       <= C /sqrt(n p^2) + C n p^(3/2) exp(-c m) ->0.

The exact-mean difference has the same bound, so the two centered scaled vectors are asymptotically equal in probability. Applying Theorem C of the prior manuscript proves the dense part of M.

## 6. Scope and checks

This supplies a functional critical-window extension and a fixed-size theorem that were not consequences of the earlier joint Bernoulli CLT alone. The conditional projection residual argument works because its bound is stronger than the small probability of exact-size conditioning. It also distinguishes the uniform fixed-size next-order subcritical problem, which remains open here, from the Bernoulli rank-one leading limit. The dense coupling proves convergence in law and mean comparison only, not covariance convergence.

The earlier literature on random sumsets and the random-Sidon threshold must be credited for the underlying model and known sparse pair-collision scale. The present results concern the Gaussian process and exact-cardinality covariance; external priority and two independent nonauthor mathematical reviews are pending. [Exact finite diagnostics](../sims/fixed_size_functional12.py) check finite projection orthogonality, without-replacement covariance, conditional residual inequality, prefix additivity and the literal monotone-decrement identity. They are not a formalization of the asymptotic probability argument.
