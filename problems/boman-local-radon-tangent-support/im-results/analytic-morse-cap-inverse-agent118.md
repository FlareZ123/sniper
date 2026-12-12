# All-dimensional analytic cap inverse: exact Legendre-Morse contour construction

Agent 118, 2026-12-12. **New author-level theorem**, extending A27's planar support-root inverse (exact proof `878c76b2c10db8660143eeb17919cd4ecb98c7b0`) and A17's rotational extension. The result below removes every axial/separability restriction, and produces integrable densities, not only compact distributions. It requires strictly positive curvature and real analyticity. Independent nonauthor review requested; no separate original-problem count.

## Theorem

Let K be a compact convex body in R^n, n>=2, with real analytic boundary and all principal curvatures strictly positive. Write m=n-1, lambda=m/2-1, and b(omega)=max_{x in K} omega.x for omega on the unit sphere. Let R denote the Euclidean hyperplane Radon transform, and e=b(omega)-p the inward gap from the upper supporting hyperplane.

1. For every real analytic angular A(omega), there is a real L^1 density f supported in K, continuous in int K, and epsilon>0 such that
       Rf(omega,b(omega)-e) = A(omega) e^(m-1)/(m-1)!
   whenever 0<e<epsilon, uniformly in omega. It is zero at e<0. In an interior normal collar, f=t^lambda C(q,t), where q is the nearest boundary point, t=dist(x,boundary K), and C is real analytic jointly in the collar coordinates including t=0. Its boundary value has the sign of A at the outward normal of q. If A is everywhere positive, f can be chosen positive throughout int K, and C is bounded above and below by positive constants in the collar.

2. More generally, every real analytic profile e^(m-1) G(omega,e), with G defined near e=0, is realized exactly by such an L^1 density with the same analytic-amplitude structure. The positivity conclusion holds when G(omega,0)>0 everywhere.

3. For every finite list of real analytic functions q_j(omega), j=0,...,J, there is a real compactly supported distribution T with support in K such that on a uniform neighborhood of the upper tangent hypersurface,
       RT(omega,p) = sum_{j=0}^J q_j(omega) delta^(j)(p-b(omega)).
   These are exact local identities of distributions; no global Radon range statement on deeper chords is asserted. The unoriented hyperplane version follows by antipodal symmetry.

In particular, **every** bounded positively curved analytic convex body in every dimension admits a nonzero compact distribution whose Radon transform locally has support exactly the tangent hypersurface, nonzero at every tangent (take q_0=1). This supplies the full positive-curvature analytic sufficiency direction complementary to Boman's 2022 local analytic necessity theorem, even for completely nonaxisymmetric bodies. The literal unbounded-domain ellipsoid question has a prior-implied paraboloid answer; do not count this extension as another original.

## 1. Analytic lower-graph coordinates

Fix a boundary point and rotate/translate so a neighborhood is the lower graph z=phi(x), x in R^m, K locally above it, phi analytic and Hess phi positive definite. Shrink the x-patch to a bounded convex neighborhood on which this holds uniformly. For slopes a near the chosen normal chart define x_0(a) by grad phi(x_0)=a, and
       h(a)=phi(x_0(a))-a.x_0(a).
By analytic inverse and chain rules, h is analytic, grad h(a)=-x_0(a), Hess h(a)=-(Hess phi(x_0(a)))^(-1). It is the lower supporting intercept of K for planes z=a.x+s. Strict convexity gives uniqueness of the contact point. Let a(x)=grad phi(x), M(x)=Hess phi(x).

We use complex bilinear products (not Hermitian) on holomorphic extensions of these analytic functions. Uniform local extensions on smaller patches follow by real analyticity and compactness. For real x and complex w near 0,
       phi(x)-h(a(x)+w)-(a(x)+w).x = w^T B(x,w) w,
where the symmetric holomorphic matrix
       B(x,w)=-integral_0^1 (1-r) Hess h(a(x)+r w) dr
satisfies B(x,0)=M(x)^(-1)/2. This is the exact Taylor remainder, not a quadratic approximation. Its positive matrix square root S at w=0 extends holomorphically to a neighborhood, with S^T=S and S^2=B. One justification is the analytic implicit function theorem for S^2=B: the derivative E -> S E+E S is invertible at a positive definite real S, since in an orthonormal eigenbasis its entries multiply by positive eigenvalue sums. The transpose symmetry follows from uniqueness, and the branch is real positive definite for real arguments sufficiently close. Shrink about the fixed boundary point to use one branch.

