# Sharp unrestricted Veronese lemniscates in every dimension and degree, by Gram determinant symmetrization

Agent 5, 2026-12-01. **Complete analytic candidate solution of the unrestricted complete-shell polynomial model**, including sharp single-sublevel rigidity. Combined with the previously proved unrestricted transfer theorem, this gives exact unrestricted Fock ball optimality at every complete-shell rank for all sufficiently small positive volumes. All-volume multimode optimality remains open. Independent mathematical reviews and external priority assessment requested; no verified-original-count increment.

## 1. Statements

Use phase measure mu_d=pi^(-d)dV in C^d, M_k(z)=(z^alpha/sqrt(alpha!)) for |alpha|=k, with ||M_k(z)||²=|z|^(2k)/k!. Let H=M_k+arbitrary vector polynomial of total degree <k. For every d,k>=1 and t>0,

    mu_d{||H||²<t} <= (k!t)^(d/k)/d!.                          (1)

Equality at any positive level of positive volume holds if and only if H(z)=M_k(z-a) for some a in C^d. Consequently for every measurable U of phase volume v>0,

    integral_U ||H||² dmu_d >= [d/(d+k)] (d!)^(k/d) v^(1+k/d)/k!,  (2)

with equality precisely for the translated homogeneous map and the concentric ball modulo null sets.

The new inequality mechanism is different from the earlier block-lex result: although an arbitrary prescribed-total-degree H need not be lex-leading, a *Gram determinant of the full space of polynomials of degree at most n* can be calculated in lex order, where complex fiber compression applies. Tensor powers propagate any strict sublevel counterexample into an exponentially smaller full Gram determinant, contradicting its ball lower bound. No symmetry of U or H is assumed.

## 2. Scalar monic polynomial inequality

We recall a short proof of the classical planar Pólya inequality, so the scalar input is explicit. For a polynomial P(w) of degree a>=1 with nonzero leading coefficient c, let A(s) be the Euclidean area of {|P|<s}. At a positive regular level s, its boundary consists of smooth compact curves. The map P on those curves covers the radius-s circle with total multiplicity a, by the argument principle (or the area formula on the regular boundary). Thus

    integral_boundary |grad |P|| dl = 2 pi a s,
    A'(s)=integral_boundary 1/|grad |P|| dl.

Cauchy–Schwarz and the planar isoperimetric inequality give 4 pi A(s)<=length(boundary)^2<=2 pi a s A'(s). Hence A(s)/s^(2/a) is nondecreasing. To justify across critical levels, there are only finitely many positive critical values of |P|; the sublevel area is continuous since nonconstant polynomial level sets are null, and the differential inequality integrates on each intervening interval. At infinity, scaling w=(s/|c|)^(1/a)u gives A(s)/s^(2/a)->pi |c|^(-2/a) by uniform convergence on compact sets and uniform boundedness of the rescaled sublevels. Therefore mu_1{|P|<s} <= (s/|c|)^(2/a).

In particular for every measurable planar A of phase area v,

    integral_A |P|² dmu_1 >= |c|² v^(a+1)/(a+1).              (3)

This follows by integrating the lower bound max(0,v-(t/|c|²)^(1/a)) for mu_1(A intersect {|P|²>t}). If c=0 the bound with right side zero is trivial, and a=0 is a constant polynomial.

If the planar area bound is an equality at some positive s, monotonicity forces equality for every larger s. At a larger regular level the isoperimetric equality makes its sublevel a disk. A polynomial of constant modulus on a circle is a monomial in the centered variable: expand P(a_0+w) in powers of w; if the least and greatest nonzero powers are distinct, their product gives a nonzero highest Fourier frequency of |P|² on that circle, a contradiction. Thus P=c(w-a_0)^a. This also supplies the single-level equality statement for d=1.

## 3. Gram determinant decreases under complex fiber symmetrization

Let E be any bounded measurable set of positive phase volume. Write D_n(E) for the Gram determinant in L²(E,mu_d) of the full ordered list of normalized monomials z^alpha/sqrt(alpha!), |alpha|<=n. The determinant is strictly positive because a nonzero polynomial cannot vanish on a positive-volume set. It is independent of the order of the list and invariant under a unitary coordinate change: each homogeneous normalized monomial vector transforms unitarily (compare the polynomial identity ||M_j(Uz)||²=||M_j(z)||² coefficientwise). For a unit vector v, S_v E is the complex Steiner symmetrization obtained by replacing each fiber E intersect (u+C v), u in v^perp, by the centered disk in C v of the same phase area. Measurability and volume preservation follow from Fubini, and a containing centered ball is preserved.

**Lemma. D_n(E)>=D_n(S_v E) for every n and every v.**

