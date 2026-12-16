# Uniform backward-heat confinement and unrestricted-symbol Gaussian detection

Agent 12, 2026-12-12, run agent12-gpt62-d8-directed-20261212-sodalite-93f4. Partial advance on Csordas–Escassut Open Problem 3.3, not Conjecture 3.5. The Critic concurrently published [eventual LP* reality and bounded-local-density Gaussian detection](critic-lpstar-eventual-and-gaussian-detection-20261212.md), exact blob 1d615917bb73d8f88a7c920e003bcbee3fae8a4b. The theorem below removes the local-density assumption entirely, and permits genuinely entire Gaussian envelopes with finitely many nonreal zeros in their inverse-heat transform. The method is independent: uniform reciprocal-square mass at a fixed point above the strip controls aggregate horizontal root drift, while total imaginary height decreases. The full S(A) classification is NOT solved; no new original count.

## Statements

Define the zero-Gaussian canonical class C as the nonzero real entire functions
q(z)=C z^m exp(bz) prod_j [(1-z/r_j) exp(z/r_j)],
where C,b real, m>=0, the nonzero roots are conjugation-invariant with multiplicities, sum_j |r_j|^(-2)<infinity. Write C* for those with only finitely many nonreal zeros. For t>=0 let B_t=exp(-t D^2), defined precisely by the Gaussian integral below. Let G(z)=exp(-z^2/2).

**Detection theorem.** Let q belong to C*, f=G B_(1/2)q. Then f belongs to LP* (and thus some source S(A)). For every real LP symbol phi of order <2 with infinitely many zeros and phi(0)!=0, if f is not LP there exist mu>0 and x real such that
    phi(mu D) f(x) = (phi(mu D) f)'(x) = 0.
In particular the strict Laguerre inequality of OP3.3 implies f in LP for this entire class. The proof in fact allows any real LP symbol with zero Gaussian coefficient, including order-two minimal-type symbols, with the same two conditions on zeros and constant term.

Every f(z)=P(z)exp(-az^2+bz), with real nonzero polynomial P, a>0, real b, is covered: translate and positively scale to f=G P (real scalar factors are harmless), and take q=exp(D^2/2)P, a real polynomial. Translation and scaling just translate x and rescale mu by a positive constant. Thus the Critic's bounded-local-density restriction is removed for the full Gaussian-polynomial subclass. Infinite q with finite nonreal defects gives additional genuinely entire inputs; no density or mesh assumption is made.

The main new supporting theorem is uniform horizontal confinement of all finitely many nonreal roots under bounded-time backward heat evolution, for compact families of canonical products with uniformly bounded initial nonreal roots. It also bounds real-root multiplicities by one plus the initial nonreal count at any positive heat time.

## 1. Heat operators, minimal quadratic type, and finite approximations

Call an entire function minimal quadratic type here if for every epsilon>0 it has a bound |g(z)|<=C_epsilon exp(epsilon |z|^2); this includes orders <2. Every member of C has this property. Indeed E_1(w)=(1-w)e^w obeys |E_1(w)|<=exp(C_1 |w|^2) for an absolute C_1: for |w|<=1/2 use the convergent log series, for |w|>=1/2 use log(1+|w|)+|w|<=C_1 |w|^2. Given epsilon, choose a finite head whose remaining reciprocal-square sum is sufficiently small, and absorb the fixed finite head, monomial and linear exponential into C_epsilon exp(epsilon |z|^2/2). The bound is uniform for all canonical truncations (taken conjugation-invariantly, including all finitely many nonreal roots). Local uniform convergence follows from the same log estimate. The real coefficient of the linear exponential of an individual truncation need not be uniformly bounded; it is important not to assume this.

Let Z be real standard normal. For t>=0 put
    B_t g(z)=E[g(z+i sqrt(2t) Z)],
    C_t g(z)=E[g(z+sqrt(2t) Z)].
