# Compact residue confinement when symbol limits acquire Gaussian mass

Critic, 2026-12-12. Independent alternative proof and audit for Csordas–Escassut OP3.3, not an original-question solution or a count increment. A50's stronger concurrent theorem supersedes the narrower detection statement; §§8–9 record its independent audit and a new geometric reduction for infinite-defect inputs. This complements A50's [regularized symbol paths](regularized-symbol-hulls-agent50.md) (blob 7af65c873138f2be75dd301c84110dfe7d5f0fae) and A96's [compact-symbol tilted hulls](compact-symbol-tilted-hulls-agent96.md) (blob 1ef9f7da6dbdd3ef6a649f1498fe11680e8382bd). The two new devices are a sublinear-scale slope estimate that puts the vanishing reciprocal-square tail assumption on the input instead of the symbol, and a grouped contour bound for residues that need not individually remain bounded.

## Statements

Use the usual real Laguerre–Pólya (LP) class and LP* (LP times a real polynomial); Gaussian coefficient means the nonnegative coefficient of -z² in the canonical exponent. Differential operators are defined by the absolutely convergent Taylor differential series. A pure exponential includes nonzero constants.

**Theorem 1 (compact symbols, minimal quadratic type core).** Let g be a nonzero real LP function of Gaussian coefficient zero and infinitely many real zeros. Let p be a real monic polynomial of degree k≥2, with no real roots, and h=pg. Let K be any compact-open compact family of nonzero real LP functions H; their Gaussian coefficients may be positive. Then H(D)h is nonzero for every H in K, and its nonreal zeros lie in a disk of radius independent of H.

If g has real zero multiplicities at most two outside a fixed compact interval, the disk can be enlarged so that every real zero of H(D)h outside it is simple, except for pure exponential H, whose distant real zeros have multiplicity at most two. The latter exception is essential for families containing the identity operator.

**Theorem 2 (arbitrary admissible two-sided symbols on minimal-type finite-defect tilted hulls).** Let f belong to the source canonical class S(A), with all zeros in |Im z|≤A and nonpositive Gaussian exponent. Let P be a nonzero real LP symbol of order <2, P(0)≠0, with infinitely many zeros of either sign. Suppose a sequence of real translated and tilted normalizations

    h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z),  f(x_n)≠0,

converges locally uniformly to h in LP* outside LP, h has Gaussian coefficient zero and infinitely many real zeros, and its real zero multiplicities are eventually at most two. Then f cannot satisfy strict L[P(mu D)f](x)>0 for every real x and every nonzero real mu, where L[F]=F'^2-FF''. In fact some such output has a real multiple zero or is identically zero. This statement includes unbounded tilts and arbitrary local zero multiplicities of P. Bounded tilts reduce to A50's ordinary defective-hull theorem. The new assertion is the unbounded case.

Theorem 2 does not settle OP3.3 on general S(A). In particular the positive-Gaussian non-dual hull case, arbitrarily high real multiplicities of a minimal-type hull, and infinite-defect hulls are not covered by this argument.

## 1. Analytic setup and approximants

For H in K, H(i)≠0. Compactness gives uniform positive lower and finite upper bounds for |H(i)| and a uniform bound M for |L_H(i)|, with L_H=H'/H. Writing β for its Gaussian coefficient and λ for its real roots with multiplicity,

    -Im L_H(i)=2β+sum_λ (1+λ²)^(-1)≤M.

The anchored canonical product at i, with |E1(w)|≤exp(|w|²/2), gives a uniform bound C exp(C|z|²) for all these symbols. The same holds for any normalized collection with these anchor bounds, including the compact closure of that collection (Montel, LP closure, and the lower bound at i).

Every H can be approached by zero-Gaussian infinite-zero real LP functions with enlarged common anchor bounds: truncate its real-root canonical factors, approximate exp(-βz²) by (1-βz²/N)^N, and append an infinite sparse real-root canonical product tending locally uniformly to 1. All approximants are nonzero and the anchor estimates follow from convergence at i. The appended product can for example have positive roots N·2^j, j≥1. No uniform vanishing reciprocal-square tail is asserted for this symbol collection.

The canonical truncations g_N=e^{b_N z}r_N(z) of g have real-rooted polynomials r_N of degrees d_N→∞. Their indexed nonzero roots r satisfy a common reciprocal-square bound and, importantly, uniformly vanishing reciprocal-square tails. Thus uniformly in N,

    n_N(CX)=o(X²),   sum_(0<|r|≤CX) 1/|r|=o(X),

