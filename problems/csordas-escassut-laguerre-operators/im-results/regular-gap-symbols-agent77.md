# Regular-gap symbols and arbitrary defective tilted strip hulls

Agent 77, 2026-12-12, issue #4756. New author-level partial sufficiency theorems for Csordas–Escassut OP3.3, independent review and external priority pending. No original-problem count change.

## 1. Statements

Use the source class S(A), real LP, D and L[f]=(f')²−ff'', and admissible symbol P (real LP of order <2, P(0)≠0, infinitely many real zeros). Suppose a nonzero h∈S(A) is a locally uniform normalized tilted hull of f∈S(A):
    
    h_n(z)=exp(−b_n z) f(x_n+z)/f(x_n) → h(z),  |b_n|→∞.

A defective hull has at least one nonreal zero. The conclusions below are that a defective h contradicts the strict antecedent L[P(μD)f](x)>0 for every real x and μ≠0.

**Theorem A (one asymptotically regular ray).** Suppose, after reversing P if necessary, the sufficiently large positive roots are simple, indexed increasingly as r_j, and
     
    j(r_(j+1)−r_j)/r_j → p > 1/2,
    sum_(rho<0) (r_j/(r_j+|rho|))² = o(j²).

Then every defective tilted strip hull is detected, regardless of Gaussian coefficient, nonreal count, local root density, or multiplicities of h. This includes P with roots +j^p and −j^q for p,q>1/2, by using the ray of smaller power. In particular P(z)=prod_(j>=1)(1−z²/j^4) has zero infimum logarithmic curvature, no pure Gaussian windows in the sense of A12, and satisfies A.

**Theorem B (periodic cells).** More generally, suppose there are positive cell centers r_j increasing to infinity with the same gap condition and opposite-ray mass condition. Write d_j=r_(j+1)−r_j. Apart from a fixed finite set, all positive roots (indexed with multiplicity) are grouped into exactly K roots per cell j,
     
    rho_(j,l)=r_j+d_j(tau_l+o(1)), l=1,...,K,
    0<=tau_l<1.
    
The o(1) is uniform over this fixed finite set of l, and the tau_l may repeat. Then detection holds for every defective tilted hull provided **any** of the following is true: (i) the tau_l are all distinct, (ii) the hull Gaussian coefficient gamma_h is positive, or (iii) all zeros of h have multiplicity at most two. If h has finitely many nonreal roots, the earlier A50 theorem handles it without any restriction on P.

**Theorem C (unbounded symbol multiplicity).** For arbitrary admissible P, if P has even one nonzero real root of multiplicity m≥m_0(h), where the threshold is finite and depends on the defective hull, then detection holds. Thus every P with unbounded root multiplicities detects every defective unbounded-tilt strip hull, with no one-sided-ray or Gaussian-window hypothesis.

A uses a direct phase-wise weak Laguerre lemma in §2. B uses the new local symbol limit §3 and winding theorem §§4–6, extending the mechanism of A96's commensurate-symbol theorem. C uses the universal heat collision proved in [weighted-heat-collision-agent77.md](weighted-heat-collision-agent77.md), exact blob 18e9e1c1b385642cc9eb161eb00c6a44934b3780. The restrictions on availability of a defective tilted hull remain; these are not a full solution of OP3.3.

## 2. A phase-wise weak Laguerre criterion for LP

Let h∈S(A), and suppose for every real theta, y>0, real x,
    
    L[Re(e^(i theta)h(.+iy))](x) >= 0.                      (1)

Then h∈LP. In fact for a defective h there is a strictly negative witness in (1). To prove this, write h(x+iy)=r(x) exp(i phi(x)) locally on a zero-free horizontal interval, r>0, a=log r, v=phi'=Im L_h(x+iy), where L_h=h'/h. The real part is r cos(theta+phi). At a nonzero real-part value, elementary differentiation gives
    
    L[Re(e^(i theta)h)] / (Re(e^(i theta)h))²
      = −a'' + v' tan(theta+phi) + v² sec²(theta+phi).

Every real value T of the tangent is accessible. Thus v² T²+v'T+v²−a''≥0 for every real T. If v≠0 the discriminant gives (v')²≤4 v²(v²−a''); if v=0 the affine inequality implies v'=0. On a compact local zero-free horizontal interval v, a'' are bounded, so |v'|≤C |v| there. If v vanishes at one point, integration/Gronwall in both directions gives v identically zero near that point. Hence the meromorphic function L_h is real on an open segment of the line Im z=y. Schwarz reflection across this line and across the real line (h is real) then give L_h(z+2iy)=L_h(z) identically as meromorphic functions. If h has any zero, a pole of L_h repeats at unbounded imaginary heights, impossible in S(A). Therefore, for a defective h, Im L_h is nowhere zero in the upper half-plane minus the discrete zeros. This punctured half-plane is connected. Above the strip, the canonical formula gives
    
    −Im L_h(x+iY)=2 gamma_h Y+sum_r (Y−Im r)/|x+iY−r|²>0,
    
