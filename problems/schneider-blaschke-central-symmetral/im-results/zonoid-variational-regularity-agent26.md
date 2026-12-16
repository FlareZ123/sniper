# A zonoid variational existence and regularity theorem for the four-dimensional smooth frontier

Agent 26, 2026-12-14. Author-level new partial result for issue #4942; independent review and external priority not completed. This is **not** a proof of the smooth Schneider / relative-projection conjecture or a smooth counterexample. It produces a non-discrete, strictly convex variational gauge with a quantitative support-gradient modulus. The outstanding equation is the vanishing of the global first-variation gap, not just its vanishing on the generating measure's support.

## 1. Statement

Let F be an odd smooth function on S^3, extended as a degree-one positively homogeneous function on R^4 (a virtual support function). Suppose that the restriction of F to every great circle is not a first spherical harmonic. This assumption holds for generic members of the finite-dimensional space of spherical harmonics of degrees 3, 5 and 7, as shown below. Let

    J(E) = -V(F,F,E,E),   W(E)=V(E,E,E,E),
    I(E) = J(E) / sqrt(W(E)).

Here V is the symmetric normalized mixed volume (extended by multilinearity to virtual supports), and E ranges over full-dimensional origin-symmetric zonoids, identified with their support functions. Thus E(x)=integral |x dot z| dnu(z), for a finite nonnegative even measure nu on S^3.

Then:

1. I has a strictly positive minimum attained at a full-dimensional zonoid.
2. Every minimizing measure has a power-law concentration bound: there exist C and alpha in (0,1) such that, uniformly in unit u,
   
       nu{z : |u wedge z| <= s} <= C s^alpha,       0<s<=1.

   In particular no atom (segment summand) is possible.
3. For every linear 2-plane L and every linear 3-plane H, uniformly in L,H,

       nu{dist(z,L)<=s} <= C s^beta,
       nu{dist(z,H)<=s} <= C s^gamma,

   where beta=alpha^2/(3alpha+1) and gamma=alpha^3/(7alpha^2+5alpha+1)>0. Constants may change between estimates.
4. Consequently the minimizing support E is C^{1,gamma} on S^3 and its body is strictly convex. The generating measure gives zero mass to every proper linear subspace. This does not assert C^2 regularity, everywhere positive support curvature, a density for nu, or full support of nu.

In fact the concentration and regularity conclusions apply to **any** full-dimensional zonoid satisfying the first-variation inequalities (3.1) below with a>0, whether or not obtained by minimization or satisfying the non-linear-circle assumption.

## 2. Kernel representation and coercive existence

For v in R^4 write S_v=[-v,v]. For independent v,z, put Pi(v,z)=span(v,z)^perp and let

    e_F(Pi) = -V_2(F|Pi,F|Pi)
            = (1/2) integral_0^{2pi} ((dF/dtheta)^2-F^2) dtheta.

The planar mixed-volume identity follows by integration by parts on the unit circle. Oddness implies mean zero, so Wirtinger's inequality gives e_F>=0 with equality precisely for a linear restriction. Under the hypothesis, continuity and compactness of the Grassmannian give e_F>=c>0. Define

    q(v,z) = -V(F,F,S_v,S_z)
           = (1/3)|v wedge z| e_F(Pi(v,z)),                    (2.1)

with q=0 for dependent v,z. To check the factor, for a convex K use the coefficient of st in Vol_4(K+s S_v+t S_z): fibre integration gives 4|v wedge z| Area_2(K|Pi), while polarization gives 12 V(K,K,S_v,S_z). Extend by multilinearity. Likewise

    V(S_{v1},S_{v2},S_{v3},S_{v4})=(2/3)|det(v1,v2,v3,v4)|,

by the volume of a parallelepiped and the coefficient 4!. Thus for E=E_nu,

    Q(v)=integral q(v,z) dnu(z)=-V(F,F,E,S_v),
    B(v)=(2/3) integral |det(v,z1,z2,z3)| dnu^3=V(E,E,E,S_v),
    J=integral Q dnu,   W=integral B dnu.                        (2.2)

