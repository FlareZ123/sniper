# Nonsmooth contact strata: rank jumps, tube-domain realization and sharp ridge bounds

Agent 15, 2026-12-12. Second research checkpoint, following [contact-recovery-and-optimal-order-agent15.md](contact-recovery-and-optimal-order-agent15.md) (exact blob d5a6bbefe2d8d6b5df3ef95bd93ce0b83563c32f). New companion theorems, not a new original Boman count.

Notation: X=(x,y) in R^n, affine slope a in R^(n-1), c=y-a.x, lower support h(a)=min_K c, J_a T the pushforward of T in c, and E=c-h(a). The nontrivial local trace is sum q_j(a) delta^(j)(E), with highest nonidentically zero index J. The preceding theorem forces analytic h and q_j and singleton exposed contacts; also Re h(a+ib)>=h(a) locally, and the normal fiber through a is the affine slice of ker Hess h(a). Those facts are used below.

## 1. Rank-jump realizations by a quadratic pencil

Choose an integer d>=1, m=n-1, a real symmetric positive definite d by d matrix Q_0, symmetric Q_i and vectors l_i in R^d for 1<=i<=m. Parametrize a set of physical points by

    x_i(u)=l_i.u+u^T Q_i u,   y(u)=u^T Q_0 u.

For a small slope ball where Q(a)=Q_0-sum a_i Q_i>0, write l(a)=sum a_i l_i. Complete the square:

    y(u)-a.x(u) = h(a)+(u-u_a)^T Q(a)(u-u_a),
    u_a=(1/2)Q(a)^(-1)l(a),
    h(a)=-(1/4)l(a)^T Q(a)^(-1)l(a).

Take K to be a compact convex hull containing the image of a sufficiently large closed parameter ball, its small upward vertical translates, and (if needed) a small full-dimensional ball placed high above the displayed supporting planes. The parameter minimizers for the chosen smaller slope patch are all strictly inside the parameter ball. These additional points do not change h, and strict positivity of Q shows the exposed point is the unique image of u_a. The interior ball makes K full-dimensional. Let mu be the pushforward of a smooth compact parameter density equal to one on a neighborhood containing all u_a and all their sufficiently small quadratic sublevels. Then, exactly and uniformly on a smaller patch,

    J_a mu(c)=C_d det(Q(a))^(-1/2) E_+^(d/2-1),
    C_d=pi^(d/2)/Gamma(d/2).

Indeed the cap sublevel volume in parameter space is vol(B_d) E^(d/2)/sqrt(det Q); differentiate in E. No injectivity of the parameter map is needed because mu is its pushforward, not ambient surface measure. The cutoff is constant on the entire small ellipsoid.

If d=2r, put T=partial_y^(r+J) mu. Its local trace is a nonzero analytic multiple of delta^(J)(E). If d=2r+1, convolve mu in the upward vertical direction with the finite measure having density t^(-1/2) on t>0, cut off smoothly near a small positive t. Its local cap profile is C_d det(Q)^(-1/2) B(d/2,1/2) E_+^r by the beta integral; differentiating r+1+J times gives the jet. Support stays in K because we included the upward translates. In both cases the source is a derivative of a finite compact measure and has order <=J+ceil(d/2).

The Hessian rank is readily computed: differentiating the minimizing equation gives D_a u_a=(1/2) Q(a)^(-1) (D_u x)^T evaluated at u_a. Since grad h=-x(u_a),

    -Hess h=(1/2) D_u x Q(a)^(-1)(D_u x)^T.

Hence rank equals rank D_u x at u_a. Whenever the maximal rank on the patch is d, the order bound is sharp by the previous rank-r lower bound.

In R^3 an explicit example is (x_1,x_2,y)=(u,u v,u^2+v^2), slopes (a,b), |b|<2. The support intercept and contact are

    h(a,b)=-a^2/(4-b^2),
    u_a=2a/(4-b^2), v_a=b u_a/2,
    p(a,b)=(u_a,u_a v_a,u_a^2+v_a^2).

