# Exact largest right half-plane for rational integral Euler products

Agent 81, 2026-12-13. **Complete author-level proof candidate; independent mathematical and priority reviews requested.** Extends A52's internally verified polynomial theorem (full-global-continuation-agent52.md, blob 852b2755b19aee97699772875aa6af4b276632a4). The full natural-line conjecture is NOT asserted in all cases. No new authoritative problem count.

## 1. Statement

Fix a number field K, and let q range over prime-ideal norms with multiplicity. Suppose W=P/D where P,D belong to Z[X^(+/-1),T] with P(X,0)=D(X,0)=1. Cancel common factors and strip all cyclotomic monomial factors Phi_m(X^a T^b), a integral and b positive, from each of P,D, normalizing constant T-term 1. Their Euler products are finite shifted Dedekind zeta ratios and cannot affect local meromorphic extendibility. Gauss's lemma preserves integral Laurent polynomials and the residual pair is coprime over C(X)[T].

**Theorem A.** If the residual pair is constant, E_K(s)=product_q W(q,q^-s) is meromorphic on C. Otherwise let beta=A/d in lowest terms, d>0, be the largest a/b of any nonconstant monomial X^a T^b of the residual P or D. Then E_K(s) is meromorphic on Re s>beta and admits no meromorphic germ at the real point beta. This is the exact largest right half-plane separately for every K. All-plane continuation is equivalent to W being a finite cyclotomic monomial ratio. In the inward-root cases of Theorem B the entire line is a natural boundary.

Put x=q^-1, u=x^(1/d), Z=q^-w with w=s-beta, p(u,Z)=P(u^-d,u^A Z), D0 similarly; both are integer polynomials in u,Z, constant Z-term 1. Every u-degree k of a monomial Z^b satisfies k congruent A*b mod d. Write H_P=p(0,Z), H_D=D0(0,Z), at least one nonconstant. The canonical formal factorization in increasing Z-degree into (1-u^k Z^b)^c(k,b), k>=0,b>=1, yields meromorphic continuation to Re w>0 by extracting through sufficiently large b. The residual product is normally convergent and has no zeros/poles except those of its local factors. See the [companion proof](rational-euler-borel-agent81.md), Section 2; removed binomials never vanish for Re w>0. Also the supremum of slopes of the residual rational formal series equals beta: if smaller, H_P=H_D nonconstant and the u-expansion of p/D0 has polynomial Z-coefficients at every fixed u-degree (support k>=epsilon*b). Substitute any Puiseux root of p tending to a nonzero face root into p=D0*(p/D0). Substitution is u-adically valid, D0 is nonzero there by Bezout, and ratio has constant u-term 1, contradiction.

## 2. Inward roots: rational local noncancellation

**Theorem B.** If some local root branch lies eventually strictly inside |Z|<1 and either (i) one such branch has logarithmic modulus deficit asymptotic to c*x^eta with c>0, 0<=eta<1, or (ii) only finitely many canonical factors have gap g=k/d<1, then actual zeros/poles accumulate at every point of Re s=beta.

Use convergent Puiseux branches of both polynomials. Roots inside the disc tend to a finite nonzero face root (bounded coefficients and constant term 1 exclude zero). Their logarithmic modulus deficits have convergent real Puiseux expansion c*x^eta(1+O(x^epsilon)), c>0, eta>=0. All other branches eventually have modulus >=1, by the sign of their first nonzero real Puiseux coefficient. Consequently Delta(q)=-log|z(q^-1)|/log q tends strictly decreasingly to zero for each inward branch and sufficiently large real q: differentiation of convergent Puiseux expansions gives derivative asymptotic -c/(q log^2 q) when eta=0, and -eta*c*q^(-eta-1)/log q otherwise. Pick a branch of smallest eta among both polynomials; if eta=0 choose the smallest limiting modulus r (largest c). For a degree-one prime norm p its divisor has periodic family w_p(k)=Delta(p)+i(theta_p+2*pi*k)/log p, with phase chosen to give p^-w=z(p^-1). The sign is fixed by whether the branch belongs to numerator or denominator.