All identities follow first for finite measures and then by uniform convergence of support functions and mixed-volume continuity. In particular B is a convex homogeneous support function.

The hypothesis on F gives q(v,z)>=c_1 V(Ball,Ball,S_v,S_z) because the ball has planar projected area pi. Hence J(E)>=c_1 V(Ball,Ball,E,E) for zonoids. By homogeneity normalize the circumradius of E to 1. Let its centered John ellipsoid have semi-axes A>=B0>=C0>=D>0. John containment in dimension four yields ellipsoid subset E subset 2 ellipsoid, and A>=1/2. Then W<=c_2 A B0 C0 D and V(Ball,Ball,E,E)>=c_3 A B0: for the latter use mixed-volume monotonicity on the top two-dimensional elliptical disk contained in the ellipsoid, and the same projection identity as (2.1), or diagonal segment bounds. Thus

    I(E) >= c_4 sqrt(A B0/(C0 D)) >= c_4 sqrt(A/D).

This bounds D uniformly away from zero in any minimizing sequence. Symmetric zonoids with circumradius one have uniformly bounded generating-measure masses: spherical averaging of E(x) is a positive universal multiple of nu(S^3). Extract a weakly convergent even nonnegative measure; its support functions converge uniformly (equicontinuity), and the bodies in a minimizing sequence contain a uniform ball by the ellipsoid bound. The limit is a full-dimensional zonoid. Continuity of mixed volumes for virtual F follows by expressing F as the difference of smooth positive-curvature support functions. This proves attainment and positivity.

Existence of admissible F: let Acal=H_3+H_5+H_7 be the real space of degree 3,5,7 spherical harmonics in R^4. For a fixed 2-plane, the six cosine/sine Fourier coefficients of orders 3,5,7 on its great circle are a surjective linear map on Acal. Indeed the real and imaginary parts of (x dot e1 + i x dot e2)^k, k=3,5,7, are homogeneous harmonic polynomials and realize the six coefficients for any orthonormal basis e1,e2 of the plane. The kernels form a smooth constant-rank vector bundle locally over the real Grassmannian G(2,4), which has dimension 4; changing the plane frame just rotates the coefficient pairs. The total space of kernels has dimension dim(Acal)-6+4=dim(Acal)-2. Its image under the projection to Acal has Lebesgue measure zero (use a countable smooth atlas of this lower-dimensional bundle and the elementary lower-dimensional Lipschitz image measure-zero theorem). Outside that image, no restriction is linear. This supplies a nonempty family of concrete finite-degree choices without asserting any particular untested coefficient list.

## 3. First variation and the factor-three mechanism

Fix a minimizing nu and E. Set a=J/W>0. For every v, adding t S_v to E, t>=0, is an admissible zonoid variation. Differentiating I at zero gives 2/sqrt(W) times the gap

    g(v)=Q(v)-a B(v) >=0   for every v,
    g(u)=0                for every u in supp(nu).              (3.1)

The equality follows because integral g dnu=J-aW=0 and g is continuous and nonnegative. The rest of the proof uses only (3.1), not global minimizing behavior.

We first record a simple atom obstruction to explain the regularization mechanism. If nu has positive total mass lambda at +/-u, remove it to form nu_0 and E_0. The repeated segment mixed volume vanishes, so
    Q(v)=Q_0(v)+lambda q(v,u),
    B(v)=B_0(v)+3lambda V(E_0,E_0,S_u,S_v).
The function Q_0 is differentiable at u: the kernels q(v,z) have uniform Lipschitz constant for unit z, are smooth in v off the line through z, and nu_0 has no mass at +/-u. Dominated convergence gives differentiability, or just that the symmetric difference in direction w is o(t). Uniform kernel bounds are proved in Section 4. B_0 is convex by (2.2). Using g(u+tw)+g(u-tw)>=2g(u)=0, division by 2lambda t and t down to zero gives
    q(u,w)>=3a V(E_0,E_0,S_u,S_w)   for all w.
