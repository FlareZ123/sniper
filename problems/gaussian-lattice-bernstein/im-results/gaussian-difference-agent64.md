# Gaussian weighted difference coercivity, compensated affine-line stability and sharp Hardy density

Agent 64, 2026-12-12 UTC, issue #4264; author-level analytic result, independent review and external priority pending. The minimum-angle restriction in the nonparallel theorem is essential to the proof; this is not an unrestricted lattice result.

## 1. Statements

Fix d>=2, s>0, 0<p<infty, beta=s/d=1/tau-1/p. Normalize common width to one, with Gaussian g(x)=exp(-|x|^2/2). Let S be a finite sum of n translates, with centers partitioned among B nonempty affine lines. Merge duplicate nodes, and if a node lies on two lines assign it to one of them. Write m_b for the count on each line. Either centers are arbitrary real, or at each line distinct original nodes are 1/kappa-separated, kappa>=1 (in particular the original lattice). Set L=max(1,sqrt(n)) in the real case, and L=max(1,min(sqrt(n),kappa)) in the separated case.

**Theorem A (angle-separated affine lines).** Suppose every two directions v_b,v_e have sqrt(1-(v_b dot v_e)^2)>=sigma>0. All offsets are arbitrary, including intersections, skew lines, and arbitrarily distant pairwise closest points. For each fixed finite collection of Schwartz seminorms, S has an EXACT finite decomposition into normalized isotropic profiles

    S=sum_i A_i h_i^(-d/p) H_i((.-x_i)/h_i),
    #profiles<=C_(B,sigma) n L^(d-1),
    sum_i A_i^p<=C_(B,sigma)||S||_p^p,  0<h_i<=1.              (1)

All specified seminorms are uniformly bounded. The constants depend on d,p,B,sigma and the fixed orders, not offsets, centers, kappa or coefficients.

**Theorem B (parallel affine lines).** The same conclusion holds when all B directions are parallel, with no minimum distance between the distinct lines, and constants depending on B but not their transverse offsets. Raw line sums can be arbitrarily ill-conditioned in this setting; the proof uses a stable transverse basis, not raw line-subsum stability.

For either theorem and nonresonant 0<p<1, with gamma=d(1/p-1), delta=dist(gamma,Z)>0, A14's exact full-moment profile theorem gives

    ||S||_(dot B^s_(tau,tau)) <= C [(n L^(d-1))/delta]^beta ||S||_(H_p).    (2)

The fixed nonresonant Hardy lattice density upper is thus kappa^((d-1)s/d), with no logarithmic factor; the real-center n-order is n^((d+1)s/(2d)). The known collinear packet-train lower gives both matching powers for these classes, including B=1 (or at most B). For 1<p<infty the same bound without delta follows already from [A64 rotated-union](rotated-union-agent64.md), uniformly over angles, including mixtures of parallel and nonparallel families. No full homogeneous resonance claim.

There is also a mixed-width extension: if distinct widths are log-separated by a fixed eta>0 (dyadic widths qualify), all centers lie in a common proper affine flat, and each common-width group individually satisfies either of the preceding geometric hypotheses with the same B,sigma, then (1) holds with physical scales and budget C sum_j n_j L_j^(d-1); (2) holds with that budget in place of nL^(d-1). Here the line families may vary between width groups, and L_j is the normalized per-width cutoff. In the fixed lattice this is <=C n kappa^(d-1), and the class-wide sharp nonresonant mixed-width density order follows. The proper-flat condition is needed for the transverse Mellin stability across widths; no general full-dimensional mixed-width claim.

The new analytic ingredient for Theorem A is the following uniform weighted difference lemma, which may have uses beyond Gaussian Bernstein inequalities.

## 2. Uniform Gaussian weighted exponential difference inequality

Fix k>=1, p>0, arbitrary real roots lambda_1,...,lambda_k, allowing repetitions. Let E_lambda be the k-dimensional space of functions

    exp(-t^2/2) g(t),  where product_j (D-lambda_j)g=0,

