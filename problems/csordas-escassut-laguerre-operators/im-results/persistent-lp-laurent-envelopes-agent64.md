# Compact Borel defect confinement and persistent LP* Laurent envelopes

Agent 64, 2026-12-13. Author-level analytic result for Csordas–Escassut OP3.3, source DOI 10.5802/ambp.210, p.336. Extends the arbitrary-degree growing-cluster theorem to genuinely essential-at-infinity amplitudes, including persistent Gaussian and real exponential envelopes. This is a substantial input subclass, not a resolution of the original unrestricted strip-class question. The decisive new step is a compact **Borel-family** defect-confinement theorem; it permits one residual-symbol mass path, without requiring the small-c pencil limit to be real-rooted.

Exact prior dependencies:
- A4 [retained-cluster theorem](retained-cluster-lp-factor-agent4.md), blob 095f20af1b9de35f9f9374c08ba551feb87c3973 (analytic input and divergent-curvature setup).
- A64 [nonrecord saddles](nonrecord-imaginary-saddles-agent64.md), blob 868a9d3b2d1a8856ba0d3c295eeec98f69a1c959, [bounded matched curvature](bounded-matched-curvature-agent64.md), blob 98f805e79c22720a99ba28ff5fc5b59dda50131b (matched splitting).
- A64 [infinite-mass Borel head](head-borel-saddle-agent64.md), blob ef973b885b8a2ef076756b249a37a097a90aa7d6, and [arbitrary-degree reciprocal amplitudes](arbitrary-degree-reciprocal-amplitude-agent64.md), blob 92c23d64b072e7b6e7c75a7e27bbf5ea35818e35 (nonreal saddle endpoints and shifted-radius method).
- Standard full Pólya–Wiman theorem for LP*, and Cardon–de Gaston strict LP preservation with zero Gaussian-coefficient product. See A50 [full LP* residue theorem](full-lpstar-residue-detection-agent50.md), blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab, §§2,3,7, for precise classical theorem references and the Jensen-disc formula. We do not need A50's difficult slope/residue estimate, or an assumption of uniformly tight symbol reciprocal-square tails.

## 1. Main statement and normal forms

Let P be a real LP entire function of order <2 with P(0) nonzero and infinitely many indexed real zeros. Let f admit, on an arbitrary unbounded sequence of positive integers m, representations

    f(x_m+rho_m z)=C_m z^m K_m(z),

where x_m,C_m are real, C_m nonzero, rho_m>0, K_m holomorphic on the punctured plane and real under conjugation, and z^m K_m extends entire. Suppose K_m(±i)=0 and for each r>0

    |K_m(z)| <= C_r (1+|z|)^D exp(B|z|+T|z|²), |z|>=r,

with B,T,D fixed and C_r independent of m. Assume, after extraction, that

    K_m(z) -> (1+z²) H(z) U(1/z)

locally uniformly on the punctured plane, where H,U are nonzero real LP* entire functions and H(±i) U(∓i) are nonzero. LP* here means a real polynomial multiple of LP (so finitely many nonreal zeros counted with multiplicity). Then some **nonzero real dilation** of P(D)f is identically zero or has a multiple real zero or nonpositive Laguerre form somewhere on the real axis. In fact for nonpolynomial H the proof gives a zero output or a multiple real zero, or the divergent-curvature witness of the preceding theorem.

When H has positive backward-Gaussian coefficient or infinitely many real zeros, the dilation in this proof can be positive. When H is a nonpolynomial real-exponential times a finite polynomial we permit either sign (the original OP3.3 antecedent quantifies over both signs); we explain why in §6. If H is polynomial, the preceding reciprocal-amplitude theorem already gives positive detection even for arbitrary real entire U satisfying the nonvanishing hypothesis.

Thus persistent real tilt exp(bz), persistent omitted Gaussian exp(-az²), infinite LP real tails, and finite extra nonreal pairs in either Laurent factor are permitted. Neither global symbol density nor degree-gap conditions nor a retained squared-mass threshold occur.

Reduction: factor U(t)=t^j q_U(t) U_0(t), with q_U a real polynomial all of whose zeros are nonreal, U_0 real LP with U_0(0) nonzero. The factor t^j q_U(t) may be constant. Put d_U=deg q_U and q_U^*(z)=z^d_U q_U(1/z). Absorb q_U^* into H and replace m by m-j-d_U and K_m by z^(j+d_U) K_m. The uniform growth hypothesis persists; the degree sequence is still unbounded. Divide U_0 by its nonzero value at zero and compensate in H. We may therefore assume U is LP and U(0)=1. Write

    K(z)=q(z) G(z) U(1/z), q(z)=(1+z²) q_H(z),