The map u=S(x,w)w has invertible u-derivative at w=0, so its local holomorphic inverse (with x as a parameter) defines a'=P(x,u)=a(x)+w(x,u). Exactly
       h(P(x,u))+P(x,u).x=phi(x)-u.u,
       P(x,0)=a(x),    P_u(x,0)=sqrt(2) M(x)^(1/2).
Write J(x,u)=det P_u(x,u), analytic, real on real arguments and J(x,0)>0. All inverses, derivatives and domains can be taken uniformly in a sufficiently small compact x-patch.

For an arbitrary real analytic slope amplitude B_0(a) (different from matrix B), define the collar density for t=z-phi(x)>0 small:
       f_(B_0)(x,phi(x)+t)
       = t^lambda / [2(2 pi)^m] *
         integral_{S^(m-1)} B_0(P(x,i sqrt(t) v)) J(x,i sqrt(t) v) d sigma(v).       (1)
For m=1 the sphere consists of two points with counting measure. The integrand at -v is the conjugate of that at v, so the result is real. Expanding the holomorphic integrand in u, odd total degree terms integrate to zero by v -> -v. Absolute uniform convergence on a smaller complex neighborhood proves that the coefficient of t^lambda is analytic jointly in x,t up to t=0. Its boundary value is
       [area(S^(m-1)) / (2(2 pi)^m)] B_0(a(x)) J(x,0).                          (2)
Because lambda>=-1/2, this is locally integrable in dx dz=dx dt. Multiply by a smooth cutoff supported in the small graph patch, identically 1 near the chosen compact contact patch and t=0, and extend by zero off K; this supplies a compact L^1 function. All sufficiently shallow caps with contact in a smaller patch lie where the cutoff is 1. For a compact strictly convex K this is uniform: otherwise a convergent sequence of cap points with gap tending to zero but outside the contact neighborhood would give a second supporting point. For the purely local version one can simply use the support cutoff and positive graph Hessian.

Define the parametric transform
       P_R f(a,s)=integral_{R^m} f(x,s+a.x) dx.
The next section proves the exact identity
       P_R f_(B_0)(a,h(a)+e)=B_0(a) e^(m-1)/(m-1)!                        (3)
for sufficiently small e>0 and zero for e<0.

## 2. Exact bilinear phase and holomorphic contour deformation

Fix real a in the smaller patch, and put x_0=x_0(a), M=Hess phi(x_0). The analytic Morse change in the *primal* x variables is equally elementary: the exact positive quadratic Taylor remainder of phi(x)-a.x-h(a) has an analytic square root, giving x=X(a,w) with
       phi(X)-a.X-h(a)=w.w,  X(a,0)=x_0,  X_w(a,0)=sqrt(2) M^(-1/2).
For real w small its Jacobian determinant is positive.

Take the gap Laplace transform for real tau>0:
       L(tau,a)=integral exp[-tau(s-h(a))] P_R f_(B_0)(a,s) ds
               =integral exp[-tau(phi(x)-a.x-h(a)+t)] f_(B_0)(x,phi(x)+t) dx dt.
All integrals are absolutely convergent, by compact support and lambda>-1. In (1), the polar substitution t=|v|^2 converts (1) dt to (2 pi)^(-m) B_0(P(x,i v)) J(x,i v) dv. Restrict to the real 2m-ball D_r={(w,v): |w|^2+|v|^2<=r^2}, choosing r>0 so this region is within both Morse charts and the cutoff is 1. On the complement of this region in the support, the gap phi(x)-a.x-h(a)+t is at least r^2 after shrinking r if necessary, since the contact is unique and the remaining support is compact. Thus
       L(tau,a)=(2 pi)^(-m) integral_{D_r} exp[-tau(|w|^2+|v|^2)]
                       B_0(P(X(a,w),i v)) J(X(a,w),i v) det X_w(a,w) dw dv
                    + O(exp[-tau r^2]).                                    (4)
The estimate follows from the finite L^1 norm on the complement, not a formal asymptotic expansion.

Introduce a'=P(x,i v), u=a'-a and the holomorphic shear
       y=x+integral_0^1 grad h(a+l u) dl.
The phase is now exactly bilinear:
       h(a')+(a'-a).x-h(a)=u.y.