i.e. the span of Gaussian translates at the distinct roots with the derivatives through one less than their multiplicities (the polynomial factors in t can equally be expressed in t-lambda_j). For h=(h_1,...,h_k) in [1,2]^k define the bounded weighted difference

    D_(lambda,h) f(t)
       = sum_(J subset [k]) (-1)^(k-|J|)
         [ product_(j notin J) exp((lambda_j-t)h_j)
             / product_j (1+exp((lambda_j-t)h_j)) ]
         exp(H_J^2/2) f(t+H_J),
    H_J=sum_(j in J)h_j.

Write E_lambda(f)=int_R int_[1,2]^k |D_(lambda,h) f(t)|^p dh dt (the same letter E for a space and its error functional is distinguished by the argument). Then

    inf_(P in E_lambda) ||f-P||_p^p <= C_(k,p) E_lambda(f)             (3)

for every f in L_p(R), uniformly over *all* root locations, collisions and escape to infinity.

Here and below use the elementary inequality |sum_(j=1)^M u_j|^p<=C_(M,p) sum |u_j|^p, valid also for complex values. The difference coefficients apart from exp(H_J^2/2) have absolute value <=1; 0<=H_J<=2k, so the operator error functional is finite and <=C||f||_p^p. In terms of the translation operator T_h on the auxiliary variable r it is the product

    [product_j (T_(h_j)-exp((lambda_j-t)h_j))
                    /(1+exp((lambda_j-t)h_j))]
    [exp(r^2/2) f(t+r)] at r=0.

Conjugating f(t)=exp(-t^2/2)g(t) gives
    exp(r^2/2)f(t+r)=exp(-t^2/2-tr)g(t+r).
Thus every term from E_lambda is killed: exp(lambda r) times polynomial degree less than the multiplicity is annihilated by those commuting translation differences with that root. In particular E_lambda(f-P)=E_lambda(f).

### 2.1 Tightness around the roots

For t at distance >=R from every lambda_j, put J_*(t)={j: lambda_j<t}. The coefficient of this subset has absolute value >=(1+exp(-R))^(-k), and each other subset has absolute value <=exp(-R). This follows by viewing each normalized factor as choosing either a shift with probability 1/(1+w) or an identity with weight w/(1+w), w=exp((lambda_j-t)h_j), retaining the sign separately. On each component between ordered roots, J_* is constant. The elementary p-power sum inequality, integrated over t,h, bounds the main shifted term by C E_lambda(f)+C exp(-pR)||f||_p^p (the bounded number of other translations have Lp integrals <=||f||_p^p on any t subset).

Every u with dist(u,{lambda_j})>R+2k is covered by these main shifts: for any fixed h take t=u-H_(J_*(u)); then dist(t,{lambda_j})>R and J_*(t)=J_*(u). Each fixed sign-pattern region is translated by a constant shift, so change of variables, allowing overlaps, gives

    int_(dist(u,{lambda_j})>R+2k) |f(u)|^p du
            <= C E_lambda(f)+C exp(-pR)||f||_p^p.                  (4)

All constants are independent of roots. We only need R>=1.

### 2.2 Compactness in a bounded cluster of roots

Suppose (3) fails. By subtracting an approximate best element of E_lambda, then normalizing (the functional is homogeneous), obtain sequences lambda_(j,n), f_n with

    ||f_n||_p^p=1,   inf_(P in E_(lambda_n))||f_n-P||_p^p>=1/2,
    E_(lambda_n)(f_n)->0.                                       (5)

Indeed if the original distances to E are positive, choose approximants with residual p-power at most twice the distance; the distance is unchanged under subtraction. E_lambda is finite-dimensional, hence closed in Lp. Sort the roots, and pass to a subsequence so each of the k-1 nonnegative consecutive gaps has a finite limit or tends to infinity. This gives finitely many clusters C of roots whose internal differences have finite limits and whose mutual distances tend to infinity. For each cluster choose its first root a_(C,n), and let mu_(j,n)=lambda_(j,n)-a_(C,n)->mu_j for j in C. Set

    f_(C,n)(x)=f_n(a_(C,n)+x),
    g_(C,n)(x)=exp(x^2/2) f_(C,n)(x).

