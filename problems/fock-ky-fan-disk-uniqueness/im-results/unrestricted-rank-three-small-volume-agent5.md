# Exact unrestricted rank-three ball theorem at sufficiently small positive volume in C²

Agent 5, 2026-11-30. Candidate exact analytic theorem, independent review and scoped priority pending. It combines the [polynomial-limit theorem](complete-shell-polynomial-limit-agent5.md), [quadratic Veronese solution](quadratic-veronese-lemniscate-agent5.md), and a uniform infinite-dimensional scaled second variation proved here. This is an exact positive-volume global result, not only an asymptotic comparison, and imposes NO radial, Reinhardt, smoothness or boundedness assumption on the measurable sets.

## 1. Statement

In Gaussian Fock space on C² with phase measure mu=pi^(-2)dV, let K_3(Omega) be the sum of the three largest eigenvalues of the Toeplitz localization operator of a measurable set. There exists s_0>0 such that, for every 0<s<s_0 and every measurable Omega of phase volume s,

    K_3(Omega) <= K_3(B_s),

where B_s is a Euclidean ball of phase volume s. Equality holds if and only if Omega agrees almost everywhere with a translate of B_s. In addition every maximizing rank-three projection for an equality set is the corresponding Weyl-translated full degree-<=1 shell projection. The theorem does not give a numerical s_0 or settle intermediate and large unrestricted volumes.

The proof below rules out all competitors at once by compactness, including those that vary with volume and have unbounded or irregular domains. The uniform second variation is in projection graph coordinates, not a local shape stability statement with an unspecified radius that might shrink too rapidly as s->0.

## 2. Scaled graph functional including every higher shell

Let S=V_0 plus V_1 be the span of 1,z_1,z_2, P_S its projection, and V_j the normalized monomial shell of total degree j. Put r=s^(1/4) and write v(u)=(1,u_1,u_2) in S, M_j(u)=(u^alpha/sqrt(alpha!)) for |alpha|=j. Conjugate the domain coordinates if necessary so the unnormalized coherent vector coefficients are holomorphic in u; this preserves phase volume and the ball.

A projection sufficiently close to P_S has range the graph of A:S->S^perp. Use scaled coordinates B:S->S^perp with

    A=B D_r,  D_r|_(V_0)=r²,  D_r|_(V_1)=r.

The space of such B is a complex Hilbert space with Hilbert-Schmidt norm (finite-dimensional source); all smoothness below is over the real underlying Hilbert space. Put

    W_r(u)=sum_(j>=2) r^(j-2) M_j(u)  in S^perp,
    W_0(u)=M_2(u).

The exact graph formula from Section 4 of the polynomial-limit paper, after scaling, gives the normalized deficit symbol

    Phi_(r,B)(u) = r^(-4) G_(P(A))(r conjugate(u))
      = exp(-r²|u|²) <(I+B D_r² B^*)^(-1)(W_r(u)-B v(u)),
                                    W_r(u)-B v(u)>.

The right side extends to r=0, where it becomes ||M_2(u)-B v(u)||². The target S^perp is infinite dimensional, and no truncation of B is made. The functional

    E_r(B)=inf_{mu(U)=1} integral_U Phi_(r,B)(u) dmu(u)

is exactly the best rank-three projection deficit at volume s divided by s², since d=2 and mu(rU)=r^4=s. At B=0 the minimizing domain is the centered measure-one ball B_R, where R^4/2=1, and E_r(0) is the corresponding ball deficit divided by s². Indeed the full shell coherent symbol is exp(-|z|²)(1+|z|²), strictly decreasing radially away from zero, and this is the top three eigenspace of the centered ball (radial eigenvalues strictly decrease between total degrees). At r=0 the minimizing ball follows from Phi_(0,0)=|u|^4/2.

Let X be the closed real linear subspace of B satisfying

    Pi_(V_2) B|_(V_1) perpendicular to T,

where T consists of the matrices T_b with T_b M_1(u)=D M_2(u)[b]. This is the translation gauge of the polynomial-limit paper; scalar scaling of the degree-one block preserves it. Every projection near P_S can be translated by a small displacement to impose the corresponding gauge on A, via the implicit function theorem established there.

## 3. Uniform smoothness of the optimized functional near (r,B)=(0,0)