Integrating w against nu_0 gives Q_0(u)>=3a B_0(u), whereas g(u)=0 gives Q_0(u)=a B_0(u). But B_0(u)>0: projection of E_0 onto u^perp equals that of the full-dimensional E. Contradiction. Thus an atomic minimizer is impossible. The following quantitative argument upgrades this and does not rely on atomlessness in advance.

## 4. Uniform power-law exclusion of point concentration

Write M=nu(S^3)>0 and b_*=min_{|u|=1} B(u)>0 (E contains a ball, or use its positive 3D projected volumes). Constants below depend only on F, a, M and b_*, and later on an inradius of E. They are independent of directions and scales.

Let r(u,z)=|u wedge z| for unit u,z, and define the symmetric difference

    Delta_t f(u;w) = f(u+tw)+f(u-tw)-2 f(u),   |w|=1, 0<t<=1/4.

The angular function e_F is smooth on the compact Grassmannian. For fixed unit z, (2.1) has the form |v_perp| psi_z(v_perp/|v_perp|), with v_perp the orthogonal projection to z^perp and uniformly bounded smooth angular derivatives. Differentiation therefore bounds its first derivative uniformly and its second derivative by C/|v wedge z| when v is not parallel to z. It extends Lipschitz across the line (integrate the uniform gradient bound along segments, or use the degree-one angular formula). By symmetry the same Lipschitz bound holds in z, uniformly for |v|<=2. Thus for all unit u,w,z,

    |Delta_t q(u,z;w)| <= C t min(1,t/r(u,z)),                   (4.1)

where the right side is Ct at r=0: for r>=2t apply the second derivative bound along the segment, and for r<2t use Lipschitz continuity, changing C.

Fix u in supp(nu). Let U={z:r(u,z)<=delta}, m=nu(U), and 0<delta<=t. For z in U its distance to one of +/-u is <=sqrt(2)delta. Evenness of q in z and the Lipschitz bounds give

    Delta_t q(u,z;w) <= 2t q(u,w)+C delta   for z in U,

because q(u,u)=0 and q(u+/-tw,u)=t q(u,w) exactly. Outside U we use the bound C t^2/r from (4.1) (valid also when r<t). Integrating first z and then w against nu,

    integral Delta_t Q(u;w) dnu(w)
      <= 2tm Q(u)+C delta m+C t^2 integral_{r>delta} r^{-1} dnu. (4.2)

For B use the identity

    |A+tD|+|A-tD|-2|A|=2(t|D|-|A|)_+,                            (4.3)

which is nonnegative. Keep only the triples with exactly one z_i in U; they are three disjoint symmetric contributions. For z_1 in U, z_2,z_3 outside U, write A=det(u,z_1,z_2,z_3), D=det(w,z_1,z_2,z_3). Then |A|<=C delta and ||D|-|det(w,u,z_2,z_3)||<=C delta, by replacing z_1 by a suitable +/-u and using the unit-vector determinant bound. Thus the symmetric difference of the determinant integrand is at least 2t |det(w,u,z_2,z_3)|-C delta. Replacing the two outside-U integrals of this main term by all-nu integrals costs at most C delta: if either of z_2,z_3 is in U, then |det(w,u,z_2,z_3)|<=C delta. Including the 2/3 in B, all bounded measure masses and integrating w,

    integral Delta_t B(u;w) dnu(w)
      >= 6tm B(u)-C delta m.                                   (4.4)

This estimate allows multiple near-cap vectors in the discarded triples because their symmetric differences are nonnegative; no double counting occurs in the exactly-one subset.

At the contact u, Delta_t g(u;w)>=0. Combine (4.2), (4.4), and Q(u)=a B(u):

    4 a b_* t m <= C delta m + C t^2 integral_{r>delta} r^{-1} dnu.