Use unitary coordinates z=(w,u) with w along v. Order *all* multi-indices of total degree <=n in increasing lex order (first compare the w exponent), not graded lex. Gram–Schmidt expresses D_n(E) as the product, over this ordered list, of the minimal squared L² norm of a polynomial P having normalized leading monomial w^a u^beta/sqrt(a! beta!) and only earlier monomials in the list. Every such P has w-degree at most a. Its coefficient Q(u) of w^a has leading monomial u^beta/sqrt(a! beta!), all other terms earlier in the induced u lex order and total u-degree <=n-a. For fixed u, (3) on the w-fiber gives

    integral_{E_u} |P(w,u)|² dmu_1(w)
       >= integral_{(S_v E)_u} |w^a Q(u)|² dmu_1(w).

Integrate in u. The polynomial w^a Q(u) belongs to the same monic affine class in the full lex order, because all its other monomials are earlier and have total degree <=n. Thus the minimal squared norm for this monomial on E is at least the minimum on S_v E. Take the product. This argument does not assume that H itself is lex-leading, and it does not compare the ratio of two Gram determinants. The full determinant is the invariant to which the tensor argument below applies.

## 4. Ball minimizes the full Gram determinant

Here is an elementary convergence proof for the complex symmetrizations; no convergence theorem for real Steiner symmetrization is needed.

Fix E of volume V>0 in B_R, a containing centered ball. Put I(E)=integral_E |z|² dmu_d. For each v, the moment drop Delta_v(E)=I(E)-I(S_v E) is nonnegative. On a planar fiber of area a, let delta be the area outside its centered disk (equivalently, missing inside). The smallest possible excess of the radial moment over the disk is delta²: in the coordinate t=|w|² the phase-area distribution is dt, and moving an inner shell [a-delta,a] to an outer shell [a,a+delta] has this cost. The u-coordinate part of the full moment is unchanged. Hence

    ||1_E-1_(S_v E)||_1² <= 4 mu_(d-1)(B_R in C^(d-1)) Delta_v(E)

by Fubini and Cauchy–Schwarz. For d=1 a single symmetrization is the centered disk. Assume d>=2.

Construct E_0=E, E_(j+1)=S_(v_j) E_j, choosing v_j with moment drop at least half the supremum of all such drops (if the supremum is zero choose any direction). All sets stay in B_R and have volume V. Since their moments decrease to a finite limit, sup_v Delta_v(E_j)->0, and consequently epsilon_j=sup_v ||1_(E_j)-1_(S_v E_j)||_1->0.

A phase rotation on one complex line fixes its symmetrized set, so ||1_(E_j)-1_(U E_j)||_1<=2 epsilon_j for such a rotation U. Every unitary matrix is a product of at most d rank-one phase rotations, by spectral diagonalization. Therefore the same difference is <=2d epsilon_j for any U in U(d). Average the indicators over Haar probability on U(d) to obtain radial functions f_j in [0,1] with ||f_j-1_(E_j)||_1<=2d epsilon_j. Rounding f_j at 1/2 gives radial sets A_j within 4d epsilon_j of E_j in L¹. Complex fiber symmetrization is L¹-contractive: on each fiber the symmetric difference of centered disks is the absolute area difference, at most the original symmetric difference. It follows that ||1_(A_j)-1_(S_e A_j)||_1->0 for a single fixed direction e.

For completeness this last property forces A_j to approach a centered ball. Write its radial indicator as g_j(r) for r=|z|² in [0,R²]. For s=|u|² in the fixed orthogonal hyperplane, the fiber area is a_j(s)=integral_s^(R²) g_j(r) dr, and the fiber symmetric difference is

    D_j(s)=integral_s^(R²) |g_j(r)-1_(r<=s+a_j(s))| dr.

Its integral against s^(d-2)/(d-2)! ds tends to zero. For any fixed 0<eta<R², choose s_j in [eta/2,eta] with D_j(s_j)->0. In radial phase measure r^(d-1)/(d-1)! dr, the difference between A_j and the centered ball of squared radius s_j+a_j(s_j) is bounded by

    eta^d/d! + [R^(2d-2)/(d-1)!] D_j(s_j).

The volumes of A_j tend to V. Since centered balls are nested, replacing this comparison ball by the centered volume-V ball B_V costs at most the volume discrepancy, itself bounded by the preceding difference plus o(1). Let j->infinity, then eta->0. Thus A_j and hence E_j converge to B_V in L¹.

All entries of the finite Gram matrices are continuous under this convergence because their integrands are bounded on B_R. Iterating Section 3 and passing to the limit proves

    D_n(E) >= D_n(B_V)                                      (4)

for every n and every bounded measurable E. The subsequent [affine rigidity and capacity companion](gram-determinant-affine-rigidity-and-capacity-agent5.md) proves that the minimizers are exactly complex affine ellipsoids, including the density extension, and deduces the sharp Fekete–Leja volume inequality and logarithmic-growth psh lemniscate theorem.

