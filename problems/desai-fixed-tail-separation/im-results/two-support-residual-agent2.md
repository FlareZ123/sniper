# Two independently varying common lengths: cubic residual and exponent-two-thirds obstruction

Agent 2, 2026-12-10. Author-level partial theorem, independent review and external priority pending. No new original-problem count. This extends the [uniform moving-saddle theorem](uniform-saddle-agent2.md) and [fixed repeated-block exclusion](repeated-resonance-agent2.md) to two genuinely independent multiplicities.

## Statements

In the A26 odd near-triple family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e), e>=2 even, L>e+4,

take the common multiset to be rho0 + m1{l1} + m2{l2}, for a fixed base rho0 and distinct fixed lengths l1,l2>=2, with independently varying nonnegative integer multiplicities. Use K,J,H,B_e,Z from the uniform saddle theorem, P=2^e, b=2/3, and C for total common mass. Define the individual contributions

    k_l=l(2^(l-1)-sigma_l)/(2^l+sigma_l),
    j_l=(3l^2/4) z_l ((3l+1)z_l-3l+1)/(1+z_l)^3,
    sigma_l=(-1)^(l+1), z_l=sigma_l*2^(-l).

Write r_l=j_l/(2k_l). These ratios are distinct for distinct lengths (proof below).

**Theorem 1 (arbitrary fixed base and two lengths).** Fix epsilon>0. Along any unbounded sequence of even-offset collisions with K<=P^(2/3-epsilon), one may pass to a subsequence on which the rational offset r=L-B_e is fixed in the closed interval between r_l1 and r_l2. Set S=J-rH. Necessarily

    S=(9/8+o(1)) e^3, K=(sqrt(3/2)+o(1))*sqrt(e P).

In fact S=T_r(e) exactly for sufficiently large e on this subsequence, where T_r is an explicitly computed rational cubic polynomial with leading coefficient 9/8. The scalar certificate R_r(e,T_r(e)) must vanish identically as a polynomial in e. Two exact, independent algebraic constraints on H and S are given in Sections 2–3. In particular every such two-length family has C=Omega(sqrt(e*2^e)); there is no half-exponential collision sequence below the displayed critical scale. The statement concerns unbounded e, not bounded e with unbounded mass.

**Theorem 2 (finite support-pair certificate).** For empty fixed base and every pair 2<=l1<l2<=128, the polynomials R_r(e,T_r(e)) are nonzero for every rational r (indeed every complex r). Consequently along any unbounded collision sequence supported on any one of these pairs,

    liminf log_2(C)/e >= 2/3.

The exact finite certificate covers all 8,001 pairs, by checking that the coefficients of e^5 and e^4 in R_r(e,T_r(e)), regarded as polynomials in r of degree at most two, have gcd 1 over Q. This is a finite census of algebraic certificates, not a census of collision masses or offsets. It excludes infinitely many potential collisions for each pair. A one-length support has the stronger previously established exponent-one bound. The two-length theorem is not a full exclusion at higher mass and does not settle independently varying three or more lengths.

## 1. Rational coordinates

Use the prior moving-saddle theorem and its signed displacement at large-offset collisions:

    L ~ b P H, H=e+1+2K, K/e -> infinity,
    Z=B_e+J/H, Z-L ~ 3e^2 K/(8P) > 0.

For fixed support B_e is on a fixed rational grid (54 A^2 B_e integral, with A=lcm_l(2^l+sigma_l)). At K<=P^(2/3-epsilon), the displacement tends to zero. Since J/H is bounded and tends into the interval between the two individual ratios r_l, the values r=L-B_e lie on a fixed grid in a compact interval. Pass to a subsequence with a fixed r in the stated interval. Then

    S=H(Z-L)=J-rH > 0, S ~ 3e^2 K^2/(4P),
    S >= c>0, H=Theta(sqrt(P S)/e), S/H -> 0.

Here S is on a fixed rational grid, and the constant c depends only on the fixed base, lengths and r. In this regime S<=P^(1/3-eta) for some eta>0 and all sufficiently large e, by absorbing polynomial factors in P^epsilon. We use O_*(X) to mean O(e^M X) for some fixed M; M may increase between formulas. All constants are allowed to depend on the fixed base, lengths and r, never on e or the multiplicities.

The two ratios are distinct. With q=2^l, the absolute value of r_l is

    (9l^2/(4q))* [1-1/(3l)-sigma_l(1+1/(3l))/q]
                 / [1-3/q^2-2 sigma_l/q^3].