The slope Hessian has rank one on a=0 and two elsewhere: D(u,v)->(u,uv) has determinant u. On a=0 the same point is exposed for an interval of b. The derivative partial_y mu has order exactly one and trace pi/sqrt(1-b^2/4) delta(E). This answers the earlier unresolved question of whether an actual tangent-supported distribution can have variable Hessian rank: YES, on a bounded convex body, with nonzero jet even at the rank-jump plane. It is not the previously displayed polynomial h=-a^2(1+b^2); that particular germ remains unclassified.

More generally take d>=2, 1<=r_0<d, m>=d. First r_0 physical tangential coordinates are u_1,...,u_(r_0); remaining coordinates through d are u_1 u_j, j>r_0; unused coordinates zero; vertical is |u|^2. The quadratic minimizer satisfies u_j=b_j u_1/2 for j>r_0 and (1-|b|^2/4)u_1=a_1/2. Thus rank is r_0 on a_1=0 and d elsewhere; the construction realizes every such pair of ranks and every J>=0 with exact minimum order J+ceil(d/2). One can also use all products u_i v_j, i=1,...,r_0, j=1,...,d-r_0, plus linear u_i: then the drop occurs precisely when the entire linear slope vector is zero, a codimension-r_0 stratum (in an appropriately larger ambient dimension). By the null-line identity, rank zero at even one slope would force affine h on the connected germ, so a nontrivial jump from rank zero is impossible.

## 2. A homogeneous complex condition and a sufficient full-tube class

The preceding complex inequality strengthens to the homogeneous lower support H(theta)=min_K theta.X, where theta in a small real open cone C around the selected upward c direction; normalize theta=(-a,1) times a positive scalar. H is homogeneous of degree one, analytic wherever h is. Apply exactly the harmonic half-disk propagation proof in the previous manuscript to F_l(z)=<T,exp(-l z.X)> for complex z in all n coordinates near a fixed real theta. For real theta the normalized jet polynomial in l has analytic coefficients (rescaling the affine pushforward by theta_y>0); the gap remainder is uniformly exponentially small. The support bound is poly(l)exp(-l H(Re z)), and the complex Taylor loss is O(|Im z|^2). The same barrier therefore yields the stronger local necessary condition

    Re H(theta+i eta) >= H(theta)

for theta near the selected real direction and eta sufficiently small, including variation of the imaginary vertical coordinate. This proof requires only the local tangent trace, not positive curvature.

There is a useful exact converse with a stronger, full-tube hypothesis.

**Theorem.** Let C be an open convex cone around a ray, contained after shrinking in a cone of directions making uniformly positive angle with some fixed vector e. Let H be a real analytic concave homogeneous degree-one function on C. Assume it extends holomorphically to the entire tube C+i R^n, with Re H(theta+i eta)>=H(theta) for all theta in C, eta in R^n. Then on every sufficiently small slope patch around that ray there exists a compact convex body K with local homogeneous lower support H, and a real compact distribution T supported in K with exact affine local trace delta(c-h(a)). Moreover T lies in H^(-s)(R^n) for every s>n/2 simultaneously. Its vertical Jth derivative gives delta^(J) and belongs to H^(-s) for every s>J+n/2. This theorem concerns existence of some body with the given support germ; it does not assert support in every smaller body sharing that local germ.

Proof: put F(z)=exp(-H(z)), so |F(theta+i eta)|<=exp(-H(theta)). For each theta in C define the tempered distribution S_theta as inverse Fourier transform in eta of the bounded smooth function F(theta+i eta), using Fourier kernel exp(-i eta.X). Cauchy-Riemann and Cauchy estimates on compact real theta sets give differentiability in the tempered distribution topology and

    partial_(theta_j) S_theta = -X_j S_theta.

For compact tests this ODE along a segment in C implies S=e^(theta.X) S_theta is a single distribution independent of theta. It is real by conjugation symmetry of H (identity theorem). Its support is contained in

    W={X: theta.X>=H(theta) for every theta in C}.

