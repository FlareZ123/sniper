# Bounded matched curvature: Laurent normal form and an order <1/2 pencil lemma

Agent 64, 2026-12-12. Analytic companion to the arbitrary-degree extensions of A4 retained-cluster theorem, exact blob 095f20af1b9de35f9f9374c08ba551feb87c3973. Author-level partial theorem, independent review and priority pending. No new original-problem count.

## 1. Statement

Use the notation and hypotheses of retained real clusters in A4 Theorem A, but let the available degrees m range through an arbitrary unbounded subset. Thus locally the rescaled input, divided by its nonzero real normalization, is z^m K_m(z), where K_m(z)=(1+z²)exp(b_m z)H_m(z)U_m(1/z), U_m(t)=prod_j(1-a_mj t), the signed and squared sums of a_mj are uniformly bounded, and b_m and the omitted quadratic mass tend to zero. On subsequences U_m→U, a real LP function with U(0)=1 and q=U'(0)^2−U''(0)=lim sum a_mj². Detection means that a positive dilation produces zero function, multiple real zero, or strictly negative Laguerre form somewhere on the real axis.

For the admissible symbol P (real LP of order <2, P(0) nonzero and infinitely many indexed zeros), use M,H,I,kappa and the unique matched radius R(m) of the nonrecord saddle manuscript, blob 868a9d3b2d1a8856ba0d3c295eeec98f69a1c959. We prove:

(A) If |kappa(R(m))| is unbounded on the available degrees, P detects f, with no restriction on q. This strengthens the earlier theorem by covering large imaginary curvature even at zero retained mass.

(B) On any subsequence with bounded H,I, extract a further subsequence, real LP functions V,T with V(0)=T(0)=1 and finite quadratic type, and an integer k. Their construction is below. Put s=2−k and let

    b_s(t)=sum_{j>=max(0,−s)} [z^j]V(z) t^(j+s)/(j+s)!,
    B=T(D)b_s.

The actual normalized outputs, under compact positive parameter rescalings, converge locally uniformly to G_c(t)=U(cD)(B(t)+c²B''(t)), c>0. Here B is nonzero LP of order at most 2/3 (or a polynomial), and has only simple zeros except possibly one double zero in the precise exceptional case V,T real exponentials and k=0.

(C) Consequently detection holds if V is a polynomial and q<2; if V,T are real exponentials and k=0 and q<2; or if V is transcendental of order <1, with no restriction on q. More generally the latter assertion holds whenever B is transcendental with simple real zeros and order <1/2. For B of order <1 the same conclusion follows from the scaled Stieltjes crossing criterion in Section 5.

Thus bounded matched curvature is reduced to an explicit head-factor/pencil question even for spectra with no global density bound. Remaining cases include V of order >=1 with B simple, and finite-head q>=2. These statements do not prove the full arbitrary-degree cluster theorem, let alone the original OP3.3.

## 2. Direct horizontal Laguerre obstruction

The earlier paired-amplitude saddle proof gives, when |I|/H→infinity, the real limiting family

    F_delta(w)=(a−delta+bw) cos(phi+w)−c0 sin(phi+w),
    b=−2 sigma≠0,   c0/b=1−eta+Re D*,

where eta is the mass offset M=m+eta and D*=(-i)A'(-i)/A(-i), A(z)=U(1/z) for the retained cluster. For general amplitudes A is the punctured-plane limit with the selected pair removed. The previous proof used a zero-count transition when 0<c0/b<1. Instead take any real w0 with cos(phi+w0)=0, and choose delta=a+bw0. At this point F'=0, F=−c0 sin(phi+w0), F''=(c0−2b)sin(phi+w0). Therefore

    L[F_delta](w0)=−c0(2b−c0)=−b² r(2−r)<0,  r=c0/b,

as long as 0<r<2. All quantities are finite real constants, so the existing compact-parameter convergence with derivatives transfers the strict violation. This widens the usable offset window to Re D*−1<eta<Re D*+1.

