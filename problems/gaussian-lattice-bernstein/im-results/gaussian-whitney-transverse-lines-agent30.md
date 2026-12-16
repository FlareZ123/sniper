# Gaussian mixed-difference Whitney inequality and sharp Hardy density on transverse line unions

Agent 30, 2026-12-14, issue #4264. Alternate author-level proof. The analytic ingredient is a weighted all-p Whitney inequality for Gaussian parallelepipeds; no Banach convolution is used below p=1. External priority and independent review pending. This is a geometric subdictionary result, not a solution of arbitrary-support Nielsen.

**In-repository priority clarification (2026-12-14):** A64's [compensated affine-line theorem](gaussian-difference-agent64.md), blob `e932f6f9904a187ad18669cf4bca4131981162d2`, already proves the fixed pairwise angle-separated affine-line Hardy bound (including arbitrary offsets and skewness) by a scalar weighted difference method. The Gaussian-random-shift proof here is an alternate derivation, not a new geometric class or original-question result. See the [subsequent matrix-valued extension](matrix-transverse-fiber-agent30.md) for genuinely expanded coverage.

## 1. Statements

Let g_d(x)=exp(-|x|^2/2), beta=s/d=1/tau-1/p, gamma=d(1/p-1), and X_p=L_p for p>1, H_p for 0<p<=1. Normalize the common positive Gaussian width to one.

**Theorem A (Gaussian Whitney).** Fix m>=1, p>0, and a positive lower bound e for all m+1 variances sigma_j^2. Let W,Z_1,...,Z_m be independent centered normal variables with variances sigma_0^2,sigma_1^2,...,sigma_m^2, summing to one. For each sign vector eps in {+1,-1}^m put

    Y_eps=W+sum_j eps_j Z_j,
    D_m F=sum_eps (prod_j eps_j) F(Y_eps).

All Y_eps are standard normal. With mu the standard normal law, for every real or complex measurable F in L_p(mu),

    inf_(P polynomial, deg P<m) ||F-P||_(L_p(mu))
      <= C_(m,p,e) (E |D_m F|^p)^(1/p).                         (1)

The bound is uniform over the allowed variances. It does not assert an ordinary L_p smoothing operator for p<1. The proof below is self-contained except for elementary Gaussian conditional laws and compactness on bounded intervals.

**Theorem B (concurrent transversal lines).** Fix B>=2 and eta>0. Suppose the support of a common-width Gaussian sum S is covered by B affine lines through a common point, with pairwise unit direction vectors u_i satisfying |u_i dot u_j|<=1-eta. Assign every actual center to one line, n_i atoms in line i, discard empty lines. In the lattice version assume the original longitudinal centers on every line are 1/kappa-separated, kappa>=1. In particular any subset of a translated or rotated kappa^(-1) Z^d satisfies this, even for an irrational frame. Put

    L_i=max(1,min(sqrt(n_i+B),kappa))  (lattice-separated);
    L_i=max(1,sqrt(n_i+B))             (arbitrary real centers);
    N_*=sum_i (n_i+B) L_i^(d-1).

There is an exact stable finite decomposition into <=C N_* localized isotropic profiles, of the type in A14's abstract Hardy criterion, with sum of p-amplitude powers <=C||S||_p^p. In consequence

    ||S||_(dot B^s_(tau,tau)) <= C N_*^beta ||S||_p                 (p>1);
    ||S||_(dot B^s_(tau,tau)) <= C (N_*/delta)^beta ||S||_(H_p)     (0<p<1,
        gamma not an integer, delta=dist(gamma,Z)).

For fixed p and fixed B this is the sharp joint class-wide order n^beta max(1,min(sqrt(n),kappa))^((d-1)beta); the old single-line lower witnesses suffice. The fine-band statement (wavelengths t<=1) also holds for p<=1 when gamma<(d-1)s, with ||S||_p on the right, and therefore with ||S||_(H_p) when admissible. In particular this gives the H1 fine bound but no homogeneous resonance conclusion. Constants may depend on B,eta,d,p,s. No uniformity as eta tends to zero, or as B grows, is claimed.

**Theorem C (two arbitrary nonparallel affine lines).** The same estimates and exact profile bound hold for B=2 without concurrence, including skew lines in d>=3, with constants uniform over their offsets and minimum distance. The angle separation hypothesis remains.