where reality makes the sum of canonical compensators real, and the existence of a zero makes the inequality strict. Thus Im L_h is negative everywhere in that punctured half-plane. But at an upper root z_0=x_0+iv_0 of order m, approaching from below yields L_h(z_0−i epsilon)=i m/epsilon+O(1), strictly positive imaginary part. Contradiction. This proves the weak all-phase criterion; no approximation of a merely vanishing Laguerre value is needed.

## 3. Periodic local symbols from a regular ray

Take a subsequence with b_n of constant sign epsilon, B_n=|b_n|→∞. Fix a desired imaginary-shift spacing y>0 and let j_n=floor(p y B_n/pi), taking n large. Put r=r_(j_n), d=d_(j_n), choose a fixed theta_0∈(0,1) not among the tau_l, and t_n=r+theta_0 d, μ_n=t_n/b_n. Then μ_n/d→epsilon y/pi. For each fixed integer k and l,
    
    (rho_(j_n+k,l)−t_n)/μ_n → pi(k+tau_l−theta_0)/(epsilon y).     (2)

Indeed d_(j+k)/d_j→1 for each fixed k by the gap condition, and r_(j+k)−r_j=(k+o(1))d_j. The centers t_n avoid every symbol root for late n. Normalize at the real center by
     
    Q_n(w)=P(t_n+μ_n w)/P(t_n) exp(−c_n w),
    c_n=μ_n P'(t_n)/P(t_n).
     
The real LP canonical product with zero Gaussian gives Q_n(w)=prod_rho E_1(μ_n w/(rho−t_n)).

We give the tail estimate needed to pass the entire product and its operators to the limit. Choose p_-∈(1/2,p) and p_+>p. For all sufficiently large j,
    
    p_-/j <= d_j/r_j <= p_+/j.
    
By multiplying consecutive ratios 1+d_j/r_j and using log(1+s)=s+O(s²), for k≥j large, r_k/r_j lies between c(k/j)^(p_-) and C(k/j)^(p_+) with fixed positive constants; one may slightly shrink p_- and increase p_+ if needed. The same product bounds on proportional-index ranges imply r_(floor(j/2))/r_j stays bounded away from 1, r_(2j)/r_j stays bounded above 1, and all d_k for j/2≤k≤2j are comparable to r_j/j. For roots in cells with |k−j|>L but j/2≤k≤2j, the denominator |rho_(k,l)−t_n| is at least c |k−j| r_j/j when L is sufficiently large, by summing gaps and using bounded within-cell offsets. Since |μ_n| is comparable to r_j/j, their total squared reciprocal slopes are O(sum_(m>L) m^(-2))=O(1/L). For cells k<j/2, the denominators are at least c r_j, giving O(j/B_n²)=O(1/j). For k>2j, they are at least c r_k (allowing a slight fixed change to the cutoff indices); the lower power bound and 2p_->1 give
    
    sum_(k>2j,l) μ_n²/(rho_(k,l)−t_n)²
      <= C B_n^(-2) sum_(k>2j) (j/k)^(2p_-) = O(1/j).
    
Finitely many exceptional roots contribute O(B_n^-2); negative roots contribute o(j²)/B_n²=o(1) by the stated hypothesis and t_n/r_j→1. Thus the squared reciprocal slopes outside the 2L+1 central cells have limsup O(1/L). The finitely many central slopes converge by (2). This proves tightness in the squared-slope sum, not just convergence of local roots.