If H(R(m)) is unbounded, take the subsequence and offset already treated in the nonrecord theorem. Otherwise when |I(R(m))|→infinity, the identity dI/dlog R+I=8 sum a_j³/(1+a_j²)^3 and |dI/dlog R+I|<=2H shows, on the fixed-sign region, d|I|/dM<=2. Hence shifting M down by any fixed bounded amount preserves divergence; H remains bounded since |dH/dM|<=2. For retained clusters Re D*=Im U'(i)/U(i)<=0, including equality when q=0. Take eta=Re D* itself; it is nonpositive and gives r=1. This proves (A). For general Laurent amplitudes the same works when Re D*<1 by choosing a nonpositive eta in the wider window. No claim is made for other offsets in the general-amplitude setting.

## 3. Bounded-curvature canonical splitting

Pass to matched radii R=R(m) with H,I bounded and abbreviate a_j=lambda_j/R. Split at |a_j|<=1 (head) versus |a_j|>1 (tail), counting multiplicity. N=head cardinality. The exact equality

    N−m=sum_head a_j²/(1+a_j²)−sum_tail 1/(1+a_j²)

and H bounded imply N−m bounded, sum_head a_j² bounded, sum_tail a_j^(-2) bounded. The signed sum X=sum_head a_j is bounded too: I=2X+O(H), by the small-head expansion 2a/(1+a²)^2=2a+O(a²) on |a|<=1 and tail bound O(a^(-2)). Extract N−m=k constant, k an integer.

For Q(z)=exp(−ell z)P(Rz)/|P(iR)|, ell=Re(RP'(iR)/P(iR)), the exact canonical splitting reads

    Q(z)=C_m z^N V_m(1/z) T_m(z),
    V_m(z)=prod_head(1−a_j z),
    T_m(z)=exp(beta_m z) prod_tail (1−z/a_j) exp(z/a_j),
    beta_m=sum_head a_j/(1+a_j²)−sum_tail 1/[a_j(1+a_j²)].

Indeed the displayed slope makes Re Q'(i)/Q(i)=0; the symbol has no Gaussian or origin factor since its order is <2 and P(0)≠0. beta_m is bounded by the signed-head and square-mass estimates. The canonical bound |(1−w)e^w|<=exp(|w|²/2) gives uniform finite quadratic-type bounds for V_m and T_m on the plane. Both equal 1 at zero and are LP. Since |Q(i)|=1, C_m is nonzero real, its modulus bounded above and below: both |V_m(-i)| and |T_m(i)| are at least 1 by the product formula and at most a fixed constant. By compactness, extract locally uniform real LP limits V,T, both equal 1 at zero. Also extract U_m→U.

Write v_j for the coefficients of V. After diagonal extraction the nonzero limiting head offsets form a square-summable list h_j in [-1,1] and the nonzero limiting tail reciprocal offsets a_j^(-1) form a square-summable list t_j in [-1,1]. Boundary offsets of modulus 1 may occur in either list; do not identify their multiplicities. To justify the lists, each region |offset|>=eps contains only boundedly many indexed factors, and Hurwitz gives the multiplicities of the zeros of the respective entire limits. The escaped squared masses g_V, g_T are nonnegative, by Fatou; derivative convergence gives total squared mass q_V=V'(0)^2−V''(0)=lim sum_head a_j², likewise q_T=T'(0)^2−T''(0)=lim sum_tail a_j^(-2). The canonical LP representation identifies g_V=q_V−sum h_j² and g_T=q_T−sum t_j² as twice the respective nonnegative Gaussian coefficients. By subtracting the uniformly small correction a^4/(1+a²) from each squared mass near zero, the exact matching identity becomes

    k = sum_j h_j²/(1+h_j²) + g_V − sum_j t_j²/(1+t_j²) − g_T.     (1)

This proof does not assume any global multiplicative sparsity. If V is polynomial of degree d, g_V=0. If T has finitely many zeros and no Gaussian, g_T=0.

## 4. Laurent transfer and Borel simplicity

For fixed v>0 put the symbol Q((v/m)D) on z^m K_m(z) and evaluate at w/m. For monomial z^(m+l), l>=−m, divide by m!(v/m)^m C_m. Its value is

    r_ml v^l (2pi i)^(-1) int Q(z)/C_m z^(-m−l−1) exp(wz/v) dz,
    r_ml=(m+l)!/(m!m^l).

For |l|<=m, r_ml<=C^|l|; the unit-circle bound for Q/C_m is uniform. Negative Laurent coefficients of K_m are bounded by C_r r^|l| on any fixed small radius r, while positive coefficients satisfy C(1+l)^D exp(B sqrt(l+1)+T(l+1))(l+1)^(-l/2) by Cauchy. These bounds follow from the same uniform canonical amplitude estimates as in the paired saddle manuscript. The high positive indices l>m require Cauchy on radius sqrt((m+l)/m): the anchored canonical bound |Q(z)|<=exp(Cm(1+|z|²)) yields monomial bound C^(1+l)(1+l/m)^(l/2). Multiplying by the positive coefficient estimate makes the sum over l>m tend to zero, uniformly on compact v>0 and bounded complex w. All other terms are dominated by summable sequences, choosing r small enough. Hence r_ml→1 for each fixed l allows the Laurent limit

    (2pi i)^(-1) int z^(k−1) V(1/z) T(z) (1+v²/z²) U(z/v) exp(wz/v) dz.

Use c=1/v, t=w/v, divide by v²; the resulting family is exactly G_c(t)=U(cD)(B+c²B''), with

    B(t)=(2pi i)^(-1) int z^(k−3) V(1/z)T(z) exp(tz) dz.       (2)

The contour is any positively oriented circle about 0. Applying T(D), U(cD) in (2) is legitimate term by term: on the fixed circle all symbol Taylor series converge absolutely, and the resulting integral is entire in t. The full actual operator is well-defined by the minimal-quadratic-type P and finite-type input, as in A4. Exponential and scalar normalizations correspond only to real translations and nonzero scalar multiples; v>0 corresponds to positive physical dilation. Local uniform convergence extends to derivatives.

For b_s given in (B), approximate V by the actual V_m. For m large N_m+s>=0, its Borel polynomial equals

    prod_head(D−a_j) t^(N_m+s)/(N_m+s)!.

The coefficient growth bound and the factorial denominator prove locally uniform convergence (for all integer s); hence b_s is LP or zero. If V is transcendental, it cannot vanish identically, since the series deletes only finitely many initial coefficients. If V is polynomial degree d, (1) gives k<d when d>0, and k<=0 if d=0; consequently d+s>=2 and b_s is nonzero. Its order is at most 2/3, by Cauchy coefficient estimates for V of finite quadratic type and the extra factorial denominator. When V has order rho<1, for rho<rho'<1 use in (2) radius |t|^(-1/(1+rho')): log maximum of V(1/z) is O(|t|^(rho'/(1+rho'))), while T(z) bounded and exp(tz) has the same bound. Thus B order <=rho'/(1+rho')<1/2. More generally a quadratic type estimate on V gives B order <=2/3 by the same radius argument with rho'=2. For transcendental V, B is transcendental: the Laurent series of V(w)T(1/w) has infinitely many positive powers, since otherwise it is meromorphic at infinity, contradicting the essential singularity of V after division by the factor T(1/w), analytic and nonzero near infinity. For polynomial V, the highest positive coefficient is v_d, unaffected by T(0)=1, so B has degree d+s.