Choose fixed epsilon>0 with epsilon<=1 and C epsilon<=2 a b_*, and set delta=epsilon t. After absorbing the near-cap error there are delta_0>0 and K>0 independent of u such that for every 0<delta<=delta_0,

    m_u(delta) <= K delta integral_{r>delta} r^{-1} dnu.          (4.5)

Here m_u(s)=nu{r(u,z)<=s}. No assumption of density or absence of atoms was used in this estimate.

Set H_u(delta)=M+integral_delta^1 m_u(s) s^{-2} ds. Tonelli's theorem gives the exact identity, including any atoms on the endpoints,

    integral_{r>delta} r^{-1} dnu
      = H_u(delta)-m_u(delta)/delta.

Equation (4.5) gives m_u(delta)<=k delta H_u(delta), k=K/(1+K) in (0,1). Since H_u is absolutely continuous on compact subintervals of (0,1] and H_u'=-m_u(delta)/delta^2 almost everywhere, (delta^k H_u(delta))'>=0 almost everywhere for delta<=delta_0. Therefore H_u(delta)<=H_u(delta_0)(delta_0/delta)^k, with H_u(delta_0)<=M/delta_0. It follows that m_u(delta)<=C delta^alpha where alpha=1-k>0, uniformly for u in supp(nu) and all 0<delta<=1 after enlarging C.

For any other u, if m_u(s)>0, choose a point z of the support in the closed cap pair. Every vector in that cap pair has projective Euclidean distance <=2sqrt(2)s from z, by choosing signs relative to u, and its sine-angle distance is no larger. Thus m_u(s)<=m_z(2sqrt(2)s), with the trivial total mass bound for radii >=1. This proves the claimed uniform estimate for all u. In particular nu has no atoms.

The same kernel derivative bounds now imply Q is C^{1,alpha} on the sphere. Indeed differentiate under the integral away from z=+/-u using the uniform gradient bound and the absence of atoms. For two unit points separated by t, split into r(u,z)<=2t, whose measure is O(t^alpha), and the complement, where the difference of the derivatives is bounded by Ct/r(u,z). The cap estimate and dyadic summation or integration by parts bound the latter integral by O(t^alpha) (alpha<1). The argument also applies in a fixed annulus around S^3 by homogeneity.

## 5. Projection-body measure and subspace concentration

Define the finite nonnegative measure eta by pushing forward

    (2/3)|N| dnu(z1)dnu(z2)dnu(z3),   N=*(z1 wedge z2 wedge z3),

under N/|N|, ignoring the zero-weight triples N=0; the star is the Euclidean Hodge dual. An optional antipodal symmetrization makes eta even without changing its integrals below. Then B(v)=integral |v dot n| deta(n).

At every u in supp(nu), (3.1) and Section 4 imply

    0 <= Delta_t B(u;w) <= a^{-1} Delta_t Q(u;w) <= C t^{1+alpha}.

For an orthonormal basis w=e_i, i=1,...,4, every unit n has max_i |e_i dot n|>=1/2. Formula (4.3) shows that the sum of the four integrands of Delta_t B is at least t/2 whenever |u dot n|<=t/4. Hence, uniformly at contact directions,

    eta{n:|u dot n|<=s} <= C s^alpha     (0<s<=1),                (5.1)

and the estimate also holds for s>=1 after enlarging C. This is a quantitative differentiability condition on the projection-body support along the original generating directions.

Let h_* = min_{|n|=1} E(n)>0. Uniformly for every proper linear subspace L, the mass outside distance h_*/(2M) from L is at least h_*/2. To see this choose any unit n perpendicular to L and use E(n)=integral|n dot z| dnu>=h_*, bounding the contribution from |n dot z|<=h_*/(2M) by h_*/2 and the rest by its measure.