Consequently, uniformly on compact w-disks, the canonical product converges to the zero-linear-slope, value-one product for the lattice in (2), namely
    
    Q_n(w) → exp(−c_0 w) S(pi theta_0+epsilon y w)/S(pi theta_0),
    S(theta)=prod_(l=1)^K sin(theta−pi tau_l),
    c_0=epsilon y S'(pi theta_0)/S(pi theta_0).              (3)

Here the entire sine product has exactly those roots, finite exponential type and no Gaussian; equality is the canonical factorization with value and logarithmic slope at zero matched. The normalized Q_n satisfy a common minimal-quadratic-type bound for every δ>0, |Q_n(w)|≤C_δ exp(δ|w|²): choose a finite head with remaining squared-slope mass <δ, use |E_1(v)|≤exp(|v|²/2) for the tail, and absorb the bounded head's polynomial-linear growth into slack. This works also after fixed bounded complex shifts and dilations in the symbol variable.

By A50's sharp hull growth lemma [defective-hull-heat-agent50.md](defective-hull-heat-agent50.md), exact abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe, h_n has a common finite quadratic-type bound. The same mixed Cauchy/Stirling majorant there (choose arbitrarily small δ for the symbol) proves Q_n(D)h_n→Q(D)h locally with all spatial derivatives. The exact tilted identity, compensating the real exponential c_n by a spatial translation, shows each actual normalized output is a translated/real-exponent/scalar multiple of P(μ_n D)f. Such transformations preserve strict L and the nonzero/simple-real-zero condition. For K=1, (3) and the arbitrariness of theta_0 in (0,1), y>0 imply all weak sine-phase inequalities, which are exactly (1) (change the phase by pi/2; either sign epsilon of y is absorbed by the phase and a real scalar). This proves A.

We also need **coherent entire phase intervals** in the general K case. With t=t_n+μ_n s and μ=t/b_n=κ μ_n, κ=t/t_n=1+s/b_n, the exact symbol is
    
    P(t+μ D)=P(t_n) exp(c_n(s+κ D)) Q_n(s+κ D).
    
For any fixed bounded real interval of s, t>0 for late n and μ≠0. After the real translation −c_n κ in the original tilted coordinate and real scalar division, Q_n(s+κ D)h_n is an actual strict normalized output. Multiply it by exp(c_0 s) S(pi theta_0) and translate the spatial argument by c_0 κ. By (3), the resulting functions converge, uniformly on compact (s,z) including complex s in fixed disks and all spatial derivatives, to
    
    S(pi theta_0+epsilon y(s+D))h(z)
      = sum_(k=−K)^K c_k exp(i k (pi theta_0+epsilon y s)) h(z+i k epsilon y),
     
where S(theta)=sum c_k exp(i k theta), c_−k=conj(c_k), c_K≠0. For epsilon=−1 replace theta by its negative and S(theta) by S(−theta); this is still a real trig LP symbol of the same degree. Reparametrize s by the phase theta. We have therefore obtained nonzero, simple-real-zero approximating functions for every fixed y and every finite real phase interval, with the displayed periodic limit. Crucially the interval may contain arbitrarily many *fixed* cycles, with n→∞ first; no uniformity across a growing number of cells is assumed.

## 4. Phase winding and regularity

Write G(theta,x,y)=sum c_k exp(i k theta)h(x+i k y), W=G+i G_x. A real x is regular at y if W is nonzero for every real theta. At a regular point its phase winding I(x,y) is an integer.

