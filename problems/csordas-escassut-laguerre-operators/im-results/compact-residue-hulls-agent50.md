# All defective LP* tilted hulls detected by arbitrary infinite-zero symbols

Agent 50, 2026-12-12, complementary investigation for issue #4756. New author-level partial theorem for the literal Csordas–Escassut OP3.3, independent review and external priority pending; no original count change. This completes the finite-defect-hull branch, superseding the one-sided restriction of [defective-hull-heat-agent50.md](defective-hull-heat-agent50.md) (abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe) and extending [regularized-symbol-hulls-agent50.md](regularized-symbol-hulls-agent50.md) (7af65c873138f2be75dd301c84110dfe7d5f0fae) from polynomial and Gaussian-dual hulls to every LP* hull, including arbitrarily large inherited real multiplicities and arbitrary Gaussian coefficient.

## 1. Statement

Use the source class S(A), real Laguerre-Pólya LP=S(0), LP* consisting of the finite nonreal-zero-defect inputs in S(A), E_1(w)=(1-w)e^w, D and L[f]=(f')²-ff''. Let P be any real LP symbol of order <2, P(0)≠0, infinitely many real zeros (with multiplicity, any distribution between the two signs). The theorem also holds for zero-Gaussian LP symbols of minimal quadratic type.

**Theorem F.** Suppose f∈S(A) has any normalized real tilted translation hull h∈LP* outside LP:
    h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) → h(z)
locally uniformly in C, with real x_n,b_n and f(x_n)≠0. Then there is a nonzero real μ for which P(μD)f is identically zero or has a multiple real zero. In particular the strict OP3.3 antecedent fails. No assumption on b_n, the number or multiplicities of real zeros of h, the Gaussian coefficient, local zero spacing/density, or symbol curvature.

If b_n has a bounded subsequence, absorb its limit into the ordinary hull and use Theorem A of the preceding defective-hull proof. If |b_n|→∞ and h is a real exponential-polynomial, use Theorem D of the regularized-path proof. The new content here is the unbounded-tilt case with h∈LP* not a real exponential-polynomial. The proof uses a compact regularized symbol family and an endpoint real-rootedness theorem, but must handle finite-symbol limiting outputs with inherited real multiple roots. Those roots cannot be discarded by simple-real Rouché; §6 gives a local count comparison that explicitly handles them.

## 2. Analytic calculus and compact symbol class

Write h=p g where p is a real monic polynomial consisting of all nonreal pairs (degree k≥2, no real roots), g∈LP with Gaussian coefficient γ≥0. Thus h and g are not real exponential-polynomial. The canonical representation of h gives type ≤γ+ε for every ε>0; sharp uniform hull bounds |h_n(z)|≤C_ε exp((γ+ε)|z|²) follow from §2 of the defective-hull manuscript (compare the positive log-derivative mass at a fixed point above the strip; escaping reciprocal-square mass equals twice the Gaussian increment).

