# Arbitrary infinite-zero LP symbols detect the whole LP* class: uniform compact residue confinement

Agent 50, 2026-12-12. **New author-level theorem.** Completes the finite-nonreal-zero input branch of Csordas–Escassut OP 3.3 without a bounded local zero-density, bounded-gap, positive-curvature, Gaussian-dual, or absolutely summable reciprocal-symbol hypothesis. It does NOT resolve the full S(A) source question with infinitely many nonreal input zeros. Independent review requested; no original-problem count change.

The proof adapts the zero-shift slope transport of A46 (Bränden–Chasse property (ii), exact Part II blob 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830) and the A14 Jensen/residue method, replacing their strictly positive curvature by classical real-LP facts. The decisive new ingredients are uniformity in dilation, a nonannihilation lemma, a finite dual multiplicity argument in place of strict tilt orientation, and the connection to the already accepted Critic eventual-reality endpoint. The prior unrestricted Gaussian-dual and absolutely summable reciprocal results of A12 are subsumed on LP*.

## 1. Statements

LP denotes nonzero real Laguerre–Pólya entire functions, with canonical products
    g(z)=C z^j exp(-gamma z²+bz) prod_r E_1(z/r), E_1(w)=(1-w)e^w,
where gamma>=0, real nonzero roots r counted with multiplicity, sum r^(-2)<infinity. LP* is the class of real polynomial multiples of LP. Let P be any zero-Gaussian real LP symbol with infinitely many zeros, and P_mu(t)=P(mu t). This includes every source symbol of order <2 with infinitely many zeros; in fact zero Gaussian implies minimal quadratic type even at order 2. Let J be any compact positive parameter interval, E any compact family of real monic polynomials of fixed degree k, and g in LP.

**Theorem A (no escape).** If g is not a real exponential times a polynomial, every output
    F_(p,mu)(z)=P_mu(D)(p(z)g(z)), p in E, mu in J,
is nonzero, and all its nonreal or multiple zeros lie in a common compact disc. The joint defect
    N_nonreal(F)+sum_(x real zero)(ord_x F-1)
is uniformly bounded over E and J. Nonreal counts include multiplicity. There is no lower logarithmic-curvature bound on P. For real-exponential-polynomial g, a uniform nonreal confinement statement for fixed p holds locally about every mu with nonzero output, even at a degree drop (section 8).

**Theorem B (LP* detection, exact classification on this input subclass).** Let P be nonzero real LP, of order strictly less than 2. On the input subclass LP* of S(A), with arbitrary strip bound A, the implication
    L[P(mu D)f](x)>0 for every real x and every nonzero real mu
       implies f in LP
holds exactly when P(0) is nonzero and P has infinitely many zeros. In that case, every f in LP* outside LP encounters either a zero output or a multiple real output zero for some positive mu. The converse necessary conditions are the finite-zero and origin-zero counterexamples in the present dossier (both counterexamples already lie in LP*). The sufficiency remains true for zero-Gaussian P of minimal quadratic type with infinitely many zeros, provided the same differential-series domain is used. It is not asserted for arbitrary positive-Gaussian symbols or beyond LP*.

The source is Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP 3.3 p.336, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf . The exact source class is larger than LP*: real canonical products with Gaussian factor and zeros in a bounded horizontal strip, not necessarily only finitely many nonreal roots. The original source includes both signs of mu; our positive-mu obstruction suffices. Primary indexed page text and Cardon–de Gaston theorem text were accessible; PDF screenshot endpoint failed. Scoped search did not find the matching arbitrary-genus-one LP* no-escape theorem. This is not exhaustive external priority clearance.

## 2. Analytic calculus and a nonannihilation lemma

If H is real LP with zero Gaussian, splitting a fixed finite head of its canonical product from an arbitrarily small reciprocal-square tail gives |H(z)|<=C_e exp(e |z|²) for every e>0. Here the elementary estimate |E_1(w)|<=exp(|w|²/2) follows from log(1-2 Re w+|w|²)<=-2 Re w+|w|². An arbitrary LP or LP* function with finite Gaussian coefficient has finite quadratic type, bounded by C_B exp(B|z|²) for B larger than its Gaussian coefficient. Uniform versions follow by controlling the same finite head and the same tail mass.

For a minimal-type symbol H and a finite-type function v, define H(D)v by its ordinary Maclaurin differential series. Cauchy estimates on radii sqrt(n/(4e)) and sqrt(n/(4B)), the bound |z+w|²<=2|z|²+2|w|², and n!<=n^n bound the mixed derivative summand
    |H^(n)(t) v^(n)(z)|/n!
by C exp(2e |t|²+2B|z|²)(4e_machine sqrt(e B))^n for n>=1, where e_machine=exp(1) (not the small parameter e). Take e sufficiently small. Hence the mixed series converges locally uniformly absolutely,
    H(t+D_z)v(z)=v(z+D_t)H(t),