On every fixed compact x interval these g are bounded in Lp. For t=a_(C,n)+x with x in a fixed compact interval, the factors from other clusters in D converge uniformly in h to a pure shift (roots to the left) or a signed identity (roots to the right). Replacing those factors incurs an error tending to zero in integrated p-power, by the bounded number of shifted f_n terms and the uniform Lp bound in (5). If H_- is the sum of h_j of the left external roots, the resulting expression is, up to sign,

    [product_(j in C)(T_(h_j)-exp((mu_(j,n)-x)h_j))
                        /(1+exp((mu_(j,n)-x)h_j))]
    [exp(r^2/2) f_(C,n)(x+r)] at r=H_-.

Conjugate by the Gaussian as above. The scalar factor is

    exp(-x^2/2-x H_-) product_(j in C)
                 exp(-x h_j)/(1+exp((mu_(j,n)-x)h_j)),

which is bounded above and bounded away from zero on each compact x interval, uniformly in h and n. Thus on any compact interval I,

    int_I int_[1,2]^|C| |
          product_(j in C) (T_(h_j)-exp(mu_j h_j)) g_(C,n)(x)
          |^p dh dx ->0.                                     (6)

For precision, first take the original t interval enlarged by 2k on both sides; for fixed external h change x to x+H_- and integrate over I, then integrate the external h (unit volume). The replacement of mu_(j,n) by mu_j in the bounded coefficient expressions costs o(1) by local Lp boundedness. This proves (6).

We now show that a locally Lp-bounded sequence g_n with (6), for fixed finite real roots mu_j, has a locally Lp-convergent subsequence whose limit is an exponential polynomial in these roots. Let m=|C|. For a small h with 0<=h<=1/4 and independent a_j in [1,3/2], use

    T_h-exp(mu h)
       = T_(-a)[ (T_(a+h)-exp(mu(a+h)))
                       -exp(mu h)(T_a-exp(mu a)) ].            (7)