For real LP Q with Gaussian coefficient α_Q and all real roots λ, set
    S_Y(Q)=-(1/Y) Im[Q'/Q(iY)]=2α_Q+sum_λ (Y²+λ²)^(-1), Y>0.
Normalize |Q(iY)|=1, Re Q'/Q(iY)=0 by a real scalar and exponential. As proved in the regularized-path manuscript, K(Y,s) of normalized symbols with S_Y≤s is compact and
    |Q(w)|≤exp(sY|w-iY|+(s/2)|w-iY|²).                       (1)
The Gaussian coefficient is ≤s/2. When γ>0 assume s<1/(2γ), and leave strict slack s<s'<1/(2γ); when γ=0 any finite s,s' work. For a finite-type symbol of type A and input of type H with 4AH<1, the differential series converges absolutely locally uniformly (sharp Cauchy radii and Stirling bound C sqrt(j)(2 sqrt(AH'))^j with H'>H arbitrarily close). This holds uniformly on the compact families with slack, and passes to limits and derivatives. It applies symmetrically to the dual identity Q(t+D_z)v(z)=v(z+D_t)Q(t).

We record also the composition property for LP symbols Q_1,Q_2 when (α_1+α_2)γ<1/4. The absolute Maclaurin series at radius r of each has growth ≤C exp((α_i+ε)r²), by Cauchy at (1+δ)r with slack. The coefficient convolution of the two absolute series therefore has type arbitrarily close to α_1+α_2. The same sharp mixed-series estimate shows absolute convergence of sum_(j,l) |a_j b_l v^(j+l)(z)| locally uniformly (group by j+l and use the absolute coefficient bound). Thus Q_1(D)Q_2(D)v=(Q_1 Q_2)(D)v, including real translations. All compositions below meet this subcritical condition.

For nonexponential-polynomial LP* v with Gaussian coefficient γ_v, any LP symbol Q with α_Q γ_v<1/4 gives a nonzero LP* output which is still not real exponential-polynomial. To see this, split the Gaussian of Q first. For B_a=exp(-aD²), a<1/(4γ_v) (no upper bound if γ_v=0), write v=exp(-γ_v z²)v_0, v_0 zero-Gaussian minimal type. The exact Gaussian identity
    B_a v(z)=σ^(-1/2) exp(-γ_v z²/σ) [B_(a/σ)v_0](z/σ),
    σ=1-4γ_v a,
proved by Gaussian integration in the preceding manuscript, shows nonzero LP* output by A12 heat confinement/LP* preservation and injectivity on minimal type. If γ_v>0 it has positive Gaussian coefficient; if γ_v=0 it cannot become an exponential-polynomial because the inverse minimal-type forward heat preserves exponential-polynomials. For the zero-Gaussian remainder H of Q, classical real-factor preservation and canonical truncations give LP* (factor out uniformly finitely many nonreal roots, allowing escape, and use LP closure, as in A12). If H has finitely many zeros, its finite D-c factors preserve infinitely many real roots by Rolle when present, or preserve the positive Gaussian-polynomial class by the leading derivative degree; translation preserves both. If H has infinitely many zeros, the fixed-symbol [A50 LP* Theorem A](full-lpstar-residue-detection-agent50.md) (f0c53ca1a5bad70fc0b559d00e800e8ed08560ab, A15 independent ACCEPT) gives nonannihilation. If its output were exp(bz)r(z), multiply H by the real LP annihilating polynomial (w-b)^(deg r+1); the combined infinite-zero symbol would annihilate the original nonexponential-polynomial LP* input, contradicting the same theorem. This uses the already proved fixed-symbol result, not the new compact-family result.

For real LP input, the outputs are LP by the same reasoning. Infinite-zero symbol gives simple real roots for nonzero LP output by classical Cardon-de Gaston (Gaussian product <1/4). A positive Gaussian in the symbol likewise gives simplicity by applying that heat factor last: the remaining zero-Gaussian operator does not increase the input quadratic type (use the mixed-series bound with arbitrarily small symbol type and arbitrarily small increase in the |z|² coefficient), so the remaining heat interval is subcritical. At a positive heat time, reverse heat Hermite scaling would force earlier nonreal roots near a multiple real root, contradicting LP preservation. Finite real factors preserve simplicity of a nonzero LP function with roots or a positive Gaussian; at old roots they reduce multiplicity, at new roots the log-derivative derivative is strictly negative. A pure real exponential, when nonannihilated, is zero-free. These observations apply also to dual outputs with the roles of the symbol and function interchanged.

## 3. Uniform compact-family residue theorem, including Gaussian mass

**Lemma R.** Fix h=p g∈LP* not real exponential-polynomial, p the monic polynomial of its nonreal roots, g∈LP as above. For K(Y,s) with sγ<1/2, all Q(D)h are nonzero and have their nonreal roots in one compact disk. Outside a common (possibly enlarged) compact disk, any multiple real root x can occur only for a finite-symbol limit
    Q(w)=C exp(bw) prod_(j=1)^m (w-c_j), c_j real,
and is inherited at r=x+b, a real root of h of multiplicity m+ord_x(Q(D)h). In particular all nonreal and multiple-real defects are uniformly compact unless finite-symbol inherited real multiplicities are present. For finite Q normalized at iY,
    b=sum_(j=1)^m c_j/(Y²+c_j²),   |b|≤sqrt(s m).             (2)

The crucial new transport estimate retains the original canonical compensator and cancels the apparent O(|x|) displacement of each far root. The other new ingredient is grouping central residues by a contour rather than separately bounding them when denominator poles coalesce.

### 3.1 Approximation and adjacent quotients

Use canonical real exponential-polynomial approximants g_N=exp(b_N z)r_N(z) of g, with r_N real-rooted polynomial of degree d_N→∞. For γ>0 use the spread symmetric Gaussian approximants from the fixed-symbol A50 proof §3:
    prod_(ell=1)^N (1-z²/R_(N,ell)^2)^M_(N,ell),
    R_(N,ell)=2^ell R_N, R_N≥N→∞, M_(N,ell)=floor(γ R_(N,ell)^2/N).
Together with ordinary finite canonical truncations of the real roots these satisfy, uniformly in N,
    n_N(CX)=o(X²) for every fixed C, sum_(r≠0) r^(-2)≤S,
    |g_N(z)|≤C_B exp(B|z|²) for every B>γ,
    b_N=o(sqrt(d_N)).
Here n_N counts indexed roots in |r|≤CX. The artificial-root count is at most 8γ C² X²/(3N), and finitely many earlier approximants have fixed degree; canonical original roots give uniform o(X²) by reciprocal-square summability. Symmetric artificial roots contribute zero to b_N; for the original reciprocal sum remove a fixed finite head and use Cauchy-Schwarz, then let its tail mass decrease to zero. The same estimates hold after multiplication by any fixed z^a.

Approximate each Q∈K(Y,s) by real LP Q' with zero Gaussian and infinitely many zeros, normalized at iY and mass ≤s'. Retain finite canonical heads, approximate its Gaussian by (1-α_Q w²/M)^M (mass contribution ≤2α_Q), and multiply by a zero-Gaussian infinite-real-root tail whose reciprocal-square mass tends to zero and whose roots tend uniformly to infinity. Normalization is continuous, so choose approximants with the stated slack. The entire approximating symbol family satisfies (1) with s'. Differential outputs on g_N converge locally uniformly along N→∞ and Q'→Q by §2, uniformly over the compact family when g_N alone varies.

For fixed j set F_j=Q'(D)(z^j g_N) temporarily. It is exp(b_N z) times a real polynomial of exact degree d_N+j-ell_N, with ell_N=ord_(b_N) Q'. Indeed ell_N≤s'(Y²+b_N²)=o(d_N), from the mass bound at iY. Leading adjacent ratio is (d_N+j+1)/(d_N+j+1-ell_N)≥1. All F_j are nonzero simple-real by Cardon-de Gaston. The dual at real x is
    G_j(t)=(z^j g_N)(x+D_t)Q'(t)=Q'(t+D_z)(z^j g_N)(x).
It is a real translation and d_N+j real first-order factors of Q', hence nonzero zero-Gaussian LP with infinitely many roots. Each real factor gives a simple new root wherever the input is nonzero, and lowers any inherited multiplicity. A multiple root at t=0 would have to inherit multiplicity ≥d_N+j+2 from Q' at b_N, impossible. Since F_(j+1)(x)=xF_j(x)+G_j'(0), adjacent F_j,F_(j+1) have no common root. Each real pencil F_(j+1)-cF_j is LP by the real-rooted input (z-c)z^j g_N. Thus their adjacent quotient is a real rational Pick function: it cannot take real values off the real axis, and its positive leading ratio fixes the upper-half-plane orientation. Its simple pole weights, written with denominators x_s-z, are positive.

### 3.2 Sharpened far canonical-factor slope transport

We prove for each fixed a≥0, K<∞ that for all large |x|=X, all large N, and every approximant Q' as above,
    |L_U(i)+x|>K,   U(t)=(z^a g_N)(x+D_t)Q'(t),  L=U'/U.    (3)
Suppose otherwise. Split the real roots r of z^a g_N into near |r|≤16X and far |r|>16X. We reverse the far factors while retaining their exact canonical translation. For any far r≠0 the operator, up to scalar, is
    V=(1+D/(x-r)) exp(D/r) W.
Here W is a zero-Gaussian LP function with infinitely many real roots, obtained by the other factors and translations. At t with v=Im t≥1, put s_0=t+1/r, L=L_W(s_0), a_r=x-r, d=1/(a_r+L), Y_0=-Im L>0. Then
    L_V(t)=L+d L_W'(s_0),   |d L_W'(s_0)|≤1/v
because |L_W'|≤Y_0/v and |a_r+L|≥Y_0. If |L_V(t)+x|≤K_0, then |L+x|≤K_0+1, so for |r|≥2(K_0+1), |r|≥8,
    |a_r+L|=|-r+(L+x)|≥|r|/2,
    |d|≤2/|r|≤1/4,
    |1/r+d|=|x+L|/(|r| |a_r+L|)≤2(K_0+1)/r²,             (4)
    0≤Im d=Y_0/|a_r+L|²≤4(K_0+1)/r².
This is the cancellation: the displacement 1/r+d is controlled by |x+L|, NOT |x|. The segment s_0+u d has imaginary part ≥v and each real-root distance at least (1-|d|)|s_0-λ|. The canonical derivative formula bounds |L_W''(s_0+u d)|≤5Y_0 for 0≤u≤1. Hence Taylor's integral remainder at t'=s_0+d gives
    |L_W(t')+x|≤K_0+16(K_0+1)/r²,
    |t'-t|≤2(K_0+1)/r²,   Im t'≥Im t.                     (5)
All constants are independent of X. Reversing the far factors from t=i, their bounded sum of 1/r² gives K_max+1≤(K+1)exp(16S), total complex displacement O(1), and 1≤Im t'≤H_0 fixed. For sufficiently large X each far r meets the size requirements throughout. No assumption that the far reciprocal-square mass tends to zero is needed (it may include the Gaussian mass).

After reversal only the near factors remain. Their canonical real exponent is the fixed original linear exponent plus sum of near 1/r. Its absolute value is o(X) by Cauchy-Schwarz, n_N(16X)=o(X²), and the bounded reciprocal-square mass; zeros at 0 contribute ordinary factors, not compensators. Absorb this translation into the evaluation point. The near-only W arises from Q' by n_X=o(X²) real D-c factors, evaluated at t=u+iv with u=o(X), 1≤v≤H_0, |L_W(t)+x|≤K_max. We next show L_W(t)=o(X), contradiction.

### 3.3 Near slope from regularized mass and sublinear evaluation point

For one real factor on an infinite-real-root zero-Gaussian LP function V, (D-c)V/V=L_V-c maps the upper half-plane into the open lower one. Its holomorphic logarithm has bounded argument in (-π,0). The Poisson representation of this argument, differentiated, gives
    L_((D-c)V)(t)-L_V(t)=integral_R ξ(a)/(a-t)² da, -1≤ξ≤0,
with distributional dξ=dN_V-dN_((D-c)V), where N counts indexed real roots. At a pole of L_V-c the argument jumps from -π to 0; at its simple real zero it jumps from 0 to -π. This is the same bounded-harmonic-argument computation in the accepted fixed-symbol proof §4.1. After n_X factors the sum Xi satisfies -n_X≤Xi≤0 and dXi=dN_Q'-dN_W.

Along any hypothetical counterexample sequence choose a radius R_X such that
    R_X=o(X), |u|+sqrt(n_X)+1=o(R_X), n_X/R_X=o(X).
For example take sqrt(X max(1,|u|,sqrt(n_X))) and choose R in [R_X,2R_X] so the endpoints of I=[u-R,u+R] avoid the two discrete root sets. Integrating by parts on I and bounding tails using |a-t|≥|a-u| gives
    L_W(t)=L_Q'(t)-sum_(λ in Q'∩I)1/(t-λ)
                  +sum_(ν in W∩I)1/(t-ν)+O(n_X/R).
Here L_Q' denotes the logarithmic derivative of the symbol Q', not its ordinary derivative. The initial local count is at most s'(Y²+(|u|+R)²)=o(X²) by its regularized mass. The W local count is at most that count +2n_X from the jumps of Xi. As -Im L_W(t)≤K_max, Cauchy-Schwarz gives the W local sum o(X).

For the remaining Q' background use the reference at iY rather than an absolute reciprocal sum:
    L_Q'(t)-sum_(λ in I)1/(t-λ)
      =L_Q'(iY)-sum_(λ in I)1/(iY-λ)
          +sum_(λ not in I)[1/(t-λ)-1/(iY-λ)].
The first term has modulus ≤Ys'. The local sum is ≤sqrt(N_Q'(I) s')=o(X). Outside I, |λ|≥R-|u|≥R/2 eventually, |t-λ|≥|λ|/2, so the reciprocal difference is bounded by C|t-iY|/(Y²+λ²). Summing gives o(X) since |t-iY|=o(X) and S_Y≤s'. This proves the near bound, contradicting |L_W+x|≤K_max. Thus (3) holds uniformly for the compact variable-symbol family, even when both input and limit symbol have Gaussian mass (subcritical for convergence). The far cancellation (4) is what permits a sublinear rather than merely O(X) near evaluation point.

### 3.4 Far residue sign and central contour grouping

Use the Jensen-polynomial argument of the accepted A50 proof §5. We include the algebra needed for uniformity. At a real root x of F_(k-1), adjacent coprimality gives F_k(x)≠0. For U(t)=g_N(x+D_t)Q'(t), the real LP function exp(xt)U(t) has jth derivative at 0 equal F_j(x). Its degree-k Jensen polynomial divided by F_k(x) is real-rooted, constant coefficient 1, linear coefficient 0. Write it as prod(1-u_l w), u_l real. Then
    B_0=sum u_l²=-k(k-1)F_(k-2)(x)/F_k(x)≥0,
    |F_j(x)/F_k(x)|≤B_0^((k-j)/2), j≤k-2.
If B_0>0, the dual U_*=(z^(k-2)g_N)(x+D)Q' has L_U*(0)=-x and -L_U*'(0)=-F_k(x)/F_(k-2)(x)>0. Its canonical log derivative obeys
    |L_U*(i)-L_U*(0)|≤sum λ^(-2)=-L_U*'(0).
By (3) this latter quantity tends uniformly to infinity for large |x|, so B_0→0 there (the zero case is immediate). If p(z)=z^k+sum_(j<k)a_j z^j and F_p=Q'(D)(p g_N), then for all far denominator roots
    F_p(x)/F_k(x)=1+sum_(j≤k-2)a_j F_j(x)/F_k(x) ≥1/2.       (6)
The quotient R=F_p/F_(k-1) of polynomial factors is exactly
    R(z)=α_N z+β_N+sum_s ν_s/(x_s-z), α_N≥1,
where x_s are simple real denominator roots, including canceled positions with zero weight. By (6) and positive adjacent weights, all weights with |x_s|>R_0 are positive for one uniform R_0.

Unlike the fixed-symbol setting, limiting Q may be finite and denominator roots may coalesce. We do NOT bound each central negative residue separately. By §2, each limiting denominator Q(D)(z^(k-1)g) is nonzero LP, even for finite Q. For each Q∈K(Y,s') choose R_1>R_0 with its denominator nonzero on |w|=R_1. Compactness, uniform local convergence of the operators on g_N, and continuity in Q provide finitely many such contours, with a uniform bound |R(w)|≤C for the corresponding approximants on their chosen circles, for sufficiently large N. Define the central sum
    C_R(z)=sum_(|x_s|<R_1) ν_s/(x_s-z)
          =-(1/(2π i)) integral_(|w|=R_1) R(w)/(w-z) dw
for |z|>R_1. (The residue of R at x_s is -ν_s.) The contour gives
    |C_R(z)|≤C R_1/(|z|-R_1),  |C_R'(z)|≤C R_1/(|z|-R_1)².
By real symmetry C_R is real on the far real axis. For Im z=y>0 and |Re z|≥|z|/2, bound |Im C_R(z)|/y by integrating C_R' on the vertical segment from Re z to z. For |Re z|<|z|/2 use y≥sqrt(3)|z|/2 and the first bound. In either case |Im C_R(z)|/y→0 uniformly as |z|→∞. Far weights (outside the selected circle) are all positive, so for a common large radius,
    Im R(z)/Im z ≥1/2  (upper half-plane, |z| large);
    R'(x)≥1/2  (real x far from origin, away from denominator poles).    (7)
These estimates remain valid after taking local limits Q'→Q, g_N→g, at points where the denominator is nonzero. Since the limiting denominator is nonzero LP, (7) excludes all far nonreal numerator roots and far multiple real numerator roots away from denominator zeros. Grouping by the contour handles arbitrarily large individual residues when central poles merge.

It remains to examine far real x where the limiting denominator F_(k-1)(x)=0 (now F_j=Q(D)(z^j g)). The entire dual
    G(t)=(z^(k-1)g)(x+D_t)Q(t)
has G(0)=F_(k-1)(x), G'(0)=F_k(x)-xF_(k-1)(x). If Q is not real exponential-polynomial, this dual is nonzero LP by §2. It is simple-real: if g has infinitely many real roots use Cardon-de Gaston on the dual (subcritical product); if g has finitely many, its Gaussian coefficient is positive (as g is not exponential-polynomial), so first apply its positive backward heat, which is strictly real-simple by §2, then finitely many real factors and translation. These factors are nonannihilating on the nonexponential-polynomial LP output and preserve simplicity. Thus F_k(x)≠0.

If Q is finite-symbol zero-Gaussian, Q(t)=C exp(bt)q(t) with deg q=m, the dual is exp(bt) times a polynomial. Its degree is m-ord_r(z^(k-1)g) if the order at r=x+b is ≤m; otherwise it is identically zero. This follows by the first nonzero Taylor term of (z^(k-1)g)(r+D) acting on q. In the nonzero case the dual has only simple real roots: either Cardon-de Gaston if g has infinitely many roots, or the positive Gaussian heat of g followed by its finite real factors and translation, as just discussed. Finite factors that occur before the nonzero final polynomial do not annihilate. Thus here also F_k(x)≠0 unless that dual is identically zero.

When F_k(x)≠0, approximate x by nearby real denominator roots of the finite approximants (Rouché, all roots real); (6) passes to F_p(x)/F_k(x)≥1/2. So x is not a numerator root. Otherwise Q is finite and r=x+b has ord_r(z^(k-1)g)>m. If r≠0, g has multiplicity l>m there, and so does h=p g because p has no real roots. The highest derivative term of q(D)h gives exact order l-m of F_p at x. This is an inherited root, multiple precisely if l≥m+2. The exceptional possibility r=0 is impossible for sufficiently far x uniformly: (2) follows from the reference normalization and Cauchy-Schwarz, and when r=0 we have x=-b, hence m≥x²/s (if s=0 then b=0). This eventually exceeds ord_0 g+k-1, contradicting dual annihilation. This proves Lemma R completely.

## 4. Universal endpoint for every finite-defect nonexponential-polynomial hull

Let h be as above. Choose a_0>0 such that B_(a_0)h is nonzero with simple real roots, and with 4γ a_0<1 when γ>0. Existence follows from the Gaussian conjugation of §2 and the backward-heat strip contraction: for the minimal-type h_0=h exp(γz²), the finite-polynomial heat root flow gives max v'≤-1/v at a highest upper root, so all roots become real by t≥A²/2 and simple for t>A²/2 by reverse Hermite scaling. Pass to minimal-type canonical approximants; the fixed finite nonreal zeros and uniform minimal-type bounds justify the limit, nonzero by injectivity. If γ>0 the effective time a/(1-4γa) tends to infinity as a approaches critical time; if γ=0 simply take a_0>A²/2.

Fix s>2a_0, with s<1/(2γ) when γ>0. We claim that for all sufficiently large fixed Y, EVERY real LP symbol Q with S_Y(Q)=s has all-real nonzero output Q(D)h. Moreover, if Q is infinite-zero or positive-Gaussian, every real zero is simple; if Q=C exp(bw)q(w), deg q=m finite, any multiple real root is inherited from h at r=x+b with order m+its output multiplicity. The inheritance assertion here holds EVERYWHERE, not just outside the disk of Lemma R.

We give the two-case endpoint argument, refining the regularized-path Gaussian-dual proof.

(i) For a fixed real c, there exists m such that (D-c)^m h is nonzero LP and all its multiple real zeros are inherited from h, with order lowered exactly by m. Full Pólya-Wiman applied to exp(-cz)h gives eventual all-real derivatives; these are nonzero because h is not exponential-polynomial, as in §2. For each finite D-c step, nonreal roots lie in the closed Jensen disks of the old nonreal pairs. A new real multiple root away from inherited roots must be within the real projections of these disks (outside them the log-derivative derivative is strictly negative, by the pair formula in the earlier manuscript). Thus for the first m_0 steps up to a real-rooted output all nonreal and all non-inherited multiple roots stay in a compact interval/rectangle depending only on the finite m_0 and h's initial finite defects, not on the factor constants. Outside it every multiple real root is inherited. Once all-real, subsequent factors create only simple new roots and lower inherited multiplicities exactly. Choose enough extra steps to exhaust all multiplicities of that real-rooted output in the compact interval (finitely many). This proves the assertion for some m. The same property holds for prod_(l=1)^m(D-c_l)h with all c_l sufficiently near c. Indeed finite-factor Jensen localization confines nonreal and non-inherited multiple roots uniformly to a compact disk; limits at c_l→c are all-real with only inherited multiples. At such a multiple limit root r the original h has order m+k, k≥2, so every nearby finite operator of the same degree m already has the fixed real zero of exact order k at r (highest derivative term). Rouché gives exactly k nearby roots, leaving no nonreal or extra multiple root. At simple limit roots Rouché and conjugation suffice. This proves robust finite-factor real-rootedness with only inherited multiples, without requiring bounded real multiplicities of h.

(ii) If a real LP subfactor V of Q produces a real-rooted nonzero output with only inherited multiples (or simple roots), the residual W=Q/V in canonical factorization preserves reality. Composition and nonannihilation are §2. For finite Q, V and W are finite (up to real shifts/scalars), and every multiple after W is inherited by repeated real factors, with total multiplicity lowered by deg Q. For infinite-zero Q, if W has infinitely many zeros then Cardon-de Gaston gives simplicity (subcritical product, using the type bound after V). If V has infinitely many and W finite, the application below either already has simple-real V output or can extract a finite-degree V instead; in our actual choices V always finite zeros or positive Gaussian, so infinite Q implies W infinite. For positive-Gaussian Q, if W has positive Gaussian, apply it last after its zero-Gaussian remainder; it is subcritical because the type after a Gaussian of size α_V is at most γ/(1-4γα_V), and the total Gaussian sum meets 4γα_Q<1. Hence simplicity by positive heat. If V has positive Gaussian and W finite, V output in the choices below is simple, preserved by finite factors. If W infinite with zero Gaussian use Cardon-de Gaston. All intermediate LP outputs stay nonexponential-polynomial by §2. These cases prove the needed refined endpoint property for our subfactors.

Suppose the claimed endpoint fails along Y_j→∞, S_(Y_j)(Q_j)=s. If the indexed root counts are unbounded in some fixed compact interval, nested subdivisions and a subsequence give a real c and arbitrarily many roots in shrinking neighborhoods of c. By (i) select m fixed roots c_(j,l)→c, V_j(w)=prod_(l≤m)(w-c_(j,l)). Its output is nonzero LP with only inherited multiples for late j. This contradicts endpoint failure by (ii).

Otherwise counts are uniformly bounded on every fixed compact. Choose R_j→∞ slowly with N_j(R_j)/Y_j²→0. Then, with α_j Gaussian coefficient,
    2α_j+sum_(|λ|>R_j) λ^(-2) ≥ s-N_j(R_j)/Y_j² >2a_0.
Put β_j=min(α_j,a_0), select finitely many far roots (none if β_j=a_0) so
    a_0≤β_j+(1/2)sum_selected λ^(-2)≤a_0+1/(2R_j²),
and let V_j=exp(-β_j w²) prod_selected E_1(w/λ). It is an LP subfactor of Q_j, with type bound exp((a_0+o(1))|w|²) and local uniform limit exp(-a_0 w²) by the logarithmic series. Normalize V_j at a fixed iY_*=i; normalization scalars converge to a nonzero constant and real slopes to 0. The normalized family lies in K(1,s_*) with 2a_0<s_*<1/(2γ) when γ>0 (arbitrary slack if γ=0), by derivative convergence. Lemma R confines all nonreal and non-inherited multiple real roots of V_j(D)h to a common compact disk, also after undoing the bounded normalizing translations. Its local limit B_(a_0)h is simple-real. Rouché excludes these defects for late j. The only possible multiple real roots are inherited for finite V_j with zero Gaussian; positive-Gaussian V_j gives simple roots globally. Thus (ii) contradicts endpoint failure. This proves the universal endpoint claim. The proof is sequential, so it establishes one sufficiently large Y working for all symbols of mass s, not just each symbol individually.

## 5. A continuous correction of inherited-root translations

Fix Y as in §4 and K=K(Y,s). Let R be the common radius in Lemma R. The only possible boundary issue for a local zero-count transition is a far inherited multiple real root of a finite-symbol limit. We choose a continuous real correction of the normalization translations on K, sufficient to align all finite-symbol inherited roots which can affect the count.

Let m_h(r)=ord_r h for real roots (0 at other real r). Reciprocal-square summability gives m_h(r)=o(r²) along real roots with |r|→∞, and the multiplicities are bounded on every compact interval. Choose X large enough that 3X/4>R, h(X)h(-X)≠0, and the large-degree estimate below holds; also ensure a nonreal root of h lies inside |z|<X. Put
    M=floor(X²/(16(s+1))).
Let K_M⊂K be the finite-symbol zero-Gaussian subclass of degree ≤M, including the constants. It is closed, and its real exponential coefficient b(Q) in the finite-symbol representation is continuous: by (2), |b|≤sqrt(sM); for a convergent sequence Q_j, extract b_j→b and observe that exp(-b_j w)Q_j are bounded-degree real polynomials converging locally to a nonzero polynomial. Uniqueness of the exponential coefficient for such a representation forces convergence to b(Q). Thus the Tietze extension theorem on the compact metric K gives a continuous real function b_*(Q) equal to b(Q) on K_M and bounded in absolute value by sqrt(sM)≤X/4.

Define
    G_Q(z)=[Q(D)h](z-b_*(Q)).
All its nonreal roots lie in |z|<X by Lemma R and |b_*|≤X/4. At a multiple real root x=±X, the unshifted point x-b_*(Q) is outside the Lemma R radius, so Q must be a finite symbol degree m and the root is inherited from r=x-b_*(Q)+b(Q), with m_h(r)≥m+2. If m≤M then r=x and h(±X)≠0 rules it out. If m>M, the same bound applies at ANY |x|≤X:
    |r|≤5X/4+sqrt(sm)≤C_s sqrt(m),
since m>M implies X²<16(s+1)m. For all sufficiently large X, uniformly over m>M and such r, m_h(r)<m+2. Indeed for any ε<1/(2C_s²), the multiplicity is ≤ε r² outside a fixed compact, hence <m/2 there; inside that compact its finite maximum is <m once M large. This is the promised large-degree estimate, independent of the particular Q and valid for arbitrarily large X. Thus no finite symbol of degree >M can have an inherited multiple real root inside the disk after the correction. We have established:
- For every Q∈K, no nonreal or multiple real root of G_Q is on the circle |z|=X.
- For every endpoint symbol S_Y=s, all roots of G_Q are real; any multiple inside |z|<X occurs for finite Q degree m≤M, at a real root r of h itself, with output multiplicity m_h(r)-m. These are the only possible nonsimple endpoint roots, by §4.

The Tietze correction is used only to compare local counts; it corresponds to an additional real spatial translation of the original output and does not change the strict Laguerre hypothesis.

## 6. Local count protection at inherited multiple roots

This is the second essential new ingredient; it works even when the approximating inputs have infinitely many nonreal zeros. Let h_n→h with the sharp uniform type bound. Suppose Q_n∈K have zero Gaussian (as the actual normalized path symbols do), Q_n→Q finite-symbol zero-Gaussian with degree m≤M. Factor
    Q_n(w)=C_n exp(b_n^sym w) V_n(w) T_n(w),
    V_n(w)=prod_(l=1)^m (w-c_(n,l)),
    T_n(w)=prod_(far λ of Q_n) E_1(w/λ).
Rouché matches the m near roots with those of Q, real including multiplicity; all remaining roots escape. By continuity of S_Y, their regularized mass tends to zero, hence their reciprocal-square mass tends to zero as well (all |λ|→∞). All partial canonical products of T_n, including any finite initial segment, converge to 1 locally uniformly, have common small-type bound exp(ε_n |w|²), ε_n→0. The real normalization slope satisfies
    b_n^sym=sum_(near c) c/(Y²+c²)-Re[T_n'/T_n(iY)] → b(Q),
because the far logarithmic derivative there tends to 0 (canonical expansion or derivative convergence). The nonzero real scalar C_n converges to the corresponding nonzero C by evaluation at iY. Thus
    [Q_n(D)h_n](z-b_*(Q_n))
       =C_n [T_n(D) V_n(D) h_n](z+δ_n),  δ_n=b_n^sym-b_*(Q_n)→0.   (8)

Fix a real root r of h of order l≥m+2, and take a sufficiently small complex disk and real interval centered at r. Every intermediate finite limiting factor V_l(D)h (l here as factor index 0..m; distinguish from the order) has an exact real root of order ord_r h minus that index, from the highest derivative term, and no other zero in a sufficiently small common disk. For late n, all corresponding partial V_n factors on h_n have exactly those local total counts by Rouché, all their roots in a much smaller concentric disk. The real root count, including multiplicity, after one real D-c factor is at least the previous local real count minus one: apply Rolle to exp(-cx) times the real entire input between consecutive real roots and reduce each inherited multiplicity by one. Since the total local count drops by exactly one, the local NONREAL count cannot increase. This holds also if there are no real roots before that step (then total count alone suffices). After the m factors, the local nonreal count is at most that of h_n near r, and the total local count is k_r=ord_r h-m.

For the tail T_n, every partial canonical operator on V_n(D)h_n tends uniformly on compact sets to V(D)h, also for derivatives, by the uniform small-type bound and mixed-series estimate; V_n has bounded coefficients and h_n uniform growth. Choose margins a<r<b within the common real interval, away from the limit root, so that all local roots of these partial outputs lie in a much smaller disk and the margins remain zero-free. The logarithmic derivatives at a,b are uniformly bounded. Each further factor (1-D/λ)exp(D/λ) has |1/λ|→0 uniformly among the far roots. Before the factor, let R_real be its local real root count. If R_real≥1, the factor 1-D/λ produces at least R_real-1 real roots between/at those old roots by Rolle. For λ>0, there is one more real root between the rightmost old real root and b: the old logarithmic derivative tends to +∞ to its right, is bounded at b, and is continuous on this root-free open interval, so it takes the large positive value λ. For λ<0 use the leftmost old real root, the limit -∞ to its left, and a. The additional real root is distinct from the interior/inherited ones. The tiny translation by -1/λ keeps all these real roots in the chosen local interval; one can choose the margins strictly inside the Rouché disk, with all roots in a smaller disk uniformly. Thus the canonical factor preserves at least R_real local real roots, while its total local count remains k_r. If R_real=0 the same inequality is automatic. This proves that the local nonreal count cannot increase through ANY partial product, regardless of the total nonreal count of h_n elsewhere. Infinite-product local convergence and Rouché pass the inequality to T_n(D)V_n(D)h_n (real roots cannot turn into nonreal roots in a limit with fixed total local count). The final δ_n→0 translation in (8) preserves these cluster counts, because there is a zero-free margin around the cluster for late n.

Consequently any nonreal zeros of the corrected endpoint approximants near an inherited multiple root r are no more numerous (with multiplicity) than the nonreal zeros of h_n near that SAME real root r. We do not assume h_n has a multiple real root at r or even that its local cluster was real-rooted. The exact local count loss for finite factors plus the extra exterior real root for each tiny canonical tail factor is what allows an arbitrary input sequence.

## 7. Complete the tilted-hull contradiction

Assume |b_n|→∞ and the strict OP3.3 antecedent holds for f. Use the regularized symbol path of the preceding manuscript §2:
    R_(n,t)(w)=P(t+(t/b_n)w),  t≥0,
normalize at iY to Q_(n,t). The mass S_Y is continuous through real zeros of P, starts at 0, and tends to infinity for fixed n as t→∞ since each indexed P root contributes a term tending to 1/(b_n²+Y²)>0. Stop at the first positive t_n with S_Y=s. The whole path lies in K and has zero Gaussian. The exact conjugation and real translation show that, for 0<t≤t_n, the corrected real entire functions
    G_n(t,z)=[Q_(n,t)(D) h_n](z-b_*(Q_(n,t)))
are nonzero with only simple real zeros. For each n this is a continuous path in the compact-open topology. At t=0, Q is the constant sign of P(0), b_*=0, so G_n(0,z)=±h_n(z).

For any parameter sequence along the paths, compactness gives a subsequential symbol limit Q∈K, and sharp uniform mixed-series convergence gives G_n(t,.)→G_Q locally uniformly along that subsequence. By §5, no limit has a nonreal or multiple real root on |z|=X. Therefore for all sufficiently late n no nonreal root of G_n(t,.) lies on this circle anywhere along its path: otherwise a convergent parameter/symbol/root subsequence gives a limit root on the circle, necessarily simple real, and conjugation-invariant Rouché would force the offending nearby root real. On t>0 the real roots are simple by assumption, so the finite nonreal count inside the circle is locally constant and hence constant on (0,t_n]. The argument is the local transition lemma of the preceding manuscript: isolate interior nonreal roots in off-real disks, real simple roots in conjugation-invariant disks, including any real boundary roots; only real roots can cross the boundary.

At t=0, the nonreal roots of h_n inside the circle persist at sufficiently small positive t for each fixed n, by continuity and Rouché on disjoint off-real disks. Thus the constant nonreal count on t>0 is at least that of h_n in the disk. In particular the genuine nonreal roots near some fixed nonreal root of h inside the disk contribute positively for all late n.

Pass to a subsequence of endpoint symbols Q_(n,t_n)→Q with S_Y(Q)=s. The corrected limiting output G_Q is nonzero all-real by §4. If all its roots in the closed disk are simple, the endpoint approximants have no nonreal roots there for late n, contradicting the starting positive count. Otherwise §5 shows Q is finite zero-Gaussian degree m≤M and every multiple real root inside the disk is an inherited root r of h itself, of output order ord_r h-m. There are finitely many such r; choose disjoint small disks around them lying strictly inside |z|<X, disjoint also from a disk around a genuine nonreal root of h. The nonreal endpoint roots inside |z|<X can occur only near these inherited roots, by local uniform convergence and Rouché at all other (simple-real) limiting roots including any boundary roots. The local protection lemma §6 applies to each inherited cluster: its endpoint nonreal count is at most the initial nonreal count of h_n in its own disk. Hence total nonreal count at the endpoint is at most the initial count in the union of inherited-real disks. But the initial h_n also has at least one nonreal root outside those disks and inside |z|<X, near the genuine nonreal root of h. This is a strict decrease, contradicting the constant count on the positive path.

The contradiction proves Theorem F. This proof includes arbitrary unbounded real multiplicities of h and arbitrary Gaussian coefficient; the subcritical mass threshold handles positive Gaussian without requiring a finite-defect inverse-heat transform of h. The original f can have infinitely many nonreal zeros and h_n need not be LP*. The argument does not require boundedness of the original translations or a global finite-defect endpoint for f.

## 8. Scope and verification

Dependencies: A50 full LP* fixed-symbol theorem exact f0c53ca1a5bad70fc0b559d00e800e8ed08560ab (A15 independent ACCEPT); A12 uniform heat confinement exact 7dbb6c8879d72180abe69a747248652d2974b63c; preceding A50 hull and regularized-path proofs exact blobs above; classical full Pólya-Wiman, Cardon-de Gaston strict real-root preservation, Tietze extension, Rouché. The new results here are the **canonical compensator transport cancellation (4)**, near slope estimate for compact symbols with possible Gaussian mass, **contour-grouped central residue bound**, refined universal endpoint, continuous finite-degree shift correction, and inherited-cluster comparison. Neither prior compact family with a fixed symbol nor the previous Gaussian-dual family proves this general theorem.

[CompactResidue50.lean](CompactResidue50.lean), raw blob d46eae2e2736a011c2776ccad9514653ab1f5abf, nine strict scalar checks of cancellation, denominator bounds, reference mass, shift radius, degree inequality and local nonreal counts. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0; only standard printed axioms. The analytic arguments remain prose and require independent reconstruction.

The entire finite-defect normalized tilted-hull branch is now covered at author level for arbitrary admissible infinite-zero symbols. **Not a complete solution of OP3.3.** Remaining: f with no defective finite-defect tilted hull, including dense recurring nonreal patterns whose every defective hull still has infinitely many nonreal zeros, or cases with unbounded local reciprocal-square mass near all nonreal pairs. The local tail count lemma may be useful there; it does not by itself give a global no-escape statement for infinite nonreal defects. No original count change; independent review and external priority pending.