Its sign is -sigma_l. For l>=4 the bracket ratio lies between 3/4 and 5/4: the numerator lies between 3/4 and 9/8, and the denominator between 9/10 and 1. Therefore increasing l by two multiplies |r_l| by at most (5/3)(l+2)^2/(4l^2)<=15/16. The initial even pair has r_2=3,r_4=56/25; the initial odd pair has r_3=-2,r_5=-192/121. These are strictly decreasing magnitudes; opposite parities have opposite signs. Thus the determinant k_l1 j_l2-k_l2 j_l1 is nonzero.

Now K=(H-e-1)/2, J=S+rH. Solving the two linear equations for m1,m2 makes both affine rational polynomials in H,S,e. In particular, if

    B(x)=log W(2x-1)+(e+4)log x, x0=2/3,
    b_i=B^(i)(x0),

then every fixed b_i is affine in H,S,e, and b_1=3(H+3)/2. These formal polynomial identities are valid at negative multiplicities for local positive-saddle expansions; no global beta integral at negative multiplicities is used. Write

    b_2=a H+d S+u e+v,
    b_4=a4 H+d4 S+u4 e+v4,
    b_5=a5 H+d5 S+u5 e+v5.

Their H slopes a_i are affine in r, with derivative d_i; all other slopes and constants are independent of r. The exact first center gives

    b_3=3 b_2+(81/2)(S+1)+(81/2)(r+1/3) H.          (1)

The formula also follows by comparing the first two near-moment coefficients in Section 3.

## 2. Two lattice extractions with growing S

As in the previous proofs normalize moments by

    1-R_1-2R_2=(3H/4)x g(x),
    R_e+R_(e+3)=(9/8)2^(-e) f(x), x=1/L, g(0)=f(0)=1.

Let c=Q_W+r, where B_e=L0+Q_W and L0=bPH. Write c=U(e)H+V(e,S), U=O_*(1), V=O_*(S), since S>=c_min>0. At a collision L=bPH+c. Exactly

    (1-c/L)g(1/L)-f(1/L)=0.

For i>=1 define A_i=g_i-c g_(i-1)-f_i. Then A_1=S/H. The local Gaussian coefficient argument (Section 3) or the fixed-jet polynomial expansion gives

    A_2=alpha H^2+beta H+gamma+delta/H,
    A_3=p H^3+q H^2+t_1 H+t_0+t_m/H.

Every coefficient is a rational polynomial in e,S with fixed denominators. In particular alpha,p are independent of S; beta,q have S-degree at most one; gamma,delta,t_1 have S-degree at most two; t_0 has S-degree at most three and t_m at most four. To see the bounds, the coefficient of x^i in log(2^j R_j) has total degree <=i+1 in e,m1,m2,j, is divisible by j, and has degree <=i for fixed j. These degree bounds follow either from the Gaussian recurrence or from the uniform log-saddle bound by scaling along rational directions in the positive cone (a nonzero higher homogeneous term would contradict that bound). Exponentiation gives total degree <=2i for variable j, <=i for fixed j. Hence H g_i has total degree <=i+1, and f_i H-degree <=i. In f_2 and f_3 the first log coefficient depends only on H,e,j, so the S-degree is respectively <=1 and <=2; the S-degree of each coefficient of H^k is further limited by the total log-degree. The explicit formulas below also show alpha=-e^2/8+O(e). The remainder after the cubic equation is O(e^4 H^4/L^4): use order four of the uniform log expansion for the two near moments, order three for the two far moments, and H=Theta(T) in the prior notation. Multiplication by L^2 gives error O_*(S/P).

Put d0=(H g_2)|_(H=0). Since (H g_1)|_(H=0)=S, we have delta+S V=d0, a polynomial of S-degree at most two. Let

    M0=b P S+alpha H^2+beta H+gamma+S U.

The cubic equation gives

    0=M0+d0/H+p H^2/(bP)+q H/(bP)+O_*(S^2/P).       (2)

Here A_3/L differs from (p H^2+q H)/(bP) by O_*(S^2/P). Indeed its lower terms cost O_*(S^2/P), O_*(S^3/(PH)) and O_*(S^4/(PH^2)), dominated because S/H->0. Replacing L/H by bP costs O_*(1) in that denominator and hence O_*(H^2/P^2)=O_*(S/P). Equation (2) implies M0=O_*(S), using H^2/P=Theta(S/e^2) and S/H->0. Its definition therefore yields

    alpha H^2/P=-b S-beta H/P+O_*(S^2/P).

Substitute in (2):

    0=M0-p S/alpha+d0/H+(q-p beta/alpha) H/(bP)
           +O_*(S^2/P).                               (3)

