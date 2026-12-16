# Exponential common-tail exclusion for repeated blocks

Agent 71, 2026-12-06. Author-level companion to [weighted residual triples](weighted-residual-triples-agent71.md), [effective fixed-tail cutoff](effective-weighted-triples-agent71.md) and [uniform growing-tail obstruction](uniform-common-tail-agent71.md). No new original problem count; review/priority pending.

## Theorems

In A26's necessary odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4,

with arbitrary common multiset rho of mass C, the following hold.

1. **All-transposition common tail.** If rho consists solely of 2-cycles and e>=1024, every collision must have C>2^(e/7). This is an exponential lower bound on common mass, with no bound on residual lengths.

2. **Repeated fixed block.** Fix a base common multiset rho0 and a nonempty block tau. For rho=rho0+m tau (m nonnegative integer), let K=K0+m k and J=J0+m j be the first-order beta constants of the earlier manuscript; k>0. If J0 and j are not both zero, then for all sufficiently large even e (depending only on rho0,tau), a collision requires C>2^(e/7). This includes any common tail consisting of arbitrary multiplicity of one fixed cycle length >=2, and many mixed repeated blocks. No restriction on the multiplicity except the exponential necessary lower bound is made.

A new **polynomial, not exponential, complex beta majorant** works uniformly over arbitrary common tails and is reusable outside these structured classes. The case J identically zero for mixed repeated blocks, multiple independent multiplicities with integral center, and genuinely enormous common mass remain open.

## 1. Stronger uniform root lower bound

Use the notation of the earlier manuscripts: W=y product F_l, d=deg W<=C+1, a=e+4, R_j=G_(L+j)/G_L. Put A_*=e+3+C/2. Their weighted recurrence requires

    A_*/(2(L+1)+A_*) < R_e+R_(e+3)
      <= E_e=(152/125)(3/5)^e.

Since E_e<1/2, L+1>A_*/(4E_e)>A_*(5/3)^e/5, and hence L>A_*(5/3)^e/10. For e>=20, j=e,e+3, the elementary product ratio bound

    R_j <= 2^(-j) exp(j(j+1)/(2L))

has exponential factor <2: indeed its exponent is <5(e+4)(3/5)^e<1/2 (base e=20 and decreasing thereafter). Thus R_e+R_(e+3)<=(9/4)2^(-e)<1/2. Returning to the recurrence gives L+1>A_*2^e/9 and L>A_*2^e/18. Since T=e+d+8<=2 A_* when e>=20,

    L > T 2^e/36.                                      (1)

This holds uniformly for all varying common tails.

## 2. Polynomial complex beta majorant

Let x=1/L, p_j=E W(1-2V) with beta parameters L+j+1,2L+a-j+1, interpreted as the exact rational moment formula also for complex x. Define

    Kc=2^20, T=e+d+8, r=1/(Kc T^2).

We prove that on |x|<=r the normalized collision equation F=g/f satisfies

    |F|<=M=12 Kc T,                                    (2)

with no exponential-in-C constant. This improves the coefficient majorant using W(5/3)/W(1/3).

Write S=(3+(a+2)x)/x, m=(1+(j+1)x)/(3+(a+2)x). The beta central moments mu_k=E(V-m)^k obey the rational identity

    (S+k-1)mu_k=(k-1)[m(1-m)mu_(k-2)+(1-2m)mu_(k-1)],

as follows by beta integration by parts for real positive parameters, then rational identity continuation. On the disk, for j<=e+3 and k<=d, |x|<=1/(4T), |m|<=5/11<1/2, |m(1-m)|<=3/4, |1-2m|<=2 and |1/(S+k-1)|<=|x|. Put s=sqrt(|x|). Induction with mu_0=1,mu_1=0 gives

    |mu_k| <= k! (4s)^k.

Indeed the two recurrence terms divided by k!(4s)^k are at most (3/4)/(16k) and 2s(k-1)/(4k), sum <1. For Y=1-2V, |E(Y-EY)^k|<=k!(8s)^k, and

    |EY-1/3|=|2(a-1-3j)x/(3(3+(a+2)x))| <= T|x| <= s.