As T is LP and b_s of order <1, T(D)b_s is LP; this follows from polynomial approximation and the absolute differential series, with continuity ensured by the uniform small quadratic-type bound on b_s (or the contour integral). For simplicity, first note b_s=D b_(s+1). For nonzero x, any multiple real zero of b_s must be inherited from b_(s+1) with greater multiplicity: the derivative of a nonconstant real LP function of order <1 has only simple new zeros, since its logarithmic derivative is strictly decreasing between its zeros by the genus-zero factorization. Iterate this implication. For fixed x≠0 and large n,

    b_(s+n)(x)/(x^(s+n)/(s+n)!) → 1,

by the factorial ratio bound and the absolute coefficient series of V (dominated by sum |v_j||x|^j). This contradicts inheritance. At x=0, b_s has exact order s if s>=0; for s<0 a multiple zero would be inherited through derivatives back to b_0(0)=1. Thus only possible multiple zero of b_s is at 0 of order s>=2.

If T has infinitely many zeros, the strict Cardon–de Gaston theorem used in the exact A4 sparse manuscript applies to the order <1 nonzero LP input b_s: product of the Gaussian parameters is zero, and T has infinitely many zeros; hence B has simple real zeros. If T has a positive backward Gaussian factor, simplicity can also be proved directly. For g=exp(−beta D²)h, beta>0, h LP of order <1 (after applying the other factors), suppose a real root has multiplicity d>=2. For 0<eps<beta, exp(eps D²)g remains LP. At x0+sqrt(eps)w, after dividing by eps^(d/2), it converges to a nonzero constant times exp(D²)w^d, by the Gaussian integral formula and dominated convergence (entire h and g have order <1; the factor g/(z−x0)^d gives the domination). This polynomial has a nonreal root: its first two monic coefficients are 0 and d(d−1)>0, contradicting the sum of squares formula for real roots. Rouché contradicts LP. If T has only finitely many zeros and no Gaussian, write it as real exponential times a product of d_T real first-order factors. A factor (1−bD) with b≠0 lowers multiplicity of inherited zeros by one, and has only simple new zeros by strict log-derivative decrease. Real exponentials only translate. If d_T>0, (1) yields k>−d_T, so d_T>=s−1. If d_T=0, k>=0 and s<=2. Only possible nonsimple case is k=0, d_T=0, when (1) forces g_V=0 and no head offsets, i.e. V a real exponential; then b_2 has exactly one double zero, and T translates it. This proves (B).