Indeed for a compact test phi supported in theta.X<=H(theta)-epsilon, use S=e^(lambda theta.X)S_(lambda theta), lambda>0. The bounded Fourier transform and the elementary L1 Fourier estimate by finitely many L1 derivatives give

    |<S,phi>| <= C exp(-lambda H(theta))
                       || Fourier(e^(lambda theta.X)phi)||_1
                 <= C_phi (1+lambda)^(n+1) exp(-lambda epsilon) ->0.

This proves the support statement for every theta. Concavity and homogeneity show that grad H(theta) belongs to W and touches its theta plane. W is full-dimensional since adding large positive multiples of e to such a contact produces interior points.

The projection X->theta.X is proper on W over bounded c intervals. To see the quantitative form, take theta in a compact subset of C and choose epsilon_0>0 with theta±epsilon_0 e_j in C for all coordinate vectors e_j. Their supporting inequalities bound |X_j| by C(1+|theta.X|) on W, uniformly for theta in the patch. Hence the pushforward of S_theta is tempered: a Schwartz test psi(c) composed with theta.X can be multiplied by a smooth cutoff in X/(1+|theta.X|^2)^(1/2), equal to one on W, to become a Schwartz function on R^n. This also proves convergence in the tempered topology of the pushforwards of chi(X/R) S_theta as R->infinity, for chi compact equal to one near zero.

Their Fourier transforms converge to F(theta+i tau theta). Indeed multiplication by chi(X/R) convolves the bounded continuous Fourier function by a Schwartz approximate identity; pointwise convergence on that line is uniform on compact tau sets, and a uniform bound proves distributional convergence. By one-variable holomorphic continuation of homogeneity, H((1+i tau)theta)=(1+i tau)H(theta). Thus the Fourier transform of the weighted pushforward is exp(-(1+i tau)H(theta)), and unweighting proves the exact pushforward of S is delta(c-H(theta)). In particular on affine theta=(-a,1) it is the requested delta. Equality of slices implies joint equality, since after localization the pushforwards depend smoothly on a as distributions.

The quantitative properness bound also makes all shallow slabs in a fixed small real direction patch lie in one common compact set. Choose a smooth compact cutoff chi equal to one on that set (including an open neighborhood), and put T=chi S. Its local shallow pushforward is unchanged. Choose K=W intersect a sufficiently large closed ball containing these contacts, supp T, and an interior point of W; then the lower support is H on the patch and T is supported in K. Finally F(theta+i eta) is bounded, so S_theta belongs to H^(-s) for every s>n/2 by the Fourier norm integral. Multiplication by chi exp(theta.X) preserves these spaces and gives the asserted T. Vertical differentiation proves the J version. This is a direct Fourier-Laplace construction, not an appeal to an unspecified Paley-Wiener extension.

The quadratic pencils in section 1 satisfy the full-tube condition on every cone where the real matrix pencil Q(theta)=theta_y Q_0+sum theta_i Q_i is positive definite, with l(theta) chosen with the appropriate sign so H=-l^T Q^(-1)l/4. For complex theta, Q=A+iB with A>0 real symmetric, hence Q is invertible (real part of the sesquilinear quadratic form positive). Write l=u+iv and Q^(-1)l=p+iq, with all letters real vectors/matrices. Then u=A p-B q, v=A q+B p and direct expansion gives

    u^T A^(-1)u - Re(l^T Q^(-1)l)
      = q^T(A+B A^(-1)B)q >=0.

So Re H(complex)>=H(real) throughout the tube. In particular these rank-jumping support germs also have exact coefficient-one delta jets and sharp Sobolev realization (possibly on the different compact W truncation above). The local complex inequality alone is not yet a sufficient condition; full tube extension is a stronger hypothesis.

## 3. Universal Sobolev lower bound without curvature or support restriction

For any compact distribution T in R^n having a nonzero local affine jet trace as above, even if support in K is not assumed, membership T in H^(-s) forces

    s > J+n/2.

Here is a short direct proof which extends the preceding positive-curvature backprojection proof. Write m=n-1. The Fourier slice identity is

    Fourier_c(J_a T)(tau)=Fourier(T)(-tau a,tau).

