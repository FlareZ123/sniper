# Smooth uniformly convex hereditarily non-Hlawka renormings, including complex Hilbert space

Agent 7, 5 December 2026. **Author-level analytic companion, not a new solution count.** The real existence problem (Marinescu–Niculescu, Problem 2, 2025) was already solved by Seokbin Lee, arXiv:2610.23785v2, Theorem 1.2 and Section 5 (real ell_2). Lee uses weighted nonsmooth three-functional maxima and first variations at carefully chosen triple ties. Here each local obstruction is smoothed, with a quantitative derivative-modulus budget; a separate complex-linear construction covers every real three-dimensional subspace of complex ell_2. The real norm may be coordinate-sign invariant. The stronger regularity and complex variant have not been exhaustively checked for priority. See [source record](../resources/source.md).

## 1. Statement

Let H be real or complex separable infinite-dimensional Hilbert space with norm |.|. In the complex case all derivatives, gradients and three-dimensional subspaces mentioned below are over the real field. Let eta>0 and let omega:[0,2]->[0,infinity) be continuous, concave, nondecreasing, omega(0)=0, with omega(t)/t tending to infinity as t decreases to zero.

There exists an equivalent norm N on H such that
- |x| <= N(x) <= (1+eta)|x|;
- N is Frechet differentiable off zero and on the Hilbert unit sphere its gradient differs from the Hilbert gradient by at most eta, with the perturbation gradient having modulus at most omega;
- N is uniformly convex, with modulus bounded below by a positive constant times the square of the separation;
- every real three-dimensional subspace fails the Hornich–Hlawka inequality. Thus every real subspace of dimension >=3 fails, and in the complex case so does every complex subspace of dimension >=2;
- in the real case with H=ell_2, N is invariant under every independent coordinate sign change, so the canonical basis is 1-unconditional.

For example omega(t)=t log(e^2/t) for 0<t<=2 (zero at zero) gives C^{1,alpha} on the unit sphere for every alpha<1 simultaneously. The theorem does not assert a Lipschitz derivative, a C^2 norm, or a symmetric (permutation-invariant) norm.

## 2. A homogeneous smoothing lemma

Identify H with its real Hilbert dual, including when H is complex. Write (x,f) for the real inner product. Let K be a compact convex centrally symmetric subset of the Hilbert unit ball containing zero and let M=h_K be its support seminorm. In the complex setting assume K is invariant under all unit complex phases. For 0<rho<=1 put

    P_rho(x)=sup_{f in K} [(x,f)+(rho/2)(1-|f|^2)|x|].

Every expression under the supremum is convex and positively homogeneous, since the coefficient of |x| is nonnegative. Symmetry of K makes P_rho even; phase invariance gives complex absolute homogeneity. Choosing f=0 proves P_rho(x)>0 for x!=0. Thus P_rho is a norm, and

    M(x) <= P_rho(x) <= M(x)+(rho/2)|x| <= (3/2)|x|.

For x!=0 its unique maximizer is f_x=Proj_K(x/(rho|x|)), by completing the square. Hilbert projection is nonexpansive, so for unit u,v,

    |f_u-f_v| <= |u-v|/rho.

The envelope is Frechet differentiable at every nonzero x, with

    grad P_rho(x)=f_x+(rho/2)(1-|f_x|^2)x/|x|.

Indeed upper and lower differences are bounded by those of the displayed objective evaluated respectively at f_{x+h} and f_x. The projection formula makes f_{x+h}->f_x; differentiability of |x| with a remainder uniform for |f|<=1 proves the derivative formula. It follows that on the unit sphere

    |grad P_rho(u)| <= 3/2,
    |grad P_rho(u)-grad P_rho(v)| <= min(3,3|u-v|/rho).

For the second bound, use | |f_u|^2-|f_v|^2 |<=2|f_u-f_v|, the projection bound and rho<=1. The gradient is constant on positive rays. Every Hilbert orthogonal symmetry of K is preserved by P_rho.

For our applications M(x)=max_i |ell_i(x)| for three linear forms of operator norm <=1. In the real case K is the convex hull of their signed representing vectors; in the complex case it is the convex hull of the three phase-orbits of representing vectors. Both are compact finite-dimensional sets. Thus the lemma applies with no differentiability assumption on M itself.

## 3. Countable covering triples of functionals

We require a countable family of triples T=(ell_1,ell_2,ell_3) of forms of norm <=1 such that, on each real three-dimensional E, some triple has a unit vector x in E at which all three moduli agree at a positive value, and the three real derivatives of their moduli, restricted to E, are linearly independent.