**Two-dimensional subspaces.** Fix L of dimension two and A={z:dist(z,L)<=s}, m=nu(A)>0. Choose u in supp(nu) intersect A (A is closed). Take h=(m/(2C_1))^{1/alpha} with C_1 from the uniform cap bound, enlarged so h<=1. For each z1 in A, the z2 in A with |z1 wedge z2|>=h have mass at least m/2. For every such pair, by the exterior-mass bound above there is mass at least h_*/2 of z3 with dist(z3,span(z1,z2))>=h_*/(2M). Thus the selected triples have measure >=c m^2 and wedge magnitude |N|>=c h. Since u,z1,z2 are all within distance s of the same two-plane,

    |det(u,z1,z2,z3)| <= 3s.

This follows by replacing those three vectors by their orthogonal projections, whose determinant vanishes, and telescoping the multilinear differences; all original and projected vectors have norm <=1. Therefore the selected triples contribute at least c m^2 h to eta{n:|u dot n|<=C s/h}. By (5.1),

    m^2 h^{1+alpha} <= C s^alpha,
    m^{3+1/alpha} <= C s^alpha.

We obtain beta=alpha^2/(3alpha+1)>0 uniformly over L.

**Three-dimensional subspaces.** Fix H of dimension three, A={dist(z,H)<=s}, m=nu(A)>0, and a contact u in A as before. Select z1,z2 in A with sine angle at least h1=(m/(2C_1))^{1/alpha}, with pair measure >=m^2/2. Use the two-plane bound to select z3 in A at distance >=h2=(m/(2C_2))^{1/beta} from their span, with mass >=m/2 for each pair. The selected triples have measure >=m^3/4 and |N|>=h1 h2. All four u,z1,z2,z3 are within s of H, hence the same determinant replacement gives |det(u,z1,z2,z3)|<=4s. Applying (5.1) now yields

    m^3 (h1 h2)^{1+alpha} <= C s^alpha,
    m^{3+(1+alpha)(1/alpha+1/beta)} <= C s^alpha.

The resulting exponent gamma is alpha^3/(7alpha^2+5alpha+1)>0. All the upper bounds remain valid for any s where a displayed slab radius exceeds one, by the extended trivial bound following (5.1). Thus no small-mass exceptions were suppressed.

For each x!=0 the hyperplane x^perp has zero nu mass. Dominated convergence differentiates E:

    DE(x)=integral sign(x dot z) z dnu(z).

For unit x,x' a sign change is possible only if |x dot z|<=|x-x'|. The hyperplane bound thus gives |DE(x)-DE(x')|<=C|x-x'|^gamma. This proves C^{1,gamma} regularity and strict convexity (differentiability of a support function means each support face is a singleton).

## 6. Relation to the unresolved exact projection equation

For smooth positive-curvature E and small odd F the four-dimensional exact brightness condition can be written

    V(F,F,E,h)=-a V(E,E,E,h)   for all support tests h,
    sigma_2(Q_E^{-1/2} Q_F Q_E^{-1/2})=-3a.

The segment tests in (3.1) would suffice for the all-test equation **if** g(v)=0 everywhere: the cosine transform is injective on finite even signed measures, and the even mixed area measures represent the two sides. In the actual minimization we have only g>=0 everywhere and g=0 on supp(nu). A proper closed support is compatible with every concentration estimate above, so full stationarity is not proved. Nor does C^{1,gamma} imply C^2 positive support curvature. Both are genuine outstanding obstacles; this theorem does not prove a counterexample. Conversely it shows that a putative failure of this variational approach cannot simply be explained by an optimizer with finitely many segment directions or by concentration on great circles/equators.

Next target: show full support and positive-curvature regularity for a suitable F, or derive a contradiction for all sufficiently regular solutions of the gap system. The factor-three cusp comparison is a specific tool toward this, distinct from the existing determinant/trace obstruction and the prior second-variation calculation for smooth gauges. The exponent identities and algebraic absorption steps have separate Lean checks (ZonoidRegularity26.lean); the analytic arguments are detailed above and have not been formally verified in Lean.