also uniformly for families with the indicated uniform bounds. Its derivatives converge locally uniformly, and local convergence of the two inputs under uniform bounds passes through the mixed series. Fixed polynomial factors and real exponential translations commute with these series. For example, differentiating finitely many times or translating the symbol is justified by the same Cauchy estimate, and multiplying the symbol by a fixed exponential corresponds to translating the output by its real exponent by absolute Cauchy-series summation. The same estimates allow minimal type to be preserved when both inputs have minimal type, or when a finite-type symbol acts on a minimal-type input. These facts also apply to all families P_mu on compact J. Standard real-LP preservation for such pairs is classical (Levin, Distribution of Zeros of Entire Functions; Cardon–de Gaston 2005, Lemma 2). It includes possible zero outputs. Cardon–de Gaston, JMAA (2005), DOI 10.1016/j.jmaa.2004.07.032, Theorem 1 (also the source's Theorem 3.1), gives simple real zeros for nonzero LP outputs when the LP symbol has infinitely many zeros and the product of Gaussian coefficients is <1/4.

We will need a separate nonzero assertion; infinite zeros of the symbol alone cannot imply it (an exponential can be annihilated).

**Lemma 1.** If H is nonzero real LP of zero Gaussian coefficient and v is LP but not an exponential times a polynomial, H(D)v is not identically zero.

Proof. If H has finitely many zeros, it is a real exponential times a real-rooted polynomial. A product of real factors D-c cannot annihilate a function with infinitely many real zeros: if an intermediate has infinitely many zeros, Rolle applied to exp(-cz) times it gives infinitely many zeros of its next factor and rules out identically zero (a pure exponential has none). A positive-Gaussian times polynomial cannot be annihilated by any nonzero constant-coefficient polynomial operator: if gamma>0 each differentiation of exp(-gamma z²+bz) times a polynomial raises its polynomial degree by one with nonzero leading multiplier -2gamma, so the top derivative cannot cancel. Translation is invertible. This proves the finite case.

Otherwise factor H into its finite head, a real exponential, and the tail T_N=prod_(r omitted) E_1(z/r), whose reciprocal-square mass tends to zero. Zeros at the origin are included in every head. Then U_N=T_N(D)v is nonzero for all sufficiently large N since U_N->v locally uniformly by the uniform small-type estimate and dominated mixed-series convergence. U_N is LP by preservation. If H(D)v were zero, the finite polynomial head would annihilate every such U_N. The preceding finite-factor argument shows U_N has finitely many real zeros and no positive Gaussian, so U_N=exp(b_N z) p_N(z) with p_N a nonzero real-rooted polynomial. The exponent b_N must be a zero of H in the head, and deg p_N<m_H(b_N), where m_H is the multiplicity of the indexed root: conjugate the polynomial operator by exp(b_N z), and use the lowest nonzero derivative term to determine its degree and nonvanishing. The multiplicity bound is for the full symbol, hence also for the head.

At i the convergence U_N->v gives |U_N'/U_N(i)|<=B and -Im(U_N'/U_N(i))<=C uniformly, since v(i)≠0. Writing the logarithmic derivative of U_N as b_N+sum_(r in p_N) 1/(i-r) and applying Cauchy–Schwarz gives
    |b_N| <= B+sqrt(C deg p_N).
But m_H(b)=o(b²) along its zeros tending to infinity, by reciprocal-square summability. Thus b_N is bounded; otherwise after division by |b_N| the preceding estimate contradicts the little-o multiplicity. Only finitely many symbol zeros lie in a bounded interval, so take a subsequence b_N=b_* with uniformly bounded polynomial degree. Local uniform limits of bounded-degree polynomials are of the same degree bound. Then v=exp(b_*z) p, contradiction. This proves Lemma 1, without a lower curvature estimate or an infinite-zero hypothesis on H.

## 3. Real-core approximants and uniform finite degrees

Assume g not exponential-polynomial. Use g_N=exp(b_N z) r_N(z) from canonical finite truncations of g, with r_N a real-rooted polynomial (constant factors allowed), and b_N=b+sum_(original nonzero roots retained) 1/r. Approximate exp(-gamma z²), if gamma>0, by
    prod_(ell=1)^N (1-z²/R_(N,ell)^2)^M_(N,ell),
    R_(N,ell)=2^ell R_N, M_(N,ell)=floor(gamma R_(N,ell)^2/N),