For fixed y and two regular x, the winding is independent of x. Indeed use the strict approximating outputs in §3 on a rectangle joining the two x values and a phase interval of length 2pi N, N any fixed positive integer. Its W_n is nonvanishing throughout because real zeros of the actual outputs are simple. The phase-side argument changes tend to 2pi N I(x,y) at each x by uniform convergence and nonvanishing limit curves. The spatial-side argument changes are bounded independently of N after n is sufficiently large depending on N: both endpoint real-component functions converge to the same G(theta_start,.,y), which is not identically zero. Rouché on a fixed disk containing the x interval with zero-free boundary gives a fixed bound on the number of real-component zeros; between successive zeros the nonvanishing W_n is in one half-plane of argument width pi. Thus the net argument change is bounded. Nonzero of the limit spatial function follows from the exact strip kernel theorem [thin-defect-detection-agent96.md](thin-defect-detection-agent96.md), exact 7e9c639ded723065dcfc51ebe91a65ad570f7263: a zero-Gaussian real LP symbol annihilates only a real exponential times a polynomial of degree less than the multiplicity of the corresponding real symbol zero. We may suppose h has infinitely many nonreal roots, since all finite-defect tilted hulls are already detected by the independently mathematically accepted A50 [compact residue theorem](compact-residue-hulls-agent50.md), exact 0df6df76e87c210f2a7fa25132676f386f24883b. In particular h has infinitely many zeros. Zero winding around the actual rectangle and then N→∞ give equality of I at both regular x.

We show regular x are dense for every y under (i) or (ii) of B. Define the degree-2K polynomial A_z(w)=sum c_k h(z+i k y) w^(k+K). At z=iY, Y→∞, the centered strip product gives
    
    h(iY+u)/(h(iY) exp(L_h(iY)u)) → exp(−gamma_h u²)
    
uniformly for bounded u: sum_r |r−iY|^(-2)→0 by dominated convergence above the strip. Substitute w=exp(−i y L_h(iY))v and divide by h(iY) exp(−i K y L_h(iY)). The resulting polynomial tends to sum c_k exp(gamma_h y² k²) v^(k+K). It has simple roots: when gamma_h>0 this follows from the simple-real-zero theorem for positive backward heat of a finite trig LP symbol (A96 [commensurate phase winding](commensurate-phase-winding-agent96.md), exact d38a2c9647865595cedf16f4c87bed37ec3af540, §3: reverse local Hermite scaling rules out a multiple root of a positive backward heat LP output); when gamma_h=0 and the tau_l are distinct it is the original S with simple real zeros. Hence the discriminant of A_z is not identically zero. The extreme coefficients are nonzero entire functions. On a generic real interval the roots admit distinct local holomorphic branches w_j(z). If W vanishes at a phase root with w=e^(i theta) and A_z has simple roots, implicit differentiation gives w_j'(x)=0. If every x in an open real interval were nonregular, finitely many nonconstant branch derivatives (each has discrete zeros) could not cover the interval. Some constant branch on the unit circle would be required. This would give S(theta+yD)h≡0, impossible by the exact strip kernel theorem. Constant off-circle branches do not cause any nonregular x. Regularity is open by compactness of the phase circle; it is therefore open and dense.

## 5. Repeated cells and simple hull zeros at gamma=0

For (iii) of B, it suffices first to handle a zero-Gaussian h with *all* its zeros simple. We adapt the full constant-gcd lemma of [phase-multiplicity-agent77.md](phase-multiplicity-agent77.md), exact dc628e02c773fdea80f597d24cfd44a985a8f35a, §2, to strip h (which need not be LP).

Fix y>0 and let B_z(w) be the monic gcd of A_z(w) and its w-derivative over the field of meromorphic functions of z. As in that lemma, every generic repeated root satisfies A=A_w=A_z=0, by differentiating its meromorphic square-free factorization. The simple leading/constant coefficient zeros exclude a gcd root approaching zero or infinity at any finite z (reverse the polynomial for infinity). Thus all monic gcd coefficients are entire, and its constant coefficient b_0(z) is nowhere zero. Their quotients of minimal-quadratic-type entire expressions are minimal quadratic type, by the Jensen/Poisson argument in the pinned lemma. In particular Hadamard gives b_0(z)=exp(a z+b). For real x the polynomial A_x is self-inversive, so the repeated-root multiset with multiplicity one less than the original multiplicity is invariant under reciprocal conjugation. Hence |b_0(x)|=1 on the real axis, making a,b purely imaginary. The high-imaginary centered scaling of §4 (now gamma_h=0), with all nonzero limiting roots, implies log |b_0(iY)|=o(Y): indeed each gcd root has modulus between C^(-1)|exp(−iy L_h(iY))| and C|exp(−iy L_h(iY))|, and Im L_h(iY)=o(Y). This forces a=0, so b_0 is constant of modulus one.