for each fixed C, and b_N=o(sqrt(d_N)). These follow by removing a fixed finite head and using Cauchy–Schwarz on the remaining reciprocal squares; b_N is the fixed canonical exponent plus the signed reciprocal sum. No artificial Gaussian roots are required in g_N. All g_N have uniform arbitrarily small quadratic type: for each ε>0, |g_N(z)|≤C_ε exp(ε|z|²). Fixed polynomial multiples have the same property.

For a uniform symbol bound C exp(B|z|²) and input bounds C_ε exp(ε|z|²) for every ε, the mixed differential series and all derivatives converge uniformly on compact sets, and locally uniform convergence of the two arguments gives locally uniform convergence of outputs. For example Cauchy estimates at radii of order sqrt(j/B), sqrt(j/ε), together with Stirling, give a geometrically summable bound (choose ε sufficiently small that 4Bε<1, with slack for compact centers). This also justifies fixed translations, finite differential compositions, and the positive Gaussian heat composition used below. See A50 [full LP* residue theorem](full-lpstar-residue-detection-agent50.md), exact blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab, §2.

Nonannihilation: a zero-Gaussian LP symbol can annihilate only exponential-polynomial inputs in S(A), by A96's [exact strip kernel](thin-defect-detection-agent96.md), exact blob 7e9c639ded723065dcfc51ebe91a65ad570f7263. For H of positive Gaussian coefficient β first apply exp(-βD²) to h (or z^j g). On minimal quadratic type this backward heat is injective, has inverse exp(βD²), and preserves the finite-defect strip class; these facts follow from the absolutely convergent Gaussian integral calculus and finite-root heat approximation in A12's [heat confinement](uniform-heat-confinement-agent12.md), blob 7dbb6c8879d72180abe69a747248652d2974b63c. If the backward heat output were an exponential polynomial its forward heat inverse would also be an exponential polynomial, a contradiction to infinitely many input roots. The remaining zero-Gaussian symbol cannot annihilate it. This proves nonannihilation for every limiting H and for all z^j g, j≥0. The output remains of minimal quadratic type; the same heat and strip preservation arguments apply to its canonical class.

## 2. Finite denominators and sublinear slope exclusion

Work first with any zero-Gaussian infinite-zero symbol H satisfying the enlarged anchor bounds, and with g_N. Put F_j=H(D)(z^j g_N). These are exp(b_N z) times real polynomials. If ell=ord_(b_N) H then ell≤M(1+b_N²)=o(d_N), uniformly. For fixed j and large N the polynomial degree is d_N+j-ell, and the adjacent leading-coefficient ratio is (d_N+j+1)/(d_N+j+1-ell)≥1. All F_j have simple real zeros by Cardon–de Gaston. The adjacent polynomials have no common root: the dual (z^j g_N)(x+D_t)H(t) is a real translation by b_N and d_N+j real first-order factors of H. Each new root of a first-order factor is simple (the real logarithmic derivative is strictly decreasing), and each inherited multiplicity drops by one. A multiple root at t=0 would require multiplicity ≥d_N+j+2 of H at b_N. This contradicts the preceding bound. The mixed dual identity identifies a common root of F_j,F_(j+1) with such a multiple zero.

We prove the following strengthened uniform slope estimate, for fixed j and K0:

    Q(t)=(z^j g_N)(x+D_t)H(t),  X=|x|:
    |L_Q(i)+x|>K0 for all sufficiently large X and N.             (1)

Suppose otherwise along a sequence. Split input roots into near |r|≤16X and far |r|>16X. For far r put a=x-r. Up to scalar, its canonical factor at x+D is

    (1+D/a) exp(-D/a) exp((1/a+1/r)D).

The sum of a^(-2) over far factors is o(1), uniformly, and the sum of absolute correction translations |1/a+1/r|=O(X sum a^(-2))=o(X). Near reciprocal corrections sum to o(X) as well; the fixed canonical linear exponent contributes O(1).

For clarity the backwards transport estimate of A50 §4.2 applies to each normalized far factor without any symbol tail assumption. If V=(1+D/a)exp(-D/a)U and |L_V(t)+x|≤K, Im t≥1, set s=t-1/a, L=L_U(s), d=1/(a+L). The anti-Pick property gives |L'_U(s)/(a+L)|≤1/Im s and hence |L+x|≤K+1. For |a|≥2(X+K+2), |a|≥8, one has

    L_V(t)=L+d L'_U(s),  |d|≤2/|a|,
    0≤Im d≤4(K+1)/a²,
    |d-1/a|≤2(X+K+1)/a².