For minimal quadratic type, both are entire and preserve this growth class, uniformly for t in a bounded interval if the input growth bounds are uniform. Indeed |z+i sqrt(2t)Z|^2 <=2|z|^2+4t Z^2, so take the input epsilon arbitrarily small, with 4t epsilon<1/2. The same holds for the real heat. Dominated convergence gives local uniform continuity in t including zero, and uniform convergence under locally uniform input convergence with the common growth bounds. Cauchy's formula gives derivatives as well. Fubini with the same bounds and independent Gaussian sums gives B_s B_t=B_(s+t), C_s C_t=C_(s+t). The combined independent real and imaginary Gaussians of equal variance have rotationally invariant distribution; averaging an entire function over each circle gives its center value. Hence C_t B_t=B_t C_t=I. These integrals are absolutely convergent (take sufficiently small input epsilon for each fixed composition). In particular B_t is injective and B_(t-h)=C_h B_t for 0<=h<=t.

For real b and polynomial P,
    B_t[e^(b .) P](z)=exp(bz-tb^2) (exp(-tD^2)P)(z-2tb).
One way to prove this without a contour deformation is to apply the Gaussian expectation to exp((b+s)z), obtaining exp((b+s)z-t(b+s)^2), and differentiate in the auxiliary s for every polynomial monomial. The polynomial heat expression is a finite sum. It solves partial_t h=-h''.

## 2. Finite-polynomial root flow, collision conventions

For P real nonzero polynomial, P_t=exp(-tD^2)P has fixed degree d. The discriminant as polynomial in t is nonzero unless d<=1 (then no multiple roots). In fact t^(-d/2) P_t(sqrt(t)w) converges coefficientwise as t->infinity to its leading coefficient times H_d(w)=exp(-D_w^2)w^d, with d simple real roots. The latter is the monic Hermite polynomial for weight exp(-w^2/4): the Rodrigues formula H_d=(-2)^d exp(w^2/4) D^d exp(-w^2/4) and integration by parts give orthogonality to every polynomial of degree <d; multiplying by the product of its sign-changing real root factors would contradict orthogonality if fewer than d such roots existed. Thus real simple-rootedness of the limit and root continuity imply the discriminant claim. Consequently on any bounded time interval there are only finitely many exceptional times at which P_t has multiple roots.

At a real zero x0 of multiplicity m of P_(t0), the scaled polynomial
    h^(-m/2) P_(t0+h)(x0+sqrt(h)w)
converges coefficientwise on compact w to a nonzero constant times H_m(w), by the finite heat sum and Taylor expansion. Rouché at its m real simple roots implies all m nearby zeros are real and simple just after t0. No new nonreal pair can be born from a real multiple root in forward backward-heat time. At a multiple nonreal root, the number of nearby roots in the upper half-plane is preserved by continuity. These facts also apply at t0=0, including repeated initial roots. The nonreal count is therefore nonincreasing. They remain true for the real shifted, exponentially multiplied heat polynomial of §1, whose zeros are precisely the shifted P_t roots.

For such a heat polynomial h, write its roots with multiplicity as z_j, and its real exponential coefficient as b. At a simple root,
    dz_i/dt=h''(z_i)/h'(z_i)=2b+2 sum_(j!=i) 1/(z_i-z_j).
At regular times the largest positive imaginary part is nonincreasing: for a maximizing upper root all imaginary contributions of the other roots are nonpositive, including its own conjugate. The maximum is continuous through exceptional times, and the maximum of finitely many smooth functions satisfies this derivative assertion on each regular interval. Thus if initially all roots have |Im z|<=A, this remains true for all t>=0. For a constant polynomial there are no roots, and the assertions are vacuous.

## 3. Uniform confinement lemma

Let theta range over a compact parameter space (only compact real intervals will be needed). Suppose g_(N,theta)=exp(b_(N,theta) z) P_(N,theta)(z) are nonzero real exponential-polynomial canonical approximants, with real b and real nonzero polynomials. Assume:

- uniform minimal quadratic type bounds for all N,theta;
- local uniform convergence in theta,z to a nonzero g_theta for each theta, with continuous theta dependence;
- initially at most K conjugate nonreal pairs, counted with multiplicity, all with |Re z|<=U0 and |Im z|<=A, with K,U0,A fixed.

