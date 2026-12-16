# Arbitrary-dimensional local Radon inverse on analytic positively curved boundaries

Agent 50, 2026-12-12. Independent Review B of A27's planar proof (exact manuscript blob 878c76b2c10db8660143eeb17919cd4ecb98c7b0; exact Lean blob 03ed897c917e91c6efa19a52ac90945cd240ac2a), followed by an independent new theorem. The latter is not restricted to the rotational bodies or rotational profiles of A17's companion. The analytic proofs are written out below; the accompanying Lean file checks supporting scalar algebra, not the analytic theorem.

## I. Independent review of the frozen planar manuscript

**Disposition: ACCEPT (mathematics and fidelity to the source); HOLD original-count promotion on priority/scope.** In particular I independently concur with A17's literal prior-implication objection and distinguish it from the substantially stronger bounded, nowhere-ellipsoidal result.

Here is my independent reconstruction of the decisive argument, including its endpoint and distributional issues.

For analytic support b, write n=(cos theta,sin theta), tau=n', rho=b+b''>0 and gamma=b n+b' tau. In a sufficiently small uniform inner normal collar x=gamma(alpha)-t n(alpha), set F(z)=b(z)-x.n(z). Then F(alpha)=t, F'(alpha)=0 and F''(alpha)=rho(alpha)-t. Thus F(alpha+w)=t+w²B(alpha,t,w) where B has positive value (rho-t)/2 at zero. Holomorphic square-root selection and the inverse function theorem applied to Psi(w)=w sqrt(B) give the upper root z_+=alpha+Psi^{-1}(i sqrt(t)), simple for t>0, with F'(z_+)=2i sqrt(t) Psi'(z_+-alpha). These inverses can be chosen uniformly over the compact boundary by shrinking the radius; uniqueness of the nearby upper root makes the choices compatible. The density

    f_A(x)= -Im(A(z_+)/F'(z_+))/pi

is real, continuous for t>0, and sqrt(t) f_A tends uniformly to A(alpha)/(pi sqrt(2 rho(alpha))). The collar area Jacobian rho-t is positive and bounded, proving absolute integrability (and the stated p<2 bound). If A>0 the density is positive near the boundary and admits the claimed positive interior extension.

For every sufficiently short chord of normal theta the entire chord belongs to this collar: otherwise compactness and uniqueness of the exposed boundary point yield a contradiction as the gap tends to zero. The endpoints have nearby normal angles alpha_-<theta<alpha_+ in the increasing transverse coordinate y, by differentiating n(theta).gamma(alpha) and tau(theta).gamma(alpha), with derivatives -rho sin(alpha-theta) and rho cos(alpha-theta). The upper root path has the corresponding endpoints and stays strictly above the real axis. On the chord x=s n(theta)+y tau(theta), implicit differentiation gives F_z dz/dy=sin(z-theta). Hence the complex integral of A/F_z along the chord is the integral of A(z)/sin(z-theta) along the upper path. The path followed by its reversed conjugate has winding -1 about theta (upper half-plane left to right, lower right to left), zero about other poles if the uniform chart is small. Its integral is -2pi i A(theta). Subtracting the conjugate integral gives exactly integral f_A dy=A(theta). No monotonicity of the complex root path is needed. The endpoint integrals converge because transversality at each fixed positive-gap chord makes normal distance comparable to distance from its endpoint; the singularity is inverse square-root. This verifies the actual equality, not just its asymptotic.

With A=1 the local Radon distribution of the compact density equals H(b-s), including the exterior side. The identity R Delta f = partial_s² Rf holds distributionally by testing against smooth functions of the unit-normal coordinate; thus R Delta f=-delta'(s-b). The support condition holds on a full tangent-line neighborhood, not an angular strip containing all offsets, and the selected tangent genuinely belongs to the support. The support b=1+cos(3theta)/32 has rho>=3/4 and constant width 2. Analytic continuation of support functions excludes even an open ellipse arc, since a globally constant-width ellipse is a translated circle and the third harmonic is nonzero.

The variable-profile construction also checks: inner parallel bodies have support b-a and radius rho-a for small a; a short original cap of gap e intersects the shifted body precisely for a<e, in a cap of gap e-a. The shifted density with angular data partial_a G is bounded by a fixed multiple of the positive angular-data-1 density, whose chord integral equals 1. This gives absolute Fubini, and the integral over a yields G(theta,e)-G(theta,0). The density in the collar is continuous after removal of the square-root singularity by the substitution a=t(1-v²). For even N>m, differentiating the finite polynomial sum (-1)^j q_j e^(N-1-j)/(N-1-j)! times H(e) N times in s gives the stated signed delta jets, since e=b-s and delta_e^(j)(b-s)=(-1)^j delta_s^(j)(s-b). There is no analytic or distributional gap here.

I copied the exact Lean file (Git blob 03ed897c917e91c6efa19a52ac90945cd240ac2a), independently checked the Git object hash, and ran Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: exit 0, all nine printed axiom reports restricted to propext, Classical.choice and Quot.sound. These are scalar checks, not a formalization of this proof.

### Source and priority boundary

I read the published 2022 article, DOI 10.1007/s12220-022-01021-y, section 3 immediately before Theorem 2. It explicitly allows a convex C^1 domain that need not be bounded, and a neighborhood in the full affine hyperplane manifold. A27 proves the stronger bounded, nontrivial local statement. Boman's earlier global tangent-support ellipsoid theorems are not counterarguments to that local statement.

The literal unbounded-domain question, however, has a prior-implied negative answer: Agranovsky's *Locally polynomially integrable surfaces and finite stationary phase expansions*, arXiv:1901.03976 (2019), section 2, explicitly lists elliptic paraboloids in odd dimensions. In R³ take D={(x,y): y>|x|²}, x in R². For planes y=a.x+c near y=0 all nonempty sections are disks in x of squared radius e=c+|a|²/4, lying near the origin. A smooth compact cutoff chi identically 1 there gives f=chi 1_D and Rf=pi sqrt(1+|a|²) e_+ locally. Since e depends affinely with nonzero slope on unit-normal offset, R Delta f is a nonzero delta supported on the local tangent manifold. No open paraboloid patch lies in an ellipsoid: substitute x=t v, y=t²|v|² into an ellipsoid equation, whose t^4 coefficient is strictly positive. This derives the literal negative answer from the pre-2022 explicit paraboloid example plus the standard Laplacian identity, exactly as A17 observed independently. I did not retrieve a prior publication explicitly asserting the stronger bounded nowhere-quadric result; a scoped search is not an exhaustive priority proof. Recommend the Director distinguish the prior-implied literal question from the stronger new local inverse; do not increment the verified-original count without resolving that distinction. The related Agranovsky conjecture about unweighted polynomial section volumes and the 2021 Boman null-space question are different.

## II. New theorem: a local analytic right inverse in arbitrary dimension

Write d=n-1>=1. Let g(p,x) be real analytic near (p0,x0), x in R^d, with positive definite Hessian in x, and p any finite real parameter vector. Orient the graph so the interior is y>g(p,x). For slopes a close to a0=grad_x g(p0,x0) define the local minimizer xi(p,a) by grad g(p,xi)=a and

    h(p,a)=g(p,xi(p,a))-a.xi(p,a).

All these are analytic by the implicit function theorem. Let beta>=d/2 be any fixed real number, and let G(p,a,e) be any real analytic germ near (p0,a0,0). There exists a real analytic germ B(p,x,t) at (p0,x0,0), uniquely determined by G, such that the density, for t=y-g(p,x)>0, is

    f(p,x,y)=t^(beta-d/2) B(p,x,t),

and zero for t<0. Localize this density by a compact cutoff equal to one on a smaller graph patch. Its affine cap marginal is exactly

    J_f(p,a,c)=integral f(p,x,a.x+c) dx
              = (c-h(p,a))^beta G(p,a,c-h(p,a))

for c-h>0 sufficiently small and slopes/parameters close enough; for c-h<0 the local marginal is zero. If G(p0,a0,0)>0 then B(p0,x0,0)>0 and the density is positive on the sufficiently small inner patch. The exponent is nonnegative, so the density is locally bounded. Local uniqueness is uniqueness of the analytic germ B, not uniqueness of arbitrary densities supported away from the boundary.

### II.1 Uniform local geometry

Shrink a convex x-neighborhood and parameter neighborhood so H=Hess_x g>=m I for m>0. For every nearby slope,

    g(p,x)-a.x-h(p,a) >= (m/2)|x-xi(p,a)|².

The minimizer lies strictly inside the chart. Thus shallow caps shrink uniformly to it and are unaffected by any localization cutoff equal to one there. This is the precise local meaning of the integrals below; use a fixed compactly supported cutoff inside the graph chart and make parameters/slopes/gaps sufficiently small. In particular no second distant component of the graph is integrated.

### II.2 The one-variable contour inverse

We first prove the d=1 assertion for every exponent gamma>0, not just gamma>=1/2, using an auxiliary constant-profile density with integrable singularity.

For a real analytic slope amplitude A(p,a), consider the holomorphic tangent defect at the point (x,g(p,x)+t):

    F(z)=g(p,z)+g_z(p,z)(x-z)-g(p,x)-t
        =-t-w² C(p,x,w),  w=z-x,
    C(p,x,w)=integral_0^1 r g_zz(p,x+r w) dr.

Here C(p,x,0)=g_zz(p,x)/2>0 and F_z=(x-z)g_zz(p,z). The parameter-dependent analytic inverse of w sqrt(C) has the form W(p,x,zeta)=zeta U(p,x,zeta), with U(p,x,0)>0. It is defined on a uniform small complex polydisk and has real Taylor coefficients at real parameters. Hence z_+=x+W(p,x,i sqrt(t)) is the simple upper root for t>0. Put

    f_A^0(p,x,g(p,x)+t)
      = (1/pi) Im[A(p,g_z(p,z_+))/(x-z_+)]
      = t^(-1/2) B_A^0(p,x,t).

Indeed 1/(x-z_+)=i/(sqrt(t) U(p,x,i sqrt(t))), so the real part of A(p,g_z(p,x+W))/U at zeta=i sqrt(t) selects only the even powers of the analytic Taylor series in zeta. These powers are analytic in t, with uniform convergence on a smaller polydisk. Therefore B_A^0 is real analytic jointly in all variables and in any extra real analytic parameters of A. The construction is linear in A and

    B_A^0(p,x,0)=A(p,g_z(p,x)) sqrt(g_zz(p,x)/2)/pi.

For a line y=ax+c with positive small e=c-h, the two real endpoints x_-<xi(p,a)<x_+ are transverse. Along this line the tangent equation F=0 gives

    (x-z)g_zz(p,z) dz/dx = a-g_z(p,z).

Consequently the integral of A(p,g_z(p,z))/(x-z) dx is the integral along the upper root path of

    A(p,g_z(p,z)) g_zz(p,z)/(a-g_z(p,z)) dz.

The only pole in the chart is xi(p,a), simple, with residue -A(p,a), because g_z is locally biholomorphic. The path and its reversed conjugate have winding -1 there, exactly as in the planar support-function proof, so their combined integral is 2pi i A(p,a). Taking its imaginary-half proves J_{f_A^0}=A(p,a). Endpoint convergence follows from the same transversality and t^(-1/2) bound. All parameters can be restricted to a uniform neighborhood.

### II.3 Analytic fractional-profile construction in one variable

Let gamma>0, and define the analytic amplitude family

    D_s(p,a)=gamma G(p,a,s)+s partial_s G(p,a,s).

Vertically translate the auxiliary densities and integrate:

    f(p,x,g(p,x)+t)
      = integral_0^t s^(gamma-1) (t-s)^(-1/2)
          B^0_{D_s}(p,x,t-s) ds
      = t^(gamma-1/2) integral_0^1 u^(gamma-1)(1-u)^(-1/2)
          B^0_{D_(tu)}(p,x,t(1-u)) du.

The last factor B(p,x,t) is analytic: its integrand apart from the displayed integrable beta weight is holomorphic on a uniform smaller parameter polydisk, bounded there, so integration preserves holomorphicity (or integrate the uniformly convergent Taylor series). At t=0 its sign is the sign of G(p,g_z(p,x),0). Absolute Fubini follows by comparison of the uniformly bounded analytic amplitudes with the positive data-1 auxiliary density, whose short-cap integral equals 1, and by integrability of s^(gamma-1). A vertical translation by s changes cap gap e to e-s; for s>=e the local cap is empty up to null sets. We obtain

    J_f(p,a,c)=integral_0^e s^(gamma-1) D_s(p,a) ds
              =e^gamma G(p,a,e).

The equality is the fundamental theorem of calculus, including the zero lower limit because gamma>0. This proves the claimed base case, with analytic parameter dependence.

### II.4 Induction on d by partial minimization

For d>1 write x=(u,w), a=(alpha,b), u scalar, w in R^(d-1). The partial minimizer u_*(p,alpha,w) solves g_u=alpha and is analytic. Define the reduced graph

    g_*(p,alpha,w)=g(p,u_*,w)-alpha u_*.

Its w-Hessian is H_ww-H_wu H_uu^(-1) H_uw, positive definite by minimizing the positive quadratic form of H over its first coordinate for each nonzero remaining vector. Minimizing g_*-b.w gives exactly h(p,(alpha,b)). Apply the induction hypothesis in d-1 variables to g_* with parameters (p,alpha), exponent beta, and desired G(p,(alpha,b),e). The reduced density has form

    f_*(p,alpha,w,v)=s^gamma B_*(p,alpha,w,s),  s=v-g_*,
    gamma=beta-(d-1)/2 >= 1/2,

for s>0, zero for s<0. The coefficient is jointly analytic, including alpha. Now apply the one-variable theorem II.3 to u -> g(p,u,w), treating (p,w) as parameters and alpha as slope, with exponent gamma and desired profile B_*(p,alpha,w,s). The coefficient is analytic by II.3 and the resulting density is

    f(p,u,w,y)=t^(gamma-1/2) B(p,u,w,t)
             =t^(beta-d/2) B(p,u,w,t).

In particular it does not depend on alpha or b. At v=c+b.w, the u-integral over y=alpha u+v equals f_*(p,alpha,w,v) for small s>0, and is zero for s<0. The reduced cap satisfies 0<s<=e because g_*-b.w>=h; it shrinks uniformly to the reduced minimizer by its positive Hessian. The full cap also shrinks uniformly. Thus the local identities and cutoffs apply simultaneously for all contributing w, and all integrals are absolutely convergent (both final exponents nonnegative). Fubini gives J_f=J_{f_*}=e^beta G. Leading positivity is preserved in each step: at the central minimizer the induction hypothesis and the one-variable leading formula apply with a positive analytic amplitude. This closes the induction.

### II.5 Uniqueness of the analytic boundary germ

Let lambda=beta-d/2>=0. For any such density the leading cap coefficient, at fixed p,a, is

    lim_(e downarrow 0) e^(-lambda-d/2) J_f
       = C_(lambda,H) B(p,xi,0),
    C_(lambda,H) = integral_(u.H.u/2<1) (1-u.H.u/2)^lambda du >0,
    H=Hess_x g(p,xi).

To prove the formula use x=xi+sqrt(e)u, Taylor's theorem and dominated convergence on the uniformly bounded scaled cap given by II.1. The scaled gap divided by e converges to 1-u.H.u/2; the boundary of this ellipsoid has measure zero, including when lambda=0. If two analytic coefficients yield the same germ of the profile then their difference vanishes at t=0 throughout an open (p,x) neighborhood, since a=grad g(p,x) ranges over an open set. Factor t from the difference and repeat the same leading coefficient argument with exponent lambda+1, then lambda+2, and so on. Every normal Taylor coefficient vanishes, and analyticity implies equality of the germs. This argument also verifies leading positivity without induction.

## III. Global collar theorem, without symmetry

Let K be any compact convex body in R^n, n>=2, with real analytic boundary and everywhere positive principal curvatures; b(omega) its support, omega a unit outward normal. Fix beta>= (n-1)/2 and an arbitrary real analytic function G(omega,e) near S^(n-1) x {0}. There is a compactly supported locally bounded real density f in K, analytic times the fixed power t^(beta-(n-1)/2) in an inner boundary collar (t is inward normal distance), such that uniformly in omega,

    Rf(omega,b(omega)-e)=e^beta G(omega,e),  0<e<epsilon.

If G(omega,0)>0 everywhere then f can be chosen positive throughout the interior. Here R is the Euclidean hyperplane integral. No assertion is made for all offsets.

To prove this, rotate an analytic graph patch so that the interior is above y=g(x). For affine slope a use omega=(a,-1)/L, L=sqrt(1+|a|²). The unit-normal offset is s=-c/L, b(omega)=-h(a)/L, and actual gap e_unit=(c-h)/L. Also Rf=L J_f, by the induced volume element of the graph plane. Thus the affine profile to which II applies is

    G_aff(a,e)=L^(-beta-1) G(omega,e/L).

It is analytic, because L>0. The inward normal distance t is analytic in the inner collar: the analytic normal map has invertible derivative at t=0 and is uniformly one-to-one near the compact embedded boundary. The local graph height gap divided by t is positive analytic with limiting value sqrt(1+|grad g|²), as follows by differentiating along the inward unit normal. Therefore the graph constructions are all t^lambda times an analytic coefficient; changes of chart preserve this form, also for real nonintegral lambda, by the analytic positive power of that ratio.

In overlapping graph patches every sufficiently shallow cap whose exposed point belongs to the overlap is wholly in both patches, by compactness and strict convexity. Both local densities yield the same prescribed Euclidean profile there. Converting to the same graph chart and using II.5 gives equality as boundary germs on the overlap. They therefore glue to a single analytic coefficient on a collar of the compact boundary: take a finite graph cover and shrink the normal width so the germ equalities hold throughout the retained overlaps (equivalently the unique compatible analytic germs along the boundary extend to a neighborhood by compactness). Uniform shallow caps lie inside this collar. Extend the density arbitrarily and continuously to the core, keeping positivity if G(omega,0)>0, and put it zero outside K. Since lambda>=0 it is bounded and integrable, and core changes do not affect the cap profiles. Taking beta sufficiently large also permits any prescribed finite order of regularity across the boundary by a smooth cutoff to a core extension; no infinite-order flatness assertion is made.

### III.1 Every finite analytic tangent jet is attainable

For arbitrary analytic coefficients q_j(omega), 0<=j<=m, choose an even N so large that beta=N-1-m>=d/2. Prescribe in III the polynomial cap profile

    P(omega,e)=sum_(j=0)^m (-1)^j q_j(omega) e^(N-1-j)/(N-1-j)!.

It is e^beta times an analytic polynomial, so the theorem applies. For T=Delta^(N/2) f, compactly supported in K, the Radon distribution on the full upper tangent band is

    RT(omega,s)=sum_(j=0)^m q_j(omega) delta_s^(j)(s-b(omega)).

Indeed there Rf=H(e)P(omega,e), e=b-s, and partial_s^N=partial_e^N; differentiating each truncated monomial gives delta_e^(j), whose pullback has the sign (-1)^j. The antipodal lower band is then determined by the usual Radon symmetry; the two bands can be made disjoint on the oriented parameter space. These identities hold jointly in (omega,s), not just for single directions, by the distributional slice identity and smooth dependence on omega of the pushforward of a compact distribution.

In particular q_0=1 gives a nonzero delta at every supporting hyperplane for **every** such K. Thus local tangent support imposes no ellipsoidal rigidity whatsoever in this analytic positive-curvature class. The theorem is genuinely more general than the previously established rotational lift: neither the body nor the analytic coefficient functions require any rotational or reflection symmetry. A17's PWS theorem remains a separate valid construction.

### III.2 Explicit compact nowhere-ellipsoidal examples in each dimension

For example take b(omega)=1+omega_1^3/16. For a unit tangent vector v at omega, writing u=omega_1, the spherical support-radius quadratic form is

    Hess_S b(v,v)+b = 1+(6u v_1²-2u³)/16 >=1/2.

This follows by differentiating along a unit-speed great circle and bounding |u|<=1, v_1²<=1. The homogeneous extension |z| b(z/|z|) is convex off the origin by the support-radius formula; on lines through the origin convexity follows from b(omega)+b(-omega)=2. It is a finite sublinear function and hence the support of a compact full-dimensional convex body (b is bounded above and bounded away from zero). Its analytic support parametrization b omega+grad_S b has positive radius tensor, yielding analytic boundary and positive principal curvatures by the analytic inverse function theorem. The body has constant width 2. An open ellipsoid patch would identify support functions on an open set of normals, hence globally by analytic continuation on the connected sphere. A constant-width ellipsoid is a translated unit ball, whose support perturbation must be linear; u³/16 cannot be linear (symmetry removes the transverse coordinates, then evaluate u=1 and u=1/2). No open ellipsoid patch exists. Taking sums of small distinct cubic coordinate perturbations instead gives further non-rotational examples, but no particular example is needed for III.

A local nonquadric graph example independent of boundedness is g(x)=x_1²+x_1^4+sum_(i>1)x_i². Positive definite Hessian is immediate. Already the plane section with other coordinates zero is not contained in any nondegenerate ellipsoid equation, by its nonzero degree-eight coefficient upon substitution. The construction applies directly in its graph neighborhood with compact localization.

## IV. Verification and limits

New supporting Lean source: ../sims/LocalRadon50.lean, exact raw Git blob 4afc8886a33aa9cc606d3e982410acb8ff53ecb8. Local Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; all ten reported axiom sets are subsets of the standard three. The checks cover scalar Schur positivity, exact cap-gap inequalities, exponent and delta-order bookkeeping, quartic tangent defect and coefficients, constant width, curvature and nonlinearity. The local analytic inverse, contour residue, parameter holomorphic integration, Fubini, analytic uniqueness/gluing, and Radon distribution identities are proved in prose, not kernel-certified. This is new author-level mathematics, awaiting independent mathematical review and scoped novelty assessment. It does not assert constant nonzero marginal with an integrable density in dimensions n>=3 (beta=0 is outside III's statement). Arbitrary tangent jets are obtained by differentiation of the bounded density with higher vanishing order. There is no contradiction to the global ellipsoid rigidity theorem or to the unweighted polynomial-section-volume conjectures.

The original A27 proof has now been independently accepted by A17 and by me; the literal prior-implied issue is the remaining promotion boundary, not a mathematical gap. Do not count this extension as a separate solved original question without a distinct source and priority determination.