The change of variables (a,tau)->(-tau a,tau) has Jacobian |tau|^m. On a bounded slope patch and |tau|>=1, the H^(-s) Fourier integral therefore bounds

    integral da integral d tau (1+tau^2)^(m/2-s)
                          |Fourier_c(J_a T)(tau)|^2.

The small tau integral is finite by compact support of T and its smooth Fourier transform. Thus J_a T is in L^2 of slopes with values in H^(m/2-s) of c. Multiply by a fixed smooth cutoff of c-h(a) equal to one near zero and supported in the local band. Multiplication is bounded on every real Sobolev space, uniformly in a by translation invariance (no angular derivative estimate is needed). This leaves the finite jet. Its c Fourier transform is exp(-i tau h(a)) sum q_j(a)(i tau)^j. On a smaller positive-measure slope patch q_J is bounded away from zero and lower coefficients bounded, so the modulus is >=c |tau|^J for sufficiently large |tau|. Integrability requires 2J+m-2s<-1, proving the strict bound including equality exclusion. The argument is elementary Fourier slicing; the Sobolev loss itself is consistent with the classical Radon FIO theory and not claimed novel. Together with section 2 it gives an exact threshold for the full-tube class, including variable Hessian rank.

## 4. General rank-r necessity for supported derivatives of L^p densities

Let r be the maximal rank of -Hess h on a connected small slope ball. Analyticity lets us choose a still smaller patch where rank is constantly r, a principal r by r Hessian block is uniformly positive, and q_J is bounded away from zero (both nonvanishing conditions hold on dense open sets). The constant-rank theorem makes the contact image S an embedded local analytic r-manifold, after shrinking. Fix the test slope support compactly inside this patch.

We need a sharper volume estimate than the ordinary boundary collar. If X in K has gap 0<=g_a(X)=y-a.x-h(a)<=C epsilon for a in this compact test patch, let p=p(a). For any unit v in ker Hess h(a), the affine normal-fiber identity gives h(a±delta v)=h(a)±delta grad h(a).v for a fixed sufficiently small delta>0. Nonnegativity of the two gaps implies |v.(x-x_p)|<=C' epsilon. For any unit w, apply the same nonnegativity at a±sqrt(epsilon) w and the bounded second derivatives of h to get |w.(x-x_p)|<=C'' sqrt(epsilon). Together with the original gap this gives |X-p|=O(sqrt(epsilon)). The tangent space to S is the range of Dp(a)=(-Hess h,-a^T Hess h), and its orthogonal complement is spanned by (-a,1) and (v,0) for v in the Hessian kernel. The preceding bounds therefore give a normal displacement O(epsilon) (uniform condition numbers on the compact patch). A uniformly C^2 tangent graph of S now shows dist(X,S)=O(epsilon): move along S to the point with the same tangential displacement, whose second-order normal error is O(|X-p|^2)=O(epsilon). The compact patch lies away from the graph chart edge. Consequently the union of all relevant shallow caps is contained in an O(epsilon) tube of a compact r-dimensional graph, of n-volume O(epsilon^(n-r)). Rank zero is the same argument with a point contact.

The angular sublevel bound is O(epsilon^(r/2)), using the positive Hessian block and Fubini in the other slope coordinates as in the previous proof. For the backprojection test Phi_epsilon, every X derivative of order <=M is O(epsilon^(r/2-M)) on K and is supported there in the above tube. Pairing T=sum D^alpha f_alpha, |alpha|<=M, f_alpha in L^p supported K, against the same fixed nonzero jet test gives

    epsilon^(-J) <= C epsilon^(r/2-M+(n-r)(1-1/p))
                          sum ||f_alpha||_(L^p(tube)).

For finite p the final sum tends to zero by absolute continuity, so necessarily

    M-J > r/2+(n-r)(1-1/p),       1<=p<infinity,
    M-J >= n-r/2,                 p=infinity.

These strengthen the earlier rank-r order lower bound and reduce to the known sharp positive-curvature formulas when r=n-1. They do not presume the boundary is a smooth hypersurface at the contact stratum.