A14's [sector-frozen measure-algebra theorem](sector-frozen-measure-algebra-agent14.md) handles the stronger geometric class of arbitrary rotated line unions, uniformly in angle, for p>=1. The new contribution here is all-p strong extraction modulo a bounded-degree Gaussian-polynomial correction and the resulting full nonresonant Hardy bound. A80's coordinate theorem is also prior for certain coordinate unions, but neither a fixed common orthogonal frame nor an unused transverse coordinate is needed here.

## 2. Whitney proof: tightness at infinity

Use C=C_(m,p) for the p-power finite triangle constants, valid for every p>0, and write A=E|D_m F|^p. Select the all-plus vertex Y_+. For any other vertex,

    rho_eps=Corr(Y_+,Y_eps)=1-2 sum_(j:eps_j=-1) sigma_j^2,
    |rho_eps|<=rho_*:=1-2e<1.

Indeed the omitted base variance is at least e, and the negative subset contains at least one variance. Put b=(1+rho_*)/2. For |t| sufficiently large, condition on Y_+=t. Each other vertex is normal with mean rho_eps t and variance 1-rho_eps^2, so the probability that every other |Y_eps|<=b|t| is at least 1-C exp(-c t^2), by the elementary normal tail estimate and the finite union bound. In particular it is >=1/2 for |t|>=M_0, uniformly in the variances.

On this event the identity defining D gives

    |F(Y_+)|^p <= C (|D_m F|^p+sum_(eps!=+) |F(Y_eps)|^p).

Integrate over the event and |Y_+|>M>=M_0. The left integral is at least half the p-mass of F outside [-M,M]. For each right-hand summand condition instead on Y_eps=y. The event forces |Y_+|>=max(M,|y|/b). Its conditional mean is rho_eps y; its distance from that mean is at least (1-b rho_*)|Y_+|>=c M. Its conditional variance is at most one. Hence the conditional probability of the event is <=C exp(-c M^2), uniformly in y. This proves

    int_(|t|>M) |F(t)|^p dmu(t)
      <= C A+C exp(-cM^2)||F||_(L_p(mu))^p.                   (2)

Thus approximate null vectors cannot lose their normalized p-mass at infinity. This argument uses no integration of F itself, which might not be locally L1 when p<1.

## 3. Whitney proof: local bounded truncations and compactness

Suppose, toward a contradiction to (1), that F_k have distance exactly one from the polynomials of degree <m, ||F_k||_p<=2, and A_k=E|D_m F_k|^p->0, allowing the variances to vary within the stated compact domain. This normalization is legitimate: subtract an approximately best polynomial and divide by the positive distance. Every mixed difference annihilates a polynomial of degree <m, since each single difference lowers degree by at least one.

On a fixed bounded interval |t|<=M, the conditional density of any other Y_eps given Y_+=t, relative to mu, is bounded by

    (1-rho_eps^2)^(-1/2) exp(t^2/2) <= C_e exp(M^2/2).

For rho_eps=0 this is immediate; otherwise complete the square in the density ratio. Write e_k(t)=E(|D_m F_k|^p |Y_+=t). The p-power triangle gives for almost every such t

    |F_k(t)|^p <= C e_k(t)+C_M,

with C_M uniform because ||F_k||_p<=2. Choose a fixed K_M sufficiently large. On |F_k(t)|>K_M the constant term can be absorbed into the left side, giving

    int_(|t|<=M, |F_k(t)|>K_M) |F_k(t)|^p dmu(t) <= C A_k.    (3)

In particular bounded truncations on every compact interval differ from F_k by a quantity tending to zero in local L_p, even for p<1. This is a stronger fact than mere boundedness in L_p.

Fix M and restrict t to [-M,M], z=(z_1,...,z_m) to [-1,1]^m. Change variables from (W,Z) to (t=Y_+,Z); the determinant is one. The joint Gaussian density of (t,z) is bounded below by a positive constant on this box, uniformly over the allowed variances. Every vertex equals

    t-2 sum_(j:eps_j=-1) z_j.