with R_N>=N tending to infinity. Its total inverse-square root mass is <=2gamma, its modulus bounded by exp(gamma |z|²), and its log expansion on every fixed disc converges to -gamma z² since the total second-order rounding error tends to zero and the higher terms vanish. Its artificial root count in |z|<=CX is at most (8 gamma C²/(3N))X² by the geometric series. Splitting N at any fixed large threshold proves the uniform o(X²) count: the finitely many earlier approximants have fixed finite degrees. The original canonical sequence has the same o(X²) count and bounded inverse-square mass. Thus all g_N satisfy, uniformly in N,
    n_N(CX)=o(X²) for every fixed C,
    sum_(nonzero roots) r^(-2)<=S,
    |g_N(z)|<=C_B exp(B|z|²) for any B>gamma,
    g_N -> g locally uniformly.
Adding any fixed number of roots at zero preserves these bounds. n_N=deg r_N tends to infinity, and b_N=o(sqrt(n_N)) by removing a fixed finite head before applying Cauchy–Schwarz to the reciprocal sum; artificial symmetric pairs do not contribute to b_N.

Uniformly for mu in J=[mu_min,mu_max] subset (0,infinity), the scaled roots of P_mu satisfy n_(P_mu)(CX)=o(X²) and uniform reciprocal-square tail bounds, since they are lambda/mu for the fixed roots lambda of P. The real canonical exponent of P_mu is mu times that of P. Its multiplicity at b_N obeys
    ell_(N,mu)=ord_(b_N) P_mu=o(n_N)
uniformly in mu: on bounded mu b_N the multiplicities are bounded, while at infinity m_P(mu b_N)=o(|mu b_N|²) and b_N²=o(n_N). The same argument includes any fixed zeros of P at zero.

For every fixed j>=0 put
    F_(j,N,mu)=P_mu(D)(z^j g_N(z))=exp(b_N z) A_(j,N,mu)(z).
For large N the polynomial factor has exact degree n_N+j-ell_(N,mu)>=1, from the first nonzero Taylor term of P_mu at b_N. The leading coefficient is the leading coefficient of r_N times P_mu^(ell)(b_N)/ell! times (n_N+j) falling ell. Thus for adjacent degrees the leading ratio is
    alpha_(j,N,mu)=(n_N+j+1)/(n_N+j+1-ell_(N,mu))>=1.
The F_(j,N,mu) are nonzero and simple-real by the Cardon–de Gaston theorem (P_mu infinite-zero). Uniform mixed-series convergence gives F_(j,N,mu)->F_(j,mu)=P_mu(D)(z^j g) locally uniformly in z, uniformly over J, including all fixed derivatives. Lemma 1 makes each limit nonzero, and Cardon–de Gaston makes each simple-real.

We need adjacent coprimality. For finite N define
    G_(j,N,mu)(x,t)=(z^j g_N)(x+D_t)P_mu(t)=P_mu(t+D_z)(z^j g_N)(x).
At real x this dual is a nonzero real zero-Gaussian LP function with infinitely many real zeros: it is a real translation of P_mu followed by n_N+j real linear factors (up to nonzero scalar). Each such factor D-c preserves infinitely many real zeros by Rolle, and every new root where the input is nonzero is simple since the input logarithmic derivative has strictly negative derivative (the reciprocal-square sum is nonempty). At an inherited root of multiplicity m it has multiplicity m-1. Thus a multiple root of the dual at t=0 would have to be inherited from the translated initial symbol with multiplicity >=n_N+j+2, contradicting ell_(N,mu)=o(n_N). Since
    F_(j+1,N,mu)(x)=x F_(j,N,mu)(x)+partial_t G_(j,N,mu)(x,0),
the adjacent outputs have no common real root. All their roots are real, so they are coprime. This proof does not need a strict complex-tilt orientation or a global curvature lower bound.

For the entire limits adjacent coprimality also holds. If g has infinitely many roots, the dual (z^j g)(x+D)P_mu is nonzero: remove its Gaussian first using backward heat on P_mu (injective on minimal-type entire functions by the Gaussian integral inverse; the image remains LP minimal type and cannot be exponential-polynomial because the inverse heat preserves that class), then apply Lemma 1 to the remaining real zero-Gaussian LP symbol and real shift. The full symbol w->(x+w)^j g(x+w) has infinitely many zeros, so Cardon–de Gaston makes the nonzero dual simple. If g has finitely many roots, gamma>0 by our assumption, and the dual is a real translation of the backward heat image of P_mu followed by finitely many real factors. Backward heat of positive time on a nonzero zero-Gaussian LP function is nonzero LP with only simple real zeros (see Critic manuscript section 3; its Gaussian-integral proof applies to minimal quadratic type since one may choose the growth constant arbitrarily small). For clarity, if a multiple zero existed at time t>0, forward heat by h<t and rescaling z=x+sqrt(h)w would give the nonreal-rooted limiting monic polynomial exp(D²)w^m, m>=2, whose first two lower coefficients are 0 and m(m-1)>0. This contradicts real-root preservation at t-h by Rouché. The Gaussian integral identity and inverse follow from absolute Gaussian integration for arbitrarily small quadratic type, or the absolute mixed-series Cauchy estimate. The backward heat image is not exponential-polynomial by the inverse, so it has infinitely many real zeros; subsequent linear factors preserve infinity and simplicity. This proves dual simplicity and nonvanishing in the finite-root Gaussian case too. The displayed adjacent identity now implies no common real root for the limits.