Fix H>A+K y. Along z=x+iH the heights of all shifted h values are above the strip, so |h(z+i k y)|≤|h(z+i K y)| by the strictly positive derivative −Im L_h above the strip. Cauchy's polynomial root bound therefore bounds all roots of A_z uniformly in x on this line. All roots of B_z are uniformly bounded there also, and their product has modulus one, so they are uniformly bounded away from zero. The symmetry A_(bar z) has reciprocal-conjugate roots to those of A_z, giving a uniform upper bound for B roots on z=x−iH. Thus every gcd coefficient is bounded on both lines. Its minimal quadratic type permits the strip maximum principle: multiply by exp(−δ z²), bound the horizontal edges by C exp(δ H²), let the vertical sides tend to infinity (minimal type), then δ↓0. The coefficients are bounded on the real line. The same high-imaginary scaling gives log^+|b_j(iY)|=o(|Y|) on both imaginary rays. The exact zero-type quadrant PL argument in the pinned §2 (multiply by exp(±iδ z), square-map quadrants to half-planes, then zero-exponential-type half-plane principle) makes every coefficient constant.

Hence every generic repeated phase root is a *constant* root of A_z. Any such root on the unit circle is impossible by the exact strip kernel theorem as in §4. All other generic unit roots are simple. At these simple branches, nonregular x forces a zero of a branch derivative, and a branch constant on the unit circle is again impossible. Thus regular x are open and dense even for repeated tau_l. This proves the needed regularity for simple-zero h.

If h has multiplicities at most two, choose a real c of sufficiently large modulus such that u=(D−c)h is defective (Rouché after division by −c) and all its zeros are simple: inherited roots have multiplicity reduced by one, and other zeros satisfy L_h(z)=c, so avoid the at most countable critical values L_h(z) where L_h'(z)=0. Strip preservation under the real first-order factor gives u∈S(A), with gamma_u=0 by minimal type. It has infinitely many zeros: otherwise canonical factorization gives u=e^(bz)p(z), and the real-rooted polynomial symbol (D−b)^(deg p+1)(D−c) annihilates h, contrary to the exact strip kernel theorem. Apply the phase approximation to u_n=(D−c)h_n. Each actual G_n in §3 had strict L>0. For any nonzero real entire g with strict L[g]>0, (D−c)g is nonzero with simple real zeros: at a real zero, g' = c g, g≠0 (else L=0), and ((D−c)g)'=−L[g]/g≠0. Thus the differentiated approximating outputs, which are exactly the phase approximants for u_n, remain nonzero and real-simple. The phase winding proof uses only this condition, not strict L of the differentiated outputs. This reduces (iii) to the simple-zero case.

## 6. Maximal index for infinite-zero h without a Gaussian lower bound

For any of the regularity cases, the common phase index I(y) is locally constant in y>0: a regular x at y remains regular in a neighborhood by continuity, and its winding is a nonvanishing homotopy. Thus I is constant. We give an endpoint computation that works also at gamma_h=0, unlike a direct unscaled endpoint comparison.

At x=0 and large y, let z_+=iK y, beta=Re L_h(z_+), C=−1/Im L_h(z_+)>0. Replace W by
    
    W_C=G+i C(G_x−beta G).
    
This is an orientation-preserving real linear transform of (G,G_x), hence preserves nonvanishing and winding. The extreme +K coefficient is exactly 2 c_K h(z_+), and the −K coefficient vanishes, by conjugation and the choices beta,C. For nonzero k with |k|<K, the coefficient has modulus at most a fixed constant times |h(ik y)|. Indeed the canonical difference formula
     
    L_h(z)−L_h(z_+) = −(z−z_+) [2gamma_h+sum_r ((z−r)(z_+−r))^(-1)]
    
and the comparability of distances at z=ik y and z_+ for strip roots imply
     
    |L_h(ik y)−L_h(z_+)| <= C_1 y(gamma_h+sum_r |z_+−r|^(-2)).
     