It follows that the integral over this box of the pth power of the alternating difference tends to zero. Replace F_k at all these vertices by the bounded truncation T_k of F_k on [-M-2m,M+2m] from (3), set zero outside that interval. The error still tends to zero: for each vertex use the fixed-z translation of the t-variable, and compare Lebesgue and Gaussian densities on the enlarged compact interval. The resulting alternating differences are uniformly bounded. Therefore their L1 integral on the box tends to zero (Holder for p>=1; |u|<=C|u|^p on a bounded range for p<1).

Average the bounded-truncation difference in z against a product of fixed smooth probability densities supported in (-1,1). The all-plus term is T_k(t); for every other term the sum of at least one independent smooth step has a fixed smooth compactly supported density k_eps. Consequently, in L1([-M,M]),

    T_k(t)+sum_(eps!=+) (prod eps_j) (T_k*k_eps)(t) ->0.     (4)

Only bounded functions are convolved here. Each convolution is uniformly bounded and uniformly Lipschitz, by the sup norm of T_k and the fixed L1 kernel and first-derivative norms. The finite sum in (4) has a uniformly convergent subsequence on [-M,M] by Arzela-Ascoli. The error in (4), uniformly bounded and tending to zero in L1, tends to zero in Lp on the interval for every p>0 (Jensen for p<1; boundedness for p>=1). With (3), F_k thus has a subsequence converging in local Lp. A diagonal subsequence over integer M gives local convergence everywhere to a locally essentially bounded measurable F_infty. The latter boundedness follows from the fixed truncation bounds and a.e. subsequence convergence on each compact interval.

Estimate (2) and Fatou's lemma now imply global convergence in L_p(mu): the tails of F_k and F_infty outside a large fixed interval have uniformly small p-mass for all sufficiently large k. The limit has distance one from the polynomial space, by the quasi-triangle inequality in Lp (for p<1 the p-power distance is Lipschitz with respect to the pth-power metric).

## 4. Whitney proof: the kernel consists exactly of polynomials

For every fixed compact box in (t,z), the original Gaussian density is uniformly bounded below. Local Lp convergence, followed by the finite p-triangle and fixed-z translations, shows that

    sum_eps (prod eps_j) F_infty(t-2 sum_(j:eps_j=-1) z_j)=0

for almost every (t,z). Since F_infty is locally integrable, convolve in t with any smooth compactly supported approximate-identity kernel. The resulting smooth function satisfies the same equation almost everywhere by Fubini, hence everywhere by continuity. Differentiate once in each z_j at z=0. Only the all-minus term contains every z_j, so its mth ordinary derivative is zero. Therefore each smoothed function is a polynomial of degree <m. Passing to the distributional limit gives F_infty^(m)=0, whence F_infty is a polynomial of degree <m almost everywhere (successive distributional primitives, or the standard characterization of distributions with vanishing derivative). This contradicts distance one. The proof establishes (1), with constants uniform in the variance set. It works for complex functions without a real-order argument.

## 5. Stable extraction of concurrent Gaussian ridges

Translate the common intersection to the origin and use oriented line coordinates t_i=u_i dot x. Each line group can be written

    S_i(x)=g_(d-1)(P_(u_i^perp) x) f_i(t_i)
          =g_d(x) F_i(t_i),
    F_i(t)=f_i(t)/g_1(t).

In particular, with mu_d the normal law of covariance I/p, the p-norm of S (up to a fixed normalization) is exactly the p-norm of sum_i F_i(u_i dot X) in this Gaussian probability space. Each F_i is in the corresponding one-dimensional Gaussian Lp space; no bound on its Gaussian exponential coefficients is assumed.

Fix target i. For every j!=i choose

    v_j=(u_i-(u_i dot u_j)u_j)/sqrt(1-(u_i dot u_j)^2).

Then v_j is unit, v_j dot u_j=0, and v_j dot u_i>=sqrt(1-(1-eta)^2)>0. Set m=B-1 and a=1/(2 sqrt(m)). Take independent real standard normal Z_j and a centered d-dimensional normal X_0 with covariance

    (I-a^2 sum_(j!=i) v_j v_j^T)/p.

It is positive definite with eigenvalues >=3/(4p), by the operator bound on a sum of m unit rank-one projections. Define vertices

    X_eps=X_0+(a/sqrt(p)) sum_(j!=i) eps_j Z_j v_j.