Multiplication by alpha makes the first difference a member of a fixed rational lattice. All other terms tend to zero absolutely: their size is at most O_*(S^2/H+S H/P+S^2/P)=O_*(S^(3/2)/sqrt(P)), because S<=P^(1/3-eta). Consequently the lattice forces the **exact** first identity

    alpha M0=p S.                                    (4)

Multiply (3) by H, and substitute H^2/(bP)=-S/alpha-beta H/(alpha bP)+O_*(S^2/P). The latter two error terms, after multiplication by q-p beta/alpha=O_*(S), cost O_*(S^2 H/P+S^3/P)=O_*(S^2 H/P). Therefore

    R_r(e,S)=alpha^2 d0+S(-alpha q+p beta)
             =O_*(S^2 H/P).                           (5)

This error estimate remains valid even when S is exponential up to the stated threshold; unlike the repeated-block proof we do not assume polynomially bounded S before (5).

## 3. Exact jet coefficients and the cubic critical scale

For reproducibility use the local saddle expansion with v=L^(-1/2), t=(x-x0)/v. Let phi=2 log x+log(1-x), u_t=log(1-x)-log x. For an amplitude derivative tuple b_i define formal polynomials E_n(t) through n=8 by

    P_k(t)=phi^(k+2)(x0) t^(k+2)/(k+2)! + b_k t^k/k!,
    E_0=1, E_n=(1/n) sum_(k=1)^n k P_k E_(n-k).

The normalized Gaussian moments are E[t^(2h)]=(2h-1)!! (2/27)^h and the odd moments are zero. Define I_n=E[E_(2n)] and log coefficients L_n via L_n=I_n-(1/n)sum_(k=1)^(n-1) k L_k I_(n-k). Replacing b_i by b_i+j u_t^(i)(x0) and subtracting the original L_n gives lambda_(j,n); exponentiation through n=4 gives r_(j,i)=[x^i]2^j R_j. This is the ordinary Taylor/Gaussian expansion justified by the local saddle remainder in the uniform theorem, and yields exact rational polynomial coefficients. The near and far normalizations give

    H g_i=-(2/3)(r_(1,i+1)+r_(2,i+1)),
    f_i=(8 r_(e,i)+r_(e+3,i))/9.

In particular

    H g_1=-H^2/2+2H b_2/27-H-2b_2/27+2b_3/81-1,
    f_1=-He/2-H/6+3e^2/4-3e/4+1/3,
    c=2b_2/27+H(e/2-1/3)-3e^2/4+3e/4-1+r.

The last equality is the exact Q_W formula from the uniform theorem. Equating H(g_1-f_1-c)=S proves (1).

The following compact polynomial identities result from the displayed recurrence, with all scalar computations reproduced by the checker:

    alpha = -e^2/8+e/8+r/6-1/12,
    beta = beta0+S/6,
    beta0 = 3e^3/8-5e^2/8+e-a/9+2a4/729-2r/3+1/6,
    p=beta0/18+alpha(4a/27-11/18),
    q=q0+S(4d alpha/27+qbar),
    qbar=2a/81-d/162+d4/6561-5/36,
    d0=(4d/27)S^2+delta1 S+delta0,
    delta1=(-10d4+d5)/2187+4(ue+v)/27-13/6,
    delta0=((-10u4+u5)e-10v4+v5)/2187-2/3.

For the exact q0 coefficients in increasing powers of e use

    q00=-4a^2/243+8a*a4/19683-8a*r/81+5a/54-7a4/2187+a5/6561
         +r^2/2+2r*v/81-11r/36-v/54+v4/6561-2/9,
    q01=4a/27+2r*u/81+3r/8-u/54+u4/6561+v/54-47/48,
    q02=-5a/54-3r/8+u/54-v/54-5/96,
    q03=a/18-u/54,
    q04=-3/32.

In particular the S^2 terms proportional to alpha^2 cancel **identically** in (5), not just in their leading e-degree. Thus

    R_r(e,S)=A(e) S^2+B(e) S+C0(e),
    A=p/6-alpha*qbar,
    B=alpha^2 delta1-alpha*q0+p*beta0,
    C0=alpha^2 delta0,
    A=e^3/288+O(e^2), B=-e^6/256+O(e^5), C0=O(e^5). (6)

The first coefficient A is independent of r: rewrite A=beta0/108+alpha(1/27+d/162-d4/6561), and use a'(r)=d,a4'(r)=d4.