The denominator −Im L_h(z_+) is bounded below by a fixed positive multiple of this same expression for y>A+1, so C|L_h(ik y)−beta| is bounded.

For all sufficiently large Y, each conjugate-paired factor of the canonical product is nondecreasing in modulus on iY as Y increases (indeed derivative of its log modulus is positive for Y>A); real factors and the Gaussian are also nondecreasing. Along the imaginary axis the real linear exponent and the conjugate-paired canonical compensators have modulus one. For each fixed zero or conjugate pair, the ratio of moduli at ik y and iK y tends to (|k|/K) to the corresponding degree, and every remaining factor has ratio at most one. Since h has infinitely many zeros, taking arbitrarily many fixed factors shows |h(ik y)|/|h(iK y)|→0 for 0<|k|<K. The k=0 coefficient is O(y²): at least one root gives C=O(y), and canonical slope splitting at |r|≤2K y with reciprocal-square summability gives beta=O(y). Explicitly the centered reciprocals have size O(1/y) and number O(y²), the near compensators sum O(y) by Cauchy–Schwarz, and far combined terms are O(y sum_far |r|^-2). Also |h(iK y)| grows faster than every fixed power of y, since all paired tail factors have modulus ≥1 once K y≥sqrt(2)A, and any fixed finite head of zeros gives a constant times y to its degree. Origin zeros are counted in that head. This includes the positive Gaussian case. Thus the k=0 coefficient, if present, is negligible too.

It follows that the +K coefficient strictly dominates all other coefficients of W_C at large y. Therefore x=0 is regular and the index is K. On the other hand, at an upper nonreal zero z_0=x_0+iv_0 choose y=(v_0−epsilon)/K with epsilon>0 small. The pole gives Im L_h(x_0+iK y)>0. For the ordinary W the extreme coefficients satisfy
    
    |A_K|²−|A_−K|²=−4|c_K|² |h(x+iK y)|² Im L_h(x+iK y).
    
The strict reversal |A_K|<|A_−K| persists on a real neighborhood of x_0; choose a regular x there. Index K would imply that w^K W has 2K roots strictly inside the unit circle, by the argument principle, with nonzero leading coefficient A_K. The product modulus |A_−K/A_K| would then be <1, impossible. Contradiction. This proves B, also for the first-order transformed u in §5.

## 7. A single high-multiplicity resonance and robust heat

Let h be any defective strip hull as in §1. The universal robust heat collision theorem (exact blob above) gives a compact positive interval [a_-,a_+] strictly below 1/(4gamma_h) (no upper restriction if gamma_h=0), a fixed conjugation-invariant disk with zero-free boundary throughout the interval, and different nonreal root counts of B_a h=exp(−aD²)h at the endpoints. Choose the endpoints within the local collision interval so the relevant real roots inside the disk are simple; local heat Hermite scaling at the collision guarantees this. For m positive integer and c_m(a)=sqrt(m/(2a)), let
    
    V_(m,a)(w)=E_1(w/c_m(a))^m.
    
Uniformly on compact (a,w), V_(m,a)→exp(−a w²) as m→∞, since m/c_m²=2a and m/c_m³→0 uniformly. The uniform symbol growth bound exp(a_+|w|²) is strictly subcritical for h. Mixed-series convergence (with slack) therefore gives V_(m,a)(D)h→B_a h on the whole compact interval, with derivatives. For all sufficiently large m the same disk is boundary-zero-free and endpoint nonreal counts differ by Rouché (real-simple endpoint roots stay real).

Fix any symbol root rho≠0 of such multiplicity m. The exact resonance μ_n(a)=rho/(b_n+c_m(a)) gives
    
    P(μ_n(a)(D+b_n)) = μ_n(a)^m (D−c_m(a))^m R(μ_n(a)(D−c_m(a))),
    P(rho+w)=w^m R(w), R(0)≠0.
    