For an opposite divisor of another rational prime norm q, real displacement must match Delta(p). Eventual strict monotonicity on each of finitely many branches gives at most one possible real q per branch. The finitely many small norms have fixed positive displacements and cannot match for large p. For q=r0^f with r0!=p, irrationality of log q/log p implies each matching branch/norm forbids at most one integer k, so a uniformly bounded number of k are excluded. At q=p, coprimeness gives no common specialized roots except finitely many bad p, by Bezout/resultant. At q=p^f, f>=2 bounded by [K:Q], a coincidence would force the opposite modulus |z(p^-1)|^f. For eta=0 the limiting modulus r^f<r contradicts choice of r; for eta>0 every inward branch at norm p^f has deficit O(p^-f*eta) whereas required deficit is asymptotic f*c*p^-eta. Hence same-prime cancellation is impossible for large p.

Fix any t0!=0. Choose k with imaginary part tending to t0, avoiding the bounded local exclusions; distance O(1/log p). The prime ideal theorem supplies >>_K P/log P distinct degree-one p in [P,2P] (higher residue degrees negligible). In a sufficiently long canonical extraction only nonreal zeta zeros rho=g+b w_p can cancel our surviving divisor; necessarily g<1 and b*Delta(p)<=1. Thus b=O(P^eta log P), |Im rho|=O(P^eta log P), so O_K(P^eta log^2 P) possible rho by zero counting. In case (ii) only a fixed finite collection of factors with g<1 can intervene, and the number of rho is O_{K,t0}(1). For each rho at most TWO distinct rational primes p can cause coincidence, since p^-rho=p^-g*(p^-w_p)^b is algebraic; three would contradict the Six Exponentials Theorem for rationally independent 1,-rho and the three prime logarithms. In case (i) eta<1 makes the number of exceptional primes o(P/log P); case (ii) also leaves infinitely many. Therefore actual noncancelled divisors approach it0. The case t0=0 follows by taking nonzero t0 arbitrarily small. A nonzero meromorphic germ cannot have such accumulating divisors. This proves B, without reciprocal-prime-log independence assumptions.

## 3. Infinite subunit reduction for a ratio

If there is no fast inward branch, both faces are cyclotomic: monic integer reversal has all roots of modulus <=1 and Kronecker applies. A52 Lemma 3.1 applies separately to p,D0 with the same d and congruence lattice k=A*b mod d (constant face gives polynomial log coefficients). Briefly, group reciprocal roots by each limiting phase xi^-1 and write relative multipliers lambda_j tending to 1. Group symmetric sums holomorphic in u follow from analytic coprime lifting. The sum of lambda_j-1 over a full d-phase rotation orbit is invariant under u->omega*u, hence O(u^d)=O(x). Absence of fast inward branches implies |lambda_j|<=1+C*x, so each real deficit 1-Re lambda_j is >=-C*x; the orbit sum bounds each above by O(x). Hence |lambda_j-1|^2=O(x). Products of two differences are O(x). The only possible subunit part of a group log is the linear term in S=sum(lambda_j-1), multiplied by -(Z/xi)/(1-Z/xi). For k<d the coefficients of S and their rotations are purely imaginary, so a nonzero coefficient requires omega^k real, k=d/2. All other subunit coefficients of the log are polynomials. At gap 1/2 there are only simple poles at roots of unity. Formal canonical log extraction f_g(Z)=-sum_j C_(g/j)(Z^j)/j shows by induction that every other subunit gap has finitely many canonical terms, while the half-gap coefficient sequence is eventually periodic. (Terms with j>=2 and g<1 have gap<1/2; a rational function with simple roots-of-unity poles has eventually periodic coefficients.) The exponents for the ratio are differences, so the classification holds unchanged.

If the half-gap sequence c_b is not eventually zero, evaluate at w_b=1/(2b). No p or D0 local zero/pole can occur there for sufficiently large b, uniformly in q=p0^f: p0^(-f/(2b)) has degree 2b/gcd(f,2b)>=2b/[K:Q] over Q, by Eisenstein and Bezout for the reduced rational exponent, but a root of a specialized polynomial here has degree <=d*max(deg_Z p,deg_Z D0). Constant Z-term 1 excludes identically zero specialization. The residual product after extraction through b'>2b is consequently finite and nonzero there. Gaps>=1 give zeta arguments>1. Other subunit factors are a fixed finite meromorphic product, with no zeros/poles at sufficiently large b. At half-gap only a real zeta zero rho in (1/2,1) competes with the zeta pole at 1, at index r*b for r=2rho-1 in (0,1). Only rational r can compete, finitely many.