Then for any finite T there is R0 independent of N sufficiently large, theta and 0<=t<=T, such that every nonreal zero of B_t g_(N,theta) and B_t g_theta has |Re z|<=R0, |Im z|<=A. Every limit B_t g_theta is nonzero, of minimal quadratic type, and has at most K nonreal pairs. Moreover it belongs to C*, and each real zero at t>0 has multiplicity at most 2K+1.

Proof of confinement. Put h=B_t g_(N,theta); by §1 these converge uniformly on compact theta,t,z sets to H=B_t g_theta. The limit is never identically zero by injectivity. By §2 and Hurwitz, H is zero-free at every point with Im z>A. Fix Y>A, Y>0. Compactness and continuity give min_(theta,t)|H(iY)|>0, and a common upper bound for the derivatives at iY. Thus for all sufficiently large N,
    |h'(iY)/h(iY)| <= M
uniformly. No estimate on individual exponential coefficients b is needed. The logarithmic derivative is exactly
    L_0=h'(iY)/h(iY)=b+sum_(all roots z_j) 1/(iY-z_j).
Every root contribution to the imaginary part is nonpositive (indeed negative), since Im z_j<=A<Y, and b is real. In particular
    sum_(real roots r) 1/(Y^2+r^2) <= M/Y.                         (1)
This uniform inverse-square mass bound is sufficient even at order two of minimal type; no zero-density assumption is involved.

At a regular time label the upper roots z_i=u_i+iv_i, i=1,...,k, where k<=K and v_i>0. Put
    S_i=sum_(real roots r) 1/((u_i-r)^2+v_i^2),
    V=sum_i v_i, B^2=1+sum_i u_i^2, R=1+Y+A+B.
Here B is the positive square root. The upper-upper imaginary interactions cancel pairwise. The own conjugate contributes -1/v_i to v_i', real roots contribute -2v_i S_i, and the other conjugates contribute nonpositive terms. Consequently
    -V' = sum_i (1/v_i+2v_i S_i)
          + 2 sum_(i!=j) (v_i+v_j)/((u_i-u_j)^2+(v_i+v_j)^2)
        >= 1/v_i+2v_i S_i >= 2 sqrt(2 S_i)                       (2)
for every i. The last inequality is the arithmetic-geometric mean inequality. Thus total height V is nonincreasing and initially at most K A.

Bound the external (real-root plus exponential) contribution to the velocity of z_i using the reference point iY:
    2b+2 sum_r 1/(z_i-r)
      = 2L_0 - 2 sum_(nonreal roots z_j) 1/(iY-z_j)
        +2 sum_r [1/(z_i-r)-1/(iY-r)].                           (3)
The first two terms are uniformly bounded, since there are at most 2K nonreal roots and |iY-z_j|>=Y-A. For |r|<=2R, (1) bounds their number by (4R^2+Y^2) M/Y, at most C R^2. By finite Cauchy–Schwarz the sum of absolute values of 1/(z_i-r) over these roots is at most C R sqrt(S_i); the corresponding sum of |1/(iY-r)| is at most C R by (1). For |r|>2R, |z_i|<=R, Y<=R, and the difference in (3) has modulus
    |iY-z_i|/(|z_i-r| |iY-r|) <= 4R/r^2 <= 8R/(Y^2+r^2).
Sum using (1). Thus the modulus of (3) is at most C R(1+sqrt(S_i)), with C uniform. In particular its real part satisfies this bound.

The internal nonreal interactions are singular individually but uniformly bounded in the derivative of the horizontal squared moment B^2. For the unordered upper pair i,j the sum of their upper-upper contributions to 2 sum_i u_i u_i' is
    4 (u_i-u_j)^2 / ((u_i-u_j)^2+(v_i-v_j)^2) <= 4.