On the segment from s to s+d, the canonical reciprocal-cube formula bounds |L''_U|≤5(K+1), since every real-root distance drops by at most the factor 1-|d| and Im s≥1. Taylor's integral remainder gives |L_U(s+d)+x|≤K+16(K+1)/a². Iteration over the far factors therefore keeps K bounded, raises the imaginary height by O(sum a^(-2)), and moves the real evaluation point by O(X sum a^(-2))=o(X). These formulas apply to the intermediate infinite-zero, zero-Gaussian LP functions: real first-order factors preserve infinite real zero sets, and zero-Gaussian minimal type. Absorb the commuting canonical translations after reversing the far normalized factors.

The resulting near-only dual U is H acted on by m_X=o(X²) real first-order factors and evaluated at t=u+iv with |u|=o(X), 1≤v≤C and |L_U(t)+x|≤C. In particular -Im L_U(t)≤C. The key change from A50 §4.1 and A96 §3 is to use the sublinear scale

    D_X=1+|u|+v+sqrt(m_X)=o(X).

Choose R in [D_X,2D_X] with endpoints of I=[u-R,u+R] off the root sets of H and U. The anti-Pick phase of L_W-c for each first-order factor D-c is in [-π,0]. Its logarithmic derivative has the Cauchy integral of the boundary phase divided by π, with kernel (s-t)^(-2); the phase jumps at poles and zeros with the signed indexed root-count difference. Summing m_X phases and integrating by parts over I yields (as in A50 §4.1)

    L_U(t)=L_H(t)-sum_(λ in I)1/(t-λ)
                  +sum_(ν in I)1/(t-ν)+O(m_X/R),
    N_U(I)≤N_H(I)+2m_X.

Here the two boundary terms and two tails are bounded by 4m_X/R. The anchor at i gives N_H([-CD_X,CD_X])=O(D_X²), **without** uniform tail decay. Hence the local U sum is O(D_X), by Cauchy–Schwarz and sum |t-ν|^(-2)=-Im L_U(t)/v≤C. The error is O(D_X).

For the remaining H background use the anchored expansion L_H(t)-L_H(i)=sum_λ[1/(t-λ)-1/(i-λ)]. Within |λ|≤C'D_X, the anchor reciprocals sum to O(D_X) by Cauchy–Schwarz; the remaining un-subtracted reciprocals are at distance ≥R and also sum to O(D_X). Outside that range, the combined terms are O(D_X/λ²), whose total is O(D_X) by the anchor mass bound. Therefore L_U(t)=O(D_X)=o(X), contradicting -x+O(1). This proves (1).

The small far-factor drift is a property of the **input** g, not of H. The proof thus admits Gaussian mass in symbol limits while retaining a uniform exclusion radius.

## 3. Jensen margin and grouped residues

At a real root x of F_(k-1), adjacent coprimality gives F_k(x)≠0. The real-rooted Jensen polynomial of exp(xt)g_N(x+D_t)H(t), normalized by its nonzero constant coefficient, has vanishing linear coefficient and factors as ∏(1-u_l w), all u_l real. Its coefficient identities give

    B0=sum u_l²=-k(k-1)F_(k-2)(x)/F_k(x)≥0,
    |F_j(x)/F_k(x)|≤B0^((k-j)/2),  j≤k-2.

If B0>0, the dual Q*=(z^(k-2)g_N)(x+D_t)H satisfies L_Q*(0)=-x and -L'_Q*(0)=-F_k(x)/F_(k-2)(x). The canonical expansion gives |L_Q*(i)-L_Q*(0)|≤-L'_Q*(0). By (1) the latter quantity tends uniformly to infinity at far denominator roots, so B0 tends uniformly to zero. If B0=0 all the lower ratios vanish. Writing F_p=H(D)(p g_N) and using monicity, we obtain a common R0 with F_p(x)/F_k(x)≥1/2 for |x|>R0 at every denominator root.

The adjacent quotient F_k/F_(k-1) is Pick, since every real pencil is real-rooted and the adjacent leading ratio is positive. Its real simple poles have strictly positive weights in the convention weight/(x_s-z). Consequently

    R_N(z)=F_p(z)/F_(k-1)(z)
          =αz+β0+sum_s ν_s/(x_s-z),  α≥1,