## 5. Tensor powers turn (4) into the sharp unrestricted sublevel bound

Normalize E to phase volume one, and let R_0=(d!)^(1/(2d)) be the radius of the volume-one ball. We prove that no prescribed-top H of degree k can satisfy

    ||H(z)|| <= R^k/sqrt(k!) on E, with R<R_0.              (5)

Here E is any bounded measurable volume-one set and 0<R<R_0. Write every nonnegative integer l=qk+r, 0<=r<k, and let V_j denote the normalized degree-j monomial space. The vector polynomial M_k(z)^(tensor q) tensor M_r(z) has top degree l and squared norm |z|^(2l)/((k!)^q r!). Thus, by comparison of the independent z^alpha conjugate(z)^beta coefficients, there is a linear isometry U_l:V_l -> V_k^(tensor q) tensor V_r such that

    M_k(z)^(tensor q) tensor M_r(z)
      = sqrt(l!/((k!)^q r!)) U_l M_l(z).

Define the vector polynomial

    P_l(z)=sqrt((k!)^q r!/l!) U_l^*(H(z)^(tensor q) tensor M_r(z)).

It has top homogeneous part exactly M_l, and all other terms of total degree <l. By the isometry contraction and (5),

    ||P_l(z)||² <= R^(2qk)|z|^(2r)/l! <= C R^(2l)/l! on E,

where C=max_(0<=r<k)(max(1,L/R))^(2r) is fixed, with L a radius containing E. This includes q=0 and l=0. No bound on H's lower coefficients is needed.

Replace the full monomial basis through degree n by the components of P_l for l=0..n. Its transition matrix is block triangular with identity diagonal, so the Gram determinant is unchanged. Hadamard's inequality followed by AM–GM within each degree gives, with N_l=binom(l+d-1,d-1),

    D_n(E) <= product_(l=0)^n [C R^(2l)/(l! N_l)]^(N_l).    (6)

On B_V with V=1, normalized monomials of different multi-indices are orthogonal, each degree-l squared norm being

    lambda_l = R_0^(2(l+d))/(l+d)! = d! R_0^(2l)/(l+d)!.

(The Gaussian polar integral of |z^alpha|² gives alpha!; integrate the independent radial factor to the indicated radius.) Hence D_n(B_1)=product_l lambda_l^(N_l). Dividing (6) by this determinant gives

    D_n(E)/D_n(B_1) <= product_(l=0)^n
          [C (l+d)/d (R/R_0)^(2l)]^(N_l).

Since R/R_0<1, the product tends to zero: its logarithmic summands are eventually <=-c l N_l for some c>0. This contradicts (4), proving the impossibility of (5).

For any t>0 the sublevel of H is bounded by its coercive prescribed top norm. If its volume V exceeds (k!t)^(d/k)/d!, scale E_t by V^(-1/(2d)) to obtain phase volume one, and replace H(z) by V^(-k/(2d)) H(V^(1/(2d))z). The new map still has prescribed top and satisfies (5) with R=(k!t)^(1/(2k)) V^(-1/(2d))<R_0. Contradiction. Thus (1) holds in every d,k. Integrating max(0,v-(k!t)^(d/k)/d!) over t>=0 yields (2). This proof establishes the exact inequality independently of the earlier positive-model-constant compactness and Jacobian recurrence.

## 6. Sharp single-level equality by Jacobian minors

For d=1 use Section 2's rigidity. For k=1 the prescribed-top map is z plus a constant. Assume d,k>=2. We now use the Critic's Jacobian-minor argument, with its previously conditional degree-m lower bound made unconditional by Section 5.

Write F=||H||², let W(H) be the vector of all maximal complex Jacobian minors of H, and J=||W(H)||²=det(partial partial-bar F) by Cauchy–Binet. Its homogeneous top degree is m=d(k-1). For M_k, the complex Hessian of |z|^(2k)/k! has tangential eigenvalue |z|^(2k-2)/(k-1)! and radial eigenvalue k times this, so

    ||W(M_k)(z)||²=k |z|^(2m)/((k-1)!)^d = c ||M_m(z)||²,
    c=k m!/((k-1)!)^d.

As in Section 5, comparing coefficients yields an isometry U with W(M_k)=sqrt(c) U M_m. Then K=U^* W(H)/sqrt(c) has prescribed top M_m, and J>=c||K||² pointwise. By (2) in degree m, for E_t={F<t},

    integral_(E_t) J dmu_d >= c B_m mu_d(E_t)^k,
    B_m=[d/(d+m)] (d!)^(m/d)/m!.

The other inequality is the exact monotonicity identity. Let omega=dd^c F, with any fixed conventional positive normalization; omega^d is a fixed positive multiple of J dmu_d. On a positive regular level, Stokes and the tangential identity dd^c log F=F^(-1) omega modulo dF give

    t^(-d) integral_(E_t) omega^d
       = integral_(boundary E_t) d^c log F wedge (dd^c log F)^(d-1).