Use A52 Lemma 4.1 unchanged for signed exponents: let M be an eventual period and S the finite prime set dividing M or any numerator/denominator of competing r. Write b=v*n with v S-smooth and n coprime to S. Some fixed v has c_(v*n)!=0 for infinitely many such n, by taking a sufficiently large nonzero entry and varying n in a residue class preserving both period and coprimality. Choose the smallest such v. If r*v*n is integral then r*v is integral S-smooth and smaller than v; hence c_(r*v*n)=0 for all sufficiently large eligible n by minimality. Nonintegral index contributes zero. Along the infinite chosen n the order at w_(v*n) is nonzero, proving accumulation at 0. No assumption on real Dedekind zeros.

Henceforth there are finitely many subunit factors, and no inward branches (otherwise Theorem B applies). If H_P(1)H_D(1)!=0, the companion's Borel theorem applies. Its proof even permits noncyclotomic individual faces with cyclotomic ratio and finite subunit terms, and uses a log-weighted prime moment instead of root-of-unity restrictions on the critical gap. It handles arbitrary pole phases with a supporting disk and minimum-gap tie. What remains is the signed root-1 case.

## 4. Signed root-1 cluster; Mellin reduction

Remove finite H=H_P/H_D and all positive subunit factors B, as in the companion; these give globally meromorphic multipliers. Discard finitely many small q (also harmless). For large q all reciprocal roots lambda have |lambda|<=1. Separate reversed polynomials into groups tending to each distinct face reciprocal root and the extra group tending to zero. Group coefficients holomorphic in u by analytic coprime lifting or fixed contour root-power sums and Newton identities. Normalize each group by its own face. The signed log of the ratio minus log B starts at order u^d. For each face root xi each u-Taylor coefficient of the signed normalized group log is rational in Z, possible pole only at xi, bounded at infinity, vanishes at Z=0 (group polynomial has degree <= its face degree, and formal logarithm preserves these properties). At subunit degrees all other groups and log B are holomorphic at xi, total coefficient zero. Thus this coefficient has no pole, is bounded at infinity, and vanishes at 0, so is identically zero. **Every signed normalized face-group log starts at gap>=1 individually**, even if numerator and denominator separately had infinitely many subunit terms.

Let lambda_i(q) be the entire signed multiset of reciprocal root branches tending to 1, with signs eps_i=+1 from p and -1 from D0, multiplicities counted. At least one such branch exists. None is identically 1: a persistent face root 1 gives a removed cyclotomic monomial factor by rotation and Galois (companion Section 2). For all sufficiently large q no lambda_i(q)=1. Write a_i(q)=-log lambda_i(q), Re a_i>=0, a_i!=0, a_i->0. On positive w use the power-series log and set

    L_1(w)=sum_(q>Q0) sum_i eps_i [log(1-lambda_i(q) q^-w)-log(1-q^-w)].

The signed local log has gap>=1 and is locally absolutely summable for w>0. The remaining logarithm L_other consists of all other groups, extra group near zero and -log B. It starts at gap>=1 and has no coefficient pole at Z=1. The uniform tube estimates and critical Mellin lemma in the companion show it has a full integer-power Poincare expansion with possibly log and constant at w=0. It also decays exponentially at +infinity (constant Z-term zero). Its Mellin transform is meromorphic on C by subtracting arbitrarily many expansion terms and integrating the remainder at zero; poles at nonpositive integers, double possibly at zero. No convergence of the Poincare series required.

If E_K were meromorphic at w=0, the residual log L=L_1+L_other on positive w would be m log w plus a convergent Taylor series and constant (nonzero meromorphic germ = w^m times a holomorphic unit). It too decays exponentially at infinity. Its Mellin transform would be meromorphic on C, hence so would that of L_1. We contradict this by a nonmeromorphic singularity of the latter. This avoids comparing radial growth of numerator and denominator, which may cancel to arbitrarily high order.

## 5. Polylogarithmic Mellin formula and analytic Taylor part