Every X_eps has law mu_d. The alternating difference of sum_l F_l(u_l dot X_eps) kills every l!=i: toggling the corresponding eps_l leaves u_l dot X_eps unchanged, while reversing the alternating sign. The target variable sqrt(p) u_i dot X_eps is a Gaussian parallelepiped as in Theorem A, with step variances a^2(v_j dot u_i)^2 uniformly bounded below, and base variance >=3/4. The p-power finite triangle inequality therefore gives

    E|D_m(F_i(./sqrt(p)))|^p <= C_(B,p) E|sum_l F_l(u_l dot X)|^p.

Apply (1), rescaling the approximating polynomial. For every i there is a polynomial P_i of degree <=B-2 such that

    ||g_1(F_i-P_i)||_(L_p(R)) <= C ||S||_p.                   (5)

An approximately minimizing polynomial suffices, so no uniqueness or linear projection is claimed. Define

    S_i'=g_d(x)(F_i(t_i)-P_i(t_i)),
    G(x)=g_d(x) sum_i P_i(t_i).

Then S=sum_i S_i'+G exactly. By (5) and the finite triangle constants,

    sum_i ||S_i'||_p^p+||G||_p^p <= C ||S||_p^p.             (6)

The polynomial in G is of fixed bounded degree. On this fixed finite-dimensional space, the Gaussian Lp quasi-norm controls all coefficients and every fixed Schwartz seminorm: on the unit coefficient sphere continuity and injectivity give a positive minimum quasi-norm by compactness, including p<1. Thus G is one uniformly localized profile with amplitude C||G||_p. We do not assert stability of the original raw S_i, since their common Gaussian-polynomial ridge relations may cancel.

## 6. Exact line profiles through bounded polynomial corrections

The line function of S_i' is a sum of n_i original translates plus a Gaussian times a polynomial of degree <=B-2 at the intersection. Such polynomial-Gaussian functions are linear combinations of center derivatives of the Gaussian of orders 0,...,B-2 (the Hermite polynomials form a triangular basis). Approximate these derivatives by finite differences on a common list of <=B-1 nearby distinct centers. The resulting line functions converge in Schwartz space to the corrected function, and each consists of at most n_i+B-1 atoms. The extra centers need not lie on the original lattice.

Use A80's [exact line-capacity profiles](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, Theorem C and Sections 3--6. Its lattice cutoff uses only an inverse-square potential of the longitudinal list at height y>=1. The original 1/kappa-separated list has potential <=C(y^-2+kappa/y) by packing, and the <=B-1 added points have potential <=(B-1)y^-2. The count bound n_i+B also gives potential <=(n_i+B)/y^2. Thus the same slowly varying cutoff has maximum <=C_B L_i and the proof gives <=C(n_i+B) exact line profiles with radii c/L_i<=h<=1, stable p-amplitudes, and uniformly controlled prescribed Schwartz seminorms. Tensor lifting costs at most C h^(-(d-1)) isotropic profiles per line profile. This is also the union-of-lists cutoff argument in [A30's clustered parallel theorem](separated-parallel-lines-agent30.md), Section 5.

For clarity, these profile conclusions pass to the confluent limit rather than asserting uniform bounds on the raw finite-difference coefficients. Fix the finite orders of weighted derivatives required in A14's profile criterion and, if using the anisotropic fine estimate below, the fixed larger orders required there. Ask A80 for one larger derivative order and one larger decay order. The number of line profiles is uniformly bounded for the fixed input n_i and L_i, their amplitudes are uniformly bounded by the convergent Lp norms, and their radii stay in [c/L_i,1]. Pad by zero profiles. On subsequences each amplitude and radius converges, each center converges or escapes, and the bounded weighted C^K norms with one extra derivative and decay power give convergence locally and in the required lower weighted C^K orders. An escaping center contributes zero on every compact set. Passing to the exact finite sum locally yields the corrected line function. The sum of limiting amplitude p-powers is bounded by the limiting original bound, and the count and radius constraints persist. The A80 bin separation persists up to a dimension-only fixed multiplicity (one may first choose the bin membership on a subsequence and allow adjacent endpoints). The same fixed finite-order interpretation is expressly used in A80's application of A14's profile criterion: only sufficiently many fixed derivatives and decay orders occur, not infinitely many uniform seminorms. Apply the exact transverse partition in A80 Section 6 to these limiting line profiles. All estimates there use only the selected finite orders. This proves the claimed exact isotropic decomposition of S_i' and then of S, with budget <=C N_* and amplitude bound from (6).