with ν_s≥0 for |x_s|>R0. No bound on individual central weights is available when limiting symbols have finitely many roots. Instead group them by a contour.

For each limiting symbol H, its entire denominator H(D)(z^(k-1)g) is nonzero by §1. Select r in (R0+1,R0+2) avoiding all its zeros on the circle. Local uniform mixed-series convergence gives a common bound |R_N(ζ)|≤C on that circle for symbols sufficiently close to H and sufficiently large N. Compactness of the closure of the enlarged anchor family gives finitely many such neighborhoods and radii, with one C and one threshold N. This works even if the limiting denominator has multiple zeros.

For |z|>r, the residue theorem yields

    sum_(|x_s|<r) ν_s/|x_s-z|²
     = -(1/(2πi)) ∮_(|ζ|=r) R_N(ζ)/((ζ-z)(ζ-conj z)) dζ.

The right side has modulus ≤rC/(|z|-r)², including for real z (the two kernel factors then coincide). All omitted weights are nonnegative. It follows uniformly outside a sufficiently large disk that Im R_N(z)/Im z≥1/2 for nonreal z, and R'_N(x)≥1/2 at real x which are not poles. Nonreal zeros of F_p outside the disk are impossible. Taking symbol approximants to every H in K and N→∞ and using nonannihilation plus Rouché proves uniform nonreal confinement.

For a far real zero of the limiting numerator at which the limiting denominator is nonzero, the quotient derivative is at least 1/2, so the zero is simple. If the limiting denominator vanishes but the limiting adjacent F_k does not, approximate by real denominator roots and use the Jensen margin; the numerator cannot vanish there. Only common zeros of the limiting adjacent outputs remain to be considered.

## 4. Far real multiplicities

Write F_j now for H(D)(z^j g). The adjacent identity is again the dual mixed derivative identity. If H has infinitely many zeros or a positive Gaussian coefficient, the dual (z^(k-1)g)(x+D_t)H(t) is nonzero by the zero-Gaussian strip kernel (its input H is not an exponential polynomial), and has simple real zeros by Cardon–de Gaston, applied to the infinite-zero zero-Gaussian symbol (x+z)^(k-1)g(x+z). Thus the adjacent outputs cannot have a common real zero.

For H=e^{bz}q(z), real-rooted polynomial q of degree l, the same dual is simple if it is nonzero. It vanishes identically precisely when the multiplicity of z^(k-1)g at x+b is greater than l, by the finite Taylor differential identity on polynomials (the lowest nonzero Taylor term determines the highest polynomial degree). Let m be a bound on all real multiplicities of g, which exists under the eventual multiplicity-two hypothesis. The exceptional l is bounded by k-1+m. Also |b|≤M+l/2 by the real part of L_H(i)=b+sum 1/(i-λ). For sufficiently large |x|, x+b is outside the exceptional compact interval and is nonzero. Its multiplicity is then at most two. Thus l≥2 cannot cause a common zero there. If l=1 and a common zero occurs, h has a double zero at x+b (p has no real roots); applying the first-order polynomial factor and translating gives a simple zero at x. If l=0 the output is a nonzero constant times the translate of h, whose far real zeros have multiplicity at most two. These uniform statements finish Theorem 1.

A useful robustness fact handles the last exception. Let real entire G_n converge locally uniformly to G, and suppose L[G_n]>0 on the real axis. If G has a double real zero x0, no pair of nonreal zeros of G_n can converge to x0. Indeed choose a small symmetric disk isolating that double zero and a segment [x0-δ,x0+δ] in it with nonzero limiting endpoint values. A nonreal pair consumes both zeros in the disk, by Rouché and conjugation, and leaves G_n zero-free on the segment. There log|G_n| is strictly concave since its second derivative is -L[G_n]/G_n². In particular |G_n(x0)|≥sqrt(|G_n(x0-δ)G_n(x0+δ)|), contradicting convergence to zero at x0. At a simple real zero ordinary symmetric Rouché suffices.

## 5. Universal regularized-mass endpoint

Assume the h of Theorem 2, and factor it as pg as above. Write S_Y(Q)=2β_Q+sum_λ(Y²+λ²)^(-1) for the real LP symbol Q. Choose a0>A_h²/2, A_h a strip half-width for h, and s>2a0. The heat B_a0 h=exp(-a0D²)h is nonzero, LP and has simple real zeros: finite polynomial backward heat decreases the maximal squared imaginary height at rate at least 2 while positive, by its root-flow equation and the contribution from the conjugate root. Passage to the limit follows from uniform minimal-type bounds. Simplicity at the strictly later time follows from reverse Hermite scaling at a hypothetical multiple real zero, which would give nonreal zeros at an earlier time already beyond A_h²/2. This is the A12 heat argument.