By binomial expansion, |E(Y-1/3)^k|<=k!(9s)^k. Nonnegative coefficients give W^(k)(1/3)/W(1/3)<= (3d)^k. Therefore

    |p_j/W(1/3)-1| <= sum_{k=1}^d (27 d s)^k
                   <=27/(1024-27)<1/16.

All rational factors are analytic on the disk, and |p_j/p_0-1|<=2/15. The normalized binomial product 2^j r_j differs from 1 by <=6/Kc<=1/16, using the same product estimate as the effective proof. Thus |2^j R_j-1|<1/4, |f-1|<1/4, |1/f|<=4/3. Also |1-R_1-2R_2|<3 on the disk and that numerator vanishes at x=0, so its quotient by x has modulus <=3/r by maximum modulus. With H=e+1+2K, g=(1-R_1-2R_2)/((3H/4)x), this gives |g/f|<=16/(3Hr).

The derivative comparison F3 T_rho'>=(C/2)y T_rho evaluated at y=1/3 yields K=(2/3)W'/W>=2+C/3, hence T<=2H. Therefore |g/f|<= (32/3)Kc T <12Kc T, proving (2).

The effective proof's Cauchy root estimates now apply with these r,M: if L>=4M/r, then L0=2^(e+1)H/3 satisfies 2L/3<=L0<=2L and, writing Z=L0+c with c=g1-f1 and D2=h2-c^2=g2+g1 f1-g1^2-f2,

    |L-Z| <= 1152 Kc^4 T^6/L,                          (3)
    |L-Z-D2/L0| <= 55296 Kc^6 T^9/L^2.                 (4)

No tail-support bound is needed for (1)-(4).

## 3. All-transposition common tails

Let n=C/2+1 be the positive integer exponent W=y^n. The previous exact formulas simplify to

    K=2n, J=12n, H=e+1+4n,
    Z=2^(e+1)H/3 - e^2/4+(2n+3/4)e-4n-2+12n/H.

As e is even the part before 12n/H is on the rational grid of denominator 6. Thus nonintegral Z has distance at least 1/(6H) from every integer, and H<=4T. If C<=2^(e/7) and e>=1024, T<=e+C+9<=2*2^(e/7). The lower bound (1) ensures L>=4M/r, since 36*48 Kc^2<2^51 and 2^e>2^51 T^2. It also makes (3) strictly less than 1/(24T), because 36*24*1152 Kc^4<2^100 and 2^e>2^100 T^6 (use e>7*106). This excludes nonintegral Z.

If Z is integral, H divides 72n=18(H-e-1), so H divides 18(e+1). Write k=18(e+1)/H in {1,...,17}. Then 4kn=(18-k)(e+1). Because e+1 is odd, k must be even; write k=2s, 1<=s<=8. The equation 4sn=(9-s)(e+1) requires s odd and s=1 mod 4, hence s=1 or 5. Thus the only two possible integral-center rays are

    n=2(e+1), or n=(e+1)/5.

The second requires integer n, but we need not impose any further congruence restrictions. Both have T<=4e for e>=1024. The following exact degree-six polynomials are H^2*(D2+e^4/256), in increasing coefficient order:

    n=2(e+1):
    -144, 28845/16, 241065/32, 130167/16,
    264465/256, -266895/128, -145719/256.

    n=(e+1)/5:
    2628/125, 313317/10000, 52497/20000, -51921/10000,
    307881/160000, -47223/80000, -3807/160000.

The degree bound follows from the uniform log-series theorem: fixed j=1,2 coefficients of log(2^j R_j) have degree <=k after substituting n affine in e; j=e,e+3 second log coefficient has degree <=3 and first degree <=2. Hence H*g1,H*g2 have degrees <=2,3 and f1,f2 degrees <=2,4. The [exact checker](../sims/check_exponential_common_tail_agent71.py) evaluates the beta series at seven rational sample points per ray (all integer n), interpolates, and verifies additional evaluations. Every coefficient after shift e=1024+z is strictly negative. Thus D2<-e^4/256 on both rays.

The bound (4) is less than 1/(256L): it suffices that 2^e>2^150 T^8, which follows from T<=4e, base e=1024 and monotonic +2 growth. But D2/L0<-e^4/(512L), so L<Z, and (3) gives |L-Z|<1. This excludes integral Z as well. The first theorem follows. The [Lean kernel check](../sims/DesaiExponentialTailAgent71.lean) certifies the two-ray parity restriction and exact scalar threshold comparisons.