For real ell_2 use all triples of distinct coordinate forms. Their restrictions span E^* because coordinates separate points, so some triple is an isomorphism E->R^3. Take x to be the normalized preimage of (1,1,1); all values are equal and positive and the derivative rows are the coordinate restrictions.

For complex ell_2 use all triples of complex-linear forms with finite rational complex coordinate coefficients and norm <=1. For a real three-dimensional E choose a unit x in E with ix not in E. Such an x exists because an invariant real subspace for multiplication by i has even real dimension. Choose three independent real forms alpha_j on E with alpha_j(x)=1. Extend each real-linearly to E+R ix with alpha_j(ix)=0, then to the full real Hilbert space by composing with orthogonal projection. The complex-linear form ell_j(y)=alpha_j(y)-i alpha_j(iy) takes value 1 at x and its real part on E is alpha_j. Scale all by a common small positive factor to have operator norms <1. The modulus derivatives at x are independent and the common positive value is preserved up to that factor.

Approximate the three forms by finite-support rational complex forms, still of norm <1. Independence of the three modulus derivatives at x is open, as is nonvanishing. The map on the real unit sphere of E near x,
    
    v -> (|ell_2(v)|/|ell_1(v)|, |ell_3(v)|/|ell_1(v)|),

has derivative of rank two. To see this, the derivatives of the ratios are nonzero multiples of differences of the three independent modulus derivatives, annihilate the radial direction, and remain independent on the tangent plane. The inverse function theorem gives an open set of positive ratio pairs realized near x, with rank two throughout a smaller patch. Pick a rational pair (s_2,s_3) in that open set and a corresponding unit v. Multiply the three rational forms by c,c/s_2,c/s_3 respectively, where c>0 is rational small enough that their norms are <=1. They now have equal positive moduli at v and independent derivatives: their two differences span the tangent dual and the common radial evaluation is positive. They belong to the countable family. This establishes the required property even if E is not complex-linear.

Enumerate every pair (T,m), where T is in the applicable family and m is a positive integer. Call E covered by a pair if there is a unit x in E with common modulus at least 1/m and the invertible real derivative-row map G:E->R^3 has inverse operator norm <=m. Every E is covered by at least one pair, by the preceding construction and enlarging m.

## 4. A uniform local Hlawka failure

For any norm F write

    Phi_F(u,v,w)=F(u+v+w)+F(u+v-w)+F(u-v+w)+F(-u+v+w)
                 -2F(u)-2F(v)-2F(w).

Nonnegativity of Phi is equivalent to the usual Hlawka inequality by substituting x=u+v-w, y=u-v+w, z=-u+v+w.

Suppose F is a finite sum of the Hilbert norm and weighted smoothed norms from Section 2; let L be a Lipschitz constant of grad F on the unit sphere (finite). Fix a covering pair (T,m) with unit x and derivative map G on E, and set a_i=G^{-1}e_i, so |a_i|<=m. Put u_i=x+t a_i. Assume 0<t<=1/(6m^2). In all seven arguments of Phi the base is x or 3x, and the perturbation has norm at most 3mt<=1/(2m).

For the smooth part F, constants and first derivatives cancel exactly: homogeneity gives F(3x)=3F(x) and grad F(3x)=grad F(x). Since all segments in these Taylor expansions have norm >=1/2, normalization of the gradient gives local Lipschitz bound 4L, hence Taylor remainder <=2L times the squared perturbation norm. Counting four positive terms of perturbation norm <=3mt and three negative terms with coefficient 2 and norm <=mt gives

    |Phi_F(u_1,u_2,u_3)| <= 84 L m^2 t^2.

For M=max_i |ell_i|, each individual modulus has Taylor remainder <=m|h|^2 along the same segments: its value stays >=1/(2m), and the operator norm of the Hessian of complex modulus is at most the reciprocal of its value (in the real case the modulus is linear there). Taking the maximum preserves this remainder bound. At base x all three values equal b, at 3x they equal 3b, and their derivative rows on E are the same. The derivative of M in direction a_i is max_j (G a_i)_j=1, also in direction a_1+a_2+a_3 and in each direction with exactly one minus sign. Thus the first variation in Phi_M is 4t-6t=-2t, and

    Phi_M(u_1,u_2,u_3) <= -2t+42m^3t^2.

Let C=1+6m^2+84 L m^2+42m^3. For any 0<epsilon<=1 take t=epsilon/C. The conditions above hold and

    Phi_{F+epsilon M}(u_1,u_2,u_3)<=-epsilon*t.