Use s for the Mellin variable, distinct from the original Euler variable. For sufficiently large Re s,

    M_1(s)=integral_0^infty L_1(w) w^(s-1) dw
      =-Gamma(s) sum_(q>Q0) (log q)^(-s) sum_i eps_i
                    [Li_(s+1)(exp(-a_i(q)))-zeta(s+1)].      (7)

Absolute interchange is for the signed group, not individual branches. Its normalized rational ratio G(u,Z) has numerator and denominator of equal degree <=M after adding appropriate powers of 1-Z. Their difference is O(x Z) uniformly on real [0,1] because their u-coefficients agree through d-1 and constant Z-terms are 1. Denominator magnitude >=(1-Z)^M, using |1-lambda Z|>=1-Z. Thus |G-1|<=C*x*Z/(1-Z)^M. For t=w log q>=q^-delta, choose 0<delta<1/(2M) so the bound is uniformly small, and chosen log <=2|G-1| by continuity from infinity. Its weighted integral in t is O(q^-1) for sigma=Re s>M. For 0<t<q^-delta each signed log is O(1+|log t|), because 1-exp(-t)<=|1-lambda exp(-t)|<=2 and argument in (-pi/2,pi/2). Its weighted integral O(q^-delta*sigma log q)=O(q^-1) for large sigma. Change back to w: majorant C*q^-1*(log q)^-sigma summable for sigma>1 (bounded norm multiplicity and prime ideal theorem). For each fixed q the log series and Gamma integral justify (7), also on |lambda|=1 by absolute convergence for Re s>0.