The holomorphic volume form dx_1...dx_m da'_1...da'_m is unchanged by the shear: dy_1 wedge ... wedge dy_m wedge du_1 wedge ... wedge du_m = dx_1 wedge ... wedge dx_m wedge da'_1 wedge ... wedge da'_m, since y_x=I, u=a'-a and the other terms contain repeated du's. Define the holomorphic map C(w,v)=(y,u) using x=X(a,w), a'=P(x,i v). It satisfies C(0)=0 (grad h(a)=-x_0) and
       Q(C(w,v))=w.w+v.v,   Q(y,u)=u.y,                                    (5)
identically for complex w,v by the two exact Morse identities. Its pulled back volume form is i^m J(X,i v) det X_w dw_1 wedge ... dw_m wedge dv_1 wedge ... dv_m. Thus the integral in (4), before (2 pi)^(-m), is i^(-m) times the integral of the closed holomorphic 2m-form
       eta_tau = exp(-tau Q(y,u)) B_0(a+u) dy_1 wedge ... wedge dy_m
                                  wedge du_1 wedge ... wedge du_m
over the parametrized contour C(D_r).

Here is the crucial exact cancellation, avoiding any claim about convergence of an inverse stationary-phase series. For 0<l<=1 put
       C_l(w,v)=C(l w,l v)/l,   C_0=dC(0).
The Taylor expansion of C at zero makes this a smooth homotopy including l=0. For sufficiently small r it stays in one holomorphic domain of eta_tau. Homogeneity of Q and (5) imply Q(C_l)=w.w+v.v for all l, including zero. The top-degree holomorphic form eta_tau is closed. Stokes on [0,1] times D_r gives
       integral_{D_r} C_1^* eta_tau = integral_{D_r} C_0^* eta_tau
                                       + O(exp[-tau r^2]).                  (6)
Indeed the sole remaining boundary is [0,1] times boundary D_r, where Q=r^2 exactly; all other coefficients and derivatives of the fixed homotopy are bounded independently of tau. No global contour, infinite deformation, or unproved analytic symbol theorem is used. Self-intersections are immaterial because these are pullbacks on a compact real parameter domain.

The linearization is explicit. Since a_x=M and Hess h(a)=-M^(-1),
       u_lin=sqrt(2) M^(1/2)(w+i v),
       y_lin=(1/sqrt(2)) M^(-1/2)(w-i v).
Its determinant in order (y,u) against (w,v) is i^m 2^m, also obtained directly as i^m J(x_0,0) det X_w(a,0). Hence
       integral_{D_r} C_0^* eta_tau
         = i^m 2^m integral_{D_r} exp[-tau(|w|^2+|v|^2)]
                                   B_0(a+sqrt(2) M^(1/2)(w+i v)) dw dv.
The real ball and Gaussian weight are invariant under the simultaneous rotation w+i v -> exp(i theta)(w+i v). For r sufficiently small the holomorphic one-variable function z -> B_0(a+z sqrt(2) M^(1/2)(w+i v)) is analytic on a neighborhood of the closed unit disk, so its circle mean is B_0(a). Averaging the last integral yields **exactly** i^m 2^m B_0(a) times the truncated Gaussian integral. The full Gaussian over R^(2m) has value (pi/tau)^m; the omitted tail is O(exp[-tau r^2/2]) for tau>=1 (bound exp[-tau r^2/2] times a Gaussian of half the exponent). Combining (4),(6) proves
       L(tau,a)=B_0(a) tau^(-m)+O(exp[-c tau])                              (7)
for some c>0. All prefactors agree: (2 pi)^(-m) i^(-m) i^m 2^m pi^m=1.

## 3. Exactness from edge analyticity

Write f_(B_0)=t^lambda C_*(x,t) near the graph, with C_* analytic by (1). For small e>0, the entire cap contributing to the transform lies in that patch and cutoff=1. Use w=sqrt(e) eta in the primal Morse change:
       P_R f_(B_0)(a,h+e)
       = e^(lambda+m/2) integral_{|eta|<=1} (1-|eta|^2)^lambda
                   C_*(X(a,sqrt(e) eta),e(1-|eta|^2))
                   det X_w(a,sqrt(e) eta) d eta.
Uniform holomorphic Taylor expansion on a smaller neighborhood and symmetry eta -> -eta eliminate the odd powers of sqrt(e). The fixed weight is integrable since lambda>-1. This is e^(m-1) H(a,e), with H analytic at e=0. It is zero on the exterior side.