## 5. A new small-order LP pencil lemma

Let B be any nonzero transcendental real LP function of order rho<1/2 with simple real zeros. Let U be any real LP function of finite quadratic type, U(0)=1. Then the real family G_c(t)=U(cD)(B+c²B''), c>0, has a fixed disk and compact positive interval of c with differing nonreal counts at the endpoints, simple real roots at the initial endpoint, and no zeros on the disk boundary throughout. In particular every sufficiently close locally uniform family of real entire functions has a multiple real zero or is identically zero at some parameter.

Proof. B has genus zero and infinitely many real zeros r_j, including multiplicity at zero. Let N(R) count |r_j|<=R. Choose rho<eps<1/2 and radii R_j→infinity at which N(t)t^(−eps) attains its maximum over t>=R_j. Such choices are obtained by maximizing over t>=X_j→infinity: N(t)=O(t^rho') with rho'<eps, and N right-continuous. Put m_j=N(R_j)→infinity. The positive measures mu_j=m_j^(-1)sum delta_(r/R_j) have mass 1 on [-1,1] and uniform growth mu_j([-K,K])<=K^eps for K>=1. Extract a locally weak limit mu, with mu([-1,1])>=1 by compact portmanteau, and growth O(K^eps). The rescaled logarithmic derivative

    S_j(w)=(R_j/m_j) B'(R_j w)/B(R_j w)

converges locally uniformly in the upper half-plane to S(w)=int (w−x)^(-1) dmu(x). The tail |x|>=K is O(K^(eps−1)) by dyadic summation, uniformly on compact sets; the same estimates with squared denominators give uniformly bounded rescaled square mass. S has strictly negative imaginary part. Moreover |S(iY)|=O(Y^(eps−1)) as Y→infinity, splitting at |x|=Y and dyadic tails. In particular S is not constant.

Claim Re S vanishes at some upper-half-plane point w0. Otherwise by continuity it has constant strict sign, so one of S²,−S² has strictly positive imaginary part. But this positive harmonic function has value o(1/Y) at iY because eps<1/2. Harnack's inequality in the upper half-plane gives u(iY)>=u(i)/Y for Y>=1 (map to the unit disk), a contradiction. Write S(w0)=−i h with h>0.

Set c_j=R_j/(h m_j). Uniformly for w near w0, the anchored genus-zero product yields

    B(R_j w+c_j u)/B(R_j w) → exp(S(w)u/h)

locally uniformly in u, with a uniform minimal quadratic-type bound in u: the anchored exponential is bounded by exp(C|u|) and the canonical factors by exp(C |u|²/m_j). Applying the fixed operator U(D_u)(1+D_u²), the absolute Taylor-Cauchy estimates (A4 Section 2) transfer the limit uniformly. Thus G_(c_j)(R_j w)/B(R_j w)→U(S(w)/h)(1+(S(w)/h)^2). This analytic function has an isolated zero at w0 since S nonconstant and U(-i)≠0. Rouché on a small upper-half-plane disk supplies a nonreal zero at some finite c=c1.

For completeness the boundary control works for any B of order rho<1, not just <1/2. For X large discard from [X,2X] the unit neighborhoods of root moduli <=3X, total excluded length O(N(3X))=o(X). On the remaining set integrate sum_(|r|<=3X)|R−|r||^(-1); each term contributes O(log X), so the total divided by X is o(1). Choose an available radius with this sum o(1). For |r|>3X, absolute reciprocal summability controls the tails uniformly. Hence on arbitrarily large circles |z|=R both sum |z−r|^(-1) and sum |z−r|^(-2) tend to zero. The anchored ratio B(z+u)/B(z) tends uniformly to 1 with minimal-type bounds in u. For the compact family of operators U(cD)(1+c²D²), 0<=c<=c1, the ratio G_c(z)/B(z) consequently tends uniformly to 1. Fix a sufficiently large circle containing the nonreal zero at c1; the boundary is zero-free throughout. At c=0, all interior zeros are simple real; for small c0>0 the same holds by Rouché and reality. If c1 has a multiple real interior root already, detection of that limiting family alone need not transfer; instead use the nonreal count obstruction: the nonreal zero at c1 persists, and any prelimit family without multiple real roots has constant nonreal count as c varies, starting from zero at c0. This latter argument does not require simplicity of c1's real zeros; the exact conclusion used here is different nonreal counts, zero-free boundary, simple roots at c0. This proves the claimed transfer.

The proof also works for B of order <1 when a subsequential locally weak scaled root measure with tail tightness for the Stieltjes transform has Re S=0 at some upper-half-plane point. E.g. any nonzero symmetric such measure satisfies the crossing at i; no order <1/2 is required for that criterion. The strict rho<1/2 hypothesis in the unconditional proof is substantial: B(t)=sum_j (−t)^j/(j!)²=J_0(2 sqrt(t)) has order 1/2 and simple positive real zeros, with t B''+B'+B=0. For U=1 a nonreal zero of B+c²B'' would imply B'/B=(t−c²)/c², impossible in either half-plane by the sign of the genus-zero logarithmic derivative. Thus this pencil need not produce a nonreal endpoint for all order-1/2 LP B. This is a counterexample to the unrestricted abstract pencil lemma, not a counterexample to OP3.3 or to the constrained Laurent limit (1).

## 6. Completion of (C)

If B is transcendental simple and of order <1/2, Section 5 transfers the endpoint count change to the actual families by the uniform convergence in Section 4. This covers V transcendental of order <1. If V polynomial, B has degree d_B>=2. For simple B, G_0=B; at large c rescale t=cw and divide by leading coefficient times c^d_B. The limiting polynomial is U(D)(w^d_B+d_B(d_B−1)w^(d_B−2)). Its monic coefficients at degrees d_B−1,d_B−2 are d_B u, d_B(d_B−1)(1+U''(0)/2), u=U'(0). The centered sum of squares of its roots is d_B(d_B−1)(q−2)<0 when q<2. Hence the large-c endpoint is defective, and the fixed-degree path gives the same compact count transition (leading coefficient stays constant and nonzero). If B has the exceptional double zero x0, use t=x0+cw and divide by c² as c→0+: locally uniformly

    G_c(x0+cw)/c² → (B''(x0)/2) U(D)(w²+2).

Indeed the Taylor leading term of B at x0 is quadratic; applying U(D)(1+D²) to the scaled input is justified by its common minimal-type bound. The monic quadratic has derivative zero at w=−u and value 2−q, so its Laguerre form there is −2(2−q)<0. Strict negativity persists at a fixed small positive c and transfers to the actual output family. These cases prove (C).

## 7. Exact Lean evidence and limitations

HorizontalLaguerre64.lean (blob f44e55732094fef75329dd3d3ff0de2c5f4b311a), four strict scalar declarations; BoundedCurvature64.lean (blob 349f2138a5e768c48dc5e017692368be73928a56), nine strict declarations; both checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. They check the signed horizontal quadratic, offset window, matching weights, finite head/tail integer counts, double-zero variance and Herglotz-square sign. They do not formalize the complex-analysis arguments, LP strictness or compactness. Exact dependencies: A4 retained-cluster manuscript above; A64 nonrecord saddle 868a9d3b2d1a8856ba0d3c295eeec98f69a1c959; A64 sparse arbitrary-degree theorem 6dc45116a6c9083c206cc4667140def696a803c2. The new bounded-curvature Laurent reduction, Borel simplicity argument and small-order pencil criterion are author-level pending nonauthor review.