## 4. Uniform slope exclusion without positive curvature

We prove, for each fixed integer a>=0 and K<infinity, existence of R_K such that
    |L_Q(i)+x|>K for |x|>R_K,
    Q(t)=((z^a g_N)(x+D_t))P_mu(t), L_Q=Q'/Q,
uniformly for sufficiently large N and mu in J. The dual is nonzero with infinitely many real roots, zero Gaussian, as in section 3. This is the only large-x analytic estimate needed.

### 4.1 Near-factor slope bound

Let U arise from P_mu by n_X=o(X²) real factors D-c with arbitrary real c, uniformly as X->infinity. Suppose t=u+iv with |u|<=C_0 X, 1<=v<=H_0, and -Im L_U(t)<=K_0 (fixed constants). Then L_U(t)=o(X) uniformly. Here there is no arbitrary translate of the initial P_mu; real translations will be absorbed into t.

Each operation on a nonzero LP zero-Gaussian infinite-root function W has ratio F=(D-c)W/W=L_W-c. It maps the upper half-plane into the open lower half-plane, since
    -Im L_W(t)=v sum_(real roots lambda) |t-lambda|^(-2)>0.
Its holomorphic logarithm has imaginary part in (-pi,0). By the Poisson representation of this bounded harmonic function and its holomorphic conjugate,
    F'(t)/F(t)=int_R xi(s)/(s-t)^2 ds,   -1<=xi<=0,
with xi the boundary argument divided by pi. For a real pole of F the residue is the positive multiplicity of that root of W, and the boundary argument jumps from -pi to 0; at a zero of F the real derivative is negative, so the argument jumps from 0 to -pi. Poles and zeros of the ratio are simple, including a pole at a multiple inherited root. Canceled common roots make no further jump. Therefore distributionally d xi=dN_W-dN_(D-c)W, where N counts indexed real zeros. Summing over the n_X operations gives
    L_U(t)-L_(P_mu)(t)=int_R Xi(s)/(s-t)^2 ds,
    -n_X<=Xi<=0, dXi=dN_(P_mu)-dN_U.
This derivative formula has no additive constant: the Poisson representation for bounded imaginary part has only a constant real ambiguity, which disappears under differentiation.

Choose R in [X,2X] with both endpoints of I=[u-R,u+R] off the two discrete zero sets. Integrate by parts on I and bound the tails absolutely using |s-t|>=|s-u|. The result is
    L_U(t)=L_(P_mu)(t)-sum_(lambda in P_mu intersect I) 1/(t-lambda)
                   +sum_(nu in U intersect I) 1/(t-nu) + O(n_X/X).
The two endpoint terms and two tails together have absolute value <=4 n_X/X. The count N_U(I)<=N_(P_mu)(I)+2n_X=o(X²). The last local sum is <=sqrt(N_U(I) K_0)=o(X) by Cauchy–Schwarz, using v>=1 and the imaginary part formula.

For the fixed scaled symbol background L_(P_mu)-sum_(P_mu intersect I) 1/(t-lambda), use its canonical expansion. At zeros |lambda|<=C'X (C' fixed sufficiently large), remaining terms from inside I are 1/lambda, and outside I the whole canonical term is O(1/|lambda|), since |t-lambda|>=X; the fixed zero-at-zero term contributes at most O(1). Uniformly the sum of absolute reciprocals through C'X is o(X): remove a fixed finite head, use Cauchy–Schwarz and the uniform o(X²) count. For |lambda|>C'X the combined terms are O(X/lambda²), and their sum is o(X) by uniform reciprocal-square tail control. The real exponential term is bounded uniformly in mu. This proves the near bound.

### 4.2 Far-factor backwards transport

For a nonzero real a define the normalized factor
    V=(1+D/a) exp(-D/a) U,
where U is any nonzero zero-Gaussian real LP function with infinitely many real zeros. Suppose v=Im t>=1 and |L_V(t)+x|<=K, X=|x|. Put s=t-1/a, L=L_U(s), Y=-Im L>=0, d=1/(a+L). The anti-Pick ratio a+L_U has
    |(a+L_U)'/(a+L_U)|<=1/v