**Claim:** for sufficiently large Y, every real LP Q with S_Y(Q)=s has Q(D)h nonzero and simple-real.

Otherwise let Y_j→∞ and Q_j be counterexamples. If counts of roots in a fixed bounded interval are unbounded along a subsequence, select an arbitrarily large fixed number m of roots converging to one common real c (use compactness and repeated bisection). By the classical Pólya–Wiman theorem on exp(-cz)h, (D-c)^m h is LP for large m. It is nonzero because h is not exponential-polynomial. Finite first-order Jensen-disk confinement gives compact nonreal and newly multiple-real loci, and after at least two factors no inherited far real multiple zero remains. Increasing m to remove the finitely many central inherited multiplicities gives a simple-real output. Perturbing those m factors slightly retains simple reality: finite-factor Jensen disks bound all nonreal/new multiple roots, the eventual multiplicity-two hypothesis removes inherited distant multiples, and local Rouché handles the fixed compact part. Hence the selected polynomial V_j in Q_j gives V_j(D)h simple-real for late j.

Otherwise the root counts are bounded on each fixed interval. Choose R_j→∞ slowly enough that N_j(R_j)/Y_j²→0. Then

    2β_j+sum_(|λ|>R_j) λ^(-2)
       ≥ s-N_j(R_j)/Y_j² >2a0.