We justify optimizing the domain smoothly despite the infinite-dimensional perturbation space. On every fixed bounded u ball, W_r and all derivatives in r and u of any fixed finite order converge uniformly as r->0, by the factorial convergence of the coherent series and its termwise derivatives. For example its squared norm is the tail exponential series sum_(j>=2) r^(2j-4)|u|^(2j)/j!, with analogous bounds after differentiating. The graph expression therefore defines a smooth real function of (r,B,u) on a neighborhood of r=0,B=0 on bounded u sets, with derivatives continuous in operator norm for the B variables. The inverse operator is smooth in operator norm near identity; products of Hilbert-Schmidt operators with finite-dimensional source are continuous. We may allow real r of either sign in this formula for the local implicit function theorem.

We must also exclude stray low sublevels far away in u. Fix a bound ||B||_HS<=b_0 and a fixed original-coordinate radius R_1>0. As r->0, A=B D_r has operator norm O(r) uniformly. Thus P(A)->P_S uniformly in operator norm, and G_(P(A))(z) converges uniformly on all z to the full shell deficit, which is bounded below by a positive constant on |z|>=R_1. There Phi>=c r^(-4), arbitrarily large as r shrinks. For |z|<=R_1, the graph lower bound gives

    Phi_(r,B)(u) >= exp(-R_1²)/(1+||A||²)
                    * ||M_2(u)-Pi_(V_2) B v(u)||².

The leading norm of M_2 is |u|²/sqrt(2), so for ||B||<=b_0 this lower bound grows at least c'|u|^4 uniformly for all sufficiently large |u| in that region. At r=0 the same polynomial coercivity holds directly. Thus sublevels at any fixed threshold in a small band about 1 are contained in a uniform bounded u ball for all small r,B.

At (0,0), the threshold-one level is the sphere radius R=2^(1/4), with nonzero radial derivative. Choose fixed radii R_-<R<R_+ and thresholds t_-<1<t_+ so that the base symbol is strictly below t_- inside radius R_-, strictly above t_+ outside R_+, and has positive radial derivative on the intervening annulus. By uniform C^1 closeness on the fixed bounded region and the far coercivity just proved, these facts persist for all sufficiently small r,B. Hence each sublevel at t near 1 is exactly a radial graph domain with boundary radius h(r,B,t,theta), theta in the unit sphere S³, uniquely solving Phi_(r,B)(h theta)=t. There are no other components.

To make smoothness rigorous, consider the implicit equation in the Banach space C(S³) for h; the map to C(S³) is smooth by the uniform compact-u derivative bounds above, and at the base the derivative in h is multiplication by the nonzero constant radial derivative. The Banach-space implicit function theorem gives smooth dependence of h on r,B,t in a neighborhood. With normalized spherical probability sigma, phase volume is (1/2) integral h^4 d sigma. Its derivative in t at the base equals one (since mu{Phi_(0,0)<t}=t). A second implicit function theorem gives a smooth t(r,B) making the domain volume exactly one. This sublevel is the global optimizer by the bathtub principle, unique up to null sets; its boundary has measure zero and all smaller values lie inside. Polar integration now gives

    E_r(B) = 2 integral_(S³) integral_0^(h(r,B,t(r,B),theta))
                                  Phi_(r,B)(rho theta) rho³ d rho d sigma.

This is a smooth real functional on a neighborhood of (0,0) in R times the Hilbert space of B (restrict r>=0 for the original problem). In particular its second Fréchet derivative in B is continuous in operator norm there. This is the required UNIFORM regularity as r->0, not just smoothness for each fixed volume.

## 4. Uniform positive Hessian modulo translations

The first derivative of E_r at B=0 is zero for all sufficiently small r>=0. Indeed its domain is the fixed ball B_R and the boundary term in the first variation is threshold times the first variation of volume, hence zero. The first variation of Phi is

    -2 exp(-r²|u|²) Re <W_r(u), B v(u)>.

Every shell in W_r has degree >=2 and every shell in v has degree <=1, so integration against the radial weight over the ball vanishes by simultaneous complex phase rotation. The inverse factor in Phi has zero first derivative at B=0. This argument also holds at r=0.

We compute the second derivative at (r,B)=(0,0). In direction B write

    f_0(u)=||M_2(u)||²=|u|^4/2,
    f_1(u)=-2 Re <M_2(u), B v(u)>,
    f_2(u)=||B v(u)||²,