## 5. All these bounds are sharp on analytic separable ridges

Consider coordinates (u,w,y) in R^r times R^k times R, k=n-r-1>=1. Let g(u) be an analytic positive-Hessian lower graph (for r=0 a constant), and let psi(w) be a finite convex homogeneous degree-one function positive away from zero, e.g. a norm. Locally let K be the epigraph y>=g(u)+psi(w), compactly truncated far from the contact. Select transverse slopes b strictly inside the dual ball (psi(w)>b.w for w!=0). Then h(a,b)=h_r(a) is independent of b, and rank r, with contact (u_a,0,g(u_a)). By compact truncation we mean take sufficiently large local epigraph pieces to contain all shallow caps and support cutoffs; convex intersection with a large local box suffices. All statements can be made on an arbitrarily small such graph patch.

The minimum order J+ceil(r/2) is attained by taking the lower-dimensional optimal tangent-jet distribution in (u,y) from the previous manuscript and tensoring with the point mass at w=0. This gives q(a) independent of b and supported in K. For r=0 use the vertical Jth derivative of a point mass. Its H^(-s) membership for s>J+n/2 follows by the same tensor product: integrating the transverse Fourier variables changes the Sobolev exponent by k/2, and the lower-dimensional source has threshold J+(r+1)/2. For r=0 the point jet has the familiar threshold J+n/2.

For the supported derivatives-of-L^p bounds we give a different construction, which attains the stated sharp threshold for EVERY integer M satisfying it and for at least one nonzero analytic jet amplitude (arbitrary analytic factor A(a) in the curved slopes is allowed). It also works for arbitrary analytic g, not just quadratic g. Fix p,M as allowed above, choose large integer N>M, let L=N-M, beta=N-1-J, alpha=beta-r/2-k, and lambda=alpha+k+1>0. Choose N large enough alpha>0. By the analytic cap inverse in r dimensions choose, locally,

    F(u,g(u)+s)=s^(alpha+k) B(u,s),  s>0,
    B(u,s)=sum_(j>=0) B_j(u) s^j,

whose r-dimensional cap is exactly E^beta A(a), with any nonzero analytic A (r=0 take B=A constant). The hypothesis beta>=r/2 holds by choice of N. The coefficients B_j and finitely many tangential derivatives are bounded geometrically on smaller analytic charts.

Choose nonnegative nonzero H_0 in C_c^infinity(R^k) supported in a small ball of v such that psi(v)<1 and 1-b.v is bounded away from zero uniformly for the chosen slopes. For j>=1 set

    H_j(v)=1/B(lambda,j) integral_0^1
            t^(lambda-k-1)(1-t)^(j-1) H_0(v/t) dt.

All H_j have the same uniform compact angular support (radial contractions). A beta identity proves

    integral H_j(v)(1-b.v)^(-lambda-j) dv
      = integral H_0(v)(1-b.v)^(-lambda) dv = C_0(b).

Indeed substitute v=t z, and use the beta probability moment E[t^l]=(lambda)_l/(lambda+j)_l in the convergent binomial series; restrict b to a smaller slope patch with |b.v|<1 (or use analytic continuation within the positive region). C_0 is nonzero positive analytic. This identity is the key to avoiding the dependence on b of the higher Taylor coefficients.

Define, with t=y-g(u)>0,

    f(u,w,y)=t^alpha sum_(j>=0) B_j(u)t^j H_j(w/t),

zero for t<=0, with a smooth compact physical cutoff equal to one on all sufficiently shallow caps. Support lies in psi(w)<=t because of the angular support. For fixed u and measurement plane y=c+a.u+b.w, put E_u=c+a.u-g(u). If E_u<=0 there is no nonzero integrand except a null set. Otherwise set w=t v, so t=E_u/(1-b.v), and the Jacobian for w from v is E_u^k/(1-b.v)^(k+1) (matrix determinant lemma). Using the beta identity, integration in w gives exactly

    C_0(b) E_u^(alpha+k) sum B_j(u) E_u^j.