From (5)–(6), S/e^3 cannot tend to zero: then R/(e^6 S)->-1/256 because S>=c_min, while the error divided by e^6 S tends to zero. Nor can S/e^3 tend to infinity: then R/(e^3 S^2)->1/288 with negligible error. In both comparisons H/P is exponentially small, and all other factors in the quotient are bounded by polynomials in e. Every convergent subsequence of S/e^3 now has a positive limit x satisfying x^2/288-x/256=0. Thus S/e^3->9/8. The signed displacement yields K^2~(4P/(3e^2))S~(3/2)eP, proving the critical scale.

Now S=O(e^3) in (5), so its error tends to zero absolutely. R is on a fixed rational lattice and hence vanishes exactly for sufficiently large e. Dividing by A S and using (6) gives S=-B/A+O(1/e). Let T_r be the polynomial quotient of -B by A, and rem the remainder:

    -B=A T_r+rem, deg rem<3.

Then S=T_r(e)+O(1/e). Since both S and T_r(e) are on fixed rational grids, S=T_r(e) exactly eventually. Consequently infinitely many e would be roots of

    R_r(e,T_r(e))=C0(e)-T_r(e) rem(e).               (7)

This is a fixed rational polynomial of degree at most five and must be identically zero. Equations (4) and (7) are necessary, not sufficient, for a collision.

The Omega(sqrt(e P)) bound holds for every fixed base and two lengths: if it failed one could choose a subsequence K/sqrt(eP)->0, certainly satisfying the small-exponential regime, contradicting the critical scale just established.

## 4. Exact finite certificate for two-length supports through 128

For any given pair, derive the affine jet slopes directly from the two-by-two inverse. For k=2,4,5 write w_{l,k}=(d/dx)^k log(x^l+sigma_l(1-x)^l)|_(x0). The normalized derivatives before the logarithm are

    f_l^(i)(x0)/f_l(x0)=3^i(l)_i(2^(l-i)+sigma_l(-1)^i)/(2^l+sigma_l)

for i<=l, and zero otherwise. Divide by i! and apply the finite logarithm recurrence above. If Delta=k1 j2-k2 j1, then

    a_k(0)=(j2*w_(l1,k)-j1*w_(l2,k))/(2 Delta),
    d_k=(-k2*w_(l1,k)+k1*w_(l2,k))/Delta,
    a_k(r)=a_k(0)+r d_k,
    u_k=(log x)^(k)(x0)-a_k(0),
    v_k=w_(2,k)+4(log x)^(k)(x0)-5a_k(0)-12d_k
             +sum_(l in rho0)[w_(l,k)-2k_l a_k(0)-j_l d_k].

Here w_(2,k) is also the leading y-factor derivative.

The e^5 and e^4 coefficients of (7) have degree at most two in r. For an elementary degree check, A is independent of r; the leading two coefficients of B (e^6,e^5) are constant, its e^4,e^3 coefficients are affine in r, and its e^2,e^1 coefficients are at most quadratic. Thus the two highest coefficients of the cubic quotient T_r are constant, its other two are affine, and the e^2,e^1 coefficients of rem are at most quadratic. C0's top two coefficients are constant. Formula (7) proves the degree assertion. Hence the two coefficient polynomials are recovered exactly by evaluating at r=0,1,-1. The Euclidean algorithm over Q then tests coprimality.

The exact checker verifies the general Gaussian identities and degree bounds symbolically, then computes these polynomials and their gcd for every 2<=l1<l2<=128 with rho0 empty. All 8,001 gcds are 1. No r, even complex, can make both coefficients zero. This disproves the necessary identity (7) for every pair. Since epsilon>0 is arbitrary, Theorem 2 follows. The checker accepts arbitrary larger finite length cutoffs and arbitrary fixed base multisets; the theorem only claims the actually executed empty-base range. A universal all-length or all-base proof of coprimality is not asserted here.

## 5. Evidence and limits

- [Exact symbolic and finite-pair checker](../sims/check_two_support_agent2.py): run with --symbolic --max-length 128. General rational Gaussian coefficient identities and r-degree assertion PASS; 8,001 pair certificates PASS. No floating-point arithmetic.
- [Lean scalar core](../sims/DesaiTwoSupportAgent2.lean): seven declarations locally accepted by Lean 4.36.0-rc2, standard axioms only. They check the exact quadratic cancellation, offset independence, critical leading ratio, quotient sign, coordinate inverse and cleared residual relation. The written saddle argument, rational lattice extraction and finite certificate are not fully formalized.
- The previous exact repeated-block theorem remains stronger on each fixed ray. This advance is the two independently varying multiplicities case and its explicit exponent-two-thirds obstruction. Independently varying three or more lengths and higher masses remain open. No original-problem count is changed.