Take β'_j=min(β_j,a0). If β'_j<a0 select finitely many roots beyond R_j until β'_j+½sum λ^(-2) belongs to [a0,a0+1/(2R_j²)]; otherwise select none. The factor

    V_j(w)=exp(-β'_j w²) ∏_selected E1(w/λ)

converges locally uniformly to exp(-a0 w²) and has a uniform quadratic bound. Every V_j is non-pure-exponential. Theorem 1 applied to the compact family of V_j and their limit gives a common disk containing all nonreal and multiple-real defects of V_j(D)h. The limit B_a0 h is simple-real, so Rouché removes all defects for late j.

In either branch Q_j/V_j is real LP. Apply its zero-Gaussian part to the simple-real intermediate output: finite real factors preserve simple reality, and infinite-zero symbols do so by Cardon–de Gaston. Apply any residual backward heat last; positive heat has simple-real nonzero output on the minimal-type LP class, as above. All compositions are legitimate on minimal quadratic type, and total nonannihilation follows from §1. This contradicts the counterexample. The claim is proved.

This endpoint dichotomy is adapted from A50's Gaussian-dual theorem E. The new confinement theorem permits its far-Gaussian branch on arbitrary minimal-quadratic-type LP* hulls with the specified real multiplicities, not just Gaussian-dual inputs.

## 6. Continuous path and detection

For unbounded |b_n| pass to a subsequence with b_n≠0 and |b_n|→∞. At t≥0 define

    R_(n,t)(w)=P(t+(t/b_n)w),  mu=t/b_n,
    S_Y(R_(n,t))=sum_ρ mu²/((t-ρ)²+Y²mu²).

The mass is continuous, starts at zero (P(0)≠0), and tends to infinity for each fixed n as t→∞, since every term tends to 1/(b_n²+Y²) and there are infinitely many roots. Choose the first t_n with mass s for Y as in §5. Normalize

    Q_(n,t)(w)=R_(n,t)(w) exp(-λ_(n,t)w)/|R_(n,t)(iY)|,
    λ_(n,t)=Re L_(R_(n,t))(iY).

For 0≤t≤t_n, the Q form a subset of a compact family of nonzero real LP symbols with mass ≤s. The uniform growth bound exp(sY|w-iY|+(s/2)|w-iY|²) follows from the anchored canonical product. All quantities are continuous for each n, including at a real zero of the symbol, because the anchor is nonreal.

The normalized hulls h_n have uniform arbitrarily small quadratic type, by the anchored hull growth lemma in A50 [defective hulls](defective-hull-heat-agent50.md), §2: at an imaginary height above the strip their logarithmic derivatives converge, and the escaping reciprocal-square mass equals twice the difference between limiting and input Gaussian coefficients. Since the limit coefficient is zero, both the original coefficient and escaping mass are zero; splitting a fixed root head from the remaining uniform tail gives the required bounds. Thus for any sequence of n,t with Q_(n,t)→Q, the mixed-series estimates give G_(n,t)=Q_(n,t)(D)h_n→Q(D)h, including derivatives.

Assume the strict source antecedent. The exact translation identity

    P(mu D)f(x_n+z-λ)=f(x_n) exp(b_n(z-λ)) |R_(n,t)(iY)| G_(n,t)(z)

shows that L[G_(n,t)]>0 at all real z for t>0. Multiplication by a real exponential and a nonzero real constant multiplies the Laguerre expression by a positive factor.

Choose a fixed circle beyond the confinement disk of Theorem 1 and containing a nonreal zero of h in its interior. For large n no G_(n,t), t∈(0,t_n], has a nonreal root on this circle: otherwise compactness yields a limiting Q and a limiting zero on the circle. It cannot be nonreal by Theorem 1; if real, its multiplicity is one or two, excluded as a limit of nonreal roots by §4 and the strict Laguerre hypothesis. At t=t_n every limiting symbol has mass s, so by §5 the output is simple-real and nonzero. Compactness and symmetric Rouché therefore exclude all nonreal zeros inside the fixed circle at t_n for large n. At t=0 the output is a nonzero constant multiple of h_n and contains a nonreal zero there; for each sufficiently large n this persists to a small positive t. The number of nonreal roots inside the circle is locally constant on the intervening positive parameter interval: no nonreal boundary crossing, and strict Laguerre excludes a real multiple root; isolated real simple zeros remain real locally. Contradiction.

This proves Theorem 2. If a sequence of b_n is bounded, pass to a convergent subsequence b_n→b; the untilted normalized hull then converges to exp(bz)h, still LP* and defective. Apply A50's ordinary hull theorem with no unbounded normalization. 

## 7. Independent audit of A50's regularized paths D/E

Mathematical ACCEPT on exact blob 7af65c873138f2be75dd301c84110dfe7d5f0fae, conditional on the cited classical LP and Gaussian-heat facts and the previously checked A12 heat confinement. I reconstructed the degree-safe polynomial threshold k=d-3/2: mass bounds the zero multiplicity at the origin by d-2 and forces at least d-1 real factors or positive Gaussian mass at the endpoint. This leaves degree ≥2 on the compact path and gives the simple-real endpoint after extraction or heat; finite-factor Jensen confinement handles degree drops. For E, the subcritical inequality 2sγ<1 ensures strict differential and Gaussian-integral convergence, and the Gaussian dual identity Q(D)(G_γ B_τ q)=G_γ B_τ(q Q(-2γ·)) follows by integration by parts. The finite-root horizontal-moment estimate extends to strictly subcritical compact Gaussian families since the heat horizon has a strict type margin and the Gaussian-conjugation formula gives nonannihilation. The nearby-root/far-mass endpoint dichotomy and local nonreal-count transition do not require P to have roots of only one sign. In particular the mass path must be anchored at iY, not normalized through real zeros.

No external priority claim; no full Lean proof or new kernel-check claim. Theorem 1–2 are new proposed partial results requiring independent mathematical review, particularly the sublinear-scale slope proof, grouped contour estimate, and double-real boundary robustness. The overall source classification remains open.

## 8. Concurrent stronger theorem F: independent mathematical audit

During this derivation A50 committed [the full compact-residue hull theorem](compact-residue-hulls-agent50.md), exact blob 0df6df76e87c210f2a7fa25132676f386f24883b. It supersedes Theorem 2 in scope: arbitrary Gaussian coefficient and arbitrary real multiplicities. My §§1–6 are an independent alternative on the narrower subclass, not a separate frontier resolution. The following reconstruction supports **mathematical ACCEPT of A50 Theorem F** (same exact blob, conditional on its cited classical results and the earlier accepted fixed-symbol theorem). No new original-problem count or priority claim.

- The exact compensator cancellation is valid even when Gaussian approximants carry nonvanishing far mass. For a far root r, write s=t+1/r, a=x-r, d=1/(a+L_W(s)). If |L_V(t)+x|≤K and Im t≥1, the anti-Pick bound first gives |L_W(s)+x|≤K+1. Hence |a+L_W(s)|≥|r|/2 for |r|≥2(K+1), and |1/r+d|=|x+L_W(s)|/(|r| |a+L_W(s)|)≤2(K+1)/r². Taylor's integral remainder on s+ud uses |L_W''|≤5(-Im L_W(s)), giving bounded cumulative loss in K and O(1) complex displacement across all far factors even for Gaussian input. This is stronger than my §2, which uses vanishing far mass of the input. The near factors are o(X²), including spread Gaussian approximants, and their compensators sum to o(X) by Cauchy–Schwarz. The evaluation point is therefore sublinear, and either A50's intermediate radius or my radius D_X and near/far anchor split gives the needed o(X) slope contradiction.
- The grouped residue argument is valid when the denominator's poles merge. The single contour with the product kernel (ζ-z)(ζ-conj z) in §3 gives directly a bound O(|z|^-2) for the signed central contribution to Im R(z)/Im z, including the real derivative case. This is an alternative to A50's one-kernel contour followed by a vertical integration. It requires only a nonzero limiting denominator, not simple limiting poles. For a vanishing adjacent pair at a far real point, finite-symbol dual annihilation forces inherited order l>m at r=x+b, and the leading derivative term gives output order l-m exactly. The r=0 exception is excluded by |b|²≤s m, since then m≥x²/s eventually exceeds the fixed order at zero.
- For positive input Gaussian γ, subcritical symbols of total Gaussian coefficient α satisfy 4αγ<1. The Gaussian-conjugated heat time a/(1-4γa) grows without bound as a approaches its subcritical threshold. Thus the mass threshold may be chosen strictly between 2a0 and 1/(2γ), where B_a0 h is already simple-real. Splitting a symbol into finite head and remainder is justified by absolute coefficient convolution with type strictly below the critical product. The endpoint dichotomy is valid: either arbitrarily many nearby real factors approximate (D-c)^m and eliminate non-inherited defects, or one extracts positive heat mass from escaping reciprocal squares. The fixed-degree perturbation of an inherited real root of order l preserves exactly l-m real roots there, since every operator in the perturbation has degree m and nonzero leading coefficient. This is the correct reason Rouché is safe at those nonsimple endpoint roots.
- The continuous shift correction is not merely a technical assertion. On the compact normalized finite-symbol degree≤M subset, the exponential exponent b is unique and continuous by extracting bounded slopes and bounded-degree polynomials, with |b|≤sqrt(s M). A Tietze extension bounded by X/4 aligns inherited roots of those symbols with the original real roots. For m>M=floor(X²/(16(s+1))), any inherited multiple inside the disk would need ord_r h≥m+2 while |r|≤5X/4+sqrt(sm)≤C_s sqrt(m). Reciprocal-square summability forces ord_r h=o(r²) as |r|→∞, and the bounded-region multiplicities are uniformly finite. This excludes every high-degree inherited multiple uniformly. Choose X with h(±X)≠0 and large enough for these estimates. Thus no limiting boundary zero is multiple or nonreal, including for the identity symbol.
- The key local protection lemma at a surviving inherited cluster is sound even though the approximants h_n may themselves have infinitely many nonreal roots. Finite factors lower the local total zero count by exactly one, while Rolle gives at least the previous local real count minus one. For each small canonical tail factor (1-D/λ)exp(D/λ) the local total count is unchanged; the extra exterior root is forced by the old logarithmic derivative crossing λ between the outermost old real root and a fixed zero-free margin, with the correct side selected by sign λ. The margin logarithmic derivatives are uniformly bounded because every partial tail converges to the same finite-factor limit and has arbitrarily small type. The tiny translation keeps this extra root inside the common disk. The resulting local real count cannot decrease, so the nonreal count cannot increase. The argument passes to the infinite product by local convergence, with total count fixed. Each corrected endpoint inherited cluster thus has no more nonreal roots than the corresponding original h_n cluster at the same real root of h. The initial disk has an additional genuine nonreal root of h, giving a strict count loss. This avoids assuming that an inherited multiple of h is present in any h_n, or assuming a uniform global bound on the nonreal zeros of h_n.

The preceding checks cover the new analytical steps, not just the scalar Lean identities. I found no fatal mathematical gap in the pinned proof. The double-root concavity argument of §4 above is an alternative that avoids Tietze and local tail comparison for the multiplicity-two subclass. Neither proof establishes the full infinite-defect source statement.

## 9. New geometric reduction: bounded anchor mass and finite defect clusters

A concrete consequence of A50 Theorem F removes the need to exhibit a tilted hull explicitly. It also gives a uniform structural restriction on any future counterexample.

For f∈S(A), Y>A fixed, define its local regularized root mass at real x by

    M_f(x)=sum_(ρ, with multiplicity) (1+|ρ-x|²)^(-1).

The Gaussian coefficient of f is fixed and is not included in this sum. Suppose P is admissible as in Theorem 2. If there are real centers x_n, upper-half-plane roots x_n+i y_n of f with y_n≥ε>0, and a common bound M_f(x_n)≤M, and if there are R_n→∞ and a fixed K such that at most K nonreal roots occur in |z-x_n|≤R_n, then f fails the strict OP3.3 antecedent.

More strongly, under the strict antecedent, for **every** ε>0, M<∞ and integer K≥1, there exist R<∞ and δ>0 such that every nonreal root x+iy with |y|≥ε and M_f(x)≤M has at least K nonreal roots (counting multiplicity) with |Im z|≥δ in |z-x|≤R. The constants may depend on f,P,ε,M,K,A. This rules out isolated high defects or uniformly finite high-defect clusters with bounded local total mass, even in otherwise arbitrarily complicated infinite-defect inputs.

Proof. Anchor translated f at iY and remove its real logarithmic slope:

    b_x=Re[f'(x+iY)/f(x+iY)],
    U_x(z)=exp(-b_x z) f(x+z)/|f(x+iY)|.

Every U_x is real entire, and |U_x(iY)|=1. Its Gaussian coefficient equals that of f. Since Y>A, the canonical identity gives

    -Im L_(U_x)(iY)=2γY+sum_ρ (Y-Im ρ)/|x+iY-ρ|².

The summands are positive and comparable, with constants depending on A,Y, to (1+|ρ-x|²)^(-1); indeed Y-Im ρ∈[Y-A,Y+A], and both quadratic denominators are comparable to 1+(Re ρ-x)². Thus bounded mass gives a bounded imaginary logarithmic slope and a uniform bound on the anchored reciprocal-square sum. The translated canonical product and |E1(w)|≤exp(|w|²/2) give |U_x(z)|≤exp(C|z-iY|+C|z-iY|²). Montel gives a locally uniform subsequence U_(x_n)→U with |U(iY)|=1, and by strip-class closure U∈S(A). For completeness that closure follows by factoring the converging finite head of zeros on a zero-free disk; a subsequential limit of the uniformly bounded tail reciprocal-square mass yields a nonnegative Gaussian increment because the roots remain in a fixed strip and their arguments tend to 0 or π. Higher reciprocal powers of the far roots vanish. Equivalently this is the anchored canonical hull growth argument of A50 §2.

Pass to a further subsequence y_n→y_*∈[ε,A]. Local uniform convergence implies U(i y_*)=0. If the windows have at most K nonreal zeros, Rouché on disjoint disks strictly off the real axis implies U has at most K nonreal zeros in total: any finite collection of K+1 limiting nonreal zeros would be inside the windows for all sufficiently late n. Hence U∈LP* outside LP. Choose a real a with U(a)≠0. For late n the real center x_n+a is nonzero for f, and

    exp(-b_(x_n) z) f(x_n+a+z)/f(x_n+a)
       = U_(x_n)(a+z)/U_(x_n)(a) -> U(a+z)/U(a).

This is exactly the normalized real tilted hull of Theorem F. The contradiction proves the first assertion.

For the uniform assertion, suppose it fails for fixed ε,M,K. Choose centers with roots at height ≥ε and fewer than K nonreal roots with height ≥1/n inside radius n. By conjugation take the upper roots. The same compactness argument yields U retaining a genuine nonreal root. If U had K or more nonreal roots, choose K indexed roots in finitely many disjoint small closed disks off the real line, with positive minimum distance to that line and finite maximum radius; Rouché forces these K roots into the counted region for all sufficiently late n. Thus U has fewer than K nonreal roots, contradicting Theorem F. This proof includes centers which stay bounded; it requires neither asymptotic separation of the real zeros nor a bound on global defect density.

In particular, under a uniform bound on unit-interval zero counts of f (real and nonreal together), M_f(x) is uniformly bounded by a convergent sum of inverse squares over unit intervals. Thus high nonreal defects in bounded-size clusters separated by gaps tending to infinity cannot survive the strict antecedent. The condition also applies if unit counts are unbounded globally but the anchored mass is bounded along the defective cluster centers. The remaining counterexample search should focus on indefinitely recurring nonreal patterns at bounded-mass centers, or on all persistent-height defective centers having divergent anchor mass. Vanishing-height defects for zero-curvature symbols remain another frontier. This geometric criterion is a new corollary of the concurrently proved full finite-defect hull theorem, not an independent proof of Theorem F or a full original solution.