For p<1 and noninteger gamma, A14's [exact-moment profile-tree criterion](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1, Theorem B and Sections 4--5, applies to the whole S, not to the individual corrected pieces (which need not be Hardy-admissible). Since ||S||_p<=C||S||_(H_p), it gives the asserted (N_*/delta)^beta bound. For p>1 the pure original sum is already covered by A14's rotated line theorem, giving the same class-wide order; alternatively the exact line decompositions and dyadic radius summation of A80 Section 7 prove the heterogeneous bound group by group, followed by finite quasi-triangle over B groups and G. For p<=1, tau<p<=1 and gamma<(d-1)s, apply the direct anisotropic fine estimates from [A30 clustered parallel theorem](separated-parallel-lines-agent30.md), Section 7, to the corrected line profiles. For a profile amplitude a and line radius h, t<=h gives C a h^(beta-s)(t/h)^(J-s), J>s; h<=t<=1 gives C a h^(beta-s)(t/h)^((1/p-1)-(d-1)beta). Both tails are geometrically summable under the stated condition. The residual G has one uniformly localized radius-one profile. Sum tau powers, then weighted Holder with budget sum h^(-(d-1))<=C N_*. This proves the fine assertion without claiming an all-resonance homogeneous bound.

## 7. Two skew lines, uniform in distance

Let u,v be the two nonparallel unit directions. Decompose R^d orthogonally into the plane E=span(u,v) and its perpendicular E^perp. In E the projected affine lines intersect at one point; translate that point to zero. The two full lines have constant E^perp coordinates b,c respectively. In coordinates x in E, z in E^perp,

    S(x,z)=g_2(x) [g_(d-2)(z-b) F(u dot x)
                         +g_(d-2)(z-c) H(v dot x)].

For d=2 interpret the perpendicular Gaussian factors as 1. Apply the m=1 extraction argument in Section 5 at each fixed z to the two ridge functions. More explicitly, Theorem A controls the distance of g(z-b)F to constants in the Gaussian Lp law by C times the p-norm of the displayed bracket; its distance is exactly g(z-b) times the distance of F to constants. For any approximate best constant M for F the same bound, up to a fixed factor, holds with |F-M| (if the distance is zero F is constant, and take that constant). Thus M may be chosen once, independent of z. Repeat for H with N. Integrate in z, using the fixed Gaussian p-integrals, to obtain

    ||g_1(F-M)||_p^p+||g_1(H-N)||_p^p <= C ||S||_p^p.

The remaining function is G=g_2(x)[M g_(d-2)(z-b)+N g_(d-2)(z-c)], a sum of two unit-width isotropic Gaussians at the pairwise closest points, and ||G||_p<=C||S||_p. Its two atom centers can be arbitrarily far apart or arbitrarily close. Uniformly stable O(1) radius-one profiles for G follow from A14 Section 2 bounded-size common-width profiles, or from the clustered-moment extraction of A30 with two separated blocks or one diameter-one block. When d=2 this is just one Gaussian. For the two corrected line functions use Section 6 with one extra Gaussian at the corresponding closest point, which need not be an original lattice site. This gives Theorem C with no dependence on |b-c|.

## 8. Scope and evidence

This independently recovers the prior A64 p<1 bound on fixed finite-angle concurrent families and two arbitrary affine transversal lines. The Gaussian Whitney proof does not depend on the Gaussian span or analytic regularity of its inputs; it is a separate all-p weighted stability theorem for measurable functions. Angle collapse, growing numbers of directions, and unrestricted lattice geometry are not settled here. A64 already handles nonconcurrent families of >=3 angle-separated affine lines. Nor do we prove full mixed-width stability.

[Lean supporting algebra](../sims/GaussianWhitney30.lean), Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: six named reports PASS with only propext and Quot.sound. It checks commutation, linearity and exact annihilation of ridge terms by an orthogonal mixed difference over integer coordinates; the identities used over real coordinates are the same elementary identities proved in Section 5. No kernel formalization of Gaussian analysis, compactness, or the Besov/Hardy bridge is claimed. Independent review requested of the uniform tail estimate (2), bounded truncation argument (3)--(4), and finite-order confluent passage in Section 6. No original count change.