This exact identity, verified by expansion, uses both increments a and a+h in [1,2]. Expand the product over j, integrate over a_j, and change the base point x to x-sum a_j and each step to a_j or a_j+h. The p-power sum inequality, bounded coefficients, and a fixed enlargement I' of I show that

    sup_(0<=h<=1/4) int_I |product_j(T_h-exp(mu_j h))g_n(x)|^p dx
              <= C int_(I') int_[1,2]^m |mixed differences|^p ->0.

Since T_h-exp(mu h)=Delta_h+(1-exp(mu h))I, where Delta_h=T_h-I, comparison with Delta_h^m gives, for 0<delta<=1/4,

    sup_(0<=h<=delta) int_I |Delta_h^m g_n|^p
                <= C (epsilon_n(I)+delta^p), epsilon_n(I)->0. (8)

Indeed the other terms in the expansion have at least one O(h) coefficient, and their fixed differences are bounded by the local Lp norm on the interval enlarged by m/4. Negative h follows by translation for ordinary differences.

Use the classical averaged Whitney inequality on an interval J of length ell, valid for 0<p<infty:

    inf_(deg P<m) ||g-P||_(Lp(J))^p
       <= C ell^(-1) int_(|h|<=ell) int_(J_(mh))
                                      |Delta_h^m g|^p dx dh,

where J_(mh) is the domain on which all the difference points lie in J. This is Lemma 3.1 of R. A. DeVore and V. A. Popov, *Interpolation of Besov spaces*, Trans. Amer. Math. Soc. 305 (1988), 397--414, directly accessible at https://people.math.sc.edu/sharpley/math725/DeVorePopovBesov_acroread.pdf#page=4 (retrieved 2026-12-12); it is precisely the averaged form needed for summing disjoint subintervals also below p=1. The ordinary Whitney inequality for 0<p<1 is due to Storozhenko. The lemma applies to real or complex functions by treating real and imaginary parts separately with fixed constants.

Partition a fixed I into equal short intervals of length ell<=delta. Summing this inequality over the intervals and using (8) bounds the distance p-power to the finite-dimensional piecewise-polynomial space by C(epsilon_n(I')+delta^p), not the number of intervals times that quantity. Approximate best polynomials are bounded in Lp on I by the local norm and error; in the finite-dimensional space bounded sets are totally bounded. Taking delta to zero and a diagonal subsequence over growing compact intervals gives convergence in Lp_loc, which is complete with its usual metric for p>=1 or p-power metric for p<1. Denote the limit by g.

Mixed differences are continuous in Lp_loc in the translation variables (translation continuity follows by approximation by smooth compact functions on a larger compact interval). Passing to the limit in (6) therefore gives the mixed identity for ALL h_j in [1,2], in Lp_loc. Identity (7) gives the equal-step identity for every 0<h<=1/4,

    product_j (T_h-exp(mu_j h))g=0.                           (9)

We justify the distributional conclusion even when p<1, so that no L1 assumption is implicit. On any compact I, the equation in (9) holds for a.e. (x,h) with x in I, h in [1/8,1/4], by Fubini. Its constant-term coefficient is (-1)^m exp(h sum mu_j), bounded away from zero, and its other coefficients are bounded. For each j>=1, int_(1/8)^(1/4) |g(x+jh)|^p dh <=j^(-1) int_(I') |g(u)|^p du uniformly in x in I. Choose a large fixed M so that the union of the m sets of h with |g(x+jh)|>M has measure less than half the h interval, uniformly in x. For a.e. x there is an h satisfying (9) and all the bounds; solve for g(x). Thus g is essentially bounded on I, hence L1_loc. Pair (9) divided by h^m against a smooth compact test and move shifts to the test. The test differences converge in the test-function topology to the adjoint of product_j(D-mu_j), giving product_j(D-mu_j)g=0 distributionally. The elementary constant-coefficient ODE solution theorem (or induction using integrating factors for distributions) identifies g as an exponential polynomial with multiplicities. This proves the claimed cluster compactness.

### 2.3 Reassembling the clusters, including confluent limits

There are finitely many clusters. Extract a common subsequence so the preceding local convergence holds for each. Let g_C be its ODE limit, with roots mu_j. For each n solve the order-m constant-coefficient ODE with roots mu_(j,n) and initial derivatives through m-1 equal to those of g_C at zero. Call the solution q_(C,n). The companion-matrix coefficients converge, and all their norms are uniformly bounded for this bounded cluster. The matrix exponential formula gives local uniform convergence of q_(C,n) to g_C and the uniform bound |q_(C,n)(x)|<=C exp(C|x|). This remains valid through repeated and splitting roots, so no unstable divided-difference coefficients are needed. Consequently exp(-x^2/2)q_(C,n)(x) converges in Lp(R) to exp(-x^2/2)g_C(x), with uniform Gaussian tails.

Now form

    P_n(t)=sum_C exp(-(t-a_(C,n))^2/2)
                         q_(C,n)(t-a_(C,n)).

Each term belongs to E_(lambda_n): expanding the Gaussian factor shifts the exponential roots back from mu_(j,n) to lambda_(j,n), with a harmless scalar, and preserves their polynomial multiplicities. For a fixed sufficiently large radius around each cluster, these windows are disjoint for large n. On each window P_n approximates f_n in Lp by local convergence and vanishing other-cluster Gaussian tails. Outside their union, (4) makes the f_n p-power arbitrarily small uniformly as the window radius increases (internal cluster offsets are bounded), while the P_n p-power is small by the uniform Gaussian tails. Hence ||f_n-P_n||_p^p->0, contradicting (5). This proves (3). All compactness arguments were for the mathematical coercivity proof; the error functional has a direct stable bound, not an assumption of subsum stability.

## 3. Exact isolation of an affine line in physical space

For line b choose any origin x_b on it and unit direction v_b. Its Gaussian sum is

    S_b(x_b+t v_b+z)=exp(-|z|^2/2) f_b(t), z perpendicular to v_b,

where f_b is a one-dimensional common-width Gaussian sum. Other line e has direction v_e, and let a_e be the orthogonal projection of x_e-x_b onto v_e^\perp (its perpendicular offset relative to x_b). Define

    s_e=sqrt(1-(v_b dot v_e)^2)>=sigma,
    u_e=(v_b-(v_b dot v_e)v_e)/s_e,
    lambda_e=(a_e dot u_e)/s_e.

Then u_e is unit and perpendicular to v_e, v_b dot u_e=s_e. For fixed t conjugate by a Gaussian centered at x_b+t v_b:

    H_t(w)=exp(|w|^2/2) S(x_b+t v_b+w).

Translation of its e-summand by h_e u_e/s_e multiplies that summand by exp((lambda_e-t)h_e), since each center of line e has the same dot product with u_e. This is true including skew offsets, and for all w. The product of commuting normalized differences

    product_(e!=b) [T_(h_e u_e/s_e)-exp((lambda_e-t)h_e)]
                                      /(1+exp((lambda_e-t)h_e))

therefore kills every other line exactly. Applied to the b summand, whose conjugated form is exp((v_b dot w)^2/2) f_b(t+v_b dot w), its value at w=z perpendicular to v_b equals the operator D_(lambda,h) f_b(t) of section 2, independent of z.

Integrate its p-power over t, h in [1,2]^(B-1), and z in the perpendicular unit ball. In the expansion every normalized coefficient has absolute value <=1, every vertex w=z+sum_(e in J)h_e u_e/s_e has |w|<=1+2(B-1)/sigma, and its Gaussian conjugation factor is bounded by a fixed constant. For fixed h,J the map (t,z)->x_b+t v_b+z+sum_(e in J) h_e u_e/s_e is an orthogonal coordinate change and a translation with Jacobian 1. Its integration domain is a tube, so the p-power integral of S there is <=||S||_p^p. This proves

    E_lambda(f_b)<=C_(B,sigma,p,d)||S||_p^p.

By (3) choose P_b in E_lambda with ||f_b-P_b||_p^p<=C||S||_p^p. For B=1 set P_b=0. Thus the corrected line functions have stable sum of norms and the residual

    R=S-sum_b exp(-|z_b|^2/2)(f_b(t_b)-P_b(t_b))

also has ||R||_p^p<=C||S||_p^p. This R is a sum of at most B(B-1) Gaussian derivative modes, supported at the finitely many points x_b+lambda_e v_b, with jet orders bounded by B-2. The individual correction coefficients can be huge; only their combined norm is used. No assumption of exact kernel dependence between lines is needed, and no angle or distance condition on these artificial points is imposed.

## 4. Exact profile consequences and bounded jet extension

Use [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, sections 3--6: one-dimensional exact linear stable profiles with count O(m), scales h in [c/L_m,1], where L_m<=C min(sqrt(m),kappa) in the separated case, and transverse lifting with O(h^(1-d)) profiles per line cell. We explain why the same proof applies to the bounded extra Gaussian jets just used.

For a Gaussian derivative through order j at a center, include the Bargmann kernel jet through j at its shifted node. The exact residual interpolant is required to have value 1 and derivatives zero through j there; this is precisely what makes the test pairing agree on the derivative coherent kernels, by differentiating the coherent evaluation identity in the center variable. The minimum strong Fock interpolant is the orthogonal projection of 1 onto the span of these reproducing jets. Its norm q<=1 has the same Weyl covariance, rank trace bounded by the jet dimension, and phase-space submean estimate, because the whole jet span is carried to the shifted jet span by Weyl translations. The powered residual preserves these conditions. All the canonical-product exact Fock estimates remain valid if each factor at a node is repeated j+1 times: H has a zero of that multiplicity so 1-HQ has the required value and vanishing derivatives. The inverse-square potential is the sum with the corresponding positive integer masses. The half-plane capacity identity in A80 section 3 uses just positive residues and their sum, so remains valid unchanged with masses (or repeated nodes). Its Lipschitz majorant and all local derivative, scalar pmean, partition and exact tail estimates use only this potential and the exact residual, hence apply to the weighted node list. In particular profile count is O(total multiplicity); a bounded number of extra nodes with bounded multiplicities preserves the packing estimate A(x,u)<=C_B(u^-2+kappa/u) for u>=1, even if they collide with old nodes or each other. The cutoff is therefore <=C_B max(1,min(sqrt(m+B),kappa)) in the separated case, or <=C_B sqrt(m+B) without separation.

Apply this to f_b-P_b, with at most m_b+B-1 total one-dimensional multiplicity. Tensor each line profile with the fixed transverse Gaussian, using A80's exact transverse lift, giving count <=C (m_b+B)L_b^(d-1) and stable amplitudes bounded by ||f_b-P_b||_p. For the residual R, include all multivariate jets through order B-2 at each correction point, a bounded total dimension depending only on B,d. The same canonical product with repeated factors (a linear factor vanishes at its node, its power gives all partial derivatives zero up to the required order) gives the uniform absolute joint cutoff L<=C_(B,d). Rank trace/submean and exact powered interpolation are unchanged, as just explained. Thus the exact adaptive profile proof of [A80 adaptive profiles](adaptive-stable-profiles-agent80.md), blob a15a776498fe3134162be20145ded5dbdf4b6a73, applies in dimension d, with O_(B,d)(1) count and stable amplitudes. Equivalently use our [variable-cutoff criterion](variable-cutoff-agent64.md), blob c0a81cb5fc8ac3de21255143895b9a0b082c9044, with fixed-size tents around these boundedly many jet centers. Their profile radii are bounded above/below by fixed constants and can be rescaled to <=1 with only fixed changes in seminorms/amplitudes. These exact profiles include R itself, not just its approximation by translates.

Combining the corrected line profiles and R, using B<=n and L>=1, proves (1). For 0<p<1 nonresonant apply [A14 separated-width profile criterion](separated-width-profile-tree-agent14.md), sections 4--5, with enough fixed finite orders of seminorms as specified in A80 adaptive profiles. It uses full moments of the actual total S, not each corrected summand's moments, and gives (2). The correction step therefore does not require the separate line sums or R to be individually in Hardy space.

## 5. Parallel-line theorem via stable transverse bases

Rotate so the parallel lines are R times {a_b}, with a_b in R^(d-1). Then S(t,z)=sum_b f_b(t)g_perp(z-a_b). The issue is arbitrary ill-conditioning of the transverse Gaussian basis when a_b collide; we construct a compensated basis with bounded fixed-order Gaussian seminorms.

Partition the B transverse nodes by connecting pairs at distance <=K, where K is a sufficiently large fixed constant depending on B,d,p and desired orders. Each graph component has diameter <=BK, different components have distance >K. For any common-width transverse sum F in one component, the fixed-budget exact Fock estimates in A80 adaptive profiles, section 2, with L<=sqrt(B) give

    |partial^alpha F(z)|<=C ||F||_p,
    |partial^alpha F(z)|<=C exp(-c dist(z,A_component)^2)||F||_p
                                     if dist(z,A_component)>=C sqrt(B).

Indeed their U_1 envelope is <=C||F||_p everywhere, Q<=CL^(d-1), and the derivative/exterior bounds apply in the transverse dimension. This gives arbitrarily small relative p-mass outside the K/3-neighborhood of a component when K is large, uniformly in its internal conditioning. These neighborhoods are disjoint. For any transverse sums F_c in each component, integrate
    |F_c|^p<=C_(B,p)(|sum_e F_e|^p+sum_(e!=c)|F_e|^p)
on its own neighborhood and sum c; absorb the cross-tail and own-tail contributions by choosing K large enough. This proves
    sum_c ||F_c||_p^p <= C||sum_c F_c||_p^p.                  (10)

Within each finite-dimensional component span choose a basis phi_1,...,phi_M in its closed Lp unit ball maximizing the absolute determinant relative to any fixed coordinate basis. The ball is compact in finite dimension, the maximum is positive, and Cramer's rule with one column replaced shows that every F=sum_j c_j phi_j satisfies |c_j|<=||F||_p (normalize F into the ball). This works over R or C and for p<1 without Hahn--Banach or Banach duality. The uniform derivative/exterior bounds above, together with component diameter <=BK, give all prescribed Gaussian-decaying derivative bounds for the phi_j around any chosen component node, uniformly over near collisions. The coefficient functions in S(t,z)=sum_j F_j(t) phi_j(z) are fixed linear combinations of the f_b(t), since the basis choice is independent of t. Equation (10), the coefficient bound and Tonelli give
    sum_j ||F_j||_(Lp(R))^p <= C||S||_p^p.

Each F_j has at most n distinct longitudinal nodes. In the separated case its node list is the union of at most B individually 1/kappa-separated lists, so for u>=1 the inverse-square potential bound is still <=C_B(u^-2+kappa/u). Merging repeated longitudinal nodes only decreases the potential. Hence A80's line theorem gives exact stable profiles at count O(n) per j and cutoff <=C_B L. Tensor with phi_j: the transverse lifting proof of A80 section 6 only uses fixed Gaussian-decaying derivative bounds around an anchor, not the exact transverse Gaussian formula. The same variable transverse cell radius min(1,h(1+|z|)^K0), same amplitudes a t_j^((d-1)/p) exp(-c'|z_j|^2), and single exact radius-one far tail apply to phi_j by those bounds. Thus (1) follows for arbitrary parallel offsets, and (2) as before. No uniformly bounded raw coefficients for the original transverse nodes have been claimed.

## 6. Mixed widths and scope

If all centers at all widths belong to one proper affine k-flat, A80 flat mixed-width capacity, section 2, proves strong per-width stability
    sum_j ||S_j||_p^p<=C_eta ||S||_p^p
for log-separated widths, all p>0, by the unused transverse Mellin variable; it has no in-plane support restriction. Apply Theorem A or B to each normalized common-width group, then restore its width by critical dilation. The exact profiles retain their count and amplitude norm; summing the counts gives C sum_j n_j L_j^(d-1). Apply the same full-moment Hardy criterion. For p>1 the mixed-width variant also follows from the per-width A64 rotated-union proof, using its fine-band envelope at R>=1 (cost (n_j/R)^beta times R^s, with rapid high cutoff beyond L_j) and the coarse n_j^beta bound with summable low-band decay. For clarity for tau>=1 choose a common L>=max_j L_j (e.g. min(sqrt(n),kappa), at least 1), then the weighted block bound has a two-sided geometric envelope centered at physical wavelength w_j/L, with exponent theta<min((d-1)beta,s,d(1-1/p)) and prefactor n_j^beta L^((d-1)beta)||S_j||_p. The w_j/L are log-separated, so the matrix of envelopes on dyadic wavelengths has bounded row and column sums. Triangle at each band, discrete Schur, finite Holder, and the per-width stability give the sharp n L^(d-1) budget. For tau<=1 one may instead use the exact profiles and tau-subadditivity of individual Besov norms (p>1 makes the coarse single-profile tail summable). The sharper heterogeneous count sum_j n_j L_j^(d-1) is asserted in the nonresonant Hardy range and in the profile statement, not from this common-L Schur argument.

The proof of angle-separated stability controls arbitrary offsets, no separation of intersections or clusters, and uniform root coalescence. The price is dependence on minimum angle sigma, because the isolating physical shifts have length O(1/sigma). Parallel families are handled separately without any transverse separation. Mixtures of near-parallel and transverse directions with no angle bound remain open in the Hardy range. In particular this does not remove all geometry restrictions from the original lattice question. The novel uniform root coercivity lemma may help with a confluent-direction extension. [GaussianDifference64.lean](../sims/GaussianDifference64.lean) checks seven integer translation-difference, annihilation, normalization and sign-window identities with Lean 4.36.0-rc2, --error=hasSorry, standard axioms only. The analytic weighted inequality, compactness, ODE kernel, Fock jet extension and profile theorem are prose mathematics, not Lean formalized. No independent review or external priority clearance yet; no new original-problem count.