where G is real LP and q_H has only nonreal zeros, multiplicities counted. The polynomial q has even degree d>=2, only nonreal zeros, and its designated ±i pair is simple. If the reduced H is nonpolynomial then G is nonpolynomial. The polynomial-H case is covered by the fixed degree shift in the preceding reciprocal theorem; henceforth assume G nonpolynomial.

## 2. A compact Borel-family lemma

For integer s and an entire function C(z)=sum_(j>=0) C_j z^j define

    b_s[C](w)=sum_(j>=max(0,-s)) C_j w^(j+s)/(j+s)!
            =(2 pi i)^(-1) integral z^(-s-1) C(1/z) exp(wz) dz.

Contours are positive circles about zero. The derivative identity D b_(s+1)[C]=b_s[C] holds for every integer s. For an entire symbol W, define W(D)b_s by its differential series; the exact contour identity multiplies the integrand by W(z). Absolute convergence is immediate on a fixed circle, and compositions of such symbols multiply under the integral. Local uniform convergence of C and W gives local uniform convergence of their contour images, also with every fixed derivative. If C ranges over a family with common finite quadratic-type bound (polynomial and linear factors allowed) and W over a locally uniformly bounded family, the images have common order bound <=2/3: for |w| large choose radius |w|^(-1/3) and absorb fixed polynomial factors into exp(O(|w|^(2/3))). If C is nonpolynomial and W is nonzero, the image is **nonpolynomial and nonzero**: C(1/z) has an essential singularity at zero; multiplication by the nonzero analytic W and the finite Laurent power cannot remove it. Were the contour image a polynomial, its Taylor coefficients would say that all but finitely many negative Laurent coefficients of the integrand before exp(wz) vanish, contrary to that essential singularity.

**Compact Borel defect theorem.** Fix a real polynomial q of degree d all of whose zeros are nonreal (a nonzero constant is allowed). Let G range over a compact set of nonzero real LP entire functions with common finite quadratic-type bound, and W over any compact set of nonzero real LP entire functions. For every fixed integer s, all nonzero functions

    F= W(D)b_s[q G]

have at most d nonreal zeros, counted with multiplicity, and their nonreal zeros AND multiple real zeros lie in a common compact disk. This conclusion even permits some members of the family to be zero, though the applications below ensure nonvanishing. If every G is nonpolynomial, every F is nonpolynomial, and the defect theorem is uniform on the full compact parameter family. In particular real-root multiplicities are uniformly bounded there (compactness and Rouché on the defect disk).

### 2.1 Zero-decreasing and high-index capture

The coefficient multiplier 1/n! does not increase the number of nonreal zeros of a real polynomial. Here is a proof to record exactly the property used. The Euler product for the reciprocal Gamma function gives

    1/n! = exp(gamma n) prod_(j>=1) (1+n/j) exp(-n/j).

With E=zD, exp(-E/j) is a positive real rescaling, and (1+E/j)h = z^(1-j) D(z^j h)/j. Multiplication and division by the displayed real-root powers do not change the nonreal count, and differentiation cannot increase it by Rolle and degree counting. Finite products preserve this bound, and the limit coefficient multiplier on each fixed polynomial retains it by Rouché. Also a nonzero real factor D-a does not increase polynomial nonreal count: D is Rolle; for a nonzero real a, inherited real multiplicities plus Rolle between consecutive real roots and the exterior crossing of h'/h=a give at least the original indexed real count. If there are no real roots this is vacuous. Approximate a real LP symbol by real-rooted polynomials to get the same count bound for a nonzero W(D) applied to a polynomial. Approximating G by real-rooted polynomials, with contour convergence, proves the bound for W(D)b_r[qG] for r>=0; differentiate to cover any smaller integer index s. Entire functions occurring in these steps are order <1, hence genus zero and real LP* when they have only finitely many nonreal zeros. For the differentiation step one may also take the polynomial limits directly. All conclusions exclude zero functions.

The stronger uniform confinement follows from a high-index argument. For n positive, z away from zero, write C=qG. The exact coefficient formula is

    n!/(nz)^n W(D)b_n[C](nz)
      = sum_(j,l>=0, n+j-l>=0) C_j W_l z^(j-l) [n! n^(j-l)/(n+j-l)!].    (1)

The bracket lies in [0,1] and tends to 1 for each fixed j,l: for nonnegative h=j-l it is a product of n/(n+v), v=1,...,h; for h=-v<0 it is a product of (n-u)/n, u=0,...,v-1. Set it to zero if n+h<0. Both coefficient series are absolutely summable on every fixed annulus, uniformly over the compact input and symbol families by Cauchy on larger/smaller radii. Thus the series is justified absolutely, and dominated convergence gives

    n!/(nz)^n W(D)b_n[qG](nz) -> q(z) G(z) W(1/z)                 (2)