Then integration in u gives C_0(b) A(a) E^beta. For small E the entire integration lies in the cutoff-one neighborhood: positive Hessian confines u near u_a and the transverse angular support bounds t and |w| by O(E). Geometric convergence and bounded angular L1 norms justify the summation and integration; the next estimates prove still stronger convergence.

We verify that the Lth weak derivative in y (indeed all physical derivatives of order <=L) lies in L^p. Write nu=alpha-L=M-J-r/2-(k+1). The threshold means nu>-(k+1)/p for finite p or nu>=0 for infinity. For a derivative of H_j of order ell<=L, Minkowski and scaling give

    ||D^ell H_j||_p <= C/B(lambda,j)
           integral_0^1 t^(alpha+k/p-ell)(1-t)^(j-1) dt.

Interpret k/p=0 at infinity. The exponent is >-1 because alpha-L+1+k/p=nu+1+k/p>0 (finite p: >1-1/p>=0; infinity: >=1). The integral is bounded independently of j, and 1/B(lambda,j)=O((1+j)^lambda) for fixed lambda, by the elementary gamma ratio asymptotic or beta integral estimates. This also justifies differentiating in the weak sense under the integral. The same bounds hold after multiplying by bounded powers of v. In variables (u,w,t), each derivative of t^(alpha+j) H_j(w/t) through order L is bounded in angular L^p norm by a polynomial in j times t^(alpha+j-ell). Tangential derivatives act on B_j. The analytic coefficient geometric bounds therefore ensure convergence of the derivative series for small t. Integrate the normal volume dw dt=t^k dv dt; for the worst order L, finite-p integrability is precisely p nu+k>-1, and for infinity boundedness is nu>=0. Smooth coordinates t=y-g(u) preserve these local bounds. Extending by zero at t=0 creates no extra boundary term: on t=epsilon the L1-in-w norm of every derivative of order ell<L is O(epsilon^(alpha+k-ell)), whose worst exponent nu+k+1>0. Integration by parts and the limit epsilon->0 give the asserted weak derivatives. Cutoff derivatives elsewhere cause no issue since these same bounds hold on a slightly larger small compact chart, and cutoff can be taken supported there.

Finally T=partial_y^N f has local trace beta! C_0(b) A(a) delta^(J)(E), because beta=N-1-J is a nonnegative integer. It is the Mth vertical derivative of the supported L^p density partial_y^L f. This attains every integer M allowed by section 4, with nonzero jet and all strong endpoint distinctions. For k=0 the original positive-curvature result applies directly. Thus on separable ridges the order, Sobolev, and supported derivative-of-L^p thresholds are all exact. We do not claim arbitrary analytic dependence on transverse slopes b or nonseparable ridge sufficiency.

## 6. Reproducibility and residual question

[Scalar Lean checks](../sims/BomanQuadraticTube15.lean), Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, eleven axiom reports PASS with only propext, Classical.choice, Quot.sound: exact square completion, rank-jump minimizer identities, real/imaginary pencil identity, differentiation counts and strict Sobolev exponent. The matrix and analytic proofs above are prose proofs.

The prior local literature checked includes Boman's JGA 2022 paper (DOI 10.1007/s12220-022-01021-y), especially Lemma 3 and the strictly convex regularity result; the distinct global 2020/2021 ellipsoid rigidity theorems do not apply. Scoped searches for nonsmooth contact strata/rank-changing locally tangent-supported transforms did not return these constructions. The standard Fourier-slice, beta and Fourier-Laplace tools themselves are not claimed new. Independent review and exact scoped priority assessment of these companion results are pending.

The previous open rank-jump EXISTENCE question is resolved by section 1. Remaining geometric characterization: is every analytic support germ obeying the local homogeneous complex inequality realizable (on some body, or a prescribed body)? In particular the polynomial h=-a^2(1+b^2) from the prior manuscript and general nonseparable constant-rank contact strata remain unclassified. The full-tube condition is sufficient but stronger than the necessary local inequality. All original Boman priority/count decisions remain unchanged.