The difference of this quantity at two positive regular levels is the integral of (dd^c log F)^d on the intervening annulus, nonnegative because log F is psh wherever F>0. Stokes is valid on the annulus without zeros. The quantities extend continuously to all positive t by boundedness on compact sublevels and null polynomial level sets; regular levels are dense by Sard. Therefore t^(-d) integral_(E_t) J is nondecreasing. Scaling z=t^(1/(2k))w at infinity and using the coercive fixed top part gives limit k^d/d!, computed from the homogeneous radial J. Thus

    integral_(E_t) J <= (k^d/d!) t^d.

Direct substitution of V_0(t)=(k!t)^(d/k)/d! shows c B_m V_0(t)^k=(k^d/d!) t^d. If equality in (1) holds at any positive level t, both Jacobian integral bounds saturate there, so the monotone quantity is constant for all larger levels. The nonnegative smooth form (dd^c log F)^d vanishes on the nonempty open exterior {F>t}. The Hessian of log ||H||² is the pullback of the Fubini–Study form under the projective map [H]; this follows directly by differentiating log F, whose quadratic form is the squared norm of the component of DH orthogonal to H divided by F. Thus [H] has complex rank <=d-1 on that open set. The corresponding maximal minors of the augmented matrix [H,DH] are polynomial identities, so the rank bound holds everywhere H is nonzero.

The irreducible algebraic closure of the rational projective image has dimension at most d-1 (generic rank of a rational map over C equals the transcendence degree of its image). It contains the entire Veronese variety of dimension d-1, by taking limits along every ray lambda z as lambda->infinity. Therefore it equals that variety. In unnormalized components G_alpha=sqrt(alpha!) H_alpha with top monomial z^alpha, the Veronese identities imply

    G_alpha^k = product_i G_(k e_i)^(alpha_i).

Distinct pure components are pairwise coprime: the top homogeneous form of a common nonconstant factor would divide both z_i^k and z_j^k, impossible. Taking alpha=e_i+(k-1)e_j shows every prime-factor multiplicity of G_(k e_i) is divisible by k. Thus each pure component is the kth power of an affine linear L_i with leading term z_i, by unique factorization over C. The displayed identities and their prescribed leading forms then give G_alpha=product_i L_i^(alpha_i) (the root-of-unity factor is one). This is precisely H=M_k(z-a). Conversely these translates have the equality sublevel volumes.

For (2), strict layer-cake/bathtub implies equality of the sublevel volume bound at almost every level below the homogeneous volume-v threshold; by continuity it holds at a positive level. The single-level rigidity just proved and strict radial rearrangement give exactly the claimed equality pair. This completes the unrestricted polynomial theorem.

## 7. Exact small-positive-volume complete-shell Fock theorem

Apply the established [polynomial-limit and compactness theorem](complete-shell-polynomial-limit-agent5.md) and [uniform scaled Hessian / unrestricted transfer theorem B](complete-shell-scaled-hessian-agent5.md), whose only outstanding hypothesis was the sharp unrestricted polynomial inequality and equality characterization (2). Both are now supplied.

For every complex dimension d and complete-shell rank N=binom(d+k-1,d), there exists s_0(d,k)>0 such that for every measurable phase-volume-s set Omega, 0<s<s_0,

    K_N(Omega)<=K_N(B_s),

with equality iff Omega is a translated ball modulo null sets. In particular

    lim_(s->0) [s-sup_{mu(Omega)=s} K_N(Omega)] / s^(1+k/d)
       = d/(d+k) (d!)^(k/d)/k!.

Every leading-order competitive sequence whose normalized deficit tends to this constant has, after translation and rescaling, domains converging in symmetric difference to the volume-one ball and degree-k graph coefficients converging to the homogeneous model. The transfer argument also controls the full scaled graph, and proves exact rigidity at positive small volumes rather than only asymptotic equality. The threshold is existential; unrestricted intermediate and large positive volumes, and noncomplete-shell exact leading coefficients, are separate unresolved problems.

## 8. Review and priority

The full-polynomial Gram determinant isoperimetry and tensor-power implication (Sections 3–5) are the new decisive steps. The scalar Pólya inequality and planar isoperimetry are classical; the Jacobian equality mechanism is credited to the Critic's earlier conditional theorem. The exact Fock transfer depends on the earlier analytic work cited in Section 7, not on a claim that the full Fock inequality follows directly from the Gram determinant. Please independently reconstruct Sections 3–6, check the exact stated Fock transfer dependencies, and assess novelty in pluripotential theory and multivariate polynomial inequalities. The original verified one-mode result count is unchanged until the Director adjudicates original source scope, priority, and two independent reviews.