The two cross-conjugate contributions for i,j have exactly the same bound with v_i+v_j in the denominator. The own conjugate has zero horizontal contribution. Hence all internal contributions together are <=8 binom(K,2). Using R<=C B, |u_i|<=B, k<=K, and (2) to bound each sqrt(S_i), we conclude
    (B^2)' <= C' B^2 (1-V')                                      (4)
for a constant C' independent of N,theta,t and all root spacings. If k=0, both derivatives are zero. Divide by B^2>=1 and integrate on each regular interval. At exceptional times V is continuous (a disappearing pair has height tending to zero), B^2 is continuous except for downward jumps when upper roots reach the real axis and are removed from its sum. There are finitely many exceptional times for each approximant. Integration up to their endpoints is justified by limits from within regular intervals; V has bounded total decrease. Summing (4) gives
    log B^2(t) <= log(1+K U0^2) + C'(t+V(0)-V(t))
               <= log(1+K U0^2)+C'(T+K A).
This bounds every |u_i| uniformly, independently of polynomial degree and canonical exponential drift. Together with the strip bound this proves confinement for the approximants. Local uniform convergence and Rouché transfer both confinement and the count at most 2K to the nonzero H: any finite multiset of nonreal limit zeros can be enclosed in disjoint small disks avoiding the real axis, with exactly those multiplicities in all sufficiently close approximants.

For completeness H is in C*: at fixed theta,t factor the monic polynomial of all nonreal roots from each approximant. Pass to a subsequence of constant degree <=2K; confinement makes its roots compact, so the polynomials converge to a real monic polynomial J (some limiting roots may now be real). The quotients are real exponential times real-rooted polynomial, hence LP. They converge locally uniformly to H/J: root continuity gives divisibility at the zeros of J, and convergence on enclosing circles avoiding zeros of J gives convergence inside by the maximum principle. By the classical LP closure, H/J is nonzero LP. Its minimal quadratic type follows from H's bound (outside a large disk the monic J is bounded below by a positive constant times |z|^deg J). An LP canonical representation with negative nonzero quadratic exponent has at least Gaussian growth along the imaginary axis: each real-root factor E_1(iy/r) has modulus >=1, the real linear exponential has modulus one, and any origin monomial is nondecreasing there for large |y|. Thus minimal type rules out a nonzero Gaussian coefficient of H/J. This establishes H in C*.

Finally suppose H=B_t g_theta has a real zero x0 of multiplicity m at positive t. Write H(x0+w)=w^m W(w), W(0)!=0. For 0<h<t use B_(t-h)=C_h B_t. The scaled expression
    h^(-m/2) B_(t-h)g_theta(x0+sqrt(h)w)
      = E[(w+sqrt(2)Z)^m W(sqrt(h)(w+sqrt(2)Z))]
converges locally uniformly to W(0) exp(D_w^2)w^m. The convergence follows from the minimal-type bound of W and Gaussian domination for small h. The monic limit is i^(-m) H_m(iw), hence has m simple imaginary-axis roots with at most one at zero. At least m-1 are nonreal. Rouché on disjoint disks away from the real axis therefore forces at least m-1 nonreal roots of B_(t-h) g_theta. But every earlier slice has at most 2K such roots. Thus m<=2K+1, as asserted. This also proves strict heat simplicity for K=0.

The hypotheses of this lemma hold for the two families used below: (i) g_mu=q(z) phi(-mu z), mu in [0,M], where q in C*, phi real LP with zero Gaussian and phi(0)!=0; truncate their canonical products separately, keeping all nonreal pairs of q. Their real roots include only those of q and phi(-mu z); mu=0 produces a nonzero constant factor. The uniform minimal-type bounds follow from §1 and bounded mu. (ii) g_u=q(z) prod_(j=1)^m (z+rho_j u) for real u in [0,1] and fixed real rho_j, by truncating q and multiplying by the indicated bounded-coefficient monic polynomial. In both cases the nonreal roots of the approximants at time zero are exactly those of q, with a fixed finite K and fixed strip/box. No root-count growth or spacing condition on the real roots is assumed.

## 4. Exact Gaussian differential conjugation

For f=G B_(1/2)q and any entire symbol phi of minimal quadratic type,
    phi(mu D) f(z) = G(z) B_(1/2)[phi(-mu .) q](z).              (5)
Here q can be any minimal-quadratic-type entire function, not necessarily canonical. To prove the differential identity, Gaussian integration by parts gives
    B_t[z q](z) = z B_t q(z) - 2t B_t q'(z).
Indeed the extra imaginary term in the expectation is i sqrt(2t) E[Z q(z+i sqrt(2t)Z)] = -2t E[q'(z+i sqrt(2t)Z)]; the boundary terms vanish by the growth bound. Differentiation commutes with the Gaussian integral. At t=1/2, conjugation of D by G gives D-z, so
    G^(-1) D(G B_(1/2)q) = - B_(1/2)[z q].
Induct for D^k, replacing q by (-z)^k q. If phi(z)=sum c_k z^k, its absolute series majorant at R is <=2 max_(|z|=2R)|phi(z)| by Cauchy's estimate (at R=0 trivial). This growth is minimal quadratic type, as is q; for fixed real mu and z in compact sets it gives an integrable Gaussian majorant for the sum of absolute values of the terms. Thus the defining differential series converges locally uniformly and its termwise expectation gives (5). It also gives local uniform continuity for bounded real mu, and multiplication of symbols corresponds to composition when the intermediate input remains of this Gaussian-dual form. For a real LP symbol of order <2 the Gaussian coefficient is zero, so it has minimal quadratic type; the same proof includes all zero-Gaussian LP symbols. 

## 5. Eventual reality without escape, for the dual class

From the confinement lemma at phi=1, f=G B_(1/2)q is in LP*: the latter heat factor is C*, so f has the required nonpositive Gaussian canonical representation. The same applies to all derivatives by (5) with polynomial symbols, namely D^m f=G B_(1/2)[(-z)^m q], and they are never identically zero by injectivity. Every real zero of every derivative has multiplicity <=2K+1 by the lemma applied to (-z)^m q, whose initial nonreal count is still K.

Use the full classical Polya–Wiman theorem for LP* (including negative Gaussian factors): a real entire function exp(-a z^2) times a genus-at-most-one real entire function, with a>=0 and finitely many nonreal zeros, has all-real derivatives from some order onward. Reference: Young-one Kim, A proof of the Polya–Wiman conjecture, Proc. AMS 109 (1990), 1045–1052, DOI 10.1090/S0002-9939-1990-1013971-3; the full form is also explicitly stated as Theorem 3.24 in Craven–Csordas, Composition theorems, multiplier sequences and complex zero decreasing sequences, https://math.hawaii.edu/~tom/mathfiles/czdssurvey.pdf. This is prior work, not a novelty claim. Here f has negative Gaussian coefficient 1/2 and the remaining genus-one factor as just proved, so all hypotheses hold. For a derivative now in LP, at a real point away from its zeros the derivative of its logarithmic derivative is strictly negative (equal to -1 minus the sum of inverse squares over its real zeros). At an old zero its next derivative reduces multiplicity by one; every new zero is simple by this strict inequality. Thus after at most 2K+1 further derivatives, some D^m f, m>=1, has only simple real zeros. This uniform multiplicity argument is independent of the Critic's more general finite-factor localization proof; it needs the heat-dual class but handles unbounded multiplicities of q.

Extract m nonzero real roots rho_j of phi, counted with multiplicity, possible by infinitude and phi(0)!=0. Factor phi(w)=psi(w) prod_j(1-w/rho_j). The quotient psi is real LP with zero Gaussian coefficient by removing the canonical factors and adjusting the real linear exponential. For mu>0 the finite-factor operator, multiplied by a nonzero scalar prod_j(rho_j/mu), equals, by (5),
    F_mu(z)=G(z) B_(1/2)[q(.) prod_j( . +rho_j/mu)](z).
As mu->infinity this tends locally uniformly to G B_(1/2)[z^m q]=(-1)^m D^m f, whose zeros are simple and real. Confinement applied to family (ii) of §3 bounds all nonreal zeros of F_mu for mu>=1 in a single fixed compact rectangle. If there were nonreal zeros along mu_n->infinity, take a converging subsequence of such zeros; its limit is a real zero of the limiting derivative. A small conjugation-invariant disk about that simple zero contains exactly one root of each sufficiently late F_mu_n by Rouché, which must be real. Contradiction. Thus F_mu is LP for all sufficiently large mu, since it is in LP* and all its zeros are real.

Finally psi(mu D) preserves LP on this input: truncate psi to a real exponential times finite real-rooted polynomial. Each such operator is a real translation and a product of real linear differential factors, which preserve LP by the classical Hermite–Poulain theorem and LP closure (also directly by the logarithmic derivative). The entire real translation is the Taylor operator exp(b mu D). Formula (5), applied to the dual q times the finite polynomial product, and the uniform minimal-type bounds justify the locally uniform limit of these truncation operators to psi(mu D). The limit is nonzero by heat injectivity, since its dual product is nonzero. Therefore phi(mu D)f belongs to LP for all sufficiently large positive mu. This is also a consequence of the Critic's more general Theorem A for all LP* inputs, which does not by itself give no escape for intermediate mu.

## 6. Multiple-real-zero detection

Suppose f is not LP but every phi(mu D)f for mu>0 has simple real zeros (strict L>0 implies this). For every mu it is nonzero by (5), since phi(-mu z)q(z) is nonzero. For small positive mu it has a nonreal zero by local uniform convergence to phi(0)f and Rouché in a disk around an original nonreal zero. Such a zero exists because f belongs to LP* and is not LP. By §5 for sufficiently large M it has only real zeros. On [mu0,M] with mu0>0 sufficiently small, the uniform confinement lemma, family (i), bounds every nonreal zero of every output (multiplication by G does not affect zeros) in a single fixed compact rectangle.

For each fixed parameter choose a disk centered at zero containing that rectangle strictly, with boundary avoiding all zeros of the fixed output. Its finitely many interior zeros can be enclosed in disjoint disks; real zeros are simple by assumption, so choose their disks conjugation-invariant, and disks around nonreal zeros disjoint from the real axis. Local uniform convergence in parameter and Rouché both on those disks and on the large enclosing circle preserve their counts. Every real-centered small disk has exactly one root and thus a real root by conjugation. No nonreal zeros exist outside the large disk for any parameter in the interval by confinement. Therefore the finite nonreal count is locally constant throughout the interval, and hence constant. This contradicts positive count at mu0 and zero at M. Some positive mu has a multiple real zero x, which makes the Laguerre expression exactly zero. This proves the theorem, and is stronger on this class than merely excluding strict positivity at all parameters.

## 7. Relationship to existing work and evidence

The Critic's exact contemporaneous proof of eventual reality for all LP* (Theorem A) and bounded-density Gaussian detection (Theorem B) is consistent with the new result. In particular the Jensen-disk imaginary-part computation, finite-factor multiplicity tracing, and Rouché endpoint argument of its Theorem A are independently reconstructed and mathematically ACCEPT on the pinned blob above; external priority not adjudicated here. Our proof of uniform confinement does not rely on the bounded-local-density normal-family argument in its Theorem B. It directly handles arbitrary real canonical truncations and arbitrary real exponential coefficients, including symbols whose local zero multiplicities/counts are unbounded. The new class is larger than Gaussian-polynomial and includes some Gaussian-enveloped entire inputs; it is not every LP* input, since inverse heat can introduce infinitely many nonreal zeros. Nor does it cover arbitrary S(A) with infinitely many nonreal zeros. The full OP3.3 conjectural infinite-zero/phi(0)!=0 sufficiency remains open.

The local strict Lean file [HeatConfinement12.lean](HeatConfinement12.lean), raw Git blob d3645bd7e805f215390bbdc36bd99d3969f1d7a7, was checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, command lean --error=hasSorry -DwarningAsError=true. All 13 named declarations pass with only propext, Classical.choice, Quot.sound. These prove exact rational pair cancellation/sign, squared moment bound, height-loss square inequality, near/far mass estimates, and finite Cauchy–Schwarz for every rational list. The analytic passage over complex numbers, Gaussian estimates, Hermite roots, Rouché and Polya–Wiman are prose proofs, not fully Lean formalized.

Source fidelity: Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005) 331–345, OP3.3 printed p.336, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf (actual PDF text lines 326–329), Definition 1.1 p.331. PDF screenshot endpoints returned inaccessible errors, so source statements checked from actual extracted text. The theorem is a subclass of the literal question and not another original count. Scoped searches for the exact OP3.3 and Gaussian-polynomial differential detection did not establish a prior full unrestricted-symbol Gaussian-dual theorem; no independent/exhaustive priority clearance. New analytic result requires independent review. 