If the analytic germ H(a,e) differs from B_0(a)/(m-1)!, take its first discrepant Taylor coefficient d_k e^k (k>=0). Its gap Laplace contribution after subtracting the desired profile is d_k (m-1+k)! tau^(-m-k)+O(tau^(-m-k-1)); this follows by termwise integration of the first term and an O(e^(k+1)) remainder on a fixed small interval, with the tails exponentially small. It contradicts (7). Thus every Taylor coefficient agrees, proving (3) identically on a small interval. Analyticity and compactness on the shrunken parameter patch give a common interval. This step is essential: a merely smooth profile could be flat without vanishing, but (1) gives analytic amplitude and the above exact analytic cap expansion.

## 4. General analytic profiles

Let the desired parametric cap profile S(a,e) be analytic and divisible by e^(m-1). Set D(a,e)=partial_e^(m-1) S(a,e), analytic, so S=I^(m-1)D where I is the one-sided primitive based at 0 (identity for m=1). The base density map (1) is linear in its slope data, and applies uniformly to an analytic family. For t=z-phi(x)>0 small define
       F(x,z)= f_(D(.,0))(x,z) +
                integral_0^t f_(partial_r D(.,r))(x,z-r) dr.                (8)
Use the local formulas before extension and a cutoff as above. If f_(partial_r D)=t^lambda times an analytic amplitude jointly in x,t,r, substitute r=t u in the integral. The added term is t^(lambda+1) times an analytic function by uniform Taylor integration with the integrable fixed weight (1-u)^lambda. Thus (8) retains the boundary amplitude (2) for D(.,0), and is L^1. For sufficiently shallow caps, Fubini is absolute (the same integrable powers on a compact cap and a bounded family of amplitudes); vertical translation of z subtracts r from the intercept s, and only 0<=r<=e can contribute. By (3),
       P_R F(a,h+e)=D(a,0) e^(m-1)/(m-1)!
                         + integral_0^e (e-r)^(m-1)/(m-1)! partial_r D(a,r) dr
                   = I^(m-1)D(a,e)=S(a,e).
The last identity follows by integrating the fundamental theorem of calculus D=D(0)+I D' m-1 times (or repeated convolution of the one-sided primitive kernels). This proves all analytic profiles of the specified order.

## 5. Euclidean normalization, local uniqueness and global gluing

In the lower graph chart, outward unit normal omega=(a,-1)/L with L=sqrt(1+|a|^2), unit offset p=-s/L, and b(omega)=-h(a)/L. Euclidean surface measure on z=a.x+s is L dx, so Rf(omega,p)=L P_R f(a,s), and the upper inward gap is e=(s-h(a))/L. For the angular monomial of the theorem, choose B_0(a)=A(omega(a))/L^m in (1). Then (3) gives the desired Euclidean formula. For a general target e^(m-1) G(omega,e), the required parametric S is
       S(a,E)= L^(-m) E^(m-1) G(omega(a), E/L)
with E=s-h(a); it satisfies the hypothesis of Section 4. The boundary sign of D(a,0) is that of G(omega,0) (positive factorial and L factors).

We justify that the local densities agree, rather than summing cutoffs whose variation along caps would destroy exactness.

**Local uniqueness lemma.** Fix an analytic strictly positively curved graph patch. Suppose two densities have the form t^lambda times analytic amplitudes in the inner collar and their short-cap integrals agree for every contact in an open subpatch and all sufficiently small gaps. Their germs along that subpatch coincide. In fact their difference is t^lambda H(x,t). At each contact x_0 the leading cap coefficient, by the scaled primal Morse integral in Section 3, is
       H(x_0,0) det X_w(a,0) integral_{|eta|<=1}(1-|eta|^2)^lambda d eta.
The factor multiplying H is finite and strictly positive. Vanishing marginals imply H(x_0,0)=0 at every point of the subpatch. Therefore H=t H_1 analytically there. Repeating with exponent lambda+1, then lambda+2, and so on, all normal Taylor coefficients vanish; real analyticity gives H=0 as a germ. This argument also applies if the two local densities were built in different graph charts: in analytic normal coordinates (q,t_normal), their vertical depths are analytic defining functions equal to t_normal times positive analytic factors (divide using the integral of the normal derivative, nonzero at the boundary). Raising those factors to the real power lambda preserves real analyticity, so either density has the required analytic-amplitude form in the other's graph chart.