locally uniformly on the punctured plane, uniformly over G,W. The same holds for q in a sufficiently small compact coefficient neighborhood of the original q, chosen so its degree is d and all its zeros remain nonreal. Choose disjoint small closed disks about the distinct roots of q, lying strictly off the real axis. LP G and W have no nonreal zeros, and their moduli on the relevant compact boundaries are bounded away from zero by compactness. Choose the coefficient neighborhood so every perturbed q has its d roots in these disks. For all sufficiently large fixed n, (2) and Rouché capture exactly d nonreal zeros of W(D)b_n[q'G], in the scaled disks n times the chosen disks, uniformly over G,W and q' in that neighborhood. By the zero-decreasing bound these are ALL its nonreal zeros. The function is nonzero; for d=0 one may instead use (2) at any fixed nonreal point. This exhausts the allowed nonreal count, not just a lower bound.

### 2.2 High-index multiple real roots are common zeros

Increase n if necessary to exceed the uniform orders at zero of W (bounded on a compact nonzero family). Set B_j=W(D)b_(n+j)[G], j=0,...,d. Then B_(j+1)'=B_j, and W(D)b_n[q'G]=sum q'_j B_j.

If a real zero x of F_n=W(D)b_n[qG] has multiplicity m>=2 and some B_j(x) is nonzero, replace q by q±epsilon z^j. At the real root, in the rescaling x+epsilon^(1/m) u, after dividing by epsilon the limits are a u^m ± b, with a,b real nonzero. At least one sign has a nonreal root (for m=2 choose the sign giving negative squared root; for larger m a nonreal root is automatic for at least one sign). Rouché gives a new nonreal root near x for small epsilon. This is disjoint from the d nonreal roots already confined in the scaled disks, which persist for both perturbations by §2.1. Contradiction. Hence every multiple real root is a common zero of B_0,...,B_d. For d>=1 it is a multiple root of B_d since B_d'=B_(d-1); for d=0 it is already a multiple root of B_0.

We bound where such a multiple B_d root can be. First b_(n+d)[G] is real LP and simple away from zero. Indeed if it has a nonzero multiple root, the genus-zero logarithmic derivative of its primitive b_(n+d+1)[G] is strictly decreasing between real roots, so the multiple root must be inherited with multiplicity increased by one. Iterate the primitive chain. If G has zero order h at zero, write G(z)=z^h G_0(z), G_0(0) nonzero. At fixed x nonzero,

    b_(n+d+j+h)[G_0](x) / (x^(n+d+j+h)/(n+d+j+h)!) -> G_0(0)

as j->infinity, by the coefficient formula with only nonnegative indices. Thus inherited zeros at x cannot persist. The origin has exact multiplicity n+d+h, and h is bounded uniformly by compactness and nonvanishing of G. The same argument applies when G is a polynomial.

The nonzero B_d is simple-real if W has infinitely many zeros, by Cardon–de Gaston (input order<1 gives zero Gaussian coefficient), or if W has positive Gaussian coefficient and finitely many zeros, by strict backward heat after the finite real factors. For a polynomial b_(n+d)[G], its degree is at least n+d; the choice of n>ord_0 W guarantees the output is nonzero by its leading surviving Taylor term. For a transcendental b_(n+d)[G], nonvanishing follows from the essential-singularity argument above. Strictness of positive backward heat follows, for example, by the forward infinitesimal heat scaling at a hypothetical multiple real root: the polynomial exp(D²)u^m, m>=2, has zero first monic coefficient and positive second coefficient m(m-1), so is not real-rooted, contradicting real-root preservation at a slightly earlier backward time. Details of the heat calculus are in §3.

Otherwise W=constant times exp(bz) prod_(j=1)^N (z-a_j), all a_j real, b real. Each real first-order factor lowers every inherited multiplicity by one and creates only simple new real roots, by strict decrease of the logarithmic derivative. Nonzero intermediate functions are nonconstant when this is needed (the nonpolynomial case is automatic; in the polynomial case n>ord_0 W ensures positive degree). Thus the only possible multiple zero of B_d lies at -b, inherited from the origin, and requires N<=n+d+h-2. The real exponential shift b is bounded for such W: from the real part of L_W(i),

    |b| <= |Re L_W(i)| + sum |a_j|/(1+a_j²) <= C+N/2.

Here C is uniform on the compact W family, since W(i) is nonzero and derivatives converge. Hence all multiple real roots of the high-index family are in a common compact interval. Together with §2.1 we have a common joint-defect disk at index n.

### 2.3 Return to the desired index