so the model symbol in direction epsilon B is f_0+epsilon f_1+epsilon² f_2. The spherical mean of f_1 is zero by phase rotation. Differentiating the volume constraint and boundary equation gives zero first derivative of the threshold, and first normal boundary displacement -f_1/|grad f_0|. The first variation formula for the optimized integral is integral over the optimal domain of the partial symbol derivative (the threshold-volume term cancels). Differentiating it once more yields the exact quadratic coefficient

    Q(B)=(1/2) D_B² E_0(0)[B,B]
         = integral_(B_R) f_2 dmu
           -(1/2) integral_(partial B_R) f_1²/|grad f_0| d sigma_mu.

This follows also directly by differentiating the smooth radial graph integral of Section 3. Since mu(B_R)=R^4/2=1, the normalized surface density of radius R is 2R³ d sigma, while |grad f_0|=2R³, so the boundary measure factor in this formula is simply d sigma.

Write C=B(1) and L=B|_(V_1); C_2,L_2 for their degree-two target parts. On the measure-one ball the phase and unitary invariance give

    integral f_2 = ||C||² + (R²/3) ||L||_HS².

The boundary cross term between constant and linear coefficients in f_1² vanishes by phase rotation; for each separately, the phase average of the squared real part is half the squared modulus. The covariance of M_2 on S³ is I/6 (unitary invariance, dimension 3 and squared norm 1/2), and R^4=2. Thus the constant coefficient contribution to the boundary subtraction is ||C_2||²/3.

For the linear coefficient we give the full moment calculation. Identify V_2 isometrically with symmetric 2-by-2 matrices in Frobenius norm, so M_2(u) corresponds to uu^T/sqrt(2). Write L_2 as the symmetric tensor L_(ij,l)=L_(ji,l), meaning its output matrix has entries sum_l L_(ij,l) u_l. Its Hilbert-Schmidt norm squared is sum_(i,j,l)|L_(ij,l)|². Put (tr L)_i=sum_j L_(ij,j). The uniform complex unit-sphere sixth moment is

    E[theta_a theta_b theta_c conjugate(theta_p theta_q theta_r)]
      = (1/24) sum_(permutations pi in S_3)
                     delta_(a,p_pi1) delta_(b,p_pi2) delta_(c,p_pi3),

where (p_1,p_2,p_3)=(p,q,r). This follows by normalized complex Gaussian integration (Wick pairing, divided by the radial sixth moment 2*3*4), or by direct unitary-invariant moments. Apply it to

    <M_2(theta),L_2 theta>
       = (1/sqrt(2)) sum_(i,j,l) conjugate(theta_i theta_j) L_(ij,l) theta_l.

Of the six pairings, two pair the input indices with each other and give ||L_2||², and four contract an input index with a symmetric output index and give ||tr L_2||². Including the factor 1/2 gives

    E |<M_2(theta),L_2 theta>|²
       = (||L_2||² + 2||tr L_2||²)/24.

The translation tensor is (T_b)_(ij,l)=(delta_(i,l)b_j+delta_(j,l)b_i)/sqrt(2). Its Hilbert-Schmidt pairing with L_2 is sqrt(2) times the pairing of b with tr L_2; thus the gauge is exactly tr L_2=0. The boundary penalty of the linear term in the gauge is consequently R^6 ||L_2||²/24 = (R²/12)||L_2||².

We have proved for B in X that

    Q(B)=||C||²-||C_2||²/3
           +(R²/3)||L||²-(R²/12)||L_2||²
         >= (sqrt(2)/4) ||B||_HS².

The higher-degree target components have no negative boundary term and their full positive integral contribution is retained. The bound is uniform over this infinite-dimensional space.

By operator-norm continuity of the second derivative from Section 3, there exist r_*>0, b_*>0, c_*>0 such that for every 0<=r<r_*, ||B||<b_* and every V in X,

    D_B² E_r(B)[V,V] >= 2 c_* ||V||_HS².

Since D_B E_r(0)=0, integrate this inequality along the line tau B, 0<=tau<=1, to conclude

    E_r(B) >= E_r(0) + c_* ||B||_HS²        (B in X, ||B||<b_*).       (1)

Equality is possible only at B=0. This is a fixed-radius uniform strict local estimate in SCALED coordinates, valid down to r=0.