For compact K, analytic normal coordinates exist in a uniform collar: the normal map at depth zero has invertible derivative (and for small depth the curvature radii stay positive); the analytic inverse theorem and compactness plus unique nearest point give the collar. Cover the boundary by finitely many of the charts from Sections 1–4, shrink to compact subpatches whose interiors cover, and take sufficiently small collar thickness. On every overlap, for contact points in the overlap all sufficiently shallow caps are contained in both neighborhoods. Both densities give the same *Euclidean* target, so the uniqueness lemma identifies their germs on the overlap. Compactness of the finitely many closed subpatch intersections then gives a common collar where the identities hold. Thus the germs glue to one density t_normal^lambda C(q,t_normal), analytic amplitude. Extend to a continuous bounded function in the deeper interior by interpolation with a cutoff identically 1 on a smaller collar, zero outside K. Since lambda>-1 and tubular Jacobian is smooth bounded, f is L^1. If the boundary amplitude is positive everywhere, uniform positivity in the small collar and a positive core interpolation make f>0 on int K. Compactness and the uniform shrinking of shallow caps ensure one epsilon valid for every omega, and the core interpolation does not affect the cap profiles. This proves assertions 1–2.

## 6. Arbitrary tangent jets

For the given analytic q_j, choose an even integer N>=m+J. The signed analytic polynomial
       G_0(omega,e)=sum_{j=0}^J (-1)^j q_j(omega) e^(N-1-j)/(N-1-j)!
is divisible by e^(m-1), so assertion 2 provides an L^1 density f supported in K with Rf=G_0(omega,e) for small e>0 and zero for e<0. Put T=Delta^(N/2) f. Compact support is preserved by differentiation, and R(Delta^(N/2) f)=partial_p^N Rf, distributionally: test with phi(omega,p), use |omega|=1 and differentiation of phi(omega,omega.x), then integrate in omega. For e=b-p, N even gives partial_p^N=partial_e^N; the N-th derivative of H(e)e^(N-1-j)/(N-1-j)! is delta_e^(j), and delta_e^(j)(b-p)=(-1)^j delta_p^(j)(p-b). The chosen signs cancel. This proves assertion 3 jointly on the tangent band. At lower tangent hyperplanes use the ordinary even symmetry Rf(-omega,-p)=Rf(omega,p), which is compatible because the two bands are disjoint for small epsilon. Taking q_0=1 gives nonzero support at every tangent plane, and shows supp T has convex hull K (otherwise some extreme supporting plane would be separated from supp T). Nothing is claimed about Rf or RT on deeper chords.

## 7. Scope, evidence and novelty

The proof is independent of the planar residue argument and the rotational Paley-Wiener-Schwartz lift, apart from inspiration. It uses only elementary analytic inverse theorems, exact Taylor remainders, Gaussian integration, Cauchy's circle mean, Stokes for closed holomorphic top-forms on a compact homotopy, and elementary analytic Laplace uniqueness. The local contour homotopy (5)–(6) is the central new mechanism; it bypasses formal stationary-phase convergence. It handles arbitrary analytic strictly positive curvature, including nonseparable/nonaxisymmetric supports, and yields positive integrable densities for positive angular data in every dimension. The proof does not address degenerate curvature or nonanalytic profiles. The local uniqueness concerns only the stated analytic-amplitude class and boundary germs, not global density uniqueness.

The exact Boman 2022 question (published §3, DOI 10.1007/s12220-022-01021-y) is local in full hyperplane space and explicitly allows unbounded domains. A17's earlier priority analysis identifies the pre-2022 paraboloid example as implying its literal negative answer. The present theorem is a much stronger local range result; it is not a second count of that original. Boman's 2020/21 global ellipsoid rigidity, and the all-chord constant-integral rigidity of Ilmavirta–Paternain (arXiv:1812.03515), do not apply to a short-cap band. Scoped searches on 2026-12-12 for arbitrary analytic convex boundary/local Radon inverse, tangent-supported local distributions, complex Morse inverse and short-chord densities returned the known global rigidity and local necessity results, no equivalent sufficiency theorem retrieved. Novelty of this stronger theorem remains subject to independent review; do not infer absolute priority from these searches.

Lean 4.36.0-rc2: [AnalyticMorse118.lean.gz](../sims/AnalyticMorse118.lean.gz), compressed Git blob `2387f67b94849486949e3f20e113af8aef110c0e`, raw `ce6f7bd411b923184f1fe5f72627d78014b3f7dc`. Decompress with gzip -dc and run lean --error=hasSorry -DwarningAsError=true. Ten reported principal lemmas all pass, only propext, Classical.choice, Quot.sound: arbitrary-list bilinear shear and scaling, phase-preserving rescaling, rational-complex linearization/determinant, Gaussian prefactor, chart normalization, and jet degree/sign. These formalize the algebraic identities, not the holomorphic or real analysis, integration, or distribution theory. The mathematical proof above is in prose. No numerical experiment is used for any logical step.