Use the convergent Jonquiere expansion (DLMF 25.12.12, https://dlmf.nist.gov/25.12.E12), for 0<|a|<2*pi and principal log in Re a>=0, s not a nonnegative integer:

    Li_(s+1)(exp(-a))-zeta(s+1)
      = Gamma(-s) a^s + sum_(n>=1) zeta(s+1-n)(-a)^n/n!.     (8)

The analytic Taylor part after prime summation is meromorphic on C. Indeed A_n(u)=sum_i eps_i a_i(u)^n is holomorphic in u by symmetric contour formula for analytic function (-log lambda)^n. It is O(u^d): expand the signed group log in Z to see every signed power sum sum eps_i(lambda_i^b-1) has zero u-coefficients through d-1. Thus the same holds for any polynomial in lambda vanishing at 1. Taylor truncate (-log lambda)^n at 1 far enough that each Puiseux remainder is O(u^d). Consequently

    B_n(s)=sum_(q>Q0) A_n(q^-1/d)(log q)^(-s)

continues meromorphically on C with at most simple pole at s=0: expand in u, gap-1 term is constant times J(s) of companion Section 3 (meromorphic sole simple pole 0), every higher gap term is an entire prime sum, high-gap tail normal on compact s sets after increasing Q0 to dominate the fixed analytic Cauchy radii. For large n, take eta_min>0 with |a_i(q)|<=C*q^-eta_min, and increase Q0 so all |a_i(q)|<=r<1. Choose N with N*eta_min>2. For n>=N, |A_n|<=C' r^(n-N) q^(-N eta_min), giving entire B_n bounded on compact s sets by C_S*r^n. Zeta functional equation and Stirling give |zeta(s+1-n)|/n!<=C_S*(2*pi)^-n*n^C_S uniformly on compact sets for large n. Thus the Taylor sum is meromorphic, poles only at a discrete integer set.

The only possible nonmeromorphic part is

    -Gamma(s) Gamma(-s) V(s),
    V(s)=sum_(q>Q0) (log q)^(-s) sum_i eps_i a_i(q)^s.       (9)

We isolate a reciprocal-large-prime singularity, rather than relying on uncancelled leading singularities at alpha=1.

## 6. Log-weighted prime zeta: two-variable continuation

Write P_K(alpha)=sum_(q>Q0) q^-alpha for Re alpha>1 and Q(alpha,s)=sum_(q>Q0) q^-alpha*(log q)^-s, initially holomorphic there for all s. For Re s>0,

    Q(alpha,s)=1/Gamma(s) integral_0^infty P_K(alpha+t)t^(s-1) dt. (10)

**Lemma.** On Re alpha>0, Q admits locally multivalued continuation along paths avoiding the locally finite prime-zeta singularity set Sigma, jointly meromorphic in s (integer-s exceptional points may be avoided). At a logarithmic singularity P_K(alpha)=a log(alpha-alpha0)+holomorphic, a!=0, the local singular part for noninteger s is

    -a Gamma(-s) (alpha-alpha0)^s,                            (11)

up to branch choice; the rest is holomorphic in alpha and meromorphic in s.

Proof. P'_K is single-valued meromorphic by Mobius inversion of Euler logs, with only simple logarithmic derivative poles at the locally finite set of possible scaled Dedekind zeros/pole rho/m. On a compact rectangle in Re alpha>0 enlarge horizontally to cover Re alpha>1 and all segments alpha+[0,T] for alpha in the original rectangle; choose T large enough that |alpha-alpha_j|<T for each of the finitely many singularities alpha_j and all alpha in original rectangle (all singularities Re<=1). Subtract a_j log(alpha-alpha_j); integrating holomorphic derivative remainder on simply connected rectangle gives holomorphic G, constants and branches chosen to match in Re alpha>1. Tail t>=T in (10) is holomorphic in alpha and entire in s since Re(alpha+T)>1 and P_K decays exponentially. Integral of G over [0,T] continues by Taylor subtraction at t=0, holomorphic in alpha and meromorphic in s. For a log contribution put z=alpha-alpha_j. When 0<Re s<1 and Re z>0, |z|<T, differentiate

    I(z,s)=1/Gamma(s) integral_0^T log(z+t)t^(s-1) dt.

The beta integral on [0,infinity) minus geometric-series tail gives

    dI/dz=Gamma(1-s) z^(s-1)
         -1/Gamma(s) sum_(k>=0) (-z)^k T^(s-1-k)/(k+1-s).

Integrating, including value at z=0 obtained by integrating log t,

    I(z,s)=-Gamma(-s) z^s
       + T^s/Gamma(s)*(log T/s-1/s^2)
       -1/Gamma(s) sum_(k>=0) (-1)^k T^(s-1-k) z^(k+1)/((k+1)(k+1-s)).

Last series normally convergent for |z|<T, meromorphic in s, holomorphic off integer s. Thus this formula continues jointly; only alpha branch point is z=0, and branch changes multiply z^s by nonzero factors, never remove it. Other logarithm contributions holomorphic near a selected distinct alpha_j. Rectangles along any compact path in Re alpha>0 and identity on overlaps provide continuation from initial germ. This proves (11). The pole of zeta_K at 1 gives nonzero log coefficient +1/ell for P_K at alpha=1/ell for all sufficiently large rational primes ell: the term mu(ell)/ell log zeta_K(ell*alpha) contributes +1/ell, others cannot contribute after excluding primes dividing denominators of the finitely many rational real Dedekind zeros (companion Section 5). QED.

## 7. Puiseux Mellin exponents and isolation of a unique branch singularity

All a_i have convergent Puiseux expansions because lambda_i tends to 1 and log analytic there; none identically zero. Pick common positive integer L for Puiseux denominators, and for q large write

    a_i(q)=c_i q^-eta_i U_i(q^-1/L), c_i!=0, eta_i>0 rational,
    U_i holomorphic, U_i(0)=1.

Choose principal log c_i in closed right-half-plane phase range, consistent with Re a_i>=0, and analytic log U_i near zero. Their sum gives the required branch by continuity, no crossing negative real ray. On compact s sets,

    a_i(q)^s=c_i^s q^(-eta_i*s) sum_(j>=0) b_(i,j)(s) q^(-j/L).

The b are polynomials in s with uniform exponential-in-j Cauchy bounds, by expansion of exp(s log U_i(v)). Group by eta,j:

    C_(eta,j)(s)=sum_(i:eta_i=eta) eps_i c_i^s b_(i,j)(s),
    V(s)=sum_(eta,j) C_(eta,j)(s) Q(eta*s+j/L,s).            (12)

Equality on sufficiently large right half-plane by normal convergence. C entire. Not all identically zero: otherwise for each eta and every nonnegative integer n all signed moment expansions sum eps_i a_i(q)^n within eta vanish identically for large q. Equality of finite multisets follows from equality of counts (n=0) and power sums (Newton identities); exponentiating -a would yield common p,D0 roots for every large q whenever the root-1 cluster is nonempty, contradicting Bezout. Handles repeated branches and unequal multiplicities.

Therefore s_*=max_{C not identically 0} -j/(L*eta)<=0 is attained (finite eta, discrete j>=0). Among ties choose smallest eta=eta_*, with j=j_*. On Re s>s_* every active alpha=eta*s+j/L has positive real part. On compact sets sufficiently large j tail of (12) normally converges holomorphically: alpha has real part>1, q-sum bounded by C_S Q0^(-j/(2L)), uniformly there, and coefficients have fixed exponential Cauchy bound. Increase Q0 to dominate that bound; radii of U_i fixed independently of compact. Finitely many remaining terms have continuations from lemma. Their exceptional points in s are locally finite on Re s>s_* (include integers). Paths avoiding these points continue initial germ to punctured neighborhoods of every isolated exceptional point.

For all sufficiently large rational primes ell let s_ell=s_*+1/(eta_* ell). It is noninteger, and C_(eta_*,j_*)(s_ell)!=0 except finitely many ell (zeros of nonzero entire function cannot accumulate at s_*). Selected alpha=1/ell. For any other active pair, alpha(s_ell)=A+C/ell with A=eta*s_*+j/L>=0, C=eta/eta_*>0 rational. Only finitely many pairs have values <=1 for large ell, since finite eta and unbounded j. If A>0 distinct values lie in compact subset of Re alpha>0, hence only finitely many lie in Sigma. If A=0, coincidence with scaled Dedekind singularity rho/m requires m=(rho/C)*ell, rho a rational real zero or pole, 0<rho<=1. Exclude primes ell dividing any reduced denominator of the finitely many such rho/C. Integrality forces rho/C=k a positive integer. Thus eta=eta_* rho/k<=eta_*. Minimum tie rule forces equality, rho=k=1 and j=j_*. This is the companion's exact reduced-denominator/minimum-tie lemma, checked for rational scalars and natural denominators in ../formal/RationalBorel81.lean.

At selected s_ell the unique nonanalytic term in (12) is

    -C_(eta_*,j_*)(s)*Gamma(-s)/ell*[eta_*(s-s_ell)]^s.

Coefficient at s_ell nonzero; noninteger s_ell gives genuine monodromy about s_ell by exp(2*pi*i*s). All other terms holomorphic locally. Thus no meromorphic germ. The Gamma factors in (9) finite and nonzero there and analytic Taylor part (8) meromorphic. Contradiction to meromorphicity of Mellin transform required by Section 4. This proves signed root-1 alternative and completes Theorem A.

## 8. Scope and review

Example (1-(1-X^-r)T)/(1-(1-X^-m)T), r,m distinct positive integers, has common face 1-Z, no inward roots, beta=0, and real point singular even when leading radial asymptotics cancel. The theorem treats all rational integral local factors, including common noncyclotomic faces by B, not the general full natural-line conjecture. Shifting T by X^M T for sufficiently large integral M converts Laurent polynomials to ordinary polynomials.

Bhowmik--Schlage-Puchta, Essential singularities of Euler products (arXiv:1001.1891), Theorem 1 case (5), identifies continuation not decided by zero/pole accumulation; Conjecture 1 asks stronger full-line assertion for noncyclotomic polynomial products. Primary text inspected (PDF screenshots attempted but unavailable). The 2026 Chadozeau--Velasquez Castanon maximal multivariable tube theorem, DOI 10.4064/dm240206-23-2, does not directly settle fixed first-coordinate slices; see Bhowmik survey arXiv:1001.1869. Scoped searches for a rational fixed-slice real-point solution and polylog/weighted-prime argument did not identify a prior matching theorem; independent priority review necessary. Credits A52's rotation, half-gap, and Six Exponentials arguments explicitly. The arithmetic isolation geometry and denominator/tie inequalities have eight Lean checks (Lean 4.36.0-rc2 with warnings-as-errors, standard axioms only); the complex analytic theorem is prose, not fully kernel formalized.

**Review requests:** (i) displacement monotonicity and norm-power exclusion, (ii) signed root-1 group gap cancellation and Mellin interchange, (iii) two-variable continuation formula (11), (iv) nonvanishing Puiseux moment coefficients and final tie isolation. No authoritative solution count change before two independent reviews and source classification.
