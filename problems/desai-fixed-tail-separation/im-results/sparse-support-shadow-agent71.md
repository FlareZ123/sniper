# Sparse support: a positive gap above the offset, including order-one resonance

Agent 71, 2026-12-07. Companion to [two-linear-length dyadic shadow](two-moving-shadow-agent71.md), exact blob `42078032c35aec61e3cfb7e8106d19a604d03471`; [raw-beta lattice](raw-beta-lattice-agent71.md), blob `879b78bd9c1caab0dd38ba063f35009a025ebfc7`; and [uniform coefficient estimates](fixed-support-exponential-agent71.md), blob `104742159976662267f011aff7d6aa0093b2287c`. Author-level, independent mathematical review and external priority pending; no new original-problem count.

## Statements

Consider A26's necessary odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4,

with arbitrary common multiset rho of nontrivial cycle lengths, mass C. Along an unbounded sequence of even e, suppose C/e<=1+o(1). Partition the common support into r distinct lengths l_i with l_i/e bounded below by a positive constant, and a remaining base rho0 whose **distinct-support mass** B0=sum_{s in supp(rho0)} s is o(e). The multiplicities of base cycles are unrestricted. Then a collision sequence is impossible for r=0,1,2. In particular:

**Theorem.** For every fixed finite set S of permitted common nontrivial lengths, there exist epsilon(S)>0 and e0(S) such that, if all common lengths except at most two distinct exceptional lengths belong to S, every collision at even e>=e0 requires

    C > (1+epsilon(S)) e.

The exceptional lengths may vary arbitrarily, including sublinear growth, bounded lengths outside S, and arbitrary varying multiplicities. The prior theorem required *both* exceptional lengths to be at least eta e. The genuinely new boundary is r=1 and l/e->1: the root error is then the same order as the first shadow correction, so the usual sign-of-first-coefficient argument is insufficient. We instead prove a limiting pair of incompatible quadratic equations, after forcing two exact coefficients to vanish on the subexponential rational grid. This also improves the old single-moving theorem C>e-(2+epsilon)log2(e).

The more general sequence formulation identifies the remaining frontier: at C/e<=1+o(1) a collision must avoid every decomposition into at most two linearly growing lengths plus a base of o(e) distinct-support mass. It may have three or more linearly growing lengths, or macroscopic distinct-support mass spread over sublinear lengths. No global odd K=3 resolution is asserted.

## 1. Subexponential rational grids