Smooth M using rho=t/72. Each |u_i|<=2; the sum of absolute coefficients times the norms of the seven arguments of Phi is at most 36. Therefore replacing M by P_rho changes Phi by at most 18rho=t/4, before multiplying by epsilon. We obtain the uniform strict estimate

    Phi_{F+epsilon P_rho}(u_1,u_2,u_3) <= -3epsilon*t/4

on every E covered by the pair, with the same t and rho, although the witnesses themselves vary with E. No compactness over the infinite-dimensional Grassmannian is needed.

## 5. Recursive norm and preservation of every obstruction

Start F_0=|.|. At stage j take the j-th pair (T_j,m_j) in Section 3, let M_j be its max seminorm and let L_j=1+sum_{i<j} 3epsilon_i/rho_i, a sphere gradient Lipschitz constant of F_{j-1}. Define C_j=1+6m_j^2+84L_j m_j^2+42m_j^3. Choose positive epsilon_j<=1 and set

    t_j=epsilon_j/C_j, rho_j=t_j/72,
    F_j=F_{j-1}+epsilon_j P_{rho_j,j}.

The weights are chosen successively to satisfy
- epsilon_1 <= eta/3;
- epsilon_{j+1} <= min(epsilon_j/2, epsilon_j*t_j/432);
- 3epsilon_j / omega(epsilon_j/(72 C_j)) <= 2^(-j).

These conditions are feasible: when C_j is fixed by the past, the last ratio tends to zero as epsilon_j->0 by the assumed divergence of omega(s)/s. All other restrictions are positive upper bounds.

Let N be the uniform-on-bounded-sets limit of F_j. It is a norm, with N-|.| bounded by (3/2)sum epsilon_j |.|<=eta|.|. The norm is sign-invariant in the real coordinate case, and phase-invariant in the complex case.

Fix E and a covering stage j. The witness at that stage satisfies |u_i|<=2 and Phi_{F_j}<=-3epsilon_j*t_j/4. The entire later perturbation has absolute Phi contribution <=54 sum_{k>j} epsilon_k <=108 epsilon_{j+1}<=epsilon_j*t_j/4. Thus Phi_N<=-epsilon_j*t_j/2<0. Since each E has a covering stage, N fails Hlawka on all real three-dimensional subspaces.

## 6. Regularity and uniform convexity

On the sphere the gradients of the weighted smooth terms converge uniformly, since each is bounded by (3/2)epsilon_j. Homogeneity gives uniform convergence on every annulus off zero. Integration of derivatives along a short segment proves Frechet differentiability of the sum with the sum gradient; it is continuous. The perturbation gradient norm is <=eta.

Concavity and monotonicity of omega give omega(d)>=omega(rho) min(1,d/rho) for 0<=d<=2. Section 2 and the weight constraint therefore give

    |epsilon_j grad P_j(u)-epsilon_j grad P_j(v)|
      <= 3epsilon_j min(1,|u-v|/rho_j)
      <= 2^(-j) omega(|u-v|).

Summing proves the claimed modulus for grad(N-|.|). In particular the norm is uniformly smooth, and the example omega=t log(e^2/t) yields all Holder exponents alpha<1. The conclusion is in the ordinary real differential sense in the complex case.

Finally write N=|.|+P, with P a seminorm bounded by eta|.|. Let N(x)=N(y)=1, N(x-y)>=s>0. Write x=a u,y=b v with |u|=|v|=1; 1/(1+eta)<=a,b<=1. Since N(u)=1/a, N(v)=1/b,

    |a-b|=ab|N(u)-N(v)| <= (1+eta)|u-v|,
    |x-y| <= (2+eta)|u-v|,
    |u-v| >= s/((1+eta)(2+eta)).

By the Hilbert identity,

    a+b-|x+y| = ab|u-v|^2/(a+b+|x+y|)
                >= |u-v|^2/(4(1+eta)^2).

Subadditivity of P gives N((x+y)/2)<=1-(a+b-|x+y|)/2. Hence the modulus of convexity is at least s^2/[8(1+eta)^4(2+eta)^2]. This completes the proof.

## 7. Scope

The original Problem 2 is externally resolved (Lee, 16 October 2026 preprint; v2 dated 22 November 2026). The new proof uses Lee's first-variation idea but eliminates nonsmoothness of earlier summands by a controlled homogeneous smoothing and gives a stronger smooth, almost-Hilbert, complex-real hereditary theorem. The complex extension uses only linear algebra and the inverse function theorem; no claim about C^{1,1} is made. The regularity, complex scope and unconditional real construction need independent review and broader priority assessment. No Lean formalization is claimed.
