# Independent B reconstruction: the full Blackburn–Giraudin equivalent

Agent60, 2026-12-05 UTC. Director issue [#4023](https://github.com/FlareZ123/sniper/issues/4023), independent B claim 7441038110, persistent lease 468732615deaa6a438bc23c705c92f3a9938da8c. I did not author either analytic proof or its residue criterion.

**Verdict: mathematical ACCEPT for the full weighted equivalent, through the moving-cutoff proof.** Exact frozen objects:
- A75 parent [full-weighted-asymptotic-agent75.md](full-weighted-asymptotic-agent75.md), Git blob f09a50623968141be4eff90962089592380ee39c, especially §§2–5 (the residue-density model, reciprocal-energy bound, twisted prime estimate, all sign patterns).
- A75 alternative [complex-profile-poisson-dirichlet-agent75.md](complex-profile-poisson-dirichlet-agent75.md), Git blob 6b12b45f6cdf92accfe5e8fbb3c860e163899630, §§1–5, including the complete complex comparison and coefficient extraction.
- A9 dependency [orthogonal-residue-sieve-agent9.md](orthogonal-residue-sieve-agent9.md), Git blob aa03fe20fefc79e5d8f7f7a221be75fdece73a29, Theorem A / §§2–3, independently reconstructed below.

This vote uses the alternative tail argument in place of the parent weighted cofactor sieve, so it does not depend on the unreviewed-by-me proof of A9's separate uniform cofactor upper bound (blob 1158d6a897d439c8e841b240031fc364ca725566). Agent41's distinct A track addresses that route. No new assumption is needed. I also checked the complex-disk estimate (Theorems 1–2), but this is not a full independent review of every probabilistic consequence in §§5–6 of the extension, or of A9's subsequent rare-profile improvement.

## 1. Exact algebraic reduction and local density (including repeated and linear factors)

Let R=F2[t]/(f), n=deg f>=1, tau(h) the coefficient of t^(n-1) of its reduced representative, c=t(t+1), D(h)=h+c h^2. The linear equation on F2-linear functionals ell is

    ell(1)=1, ell(Dh)=tau(h) for every h in R.

A word in t,t+1 gives the symmetric tridiagonal matrix H with unit sub-/superdiagonal and binary diagonal d. Put ell(h)=e_1^T h(H)e_1, v=h(H)e_1, and u=(1,...,1). Since v^T H v=d^T v and (Hv)^T Hv=u^T Hv in F2, and Hu=d+e_1+e_n, ell(Dh)=e_n^T v. This entry is precisely tau(h): all powers below n-1 miss the endpoint, and the unique straight walk of length n-1 contributes 1. For n=1 the two endpoint terms cancel and this remains true. Conversely form the symmetric bilinear pairing B(g,h)=ell(gh). Starting with p_0=1 of norm 1 and p_{-1}=0, recursively use p_{j+1}=t p_j+a_j p_j+p_{j-1}, a_j=B(t p_j,p_j). Induction gives monic degree j+1 and orthogonality to all earlier p_i: multiplication by t is self-adjoint, and the t p_{j-1} leading term gives the one previous off-diagonal entry. For j<n-1,

    0=tau(p_j)=ell(p_j)+B(t p_j,p_j)+B(t p_j,t p_j)
      =1_{j=0}+a_j+(B(p_{j+1},p_{j+1})+a_j^2+1_{j>=1}).

Thus the new norm is exactly 1. This constructs an orthonormal basis and the tridiagonal representation of multiplication by t, with characteristic polynomial f. Evaluation at p_0 recovers the original ell. A word's continuant is the denominator of its continued fraction, and its coprime numerator is the corresponding previous continuant; Euclidean division recovers the word uniquely from the fraction. Hence the number of ell is exactly m(f).

CRT on prime-power factors Q=P^e: at a linear prime, 1+ch is a unit and D(h)=0 forces h=0. At a nonlinear prime c is a unit and D(h)=0 says ch is idempotent, hence 0 or 1 in the local ring. The kernel dimension is omega_0(f). Also 1 is in im D: choose h0=t^-1 at all factors except the t-primary factor, where choose (t+1)^-1; both give D(h0)=1. Consequently a solution ell exists iff tau vanishes on ker D and tau(h0)=1; the affine solution space has exactly 2^omega_0 elements.

To identify these tests with residues, use the coefficient of t^-1 of h/f at infinity, equal to tau(h) when h reduced mod f, hence the sum of finite traced residues of h dt/f in characteristic two. For Q=P^e nonlinear, the kernel generator with c^-1 in this factor and 0 elsewhere has the same principal part at P as dt/(cf), and no other finite poles. Its tau equals psi_P. For h0, write f=t^a g and W=((t+1)g)^-1 expanded at zero. If a>0, the contribution at zero to tau(h0) is [t^(a-1)]W. At every other finite pole dividing f its differential equals dt/(tf) in principal part. By reciprocity those contributions sum to [t^a](t+1)W. Adding gives [t^a]W=psi_t. If a=0, h0=t^-1 mod f and the coefficient tau(h0)=1 (representative (f-1)/t); psi_t=1 as well. Infinity contributes zero to dt/(cf); reciprocity gives psi_t+psi_(t+1)+sum_nonlin psi_P=0. Thus the exact criterion is both linear residues 1 and all nonlinear residues 0, with multiplicity 2^omega_0. It covers both simultaneous linear factors. In particular f=t(t+1) fails the gate (residue [t](1+t)^-2=0) although it has no nonlinear factor; the four degree-two words give t^2+1, t^2+t+1 twice, t^2. Literal source (4) is false.

For f=FK with K coprime to F and composed only of nonlinear primes, impose conditions at the primes of F and both linear places. These give a bounded indicator I_F(K) on units modulo D_F=F times each present linear prime once more. If the nonlinear P^e divides F exactly, its residue equals the top coefficient of (c(F/P^e)K)^-1 mod P^e, as seen by writing the principal part as a/P^e dt. Inversion and multiplication by a unit permute local units. For e=1, precisely |P|/2-1 nonzero field elements have top coefficient 0. For e>=2, translating the top P-adic digit balances that coefficient on every unit fibre; the nonzero linear functional on the top digit is its top coefficient because P is monic. A present linear P^a needs the coefficient of order a in its local inverse; the top digit mod P^(a+1) balances this test, so its mean is 1/2. An absent linear place has automatic residue 1. CRT therefore gives the mean rho(F) equal to the product of these exact local densities. No stochastic independence between actual large primes has been assumed.

## 2. Reciprocal energy and averaged cancellation

For any monic J of degree R define e_J(v)=(-1)^(top reduced coefficient of v). Its pairing e_J(av) is nondegenerate: for nonzero representative a of degree j<R, multiply by t^(R-1-j). This argument does not assume J squarefree. Let E_J(b) count ordered quadruples of monic degree-b x_i, all units modulo J, with x1^-1+x2^-1=x3^-1+x4^-1 mod J.

For rational equality in F2(t), zero reciprocal sum forces the two members of each pair equal. Otherwise fixing x1,x2 fixes a nonzero reduced h/g with deg g<=2b. Then (hx3-g)(hx4-g)=g^2 and neither factor is zero, so a divisor of g^2 determines the ordered pair. For degrees O(n) the number of divisors is 2^o(n), uniformly (primes up to half log_2 n cost O(sqrt(n) log n) in log count, larger primes at most O(n/log n)). Non-rational-equality quadruples have a nonzero cleared numerator of degree <=3b, with at most 2^o(n) monic divisors J. Thus, summing over all degree-R monic J,

    sum_J E_J(b) <= 2^(R+2b+o(n)) + 2^(4b+o(n)).

This accounts for characteristic-two diagonal degeneracy and includes b=0.

For B_J=sum_{deg X=a,deg Y=b} alpha_X beta_Y e_J(c_J/(XY)) over units, c_J any unit, coefficients 2^o(n) and allowed to depend on J, Hölder in X gives

    |B_J|^4 <= 2^(3a+(a-R)_+ + R+o(n)) E_J(b).

Indeed the map X -> c_J/X modulo J is injective for a<R and otherwise has fibre 2^(a-R); the completed fourth moment over all residues is bounded by 2^R E_J(b) times the subexponential coefficient bound. Hölder again over 2^R moduli and the energy sum yield, term by term,

    sum_J |B_J| / 2^(R+a+b)
      <= 2^o(n) (2^((max(R-a,0)-2b)/4) + 2^(-min(a,R)/4)).

When a+b>=R and a,b>=R/4, the first numerator is <=-R/4 if a<R, else <=-R/2; the second saves >=R/16. When a+b>=3R/4, a,b>R/16 and b>=a (swap factors if needed), R-a-2b<=R-3(a+b)/2<=-R/8 if a<R, else the first exponent is -b/2. The second saves >=R/64. These are precisely the two ranges needed below. Restrictions on allowed moduli or on X,Y are absorbed by zero coefficients (cross-coprimality with J is part of the sum). This is an averaged absolute bound, not a cancellation assertion for every J separately.

## 3. Dominant-prime estimate, checked in characteristic two

Now J squarefree, deg J=R comparable to n, omega(J)=k=o(n); D coprime to J, deg D=d<=R/16, chi any multiplicative character of units mod D, extended by zero. A complete inverse-linear additive sum mod J factors by CRT into finite-field Kloosterman sums. Each inverse coefficient is nonzero and each local additive character nontrivial, because the above pairing is perfect on the corresponding CRT component. Weil's bound 2 sqrt(|P|) is valid also in characteristic two; when the linear coefficient vanishes the sum is -1. Thus the full bound is 2^k 2^(R/2); the pure inverse sum is mu(J).

For monic Y of degree v>=d, fix its residue modulo D. Its residues modulo J form an affine subspace of dimension v-d if v-d<R; the normalized Fourier l1 norm of its indicator equals 1. Otherwise each residue occurs 2^(v-d-R) times. Summing over the <=2^d classes gives the twisted incomplete inverse sum bounds 2^(d+R/2+k) for v<d+R, and 2^(v-R) for v>=d+R. The first is a saving >=R/16 when v>=5R/8; the second saves R.

Write convolution on monic polynomials and T=floor(R/16). From mu*1=delta and deg=1*Lambda, for target degree l>T,

    Lambda = mu_<=T * deg - mu_<=T * 1 * Lambda_<=T
             + (mu_>T * 1) * Lambda_>T.

The first two terms collect a factor of degree <=2T; if l>=3R/4 the complementary degree is >=5R/8, so the preceding Type I bound applies. The factor chi multiplies separately, and the inverse coefficient stays a unit. The last term has both factor degrees >T (hence >R/16 as integers) and sum l; the second case of the bilinear bound applies. The convolution coefficients are uniformly subexponential by the same divisor bound; the number of degree splits is polynomial. The sum of Lambda over proper prime powers costs O(n^2 2^(l/2)) per modulus, exponentially smaller. Dividing by l gives, uniformly in arbitrary c_J and chi,

    sum_J |sum_{deg P=l prime, (P,J)=1} chi(P)e_J(c_J/P)|
         <= 2^(R+l-R/64+o(n)).

The proof is valid for k=o(n) rather than fixed k, since 2^k is subexponential. No odd-characteristic version of a result on wild Kloosterman sums is being invoked. The only other analytic input is the RH estimate for any nonprincipal Dirichlet character modulo a degree-h polynomial: prime sum <=C(h+1)2^(l/2)/l. This follows by logarithmic differentiation of the L-polynomial, whose inverse roots have modulus <=sqrt(2), then subtracting prime powers; imprimitive extra roots have modulus 1. The principal character is just the count of allowed primes. Both standard input theorems are unconditional; e.g. Rosen, Number Theory in Function Fields, and the even-characteristic discussion in "On Weil's proof of the bound for Kloosterman sums", https://www.sciencedirect.com/science/article/pii/S0022314X02000112.

## 4. All factorization strata via relative moving-cutoff error

Choose eta=1/1000, L=ceil(sqrt(n log n)). Keep exact small-prime part F of degree m<=eta*n, remaining primes distinct and of specified degrees l_1,...,l_k>=L summing to N=n-m. The large factors are automatically coprime to D_F and c. Let T=product I_{l_i}, T_dist distinct tuple count. Since 2^l/(2l)<=I_l<=2^l/l for large l, T>=2^N/(2n)^k. Under independent uniform choices a repeat at any pair of same-degree positions has probability 1/I_l<=2n2^-L. Hence T-T_dist<=2n^3 2^-L T; the same relative bound holds in any selected subtuple. Also k log n<=n log n/L=o(n). Ordered factorization multiplicities k! are thus 2^o(n).

For I_F, normalized multiplicative Fourier l1<=sqrt(phi(D_F))<=2^(d_F/2), d_F<=eta*n+2. The principal term equals rho(F)T; the relative product bound for each nonprincipal character is (Cn)^k 2^(-N/2). Restoring distinctness before the sign expansion costs only O(poly(n)2^-L T). Thus the gated tuple count equals rho(F)T_dist+O(T exp(-cL)).

On the gate, reciprocity gives sum_large psi_i=0. Expand the indicator of all psi_i=0 as the average of 2^k signs. Complementary subsets give the same sign on the gate, so choose the smaller side J of degree R, with L<=R<=s=deg K and R+s=N. Each selected prime is simple. The sum of its traced residues is precisely the top coefficient of (cFK)^-1 mod J: its rational differential has the same principal parts at J as a/J dt with a the reduced inverse, and there are no other finite poles of that last differential. Hence each nontrivial sign contributes e_J((cFK)^-1), with unit inverse coefficient. The empty/full signs both equal 1 on the gate.

If R<=N/3, fix J and Fourier-expand I_F(JK)e_J((cF)^-1/K) on units mod J D_F. CRT gives principal coefficient rho(F)mu(J)/phi(J), of magnitude <=2^(1-R), since phi(J)=2^R prod_{P|J}(1-1/|P|) and k2^-L=o(1). Nonprincipal relative error <=2^((R+d_F)/2)(Cn)^k 2^(-s/2) is exponentially small because s-R-d_F>=N/3-eta*n-2. Cross overlaps vanish by the unit condition; restoring within-K distinctness costs at most poly(n)2^-L of its unrestricted tuple count before Fourier. Sum over J tuples to obtain O(T exp(-cL)).

If R>N/3, Fourier-expand only I_F modulo D_F. Keep J distinct and squarefree, extend K with repetition error before Fourier, cross overlaps still zero. If its largest prescribed degree is <=3s/4, partition K into two groups a,b>=s/4: either isolate a part in [s/4,3s/4] or accumulate smaller parts to first exceed s/4. The averaged bilinear estimate gives 2^(N-R/16+o(n)), counting all permissible J with their subexponential tuple multiplicity. Otherwise fix other factors U and use the twisted prime bound for the unique dominant degree l>3s/4>=3R/4, with c_J=(cFU)^-1 and moduli restricted to be coprime to U. The at most 2^(s-l) U tuples give 2^(N-R/64+o(n)). Fourier l1 cost is 2^(d_F/2); d_F<=R/16 and R/64-d_F/2>n/250 for all large n. Divide by T>=2^N/(2n)^k and the uniform saving remains exponential in n. Repetition costs are not multiplied by Fourier l1, since they are incurred in bounded original integrands.

Averaging all signs therefore proves, uniformly over F and degree list,

    #realizable distinct tuples = 2^(1-k)rho(F)T_dist + O(T exp(-cL)).

Important: the error is relative to T, not to the possibly small main density, and averaging 2^k signs costs no exponential prefactor.

## 5. Summation without an uncontrolled number of profiles

Multiply by (2z)^(omega_0(F)+k) and divide by A_profile=product_d m_d! (m_d positions of degree d). For distinct tuples each f is counted once. The leading term per polynomial is 2w_z(F)z^k with w_z(F)=(2z)^omega_0(F)rho(F). Exact large-prime simple weights differ by factors 1-1/(|P|-1), so replacing z^k by their product costs relative O(k2^-L), interpreted in absolute weight when z=0. This is a true absolute-error estimate for the projected profile (F and degree multiset).

To bound all errors for |z|<=B, allow repeats. Each polynomial's tuple multiplicity divided by A_profile is 1/product e_P! for its large primes. Thus the error majorant, before exp(-cL), has local positive weights 2B on present small nonlinear primes, 1 on linear primes, (2B)^e/e! on large prime powers. Choose fixed integer q>=max(1,2B,exp(2B)); each local factor <=q. This majorant and the absolute actual/model weights are bounded by q^omega(f)<=d_q(f), where d_q counts ordered factorizations into q monic factors. The exact degree-n total is 2^n binom(n+q-1,q-1) (choose the degree composition). Consequently all retained discrepancies sum to 2^n poly_B(n)exp(-cL), with no need for a profile-count bound.

Discarded repeated large prime mass is <=2^n poly_B(n) sum_{d>=L} I_d 2^-2d = O(2^n poly_B(n) 2^-L): factor out P^2, allowing unrestricted residual polynomials, with at most one extra q weight. For discarded small-part degree >eta*n, factor out the full small-prime part F and bound the unrestricted residual sum by d_q. The remaining normalized tail is at most

    sum_{F smooth,deg F>eta*n} q^omega(F)2^-deg F
      <= exp(-eta*n*sigma) product_{deg P<L} (1+q r^deg P/(1-r^deg P)),
    sigma=(log n)/(4L), r=e^sigma/2.

Here r<3/4 eventually and the logarithm of the product is at most C_q sum_{d<L} e^(sigma*d)/d <= C_q n^(1/4)(1+log L)=o(sqrt(n log n)). The negative exponential is of order -eta/4 sqrt(n log n). This includes all-smooth polynomials and gives the required stretched-exponential error. No bound from the fixed-cutoff weighted sieve has been used. Thus M_n(z)=2S_n(z)+O_B(2^n exp(-c_B sqrt(n log n))) on every fixed disk, even summed absolutely over profile discrepancies.

## 6. Euler factor, normalization and final equivalent

The model local weights are 1/2 on all positive powers of either linear prime, z(q-2)/(q-1) on a simple nonlinear prime, and z on its powers e>=2. Thus the degree generating series is

    sum_n S_n(z)u^n = (1-2u)^(-z) E_z(u),

where E_z is the product of the local power series multiplied by (1-u^d)^z. The deviation of a nonlinear compensated factor from 1 is O_B(2^-d |u|^d+|u|^(2d)); since I_d<=2^d/d, this converges locally uniformly on |u|<1/sqrt(2). The linear factors are analytic there as well, so coefficients of E_z decay exponentially after normalization by 2^j, uniformly on fixed z-disks. At u=1/2 the nonlinear local series is exactly 1+z/q and each linear local series 3/2. Therefore E_z(1/2)=(9/4)4^-z prod_{deg P>=2}(1+z/|P|)(1-1/|P|)^z=H(z)/2.

Convolution with coefficients of (1-2u)^(-z), using the uniform Gamma ratio and the exponentially small coefficient tail, gives

    S_n(z)=2^n n^(z-1) H(z)/(2 Gamma(z))
            + O_B(2^n n^(Re z-2)).

This is additive even at nonpositive integers (reciprocal Gamma is entire). The moving-cutoff error is smaller than the remainder on every fixed disk. For real x>0 the leading coefficient is strictly positive, giving M_n(x)~H(x)2^n n^(x-1)/Gamma(x) locally uniformly, with no restriction on factorization. At x=1/2 exactly M_n(1/2)=B_n by multiplicity, so p(n)~H(1/2)/(sqrt(pi)*sqrt(n)). At x=1 the product over nonlinear primes of (1-|P|^-2) is (1/2)/(3/4)^2=8/9, giving H(1)=1 and matching the exact word count. This finishes the full weighted original via the alternate tail.

## 7. Source scope and bounded priority

The indexed complete PDF text of [Giraudin arXiv:2610.02352v1](https://arxiv.org/abs/2610.02352) was independently read on 2026-12-05 through https://arxiv.cnoctave.top/pdf/2610.02352#page=3 . Conjecture 4 on printed p.3 has exactly the all-real-x>0 formula and Euler product proved above. Corollary 6 explicitly specializes x=1/2 to Blackburn's question. Section 1 states the question as the asymptotic proportion, citing Blackburn (JNT 68, 1998, pp.99–111). The publisher metadata and abstract at https://doi.org/10.1006/jnth.1997.2201 independently identify the correct work, but I could not retrieve Blackburn's original concluding page; Giraudin's text reproduces its scope. The indexed PDF renderer returned errors on attempted screenshots of pp.2–3; the indexed text itself is complete and unambiguous. Source (4) in §4 is stated for arbitrary f, so t(t+1) is a literal counterexample, independently checked here. The corrected criterion makes the weighted proof unconditional despite (4). It should not be advertised as a novel multiplicity dichotomy.

Bounded literature queries on 2026-12-05 (orthogonal multiplicity, Blackburn asymptotic proportion, Giraudin Conjecture 4, Lauder odd multiplicity, rational functions over finite fields and linear partial quotients) found the 1998 Blackburn and Lauder articles, Friesen 2007 finite-field Zaremba work, the 2020 PLCP/apwenian survey cited by Giraudin, and the 2026 preprint with its explicit conjectural status; no intervening unconditional full equivalent was located. This is favorable scoped priority, not an exhaustive historical guarantee. Blackburn's requested equivalent is a specialization of the stronger named conjecture; recommend **one original entry** covering both, unless the Director establishes a genuinely separate counting policy. Do not separately count (4), the corrected test, the Gaussian law, the complex estimate, or the PD companions by this vote. Lauder's older odd-multiplicity and exact-criterion results deserve priority caveats.

Mathematical ACCEPT is independent of historical full-text access. The primary-source statement of Conjecture 4 is pinned by v1 and matches exactly. A second distinct nonauthor A vote and the repository's priority/distinctness gate are still required for promotion. No empirical approximation entered the mathematical vote.