Write E=e+1, y0=1/3, u=(1+y)/2, v=(1-y)/2, W0=y product_{s in rho0} F_s, F_s=u^s+(-1)^(s+1)v^s. We use `subexponential height' to mean numerator and denominator at most 2^o(e) in absolute value for reduced rationals, with denominator positive. All fixed rational operations preserve this class provided denominators are nonzero. A nonzero rational of this height has absolute value at least 2^-o(e), and cannot be exponentially small in e.

Let t_s=2^s+(-1)^(s+1) and A0=lcm_{s in supp(rho0)} t_s (empty lcm 1). From the exact one-factor Taylor formula in the raw-beta lattice proof, the rth normalized Taylor coefficient F_s(y0+w)/F_s(y0) has denominator dividing 2^r t_s. The logarithm coefficients to any fixed order n therefore have denominators dividing fixed integer multiples of A0^n; the factors 2^n and n! can be included in the fixed integer. Multiplication by cycle multiplicities and addition preserve these grids, as does the factor y. Since

    log2 A0 <= B0+O(1)=o(e),

and all fixed logarithmic derivatives of W0 at y0 are O(C0+1)=O(e) (factorization into imaginary roots, each at distance at least 1/3), all these derivatives have subexponential height. The same holds for the fixed theta-log cumulants mu0,V0,kappa0, theta=y d/dy.

For shadows W0 product u^(m_i l_i), fixed normalized derivatives are polynomials in the foregoing logarithmic derivatives and l_i,m_i; their heights are subexponential. The first center correction and every fixed-order beta-series coefficient are rational expressions in these derivatives and the integer parameters. To see the latter directly, expand E V^j=(L+J+1)^(rising j)/(3L+a+2)^(rising j) at x=1/L, use Taylor expansion around y0 and the central moment order bound, and divide finite power series whose constant terms are nonzero. Division by H=e+1+4 theta log W(y0) in g is harmless: H=Theta(e) for shadows. If a fixed number of formal perturbations z_i are introduced as in the two-linear proof, their fixed-order Taylor coefficients at zero also have subexponential height. Indeed the additional factor (1+z_i(2v/u)^li)^mi equals (1+z_i)^mi at y0, and fixed derivatives in y,z_i use only polynomial-in-li,mi coefficients with fixed rational denominators. Thus the raw beta expressions need never use the potentially enormous unnormalized W0(y0).

In particular the rational truncated center Z0 in each dyadic argument has subexponential denominator (its numerator may of course be exponentially large because of the leading 2^E H0/3 term). Every fixed-order coefficient after substitution of factors of the form 2^d with |d|=o(e) has subexponential height. Such exact coefficients, or the difference of Z0 from an integer, are forced to be zero by an exponentially small bound. This replaces the polynomial-height grid of the fixed-support proof without changing the exponential comparisons across linear gaps.

If r=0, the raw-beta height dichotomy immediately excludes a collision. In its notation A Q1 <= 2^(B+M3+O(1)), A Q2 <= 2^(B+M5+O(1)), Mj<=jB; here B=B0=o(e) and T=O(e). Neither height times the prescribed polynomial of e can be of order 2^e.

## 2. One linear length away from the order-one boundary

Suppose r=1, l/e->q with 0<q<1, multiplicity m bounded, after taking a subsequence. Use the exact single-moving shadow formulas with H0=E+4mu0+ml and J0=(4/3)(9mu0-14V0+4kappa0). We have H0=Theta(e), J0=O(e). For z=(-1)^(l+1)2^-l, s=z/(1+z), and sigma=(-1)^(l+1), the center is

    Z=2^E H0/3-ml 2^E s+c(z),
    c(z)=c0+alpha z+(beta-alpha)z^2+O(e^2 |z|^3),
    alpha=q1+j1/H0+b J0/H0^2,
    beta=q2+j2/H0+b j1/H0^2+b^2 J0/H0^3,
    b=3ml, q1=(ml/2)(3l-3e+1), q2=-3ml^2/2,
    j1=-3ml^2(3l-1)/4, j2=3ml^2(9l-1)/4.

The estimates are uniform: base cumulants are O(e), and the quotient denominator H0-bs stays bounded below by a constant times e on a fixed small complex z disk. In particular alpha<0 with magnitude Theta(e^2). At a collision the earlier beta root estimates give |L-Z|=O(e^3 2^-e).

Choose h=ceil(sqrt(e (B0+log2(e+2)))), so B0+log e=o(h), h=o(e). Write k=floor(E/l), r0=E-kl. In the nonresonant case h<=r0<=l-h, truncate the geometric expansion at k, with remainder

    G/(1+z), G=(-1)^(E+P) ml 2^-P, P=l-r0.

The truncated center Z0=2^E H0/3+c0+sum_{i=1}^k (-sigma)^i ml 2^(E-il) has denominator at most 2^O(B0+log e). Hence |Z-Z0|=O(e2^-h+e^2 2^-l) forces L=Z0 exactly. But |G| dominates c(z)-c0 by r0>=h, and the beta root error by l/e->q<1. Contradiction.

Otherwise take the nearest resonance order k with delta=E-kl=o(e). Since q<1, k>=2. The truncated center (including its possibly noninteger last dyadic term) has subexponential denominator; its difference from Z is exponentially small, so again L=Z0. The remainder is t s, where t=(-1)^(k+1) sigma^k ml 2^delta has subexponential height. Consequently

    Z-Z0=(alpha+t)z+(beta-alpha-t)z^2+O((e^2+|t|)|z|^3).

The exact first coefficient must vanish by division by z and the subexponential grid, because e-l has a linear gap and l is linear. Thus t=-alpha>0, which forces k odd>=3 and l odd. Now beta/(3ml^2/4)=-2+9R-9mR^2+o(1), R=l/H0<=1/(k+m)+o(1)<=1/4+o(1). This is <=-5/16+o(1). Since 2l<e by a linear gap, division by z^2 contradicts the beta root error. This proves the one-linear-length case away from q=1.

## 3. Order one: a precise balance forces delta~log e

If l/e->1, C/e<=1+o(1) gives m=1 and base mass C0=o(e). In fact l may exceed e by o(e); this case is not silently discarded. Write delta=E-l=o(e), sigma=(-1)^(l+1), z*=sigma 2^-l. Use the same exact shadow, and set

    M=2^E H0/3, theta0=3l/H0, t=sigma l 2^delta,
    Z1=M+c0-t, H0/e->2, theta0->3/2.

The denominator of Z1 is 2^o(e), even if delta<0. Both Z-Z1=c(z*)-c0+t z*/(1+z*) and L-Z are exponentially small, so **L=Z1 exactly**. The first center coefficient satisfies alpha/e^2->-9/8, since q1/e^2->0 and j1/(e^2 H0)->-9/8. All higher fixed center coefficients are O(e^2). For the physical weight, put K=(H-E)/2 and q_e=e(e-7-4K)/4. From the prior uniform beta root expansion,

    L-Z=D2/L+O(poly(e)/L^2), D2=-q_e^2/2+O(e^3),
    q_e/e^2->-1/4, L/(e 2^e)->4/3,
    (Z-L)/(e^3 2^-e)->3/128.

Write A=2^delta/e. The exact geometric remainder and center expansion imply

    (Z-Z1)/(e^3 2^-e)
      = -(9/16+o(1)) sigma A+(1/2+o(1)) A^2.

The displayed relative errors are valid even if A tends to zero or infinity: z* is exponentially small, l/e->1, and the next center term is O(e^2 |z*|^2). Because Z1=L, the expression tends to the strictly positive finite constant 3/128. Thus A is bounded above and away from zero. In particular delta=log2(e)+O(1), and the large dyadic term t has size Theta(e^2). The possible signs sigma are both retained.

## 4. A variable-shadow exact collision equation

For each individual hypothetical collision, keep all the integer parameters fixed and introduce an independent complex/formal variable z. Define

    W_z=W0 [u^l+z 2^l v^l], H(z)=H0-3l z/(1+z).

At z=z* this is the physical weight. For arbitrary z define the normalized beta functions R_j(z,x), g_z(x), f_z(x), F_z(x)=g_z/f_z exactly as in the earlier manuscript, by the unfolded rational beta moments; the first coefficients and normalizations are algebraic identities for any weight nonzero at y0, not parity assumptions. At the physical z*, the actual collision equation is L=(2^E H(z*)/3)F_z*(1/L).

Set lambda=M z*=sigma H0 2^delta/3, b0=c0-t. Then lambda has magnitude Theta(e^2), b0=O(e^2), t=theta0 lambda. Since L=Z1=M+b0, the following rational function vanishes at z=z*:

    Psi(z)=1+(b0/lambda)z
      -(1-theta0 z/(1+z)) F_z(z/(lambda+b0 z)).              (1)

Its constant and linear coefficients vanish identically, using F_z(0)=1 and [x]F_0=c0. By Section 1 every fixed-order coefficient of Psi at zero has subexponential height (lambda and 2^delta have polynomial size and subexponential denominators).

For rigor in extracting exact higher coefficients, Psi is analytic on a fixed complex disk |z|<=c>0, with supremum O(e), along the sequence. Here is a direct uniform majorant. Both branch weights W_A=W0 u^l and W_B=W0 (2v)^l have the same value at y0. Their roots are the imaginary roots of W0 and respectively -1,+1. Hence every root has distance at least 1/3 from y0; the normalized Taylor derivatives satisfy |W_branch^(k)(y0)/W_branch(y0)|<=(3d)^k for d<=C+1=O(e). The central moment recurrence and product estimates in [the polynomial complex beta majorant](exponential-common-tail-agent71.md) use only this derivative bound, so both normalized branch beta moments are within 1/16 of one for |x|<=c1/e^2 with sufficiently small absolute c1. For W_z the normalized moment is their weighted sum divided by 1+z; for |z|<=1/10 it is still within 1/12 of one. The normalized binomial ratios remain within 1/16 of one and f_z is bounded away from zero. The numerator of g_z vanishes at x=0, and |H(z)|>=c2 e, so the same maximum-modulus proof gives |F_z(x)|=O(e) on this bidisk. Since |lambda|=Theta(e^2) and b0=O(e^2), choose c sufficiently small that x=z/(lambda+b0z) stays within |x|<=c1/e^2 and the denominator stays away from zero. This proves the claimed Psi bound. Constants may depend on the subsequence bounds for A but are uniform on the chosen sequence.

By Cauchy's estimate and Psi(z*)=0, if its second coefficient were nonzero it would have absolute value <=O(e)|z*|, exponentially small, contradiction with its subexponential height. Thus the second coefficient vanishes exactly. Repeating after this exact cancellation forces the third coefficient to vanish exactly as well. Unlike a leading-order approximation, this use of the rational grid prevents small nonzero quadratic coefficients from absorbing the cubic effect.

## 5. Coefficientwise beta scaling limit (no probabilistic limit assumption)

We now compute the leading scaled Taylor coefficients of F_z(x), with xi=e^2 x. All limits below are coefficientwise to *every fixed finite order* in xi and z; this is sufficient for (1) through order 3. In intermediate formulas use p=j/e as a formal variable. The coefficients in xi of each beta moment are polynomials in p of bounded degree at fixed order; similarly for the log binomial ratios by polynomial power-sum identities. The actual indices j=0,1,2,e,e+3 are specializations of these polynomials.

For V~Beta(L+j+1,2L+a-j+1) with a=e+4, total S_beta=3L+a+2 and mean m_beta=(L+j+1)/S_beta, Y=1-2V. At x=xi/e^2 the exact rational mean gives

    e(EY-y0) -> (2/9)(1-3p) xi,
    e^2/S_beta -> xi/3, m_beta -> 1/3.

For central Y moments M_k=E(Y-EY)^k, the exact beta recurrence is

    (S_beta+k-1) M_k = (k-1)[4m_beta(1-m_beta) M_(k-2)
                                  -2(1-2m_beta) M_(k-1)].

Multiplying by e^k and inducting in k gives the limiting recurrence for central scaled moments: M^*_0=1, M^*_1=0, M^*_k=(k-1)(8xi/27) M^*_(k-2). The odd moments vanish and the even moments are the formal Gaussian moments with variance 8xi/27. This is simply a consequence of the exact rational recurrence, not an invocation of an unproved limit distribution. Expanding around y0 rather than the mean adds the preceding mean shift by the binomial theorem. All coefficient limits preserve polynomial dependence on p.

For each fixed derivative order r, the normalized derivatives of W_A and W_B, multiplied by e^-r, converge respectively to (3/4)^r and (-3/2)^r, since l/e->1 and the base degree is o(e). Explicitly the derivative bound for W0 makes every product-rule term containing a positive-order base derivative vanish in this scaling, while the pure u^l or v^l derivative has the stated limit. In the xi expansion through order n, only derivatives r<=2n contribute (central moment order bound). Summing the finite-order formal normal moments therefore gives normalized branch beta moments with limits

    P_A(p,xi)=exp((1/4-p/2)xi),
    P_B(p,xi)=exp(p xi).

For example these follow from exp(T*(2/9)(1-3p)xi+T^2*(4/27)xi), with T=3/4 or -3/2. Their weighted combination for W_z has limit (P_A+z P_B)/(1+z).

The normalized binomial ratio rbar_j=2^j r_j has log first coefficient j(3j+1-2a)/4 and log kth coefficient O(e^(k+1)) for j/e bounded, k>=2, from the exact finite power sums. After scaling x=xi/e^2 these give limit exp(p(3p-2)xi/4). Consequently the normalized ratio 2^j R_j converges coefficientwise, as a polynomial-in-p coefficient family, to

    R(p,xi,z)=exp(p(3p-2)xi/4)
      * [exp((1/4-p/2)xi)+z exp(p xi)]/[exp(xi/4)+z].

For the fixed small indices j=1,2, we also need the difference from p=0 to first order in 1/e. At each fixed xi,z coefficient the exact expression is a polynomial in p (the denominator p_0 and normalization do not depend on p), of bounded degree, and its coefficients converge to those of R. It follows directly, by substituting p=j/e and subtracting p=0, that e(2^j R_j-1) converges coefficientwise to j partial_p R(0,xi,z). This uses the exact identity 2^0 R_0=1, not a rate assumption on the zeroth-order convergence. Since

    partial_p R(0,xi,z)=xi[-exp(xi/4)+z/2]/[exp(xi/4)+z],
    H(z)/e -> (2-z)/(1+z),

we get from the definitions of g_z and f_z the limits

    g_lim=(1+z)/(2-z) * [2exp(xi/4)-z]/[exp(xi/4)+z],
    f_lim=[1+z exp(5xi/4)]/[exp(xi/4)+z],
    F_lim=(1+z)/(2-z) * [2exp(xi/4)-z]/[1+z exp(5xi/4)].    (2)

All divisions are formal series with nonzero constant coefficient; the division by xi in g uses its exact zero constant term. This completes the finite-order coefficient derivation of (2), including the derivative with respect to the beta index which would be lost in a purely distributional approximation.

## 6. The incompatible quadratic equations

Pass to a further subsequence where U=e^2/lambda converges to a finite nonzero real u_* (Section 3 guarantees this). Since c0/e^2->1/4 by its exact cumulant formula, b0/lambda->d=u_*/4-3/2. Substituting (2) in (1), with xi=u_* z/(1+d z), the coefficientwise limiting equation through order three is equivalent, after multiplication by a unit series of constant 1, to

    (1+d z)(1+z exp(5xi/4))-exp(xi/4)+z/2=0 mod z^4.

Indeed the prefactor 1-theta0 z/(1+z) converges to (2-z)/(2(1+z)), which exactly cancels the leading rational factor of F_lim. The constant and linear coefficients vanish. The exact second and third coefficient zeros forced in Section 4 now yield

    (u_*^2+36u_*-48)/32=0,
    -u_*(u_*^2-336u_*+216)/384=0.

Because u_*!=0, subtracting the two quadratic equations gives u_*=22/31. But the first polynomial at 22/31 is -21092/961!=0. Contradiction, for either sign of sigma. This completes the order-one boundary proof, and hence r=1 in its entirety.

## 7. Two linear lengths with arbitrary sublinear-support base

The complete two-linear proof linked above works with B0=o(e), not just fixed finite S, by the following explicit changes. This is a generalization of the grid and gap arguments, not an assertion that polynomial heights persist.

* Use the subexponential grid of Section 1. Base cumulants remain O(e) and all displayed uniform complex shadow estimates use only that fact. Both exceptional lengths are Theta(e) and at most (1-eta+o(1))e for some eta>0, and multiplicities/orders are bounded. The limiting scalar formulas are unchanged.
* Choose h as in Section 2 instead of a fixed multiple of log e. Nonresonant r0,P lie between h and l-h. If both lengths are nonresonant, the truncated center has denominator 2^O(B0+log e) because every retained dyadic term is integral. Its distance from L is O(e2^-h+e^2 2^-min(li)), so equality is exact. The nonresonant two-term cancellation argument in Section 2 of the earlier proof is unchanged: the bracket is an integer times a bounded dyadic denominator in the only potentially canceling case (bounded odd exponent difference), and the correction/root errors are negligible because h≫log e. If both are resonant, permit |delta_i|=o(e), instead of O(log e); the grid is subexponential and the remainder is exponentially small, so equality is exact.
* In a mixed case, pass to a subsequence on which P_non/e tends to a limit. If this limit is zero, absorb the leading geometric term by moving to the next resonance order, whose delta'=-P_non=o(e). The both-resonant case just described applies. Otherwise P_non has a positive linear lower bound and both remainders are exponentially small; hence the mixed truncated center is exactly L. This avoids comparing a subexponential denominator with a merely polynomially small remainder.
* For distinct resonance orders the gaps between lengths are linear, so all exact coefficient cancellations across these gaps are justified by the subexponential grid. In the equal-order case Delta=l2-l1=o(e), and z2/z1=(-1)^Delta 2^-Delta has subexponential height. The first and (for k>=3) second coefficients in z1 are forced to vanish exactly by the exponential gap to the subsequent terms. First cancellation bounds the normalized geometric coefficient p even if Delta tends to infinity; Section 4 of the earlier proof then forces Delta bounded, except for already excluded cases. In the cubic order-3 boundary first cancellation forces delta1=log2(e)+O(1), and the retained beta root error and the two incompatible polynomials are unchanged. For k>=5 the third coefficient again has an exponential gap to root error.
* In the mixed case write P=P_non, l=resonant length, j=nonresonant length. Classify by subsequential limits of P/l. For a limit less than 1, G dominates; for a limit greater than 1, the first coefficient D vanishes exactly by its grid. In the latter case the comparison with 2 is analogous: if the limit is below or above 2 the earlier of G and beta z^2 dominates (now k odd>=3). The only interactions are P=l+d or P=2l+d with d=o(e), not necessarily O(log e) initially. For the first interaction with j/l->1 use the earlier direct dominance argument **before** claiming an exact first coefficient: the orders satisfy b=k, the nonresonance r0>=h and resonance |delta|<=h give j<l, and G dominates the resonant geometric remainder by a factor at least (n j/(m l))2^((k+1)(l-j))>2 and both center corrections by j-P>=h. In all other first interactions j/l>1 by a linear gap, so D+G/z=0 follows exactly from the grid. For the second interaction j/l>2 by a linear gap (equality would give even k), so the second coefficient equation is exact. These exact equations force delta,d to be logarithmic whenever both balancing coefficients have size Theta(e^2), as in Sections 7-8 of the earlier proof. The parity contradiction for the mixed second interaction at ratio 3, and the scalar inequalities for the mixed first interaction at ratio 3, therefore apply unchanged. At the mixed first interaction with j/l->2, Delta=j-2l=o(e), so p=-(-1)^Delta 2^-Delta and R0=(ml/(nj))2^((b+1)Delta) have subexponential height. The first and second coefficients are exact by their linear gap to higher terms. The two equations force Delta bounded by the same V/e^2 and p alpha_N/e^2 comparisons (no logarithmic bound on d needed there). Thus the ratio-2 cubic and k=3 inequalities in Section 9 apply without change. In every comparison involving third order and k=3 the same retained-root-error treatment or second-order exclusion is used, not a false exponential gap.

These modifications justify every use of a rational grid in the earlier case analysis. They establish r=2 with B0=o(e). Finally for fixed S and at most two exceptional lengths, if the claimed positive gap failed, take a collision sequence C/e<=1+o(1), pass to a subsequence where each exceptional length divided by e converges. Those with zero limit join the base, whose distinct-support mass is then o(e); all others are linearly growing, at most two. The three cases r=0,1,2 are impossible, proving the theorem.

## Reproducibility and status

The [exact scalar checker](../sims/check_sparse_support_shadow_agent71.py) derives the formal limit and the two incompatible order-one coefficients by rational symbolic series, and checks the Bezout/subtraction certificate. The [Lean core](../sims/DesaiSparseShadowAgent71.lean) verifies the finite quadratic incompatibility and supporting algebra with standard axioms only. These supplement, not replace, the written analytic coefficientwise recurrence, uniform estimates, and subexponential grid proof. The constants epsilon(S),e0(S) are existence constants. No claim is made for all common supports; the verified original P10.2 count remains unchanged.