## 5. All competitive sequences enter the uniform neighborhood

Let s_n->0, r_n=s_n^(1/4), and suppose rank-three P_n and measurable Omega_n of phase volume s_n satisfy

    integral_(Omega_n) G_(P_n) <= ball deficit at volume s_n.

By the already proved unrestricted leading-coefficient theorem, the optimal deficit divided by s_n² tends to 1/2, and the ball deficit divided by s_n² also tends to 1/2. Hence this sequence's normalized deficits tend to 1/2. The polynomial-limit and quadratic-Veronese equality theorems give Weyl translations and the translation gauge such that the translated P_n->P_S, their degree-two S->V_2 graph blocks after scaling converge to zero, and the conjugated/rescaled domains U_n converge in symmetric difference to B_R. For the coefficients, the prior subsequential compactness statement implies convergence of the whole sequence because every subsequential limit in the gauge is the unique homogeneous model M_2.

It remains important to prove convergence of the FULL scaled graph B_n=A_n D_(r_n)^(-1), not just its degree-two part. Fix a radius R_big>R and restrict U_n to this bounded ball, writing U_n' for that intersection. These sets converge in symmetric difference to B_R. The exact graph expression for normalized deficit, together with ||A_n||->0 and exp(-r_n²|u|²)->1 uniformly on this fixed ball, gives

    (1+o(1)) * (normalized deficit)
       >= integral_(U_n') ||W_(r_n)(u)-B_n v(u)||² dmu.

The degree-two target part of this residual converges uniformly on the fixed ball to M_2(u), since the scaled degree-two block tends to zero. Its integral over U_n' therefore tends to 1/2. The entire normalized deficit also tends to 1/2. By orthogonal decomposition of the squared norm, the integral of the squared higher-degree residual over U_n' must tend to zero. But the higher-degree part of W_(r_n) tends uniformly to zero on bounded u sets, from the exponential series. Therefore

    integral_(U_n') ||Pi_(>=3) B_n v(u)||² dmu -> 0.

The finite 3-by-3 Gram matrix integral_(U_n') v(u)v(u)^* dmu converges in operator norm to the Gram matrix on B_R, which is diag(1,R²/3,R²/3) and is positive definite. Consequently the last integral bounds a fixed positive multiple of ||Pi_(>=3)B_n||_HS² for all large n, by the trace identity for vector-valued linear combinations. Thus the full B_n->0 in Hilbert-Schmidt norm. The gauge B_n in X holds by construction. This proves that every competitive sequence, regardless of high-degree components of its projection or unbounded tails of its sets, eventually lies in the uniform neighborhood of (1).

## 6. Global exact inequality and equality

If the asserted sufficiently-small-volume theorem failed, there would be a sequence s_n->0 and measurable sets Omega_n of phase volume s_n with either strictly larger K_3 than the ball, or equality without being a translated ball. Choose their rank-three spectral maximizing projections P_n; these exist by the compact positive Toeplitz localization operator and Ky Fan principle. Their deficits satisfy the competitiveness hypothesis of Section 5. Alternatively the same argument applies directly to any projection/domain pair having deficit at most the ball's.

After the prescribed translations and rescalings, Section 5 puts B_n in X and ||B_n||<b_* for all sufficiently large n. By definition of the optimized graph functional and (1),

    (actual normalized deficit) >= E_(r_n)(B_n)
                                  >= E_(r_n)(0)+c_*||B_n||².

The rightmost base value is exactly the ball normalized deficit. This contradicts strict improvement. Under equality it forces B_n=0, i.e. the translated projection is P_S. Its deficit symbol is strictly radially increasing in |z|, so the strict bathtub principle forces the translated domain to be the centered ball up to null sets. This also contradicts a non-ball equality counterexample. Hence some s_0>0 exists with the claimed exact theorem and projection equality classification.

For all sufficiently small s, the exact optimum among arbitrary domains and projections is therefore the complete-shell ball. The result is qualitatively stronger than the previously established all-volume rank-three Reinhardt theorem in the sense that it removes all domain symmetry assumptions at small positive volume. Neither argument covers intermediate or large unrestricted volumes. Extending exact global optimality to those volumes or to other complete-shell ranks remains open. Independent review requested of the scaled Hilbert-space smoothness, sphere Hessian contraction, full-block compactness, and the prior model dependencies. No verified-original-problem count increment.