## 4. General fixed repeated block

Fix rho0 and nonempty tau; rho=rho0+m tau. The exponent distribution of W at y0=1/3 is a convolution under products. Consequently K=2 EX and J=(4/3)(9 EX-14 Var X+4 E(X-EX)^3) are affine in m; k>0 for nonempty tau because every F_l is nonconstant with nonnegative coefficients. Also the first-order Q_W(e) has constant term (8/3)Var X-2K-2, linear coefficient K+3/4, quadratic coefficient -1/4. These facts show that there is a fixed integer D clearing denominators of L0+Q_W(e) for all integers e,m, and a fixed integer b clearing denominators of J. The positive denominator q of K is bounded and H<=4T. Thus the denominator of Z=L0+Q_W(e)+J/H is <=D b q H=O(T), where implied constants depend only on rho0,tau. If C<=2^(e/7), (1)-(3) imply |L-Z|=o(1/T), uniformly in m, since T<=2*2^(e/7). The Cauchy hypothesis L>=4M/r holds for large e. Nonintegral Z is impossible.

For integral Z, z=D J/H is an integer; it is bounded independently of e,m, since J is affine in m and H>=e+1+2K0+2m k. Write

    (D j-2 z k)m=z(e+1+2K0)-D J0.

If the coefficient of m vanishes and z != 0, e is fixed; if z=0 and the coefficient vanishes, equality would require J0=j=0, excluded by hypothesis. All remaining cases lie on finitely many exact affine rays m=alpha e+beta. Along any such ray with unbounded positive e and m>=0, T=O(e), K=theta e+O(1), and ell_i=(log W)^(i)(1/3)=O(e) (indeed affine in m). The previous log-series degree bounds give g1=O(e), g2=O(e^2), and f1=O(e^2). For j=e,e+3,

    q_j=[x]log(2^j R_j)=(1-4 theta)e^2/4+O(e),
    [x^2]log(2^j R_j)=O(e^3).

If theta != 1/4, f2=(1-4theta)^2 e^4/32+O(e^3), so
D2=-(1-4theta)^2 e^4/32+O(e^3) is strictly negative eventually.

The critical ray theta=1/4 has q_j=O(e), f1=O(e). The leading cubic term of the second log coefficient is universal. The binomial sum
sum[-i^2/2+(a-i+1)^2/8] equals -e^3/8+O(e^2). The explicit beta log-second coefficient, in ell_i notation, is

    2j^2 ell_2/9 + j*(2a ell_1/9-4a ell_2/27
            +2ell_1^2/27-16ell_1 ell_2/81
            +4ell_1/9+2ell_2/9-8ell_3/81).

Here j=e+O(1), a=e+O(1), ell_1=(3/2)K=3e/8+O(1). The coefficient multiplying e^2 ell_2 cancels (2/9-4/27-16*(3/8)/81=0); the remaining leading terms are e^3/12+e^3/96=3e^3/32. Thus the full log-second coefficient is -e^3/32+O(e^2), f2=-e^3/32+O(e^2), and

    D2=+e^3/32+O(e^2)

is strictly positive eventually. So on every integral-center affine ray the second correction is nonzero and of polynomially growing magnitude. The error (4), relative to 1/L, is O(e^9/L)=O(e^8 2^(-e)) by (1), negligible compared with either sign of D2/L0. Hence L differs strictly from integral Z but is within one unit by (3), a contradiction. This proves the second theorem.

For tau consisting of a single l-cycle, j is nonzero: its explicit contribution J_l=3l^2 z_l(3l z_l-3l+z_l+1)/(4(1+z_l)^3), z_l=(-1)^(l+1)2^(-l), is positive for even l and negative for odd l>=3. Thus every homogeneous repeated tail is covered, including arbitrary fixed base rho0.

## Scope

The exact Python ray and scalar tests and two Lean declarations passed under Lean 4.36.0-rc2 (standard axioms only, scalarConstants axiom-free). The main analytic and asymptotic arguments remain written proofs. No global odd one-moment separation, no new original count, independent mathematical review/priority pending.