Choose the preceding n>=s. Then F_s=D^(n-s) F_n. Each nonzero derivative of a real LP* genus-zero function has its nonreal roots in the union of the previous closed Jensen disks (including inherited nonreal roots): for a pair u±iv its contribution to Im(h'/h)(x+iy), y>0, is

    -2y[(x-u)²+y²-v²]/[((x-u)²+(y-v)²)((x-u)²+(y+v)²)],

and the real roots contribute strictly negative terms. Outside the disks the sum is negative. At a real point outside the projected disks the real logarithmic derivative strictly decreases, so any newly created real zero is simple there; an inherited multiple root loses one multiplicity. These statements follow for the entire functions from the absolutely convergent genus-zero log derivative, or for polynomials directly. A finite chain of n-s derivatives therefore confines all nonreal and multiple real roots to an enlarged common disk: maximum imaginary height cannot increase, and horizontal projections expand by at most that height at each step. If the final member is nonzero all intermediate derivatives are nonzero. This proves the compact Borel defect theorem. Notice that tight reciprocal-square tails of W, or a zero Gaussian restriction on W, were never used.

## 3. Uniform terminal realification by large anchored mass

We give a second reusable consequence. Keep q fixed as above, fix a real LP U nonzero, fix integer s, and let G range over a compact family of **nonpolynomial** real LP functions with common finite quadratic-type bound. Put p_G=U(D)b_s[qG]. There exists S_0<infinity depending only on this family such that every nonzero real LP symbol Q with

    S(Q)=-Im L_Q(i)=2 gamma_Q + sum_(indexed real roots a) 1/(1+a²) >= S_0

has Q(D)p_G nonzero and simple-real for all G in the family. All compositions are contour-defined; the input and output are nonpolynomial of order<=2/3. Multiplication of Q by a nonzero real scalar and exp(bz), b real, is immaterial to reality and simplicity.

First record compactness of the anchored mass family

    K_S = { Q real LP : |Q(i)|=1, Re L_Q(i)=0, S(Q)<=S }.

The anchored canonical product at i gives

    |Q(z)| <= exp(S |z-i|+(S/2)|z-i|²).

This follows by writing each E_1((z-i)/(a-i)) factor and using |E_1(v)|<=exp(|v|²/2), with total quadratic mass gamma_Q + (1/2) sum |a-i|^-2 = S(Q)/2. Montel and LP closure with the normalization show K_S is compact. Thus the compact Borel theorem applies to W=Q U, Q in K_S. Nonannihilation for every G follows from the essential singularity. For any compact family of nonzero symbols (not necessarily anchored), the same theorem applies. As a result **simple-real output is an open property in these compact families**: if a sequence of outputs has defects, their joint-defect disk is uniform; any convergent subsequence of offending roots must limit to a nonreal or multiple-real root, by Rouché in conjugation-symmetric neighborhoods of simple real limit roots. This includes the case of real multiple roots in the approximants. There is also a uniform bound on the real-root multiplicities for each compact output family, since the functions are nonzero and all multiple roots lie in one disk.

For completeness, choose A large enough that all nonreal roots of p_G lie in |Im w|<=A. Such A exists by §2. We need positive backward heat of time t>A²/2, with a little strict slack, to make p_G simple-real. The standard strip shrink follows directly here: approximate the genus-zero p_G by its finite real canonical polynomials (nonreal factors retained). For a real polynomial h with zeros in |Im z|<=A, cos(aD)h=(h(z+ia)+h(z-ia))/2 has no zeros above sqrt(max(A²-a²,0)). For z=x+iy with y>0 and y²+a²>A², compare moduli of each root factor at z±ia. Real roots give a strict greater modulus at the upper shift; a conjugate pair u±iv has difference of squared paired moduli

    8 y a ((x-u)²+y²+a²-v²)>0.

The product comparison is strict for nonconstant polynomials, so the sum cannot vanish there. Iterating cos(sqrt(2t/N)D)^N shrinks the strip to the real axis for t>A²/2; coefficient convergence to exp(-tD²) and contour/local operator convergence give the same result for order<1 p_G. For the finite polynomial approximants of p_G, uniform exponential-type bounds on every fixed positive type follow from absolute reciprocal summability of genus-zero roots; hence the entire operator passage also follows from elementary Cauchy bounds. To see strictness, choose t' with A²/2<t'<t. If the heat image at t has a real root of multiplicity m>=2, apply forward heat for small h>0 and rescale about that root by sqrt(h). The rescaled image at t-h tends locally uniformly to a exp(D²)w^m, a real nonzero. This follows by the forward Gaussian integral on order<1 functions: factor the zero of order m before rescaling, and dominate the rescaled integrand by a polynomial times exp(C|w|+C|x|) against the fixed Gaussian. The heat semigroup/inverse follows either from this integral and absolute mixed-series convergence or the contour identity. Since exp(D²)w^m has first two lower monic coefficients 0 and m(m-1)>0, it cannot have all real roots (sum of their squares would be negative). Rouché contradicts real-rootedness at t-h>t'. Thus every exp(-tD²)p_G is nonzero simple-real. Compactness of G and the Borel theorem give a uniform tolerance about the normalized heat symbol exp(-t(z²+1)) within any fixed anchored mass bound containing it: any Q in that compact family sufficiently locally close to heat gives simple-real output for all G.

Now choose a sufficiently large R. For any finite indexed list of real numbers a with |a|>=R and

    2t <= sum a^-2 <= 2t+R^-2,

the canonically normalized product of E_1(z/a) factors tends locally uniformly to exp(-t(z²+1)) as R->infinity: expand log E_1(z/a)=-z²/(2a²)+O(|z|³/|a|³), sum the remainder by R^-1 sum a^-2, and anchor at i. Its mass is <=2t+1 for R>=1. The uniform tolerance therefore guarantees that each such finite far list realifies all p_G simply for the chosen R.

For near roots |a|<=R, use the full Pólya–Wiman theorem. For every fixed G,a, e^(-az)p_G is LP*, nonpolynomial, so D^N of it is nonzero LP for all sufficiently large N. Equivalently (D-a)^N p_G is nonzero LP of order<1. The Borel theorem confines its multiple real roots, so its maximum real multiplicity is finite. Apply further D-a factors, which lower inherited multiplicities and have simple new zeros, to obtain simple-real output for some N=N(G,a). This persists uniformly for G' in a neighborhood of G and any N real factors D-a_j with all a_j close to a: the corresponding finite polynomial symbol family is compact and nonzero, so the just-proved simple-real openness applies. Choose a finite product-neighborhood cover of the compact parameter set G times [-R,R], indexed by j=1,...,J, with required N_j. Let C_near=sum_j(N_j-1). For every fixed G, if Q has more than C_near indexed roots in [-R,R], assign each near root to one covering neighborhood available for that G. Some neighborhood receives at least N_j roots. The corresponding selected finite polynomial operator realifies p_G simply.

Finally take S_0=4t+C_near+2. If Q has Gaussian coefficient >=t, extract exp(-t z²) and use the heat conclusion. Otherwise 2 gamma_Q<2t. If its near count exceeds C_near, extract the above near subproduct. If not, the far mass sum_(|a|>R) 1/(1+a²) exceeds 2t+1, and its reciprocal-square sum is at least this. Choose a finite far sublist with reciprocal-square sum in [2t,2t+R^-2] by adding indexed roots until the threshold is first crossed; each increment <=R^-2. The extracted far product realifies p_G simply. All extracted factors leave a real LP quotient (canonical exponential normalization only changes a real translation). The remaining LP action preserves the nonpolynomial LP output and simplicity: finitely many real factors preserve simple-real roots, a positive backward Gaussian is strict as above, and an infinite-zero LP remainder is strict by Cardon–de Gaston, with Gaussian product zero. The essential-singularity formula excludes annihilation in every case and shows output order<1. This proves the terminal mass theorem. It does not assert such a mass threshold for arbitrary polynomial input, where annihilation at origin is possible.

## 4. General Laurent matched extraction and nonreal endpoint

Write A(z)=H(z)U(1/z), including the reductions in §1 (so K=(1+z²)A). Put D*=(-i)A'(-i)/A(-i) and choose

    eta0=Re D*+1/2.

The exact general Laurent theorem of [nonrecord saddles](nonrecord-imaginary-saddles-agent64.md), §1 and §5, applies at R(m+eta0) if |H_ang+i I_ang| is unbounded, since eta0 lies strictly between Re D* and Re D*+1. Here H_ang,I_ang denote the angular curvatures, not the envelope H. The simple selected pair and uniform punctured-plane amplitude bounds are our hypotheses (division by 1+z² near ±i uses Cauchy). This deals with the divergent case. Assume henceforth no detection, so both curvatures remain bounded at these radii.

Choose K0 a large positive integer, -K0<eta0, such that U(D)b_n[qG] has a nonreal zero for every n>=K0. Existence follows from (2) near the selected root i, or §2.1. Repeat the adaptive shift of [reciprocal-amplitude completion](arbitrary-degree-reciprocal-amplitude-agent64.md), §2, with K0 and eta0: H_ang is bounded on M in [m-K0,m+eta0] by its 2-Lipschitz bound in M, say H_*>=1. If I_ang at m-K0 is bounded on a subsequence choose that radius. Otherwise choose a fixed I_* exceeding the bound at m+eta0 and satisfying

    I_*>16 H_*,
    ((I_*-16 H_*)/2)^2 > 4 (K0+max(eta0,0)+1) H_*.

By continuity stop at |I_ang|=I_* between the two offsets. Extract limits eta_m=M(R_m)-m -> eta<=eta0 and the bounded signed/squared canonical splitting of the prior manuscript:

    a_j=lambda_j/R_m, N_m=# {|a_j|<=1}=m+k,
    V_m(z)=prod_head(1-a_j z) -> V(z),
    T_m(z)=exp(beta_m z) prod_tail E_1(z/a_j) -> T(z),

where V,T real LP, normalized to one at zero, k an integer and beta_m uniformly bounded, and signed head sum and squared head/tail reciprocal sums uniformly bounded. All limits have finite quadratic type. The exact mass balance is

    k=eta+sum h_j²/(1+h_j²)+g_V - sum t_j²/(1+t_j²)-g_T,

with the notation of the pinned manuscript (h_j,t_j real limiting head/tail reciprocal offsets of modulus <=1, escaped squared masses g_V,g_T nonnegative). If V has finitely many zeros d_V and zero Gaussian, then k<=eta+d_V/2. If V is polynomial, the threshold selection gives d_V-k>=K0: at eta=-K0 this is immediate; at the I_* stop the signed head sum converges to the sum of d_V offsets because V polynomial (no real exponential or escaped square mass), |I_ang-2 sum_head a_j|<=16 H_*, and Cauchy–Schwarz bounds the squared sum of the signed offsets by 2 d_V H_*. The displayed threshold forces d_V>2(K0+max(eta0,0)+1), giving the same degree inequality. The change eta0=Re D*+1/2 (rather than Re D*) does not affect the threshold proof.

For c>0 set

    p_c(w)=U(D)b_(-k)[q G V(c z)](w),
    J_c(w)=T(D/c)p_c(w).

By the exact contour identity and change of variable zeta=c z, w=t/c, J_c(t/c)=c^(k-2) F_c(t), where

    F_c(t)=(2 pi i)^(-1) integral z^(k-3) V(1/z) T(z)
                 (1+c² z²) A(1/(cz)) exp(tz) dz.                 (3)

We show that some finite c1>0 gives a nonreal zero of J_c1. In the following argument A(1/z) need only be holomorphic on the punctured plane and nonzero at -i; no entire extension to zero is required.

If V has infinitely many zeros or positive Gaussian coefficient, apply the proof of [infinite-mass Borel head](head-borel-saddle-agent64.md), §§2–4, to (3) with its fixed contour factor U_eff(omega)=A(1/omega). The sole uses of U_eff there are uniform bounds of its angular derivatives on fixed compact angular neighborhoods and nonvanishing at -i. They remain valid: omega=-i exp(i theta) is never zero for any complex theta, so the composed factor is entire periodic in theta even when U_eff has an essential singularity at zero. The deformation, moment estimates and Rouché are therefore unchanged and furnish a nonreal endpoint.

If V is polynomial of degree d_V with leading coefficient v_d nonzero, the contour formula gives, as c->infinity,

    c^(-d_V) J_c(w) -> v_d U(D)b_(d_V-k)[qG](w),

locally uniformly: c^(-d_V)V(c z)->v_d z^d_V, T(z/c)->1 on fixed contours. The degree-index inequality d_V-k>=K0 and the choice of K0 give the nonreal zero.

Finally if V=exp(b_V z)P_0(z) with b_V real nonzero and P_0 polynomial degree d_V, use the exact finite-exponential saddle proof of the [reciprocal-amplitude completion](arbitrary-degree-reciprocal-amplitude-agent64.md), §4, with U_eff(omega)=A(1/omega). Again only holomorphy on fixed angular neighborhoods and U_eff(-i) nonzero are used. In that proof E=(-i)U_eff'(-i)/U_eff(-i)=-conjugate(D*), and h=k-1-d_V+E. The needed strict sign holds, since

    Re h <= eta+d_V/2-1-d_V-Re D*
         <= -1/2-d_V/2 <0.

For clarity, the two conjugate saddle terms after integration by parts have the form

    A0 exp(i phi) exp(-i xi)(xi+i h)
      + conjugate(A0) exp(-i phi) exp(i xi)(xi-i conjugate(h)),

where A0 nonzero and phi=2 b_V Y-sign(b_V) pi/4, Y=c free positive large. Along a phase-selected subsequence and xi=Im h+i y, their zero equation is y tanh y=-Re h, which has a positive simple solution. The actual t=-b_V Y²+Y xi is nonreal, and Rouché transfers it at some finite c. Thus all V cases give the claimed nonreal endpoint. No assertion about a real-rooted c=0 limit of (3) is used.

## 5. Uniform prelimit head transfer for the entire residual path

We give the transfer in a coordinate convenient for a single residual mass path. Fix c1>0 supplied by §4, s0=R_m/c1 (here s0 depends on m), and let s>=s0, c=R_m/s in (0,c1]. Write

    g_m(w)=m^m (w/m)^m K_m(w/m),
    q_m(s,w)=(1/m!) prod_(head j)(D_w-lambda_j/s) g_m(w).

These entire functions are real. We claim, uniformly over all s>=s0 and locally in w, that q_m(s,w)-p_c(w)->0, and that q_m(s) have common minimal quadratic-type bounds for late m. This uniformity in an unbounded interval of s is the important difference from a compact positive-c Laurent transfer alone.

Let e_(m,h)(c) be the coefficients of V_m(c z); the head operator equals sum_(h=0)^N_m e_(m,h)(c) D^(m+k-h). By Cauchy's derivative formula,

    (1/m!) D_w^(m+k-h) g_m(w)
       = [m^(h-k)(m+k-h)!/m!] (2 pi i)^(-1)
         integral z^m K_m(z)/(z-w/m)^(m+k-h+1) dz.              (4)

For each fixed h, its prefactor tends to one and its limit on fixed w compacts is the circle integral K(z) z^(h-k) exp(w/z) dz/(2 pi i z). The factorial prefactor is <= C_k exp(h) uniformly for 0<=h<=N_m: when l=h-k>=0 use m^l(m-l)!/m!<=l^l/l!<=exp(l) (including l=0); when l<0 it is a bounded product (1+j/m), since -l<=max(k,0) fixed.

For arbitrary w use in (4) the circle centered at w/m with radius R_w=1+|w|/m. On it 1<=|z|<=1+2|w|/m and (|z|/R_w)^m<=exp(|w|). The derivative majorant becomes

    C_k exp(h) R_w^(h+|k|) (1+2|w|/m)^D
          exp(|w|+B(1+2|w|/m)+T(1+2|w|/m)^2).

The signed and squared head moment bounds imply |V_m(c z)|<=exp(C|z|+C|z|²) for all c in [0,c1]. Cauchy on radius 2 e_machine R_w gives

    sum_h |e_(m,h)(c)| (e_machine R_w)^h
        <= 2 exp(C' R_w+C' R_w²).

Hence the q_m global bound is a fixed polynomial and exp(C''|w|+C''|w|²/m²), with constants uniform over s>=s0. This gives common minimal quadratic-type bounds for late m. On fixed w compacts one can instead choose a large fixed Cauchy radius for V_m(c z), obtaining a summable geometric coefficient majorant uniformly over c and m. The convergence of each e_(m,h)(c) to the coefficient of V(c z) is uniform on [0,c1], and (4) converges for each fixed h. Dominated convergence gives the claimed limit integral

    (2 pi i)^(-1) integral K(z) V(c z) z^(-k) exp(w/z) dz/z
        = U(D)b_(-k)[q G V(c z)](w)=p_c(w),

including c=0 by continuity. No restriction k<=0 was required.

## 6. One residual-symbol mass path completes detection

We may, if necessary, reflect the symbol P(z) to P(-z), corresponding to negative physical dilation of the original P. Reflection preserves the matched M,H_ang, flips I_ang, and reflects V,T in the extracted splitting; it preserves the adaptive index and all mass bounds. If G has infinitely many real zeros or a positive backward Gaussian, then G(z)V(cz) is nonpolynomial for every c>=0 without reflection. If instead G=exp(b_G z) times a polynomial, b_G real nonzero, and V is finite-zero zero-Gaussian with real exponential b_V, choose the orientation so b_G b_V>=0. Then b_G+c b_V is never zero for c>=0. If V has infinitely many zeros or a positive Gaussian, nonpolynomiality already holds. Thus in every case, after fixing the orientation before choosing the endpoint c1 by §4, the compact family

    G_c(z)=G(z)V(cz), 0<=c<=c1,

consists entirely of nonpolynomial real LP functions, with a common finite quadratic-type bound. This is why allowing both signs of dilation removes a possible isolated polynomial/annihilation limit in the pure-tilt case. No sign choice is needed for an infinite-real-root or Gaussian G.

For s>=s0 put

    T_(m,s)(z)=prod_tail E_1(s z/lambda_j),
    ell_(m,s)=Re L_(T_(m,s))(i),
    Q_(m,s)(z)=exp(-ell_(m,s) z) T_(m,s)(z)/|T_(m,s)(i)|.

These are real LP anchored symbols. Their mass

    S_m(s)=sum_tail s²/(s²+lambda_j²)

is continuous strictly increasing to infinity for each m, since the residual list is infinite. At s0=R_m/c1 it is uniformly bounded by c1^(-2) sum_tail a_j^(-2). On this initial scale the normalized residual converges (after extraction of beta_m) to T(z/c1) with its real exponential slope removed and scalar normalized at i; this follows from the exact T_m factorization of §4. In particular Q_(m,s0)(D)q_m(s0) converges to a real translate and scalar multiple of J_c1, which has a nonreal zero by §4. A nonreal root therefore persists in a fixed disk for late m.

Apply §3 to the compact family G_c, fixed U,q and s-index -k. Choose S_* larger than its terminal threshold S_0 and the uniform upper bound for S_m(s0). Stop s at its unique finite value s_m^*>s0 with S_m(s_m^*)=S_*. The entire path of Q_(m,s), s0<=s<=s_m^*, lies in K_(S_*). The compact Borel theorem applied to W=Q U, Q in K_(S_*), supplies a fixed joint-defect disk for all

    Q(D)p_c, 0<=c<=c1, Q in K_(S_*).

All these functions are nonzero nonpolynomial. At terminal mass S_* they are simple-real by §3. Choose a fixed circle of radius R larger than this defect disk and the initial limit nonreal witness. Every limit member's boundary zero, if any, is simple real.

By §5 and elementary uniform differential-series convergence, the actual functions Q_(m,s)(D)q_m(s) differ locally uniformly from Q_(m,s)(D)p_c by o(1), uniformly over s0<=s<=s_m^*. Indeed the anchored Q family has common finite quadratic type, while q_m(s) have common arbitrarily small quadratic type for late m. Cauchy estimates at radii proportional to sqrt(n) bound the product of the symbol's nth coefficient and input's nth derivative on each compact by C theta^n for theta<1, by choosing the input quadratic exponent small enough; fixed terms converge uniformly by §5. This also proves operator continuity in s on each finite interval. It follows that for sufficiently late m there is no nonreal root on |w|=R anywhere along the path and no nonreal root in the closed disk at its endpoint. Otherwise extract an offending subsequence, c in [0,c1] and Q in K_(S_*) convergent by compactness, and a root on the compact circle or disk. The limiting function is nonzero, with each relevant root simple real (or no root). Local Rouché in a conjugation-symmetric disk about a simple real root contradicts an approximating nonreal root. This proof includes the case of real simple roots on the circle; a zero-free boundary for all parameters is unnecessary.

Finally the actual normalized functions are precisely physical P(dilation D)f, up to nonzero real scalars and real translations/rescaling of w. Indeed at x_m+rho_m w/m the physical dilation is rho_m s/m (or its negative for the reflected symbol), and the symbol P(sz) factors into the finite polynomial head prod(z-lambda_j/s), the canonical tail T_(m,s) and a real exponential/scalar. The head and tail commute; the exponential normalization gives only real translations. All calculus is valid by the common finite input quadratic type and the minimal symbol quadratic type (P has order<2). Along the path the initial actual function has a nonreal root inside |w|<R and the terminal actual function has none. If every actual output is nonzero and every real zero simple, the nonreal count inside the disk is locally constant: at each parameter isolate its finitely many interior nonreal roots and real roots in small disjoint neighborhoods, including any simple real roots on the boundary; Rouché and reality preserve their types, and nonreal boundary crossings have been excluded. This contradicts the differing endpoint counts. Therefore there is a zero function or a multiple real zero for some nonzero real physical dilation. This completes the bounded-curvature case and the theorem.

## 7. Scope and formal evidence

This result resolves all matched-curvature regimes for controlled Laurent amplitudes of the two-sided LP* product form, including persistent nonvanishing real tilt, omitted Gaussian mass, and infinite LP tails. In the positive-Gaussian/infinite-real-root H case it retains positive dilation. In the pure real-exponential envelope case we use the source's full signed-dilation antecedent to avoid cancellation of opposite drifts. For polynomial H the earlier result allows arbitrary entire reciprocal U, not necessarily LP*. The new compact Borel theorem is independent of the growing-cluster setting and handles compact LP symbol families with escaped Gaussian mass and arbitrary finite/infinite root counts. The terminal mass theorem handles arbitrary compact nonpolynomial Borel LP* families, not just polynomials.

The original OP3.3 still requires arbitrary strip-class inputs without controlled growing clusters, and limits whose forward or reciprocal factors have infinitely many nonreal zeros (or do not have this two-sided factorization). No original-solution count change. This is author-level analytic mathematics; independent review and external priority remain open. The central review points are high-index saturation plus coefficient perturbation, terminal mass decomposition, the symbol-reflection nonpolynomiality guarantee, and the uniform head transfer with either sign of k.

Lean companion [BorelEnvelope64.lean](BorelEnvelope64.lean), blob 42432a5ffccf66b526cf3ebc8fb86bd7725d9525, checks nine exact scalar/index declarations: the product step in the normalized factorial coefficient bound, positive/negative index bounds, conjugate-pair height difference and strict sign, same-sign drift noncancellation, surviving origin-multiplicity bound, derivative deficit and terminal mass inequality. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0; standard axioms only propext, Classical.choice, Quot.sound. These checks do not formalize the complex analytic arguments, Pólya–Wiman, Cardon–de Gaston, or the original problem.