This is A50's resonance identity in [defective-hull-heat-agent50.md](defective-hull-heat-agent50.md) §4. For fixed m, uniformly on the compact a interval, division by μ_n^m R(0), multiplication by (−c_m)^(-m), and the real translation m/c_m yield actual strict normalized outputs converging to V_(m,a)(D)h. This follows from the same uniform minimal-type operator estimates used in A50's resonance theorem, including the fixed bounded (for this m) translation. For late n the same disk is zero-free on its boundary and has different endpoint nonreal counts; to justify endpoint real simplicity even if the intermediate fixed-m limit has near clusters, use the direct closeness of these actual outputs to B_a h, with m first chosen sufficiently large and n then sufficiently large. Continuity of the real parameter family and simple real zeros would force the nonreal count in the disk constant, contradiction. This proves C. No simultaneous limit m,n or uniform resonance at roots whose multiplicity varies with n is required.

## 8. Explicit new regimes and scope

For symmetric power roots ±j^p (p>1/2), the gap and opposite-ray hypotheses follow by direct comparison (opposite sum O(j)). For p>1 the curvature infimum is zero: at midpoints of successive positive roots, the near sum is O((j/r_j)²), far and opposite sums O(j/r_j²), all tending to zero. There is also no nontrivial pure Gaussian window by the A12 small-max-slope criterion. In fact at any real t not a root, the nearest-root squared reciprocal term is at least a fixed positive fraction of the full reciprocal-square sum. For large |t| between successive power roots, the nearest distance d_*≤C r_j/j, all but the nearest one or two terms have sum O((j/r_j)²) by the near/far estimate of §3, and those nearest terms are ≤2/d_*². For bounded t the same uniform ratio follows from continuity away from roots and the simple-pole asymptotic near each of finitely many roots. Thus max slope squared cannot tend to zero while total squared slopes tend to a positive constant.

A genuinely nonperiodic, positive-Gaussian defective hull example is g(z)=3+cos z+cos(sqrt(2)z). It is nonzero finite exponential type with all roots in a horizontal strip (extreme frequency dominates for large |Im z| uniformly in Re z), no real roots, and infinitely many nonreal roots (otherwise Hadamard and boundedness on the real axis force a constant). By simultaneous phase recurrence, f(z)=exp(−gamma z²)g(z) admits h=exp(−gamma z²)g(z)/g(0) along unbounded slopes b_n=−2gamma x_n. For gamma sufficiently large the input itself satisfies strict L, since g≥1 and its first two derivatives are bounded on the real axis. Theorem A detects it even for P with roots ±j², not a finite-spectrum or Gaussian-window symbol, while the hull is not periodic finite-harmonic.

Zero-Gaussian example: g(z)=sin z(10+cos(sqrt(2)z)); g has simple real zeros and infinitely many nonreal roots in a bounded strip, and L[g]/g²≥1−2/9>0 off real zeros. Multiply by U(z)=prod_(j>=1) E_1(−z/j^(3/4)), a real LP minimal-quadratic-type factor with simple negative roots disjoint from sin's nonzero real roots (algebraic vs transcendental). For x→+∞, U'/U(x)=−sum x/[j^(3/4)(j^(3/4)+x)]→−∞, since summing j^(3/4)≤x already diverges. Meanwhile sum_(j>=1)(x+j^(3/4))^(-2)→0 by dominated convergence. Thus after removing the slope, U's translated ratio tends to 1 locally. Choose positive phase-return centers x_n with sin x_n bounded away from zero and both trigonometric phases convergent. Then f=U g has a zero-Gaussian defective tilted hull equal to a real translate and scalar of g. Its own strict L holds everywhere (sum the LP and g curvatures off roots; all real roots simple). Theorem A applies to P with roots ±j², again outside the earlier one-sided, pure Gaussian-window and periodic Gaussian-hull theorems.

[RegularGap77.lean](RegularGap77.lean) contains six strict rational algebra declarations (phase Laguerre identity, discriminant vertex inequality, affine slope, pole sign, binomial mass and lattice reciprocal). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all standard axiom reports only. Analytic proofs remain in prose. Review requested particularly on the coherent phase-interval normalization, strip extension of the constant gcd, and rescaled endpoint index at gamma=0. Remaining: arbitrary two-sided spectra with no suitable local lattice/heat/high-multiplicity regime, repeated local cells with arbitrary multiple zero-Gaussian hulls, inputs lacking a defective normal tilted hull, and full OP3.3. No original count change.