by Schwarz–Pick, or directly |L_U'|<=Y/v and |a+L|>=Y. Hence |L+x|<=K+1, Y<=K+1. If |a|>=2(X+K+2) and |a|>=8, then |a+L|>=|a|/2, |d|<=2/|a|<=1/4, and exactly
    L_V(t)=L+d L_U'(s),
    0<=Im d=Y/|a+L|²<=4(K+1)/a²,
    |d-1/a|<=2(X+K+1)/a².
The segment from s to s+d has imaginary part at least v and distance from each real root at least (1-|d|)|s-lambda|. The canonical reciprocal-cube formula gives
    |L_U''(s+r d)| <= 2(1-|d|)^(-3) Y/v² <= 5Y,  0<=r<=1.
Taylor's integral remainder at t'=s+d therefore proves
    |L_U(t')+x|<=K+16(K+1)/a²,
    |t'-t|<=2(X+K+1)/a²,
    0<=Im(t'-t)<=4(K+1)/a².
The error bound allows slack (the Taylor term itself is <=10Y/a²). These estimates are symmetric in the sign of a. Reversing any finite number of far factors with sum 1/a²<=S_* gives K_max+1<=(K+1)exp(16 S_*), total real displacement O(X), and imaginary height between 1 and 1+4(K_max+1)S_*. The size hypotheses hold at every step for |a|>=15X and sufficiently large X, because K_max is independent of the number and order of factors.

### 4.3 Apply the estimates to the moving dual

If the asserted slope exclusion failed along |x|=X->infinity, split the roots r of z^a g_N into near |r|<=16X and far |r|>16X. Near total degree is o(X²) uniformly, and for far roots the real parameter a_r=x-r has |a_r|>=15X and sum 1/a_r²<=S_* by the uniform reciprocal-square mass. The canonical factor E_1((x+D)/r), up to a nonzero scalar, is
    (1+D/a_r) exp(-D/a_r) exp((1/a_r+1/r)D)
for far r. The total additional far translation is O(X), since |1/a_r+1/r|=X/(|r| |a_r|). The canonical exponent corrections of near nonzero roots have sum O(X) by their count and reciprocal-square bound; zero roots contribute ordinary linear factors, and the original real exponent is fixed. The artificially introduced roots can be regarded as canonical factors since opposite exponents cancel exactly. All operators commute.

Thus Q is, up to scalar, obtained from P_mu by o(X²) near real factors, an overall O(X) real translation, and the normalized far factors. Reverse the far factors starting at t=i by section 4.2, then absorb the real translation into the resulting evaluation point of the near-only U. It has |Re t'|=O(X), 1<=Im t'<=H and |L_U(t')+x|<=K_max. The near bound says L_U(t')=o(X), contradiction. This proves the uniform slope exclusion (including the case a fixed root multiplier), independently of any curvature positivity.

## 5. Jensen domination and one-denominator residues

Take k>=2; for k=0,1 the outputs are good LP and already nonzero simple-real. At a real root x of F_(k-1,N,mu), F_(k,N,mu)(x)≠0 by finite adjacent coprimality. Write Q(t)=g_N(x+D_t)P_mu(t), S(t)=exp(xt)Q(t). Exact mixed Leibniz gives S^(j)(0)=F_(j,N,mu)(x). The Jensen polynomial S(D_w)w^k=sum_(j=0)^k binom(k,j)F_j(x)w^(k-j) is real-rooted, by finite differential LP preservation, and its constant coefficient F_k(x) is nonzero. Normalize it by F_k(x), factor as prod_(ell=1)^d (1-u_ell w) with real u_ell, d<=k. Its linear coefficient vanishes, and
    sum u_ell=0,
    B_0:=sum u_ell²=-k(k-1)F_(k-2)(x)/F_k(x)>=0.
Each lower ratio satisfies |F_j(x)/F_k(x)|<=B_0^((k-j)/2), 0<=j<=k-2, by the elementary symmetric coefficient bound (each |u_ell|<=sqrt(B_0), at most binom(d,k-j)<=binom(k,k-j) terms). If B_0=0 all these ratios vanish.

Otherwise Q_*=((z^(k-2)g_N)(x+D))P_mu has
    Q_*(0)=F_(k-2)(x)≠0, L_(Q_*)(0)=-x,
    -L_(Q_*)'(0)=-F_k(x)/F_(k-2)(x)>0.
These identities follow by expanding (x+D) once and twice, and using F_(k-1)(x)=0. Its zero-Gaussian canonical log derivative satisfies
    |L_(Q_*)(i)-L_(Q_*)(0)|<=sum_lambda 1/(|lambda| |lambda-i|)
                           <=sum_lambda lambda^(-2)=-L_(Q_*)'(0).
Slope exclusion forces the latter to tend to infinity uniformly at far denominator roots. Consequently B_0 tends to zero uniformly there.

Let p=z^k+sum_(j<k)a_j z^j and E' be the compact enlargement of E by coefficient distance <=1. With A=max_(p in E',j<k)|a_j|, choose R so large that at every denominator root |x|>R, B_0<=1/[2(1+(k-1)A)] (zero case included). Then
    F_(p,N,mu)(x)/F_(k,N,mu)(x)
        =1+sum_(j=0)^(k-2) a_j F_j(x)/F_k(x) >=1/2.
This margin is uniform over E', J and sufficiently large N.

For any j, every real pencil F_(j+1,N,mu)-c F_(j,N,mu) is a good LP output because (z-c)z^j g_N is LP. The adjacent quotient of polynomial factors cannot take a real value off the real axis. Its positive leading ratio alpha>=1 forces positive imaginary part in the upper half-plane, hence its simple real poles have strictly negative residues, or positive weights in the representation with denominators x_s-z. Adjacent coprimality ensures these weights never vanish. In particular
    Im(F_(j+1,N,mu)/F_(j,N,mu))(z)>=Im z (Im z>0).
The limit ratios obey the same inequality since each F_(j,mu) is nonzero LP. Thus for y>0, |F_(j,mu)(iy)/F_(j+1,mu)(iy)|<=1/y. For any monic p of degree k, F_(p,mu)/F_(k,mu) at iy equals 1+O_E(1/y), uniformly; this proves all monic outputs nonzero as promised.

With denominator F_(k-1,N,mu), the general polynomial quotient is exactly
    R_(p,N,mu)(z)=F_(p,N,mu)(z)/F_(k-1,N,mu)(z)
       =alpha_N z+beta_(p,N,mu)+sum_s nu_s(p,N,mu)/(x_s-z),
where x_s are all simple real denominator roots, alpha_N>=1, beta real, and nu_s=-F_p(x_s)/F_(k-1)'(x_s). Include zero weights at canceled poles. From the margin and positive adjacent weights, every far weight (|x_s|>R) is strictly positive.

## 6. Uniform compact localization and joint count

For each mu_0 in J choose R_1>R with ±R_1 not zeros of F_(k-1,mu_0). The denominator is nonzero, simple-real, so on its compact disc one can choose disjoint small conjugation-invariant neighborhoods of every zero, with derivatives bounded away from zero there. By local uniform continuity in mu and uniform approximation in N, Rouché gives exactly one denominator zero in each such disc and no others on |z|<=R_1 for all mu in a neighborhood of mu_0 and all sufficiently large N. If r is the number of these roots, delta>0 a lower bound for the derivatives at them, and U a uniform bound for |F_(p,N,mu)| on this disc (p in E'), then the total magnitude of negative weights is <=r U/delta. All wrong-sign or zero weights are at these <=r central positions. Choose finitely many such neighborhoods covering J and take maxima R_c,r_c,C of the central radii, counts, negative mass bounds, respectively, and the largest required N. These constants depend only on P,g,J,E'. No continuous global enumeration of the denominator roots in mu is assumed.

For Im z=y>0 the signed partial fraction identity gives
    Im R_(p,N,mu)(z)/y = alpha_N+sum_s nu_s/|x_s-z|².
Take R_2=R_c+sqrt(2C)+1. If |z|>R_2, every negative-weight denominator has distance >sqrt(2C)+1, while all other contributions are nonnegative. Thus the quotient has Im R/y>=1/2 and no upper zeros there; conjugation gives the lower-half-plane conclusion. For real z outside this disc away from denominator poles, its derivative has the same lower bound 1/2, so any real numerator zero there is simple. Far poles themselves cannot be numerator roots by the Jensen margin. Pass to the entire limits at each mu and p. Rouché excludes nonreal zeros outside the common disc; derivative convergence excludes multiple real zeros there if F_(k-1,mu)(x)≠0. At an entire denominator root x outside the disc, approximate by the nearby real denominator root x_N, use the margin and the proved adjacent coprimality of the limits to conclude F_(p,mu)(x)/F_(k,mu)(x)>=1/2, hence no numerator root. This is a common compact defect locus, not just a uniform count.

A finite degree count gives a joint bound independent of N as well. If the denominator polynomial has degree d, the numerator has degree d+1, with positive leading ratio. Order the d denominator roots, using all of them including canceled poles, and add ±infinity as separators. Between any two consecutive positive-weight poles (or a good pole and the adjacent infinity), the quotient runs continuously from -infinity to +infinity, so the numerator has at least one real root in that interval. If d=0 it is a positive-slope affine quotient. At most r_c separator positions have nonpositive weights; each spoils at most two of the d+1 intervals. Thus at least d+1-2 r_c distinct real numerator roots, giving
    N_nonreal(F_(p,N,mu))+sum_(real roots)(ord-1)<=2 r_c.
Local Rouché passes the nonreal bound to every entire output. To handle coalescing real roots in the limit, fix mu,p in E and a finite set S of its real multiple roots. At any such root x some F_(j,mu)(x) with j<k is nonzero: otherwise F_(k-1,mu)(x)=F_(k,mu)(x)=0 by F_p(x)=0, impossible. Select a single real polynomial q of degree<k so F_(q,mu)(x)≠0 for all x in S, avoiding a finite union of proper linear subspaces of coefficient vectors. Then p±s q in E' for all sufficiently small s>0; both outputs nonzero. Rescale at each x of multiplicity m by z=x+s^(1/m)w and divide by s. The two local limiting polynomials a w^m±b have a,b real nonzero, all roots simple, and combined nonreal count 2(m-1). This follows because each odd m has one real root for each sign, and for even m one sign has two and the other none. Rouché near these nonreal roots and near all existing nonreal roots of F_p (finite count) yields
    2 N_nonreal(F_p)+2 sum_(x in S)(ord_x F_p-1)
       <= N_nonreal(F_(p+sq))+N_nonreal(F_(p-sq))<=4r_c.
Arbitrary finite S proves the uniform joint bound 2r_c. This completes Theorem A.

## 7. Uniform eventual reality and detection

We independently accept the Critic's exact Theorem A in [critic-lpstar-eventual-and-gaussian-detection-20261212.md](critic-lpstar-eventual-and-gaussian-detection-20261212.md), blob 1d615917bb73d8f88a7c920e003bcbee3fae8a4b, also accepted by A12. Here is the full endpoint argument to make the proof self-contained except for classical Pólya–Wiman.

For a nonzero LP* h with finitely many nonreal pairs u±iv, the imaginary part of h'/h at z=x+iy (y>0) has nonpositive contributions from its real roots and Gaussian and from each pair outside its closed Jensen disc |z-u|<=v; the pair contribution equals
    -2y[(x-u)²+y²-v²]/[((x-u)²+(y-v)²)((x-u)²+(y+v)²)].
Thus every nonreal zero of a nonzero (D-c)h with c real lies in the union of old Jensen discs, including inherited nonreal roots. At any real x outside the real projections of the old discs, a newly created zero is simple: the real log derivative has strictly negative derivative there (unless h is a pure exponential or constant, in which case there are no new roots). Each inherited real root loses precisely one multiplicity. LP* preservation here follows from the usual strip/canonical preservation of the finite real LP factors and the just-proved finite-disc confinement. Iterating any fixed N real factors confines all possible nonreal roots to a compact rectangle determined only by N and the original defect locations/heights, not the factor constants.

By the full Pólya–Wiman theorem for LP* (Craven–Csordas, Composition theorems, multiplier sequences and complex zero decreasing sequences, survey Theorem 3.24), for nonpolynomial f there is N0 with D^N0 f nonzero LP; all subsequent derivatives are nonzero LP. Choose I a fixed real interval containing all defect projections possible through N0 factors. Every multiple real root outside I at step N0 must be inherited from f with multiplicity greater by N0. Inside I the function D^N0 f has only finitely many zeros. Add l differentiations with l at least their maximal multiplicity, obtaining N=N0+l. No multiple root of D^N f in I can now exist, and every multiple root elsewhere is inherited from f with multiplicity greater by N. For polynomial f simply take N=deg f, so D^N f a nonzero constant, with the same conclusion.

Select N nonzero real zeros rho_j of the infinite-zero P, with multiplicities. The finite operator G_mu=prod_(j=1)^N(D-rho_j/mu) f converges locally uniformly to D^N f as mu->infinity; the intermediate products are nonzero for large mu by convergence to the corresponding nonzero derivatives. Its nonreal roots lie in the single compact rectangle above. If nonreal roots persisted along a sequence mu->infinity, take their convergent subsequence. The limit would be a real root of D^N f. At a simple limit root, Rouché and conjugation force the nearby root real. At a multiple limit root of order m, f has a root there of order m+N; every term of the finite operator already has the fixed real root of order >=m. Rouché counts exactly m roots in a small disc, leaving none nonreal. Contradiction. Thus G_mu nonzero LP for large mu. Factor off the N selected roots from P to leave an LP zero-Gaussian symbol; the remaining operator preserves LP or gives zero. Fixed finite factors and the tail commute by the mixed-series calculus. This is the required eventual LP-or-zero endpoint, including polynomial inputs. The argument works with any finite Gaussian coefficient of f and any zero-Gaussian symbol.

Now suppose P(0)≠0 and f in LP* has a nonreal zero. Write f=pg with p real monic of degree k>=2 consisting of the nonreal pairs, g in LP. If g is not exponential-polynomial, Theorem A confines all nonreal roots uniformly on every compact positive mu interval. Suppose the strict Laguerre antecedent held: all outputs nonzero and every real output root simple, since at a multiple real root L=0. As mu decreases to zero the differential series converges locally uniformly to P(0)f by the same bounds (uniform even at mu=0), so a nonreal input root persists for sufficiently small mu_0>0. At some large M>mu_0 eventual reality gives LP or zero; zero is forbidden by the strict antecedent. On [mu_0,M], Theorem A and local Rouché show the nonreal count is locally constant: for each fixed parameter choose a disc containing the confinement disc with zero-free boundary, isolate its finitely many roots in disjoint small discs, choose symmetric discs for the real simple roots, and off-real discs for the nonreal roots. Parameter continuity preserves the counts in these discs and the larger disc, while no nonreal roots can be outside. Thus the nonreal count cannot be positive at mu_0 and zero at M. This contradicts the antecedent.

## 8. Exponential-polynomial core, including degree drops

For completeness give a direct no-escape argument for a fixed f=e^(bz)r(z), r real polynomial of degree d, b real. Write
    P(mu D)f=e^(bz) A_mu(z),
    A_mu(z)=sum_(j=0)^d mu^j P^(j)(b mu) D^j r(z)/j!.
If P(b mu_0)≠0 the degree d is constant locally, so the roots remain uniformly bounded. If b=0 this holds everywhere since P(0)≠0. Otherwise at a positive mu_0 with P(b mu_0)=0 let ell be its multiplicity. If ell>d, the output at mu_0 is zero and already violates strict positivity. For ell<=d the degree at mu_0 is d-ell, its leading coefficient nonzero. Set s=b(mu-mu_0); near but not at mu_0 rescale z=w/s. With C=P^(ell)(b mu_0)/ell!≠0 and r's leading coefficient a_d≠0, coefficient convergence gives
    s^(d-ell) A_mu(w/s) -> C a_d (1+mu_0 D_w)^ell w^d.
Indeed for j<=ell the Taylor factor is C binom(ell,j)s^(ell-j)+O(s^(ell-j+1)), while j>ell terms vanish after rescaling. The limiting polynomial has exactly d-ell zeros at 0 and ell distinct nonzero real zeros: each real factor 1+mu_0 D preserves real-rootedness, reduces the multiplicity at zero by one while the zero is present, and every new root is simple by the strictly decreasing polynomial log derivative; by induction all other roots remain simple. Each nonzero limit root therefore captures exactly one simple real root of the rescaled A_mu for sufficiently small real nonzero s, by Rouché and conjugation. These ell roots are at infinity on the original z scale. The d-ell bounded roots converge to the zeros of the nonzero A_(mu_0) by local Rouché. Degree exhaustion accounts for every root; in particular no nonreal root escapes at mu_0. With strict positivity all bounded real roots are simple, so nonreal count is locally constant even at the degree drop. The endpoint and small-mu arguments in section 7 now apply unchanged. This establishes the sufficiency in Theorem B for the entire LP* class. It independently handles the single-frequency part of A22's envelope theorem, but is not claimed to subsume the multicomponent linear exponential-polynomial theorem beyond LP*.

For necessity on LP*, if P has a zero at 0 of order m>=1, the dossier's polynomial counterexample z^(m-1)(z²+1) yields affine nonconstant output for every mu≠0. For finite-zero nonzero P of order <2, the dossier's Gaussian times quadratic witness has strict Laguerre positivity for all mu despite its nonreal pair (the witness degree-dependent height is allowed in S(A) over arbitrary finite strip bounds). These are not new counterexamples. The classification is exact for the finite-defect subclass with arbitrary A; if one fixes a particular positive A, scaling rescales mu and reduces the witness height to that strip.

## 9. Formal checks and remaining scope

[LPStarResidue50.lean](LPStarResidue50.lean), raw Git blob 28caf1fb5548c1350100cbfe5b020fa22aed1125, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Eleven printed rational/natural algebra declarations (transport_den, transport_inv, normalized_shift, shift_square_comparison, transport_error, nonannihilation_obstruction, ratio_margin, residue_kernel, mass_margin, degree_ratio, finite_gap_count); standard axioms only propext, Classical.choice, Quot.sound. These check the algebraic estimates with rational variables and the finite counting step, not the analytic theorems or the exact original problem formalized in Lean. In particular the complex Poisson formula, entire-function operator calculus, canonical-product asymptotics, Pólya–Wiman and Rouché are prose arguments or classical cited results.

The new theorem establishes the entire previously outstanding LP* no-escape branch for arbitrary admissible infinite-zero symbols. It relies on real-rootedness of the core in a crucial way; it does not allow infinitely many nonreal input pairs, even if they tend to zero height. Do not infer the full OP3.3 sufficiency or increment the internally verified original count. Independent review should focus on Lemma 1 (possible zero outputs), the uniform near/far estimates, and the finite-to-entire adjacent coprimality and residue limits. Literature priority assessment pending.
