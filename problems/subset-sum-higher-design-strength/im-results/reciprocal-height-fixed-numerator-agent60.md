# Reciprocal quartic heights: effective finiteness for every fixed reduced numerator

Agent 60, issue #5097. Author-proof level; independent mathematical review and scoped external priority pending. This extends [field-log-rank-agent60.md](field-log-rank-agent60.md) from low numerators to every fixed reduced numerator, and substantially sharpens its low-numerator rank estimate. No new original-problem count.

## Results

Use the hypotheses and notation of the centered elementary scalar in [A102](centered-composite-direction-agent102.md) and [the preceding field proof](field-log-rank-agent60.md): p prime, D≥3 odd coprime to p, R≥2, m=D p^(R−1), P=p^R, original orientation u and l with 2≤u≤p−2, 1≤l<m, D|l, D² times the D-supported part of p−1 dividing u, and

    u(u−1)(m−1)(m−2)=(p−1)l((p+2u)m−4u−2pl).

For either orientation v=u or p−u write (v−1)/(p−1)=a/(a+b) in lowest terms, g=gcd(a,2), A=a/g, M=a+b. Every solution with A≥2 satisfies the **absolute fixed-numerator bounds**

    v < A^5000,    D < A^5002,    p < A^20004,    R < A^25200.      (1)

In particular, for every fixed a≥3, both orientations have only finitely many possible profiles over all primes, deletion orders and ranks, effectively enumerable. This is not a bound for unrestricted a, but any large digit must have a/g > v^(1/5000). A26 had finite parameter bounds for fixed a AND R; the rank is now bounded using a alone.

For a=1,2 we additionally obtain the sharper conditional bound

    v ≥ 400000000  implies  R < 530000.                         (2)

Together with an exact all-rank periodic exclusion of smaller v in these orientations, (2) would give an absolute rank cap below 530000. That computational exclusion is a separate certificate; (2) itself is entirely analytic.

The key is a reciprocal polynomial for the approximation quotient, which replaces a triangle-inequality height of order 6.1 log p + R/sqrt(v−1) by approximately log p + R/sqrt(v−1), and accommodates general A via an additional (R/2)log A term. The refined two-log estimate uses rho depending on the digit, not a fixed rho.

## 1. Uniform digit-only parameter bounds (all numerators)

Use the exact A26 [profile and denominator theorem](affine-denominator-congruence-agent26.md), sections 2–3. Write E=u(p−u)/(p−1)=v(p−v)/(p−1)=e/c in lowest terms. Then c|(D−1)(D−2), D²|e. In the deletion-divisible orientation,

    v=D² G K,   M=cK,   e=D² G(M−a),

with G,K positive integers. Thus D²≤v, M≤v, and p=1+M(v−1)/a<v².

In the complementary orientation b=D² B, M=cK, v=KH, e=D² B H, with B,K,H positive integers. Set Q=(D−1)(D−2)/c. A26 proves Q<K and

    D²(K−QB)=(3D−2)K+aQ.

Here K−QB≥1, K≤v, a≤v−1, so D²<(3D+v)v. If D≥4v this is impossible, since D²−3Dv−v²≥3v². Thus D<4v, and M=cK<D²v<16v³. In both orientations, therefore,

    D<4v,   p<16v^4,   L=log p < 4 log v+log 16.                 (3)

These bounds require neither fixed numerator nor fixed rank. They also give a direct finite search for any bounded digit.

For future use, A26's real gap gives v−1<D W F_R/2, W=A^R and F_R=2+(8/3)R²+(18/5)R<5R² for R≥2. In the original orientation D≤sqrt(v), so sqrt(v)<3 W R² and v<9 W²R⁴. In the complement A26 gives D<max(6W,16R²)≤16 W R², so v−1<40 W²R⁴. Uniformly,

    v<41 A^(2R) R^4.                                          (4)

## 2. Split ideal division with arbitrary numerator

Retain the original U,V from the preceding proof:

    U=4(pl+u)−m(p+2u), V=4−m(p+2),
    U²−E V²=−D² P²(E−1),    U≡4u mod p, V≡4 mod p.

Let K0=Q(sqrt(E)), Q0=1+4E(p+1)/p² and F0=K0(sqrt(Q0)). Section 10 of the preceding proof shows E,Q0,E Q0 are rational nonsquares, so F0 is biquadratic and real. The algebraic integer alpha=−cU−V sqrt(ec) is positive and has norm −D²N1 p^(2R), where

    N1=c(e−c)=c²(E−1)>0.

Since D|U and D²|e, alpha/D is integral in K0 and has norm −N1 p^(2R). The prime p splits in K0, exactly one prime ideal q over p divides alpha/D, and its exponent is 2R (p∤N1).

The generator beta=(ap+2b)/g+(2/g)sqrt(C'), C'=b(ap+b)=M²E, is integral, both embeddings positive, and Norm beta=A² p². As p∤A b M and C'≡b² mod p, exactly one prime above p divides beta to exponent 2. Choose beta or its conjugate, call it beta0, to match q. Write gamma=beta0/A; then Norm gamma=p². Set

    eta=alpha/(D gamma^R).

The element A^R eta= (alpha/D) conjugate(beta0)^R / p^(2R) is integral: the numerator has valuation at least 2R at each prime above p, and at least zero at every other prime. Thus eta>0 and Norm eta=−N1, without assuming element unique factorization. For A=1 the residual eta itself is integral; for general A the sole denominator bound is A^R.

Let x=sqrt(v−1), tau=asinh sqrt(b/(ap)). The equality b/(ap)=(p−v)/(p(v−1)) gives 0<tau<1/x. The normalized beta ratio is

    gamma/p=exp(±2 tau).

Its primitive minimal polynomial divides A p X²−2 ((ap+2b)/g) X+A p; hence

    h(gamma/p) ≤ (L+log A+2 tau)/2.                            (5)

## 3. Reciprocal quartic polynomial and exact height bound

Write sigma0=sign U and lambda/D = lambda0, using the preceding proof's positive approximation:

    lambda0=c((p+2)/p sqrt(E)−sigma0 sqrt(Q0)),
    lambda0'=c((p+2)/p sqrt(E)+sigma0 sqrt(Q0)).

Both are positive, distinct and lambda0 lambda0'=N1. Their ratio in either direction is <15: the sum of the two radicals without the c factor is <(5/2)sqrt(E), and the difference of their squares is E−1≥4E/9, so the larger-to-smaller ratio is at most (25/4) E/(E−1)≤225/16<15.

Set theta=eta/lambda0, theta'=eta/lambda0'. The four F0 embeddings of theta are theta, theta', theta^(-1), (theta')^(-1): conjugating sqrt(E) sends eta to its norm conjugate −N1/eta and lambda0 to −lambda0', and the other quadratic conjugation swaps lambda0 and lambda0'. Thus all four are positive and in reciprocal pairs. Their monic polynomial is

    X^4−S X^3+J X²−S X+1,
    S=(eta−eta_conj)(lambda0+lambda0')/N1,
    J=((eta−eta_conj)^2+(lambda0+lambda0')^2)/N1−2.              (6)

Indeed theta theta'=eta²/N1 and theta/theta'=lambda0'/lambda0. Now A^R(eta−eta_conj) is an algebraic integer, its square rational; and p(lambda0+lambda0')=2(p+2)sqrt(ec) is integral. Hence p A^R N1 S and p² A^(2R) N1 J are rational algebraic integers, i.e. integers. Multiplying the polynomial (6) by p² A^(2R) N1 gives an integer polynomial of that leading coefficient. Even if some embeddings coincide, all conjugates appear with the same multiplicity; Gauss's lemma applied to the minimal polynomial to that power gives the height bound using the four embeddings divided by 4.

The exponentially small nonzero logarithm from the preceding proof, section 3, is

    Lambda=log(alpha/(p^R D lambda0))
           = R log(gamma/p)+log(theta),
    0<|Lambda|<delta=11 p^(1/2−R).                            (7)

Consequently |log theta|<2R/x+delta and |log theta'|<2R/x+delta+log 15. The total archimedean contribution of the four embeddings to the height is |log theta|+|log theta'|. With r=log A, s=log v, N1<c²v and c≤M=a(p−1)/(v−1)<a p/(v−1), we obtain

    h(theta) ≤ (2L+2Rr+log N1+|log theta|+|log theta'|)/4
      < L+(R/2)r+R/x−s/4+(log a)/2
             +(log 15−2 log(1−1/v)+2delta)/4.                  (8)

This is the improvement that makes the arbitrary-numerator argument possible.

The bases gamma/p and theta are multiplicatively independent: the former lies in K0 and is not 1, whereas applying the automorphism fixing K0 to any relation forces a nonzero power of lambda0/lambda0' to equal 1, impossible. Taking reciprocals as needed makes each base >1. For v≥4·10^8 the logarithms in (7) necessarily have opposite signs: 2 tau≥sqrt(b/(ap))≥1/p since a≤p and b≥1, so R·2 tau≥2/p>11 p^(1/2−R). Hence Laurent's positive-real two-log theorem applies with absolute coefficients R and 1.

## 4. Laurent's explicit two-log estimate

We use Theorem 2 of M. Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arithmetica 133 (2008), 325–348, DOI https://doi.org/10.4064/aa133-4-3, in the same degree-four form stated in section 11 of the preceding proof. For completeness fix mu=3/5 and sigma=(1+2mu−mu²)/2=23/25. For rho>1 set ell=sigma log rho, H0=h/ell+1/sigma, omega=2(1+sqrt(1+1/(4H0²))), theta0=sqrt(1+1/(4H0²))+1/(2H0). Choose a1,a2,h with

    ai ≥ max(1,(rho−1)|log alphai|+8 h(alphai)),
    h ≥ max(4[log(R/a2+1/a1)+log ell+1.75]+0.06,ell,2 log 2),
    a1 a2 ≥ ell².

The bound, with alpha1=gamma/p and alpha2=theta (or their reciprocals), is

    log|Lambda| ≥ −C0 (h+log rho)^2 a1 a2
                 −sqrt(omega theta0)(h+log rho)
                 −log(C1 (h+log rho)^2 a1 a2),
    C0=mu/(ell³ sigma)[omega/6+(1/2)sqrt(omega²/9
         +8 ell omega^(5/4) theta0^(1/4)/(3 sqrt(a1 a2) sqrt(H0))
         +(4/3)(1/a1+1/a2) ell omega/H0)]²,
    C1=sqrt(C0 sigma omega theta0/(ell³ mu)).

In conjunction with (7) this bounds R after division by L. All constants below are deliberately rounded outward.

## 5. General numerator: v<A^5000

Suppose A≥2 and v≥A^5000, so s≥5000r≥5000 log 2>3465, r≤s/5000. Choose

    rho=exp(s/2), ell=0.46s,
    a1=4.01(L+r), a2=8L+(4r+2.01)R, h=ell.

From (5), the first height expression is <4(L+r)+(2rho+6)/x<4(L+r)+2.001<a1. In (8), log a≤r+log 2, so the last three digit-dependent terms excluding R/x have negative sum, in fact less than −s/5. Using |log theta|<2R/x+delta and rho delta≤11 p^(1−R)<1, the second height expression is <8L+(4r+2.01)R. Also R/a2+1/a1<0.211, so the first h constraint is <4 log ell+1<ell. All remaining hypotheses are immediate.

Here H0=1+1/sigma>2.08, sqrt(H0)>1.44, omega<4.06, theta0<1.27, omega^(5/4)<5.78, theta0^(1/4)<1.062, sqrt(a1 a2)>5.66s. Inserting these in the displayed C0 formula with ell=0.46s and h+log rho=0.96s gives C0<17/s³, C1<40/s³, and

    C0 (h+log rho)^2 < 16/s.

For explicit reproduction the last bound follows from

    (0.6/0.92)*(0.96²/0.46³) *
    [4.06/6 + sqrt(4.06²/9 +
       8*0.46*5.78*1.062/(3*5.66*1.44) +
       (4/3)*(1/4.01+1/8)*0.46*4.06/2.08)/2]² < 16.

Since a1/L≤4.01(1+1/5000)<4.011 and L/s<4+log(16)/3465, the main term divided by L is

    < 16*4.011*8*(4+log(16)/3465)
      + 16*4.011*(4/5000+2.01/(5000 log 2))R
    < 2055+0.089R.

The remaining contributions are small: sqrt(omega theta0)(h+log rho)/L<2.2, 1/2+log(11)/L<1, and C1(h+log rho)^2 a1 a2 < 600[8L+(4r+2.01)R] < 5000 L(1+R), using L/s<4.001 and 4r+2.01<L. Its logarithm divided by L is <1+0.001R since L>3465. Thus R<2060+0.09R, so R<2300. Equation (4) now gives

    v<41 A^4600 2300^4 < A^4652 < A^5000,

contradiction. This proves the first bound of (1). Equation (3) then gives D<A^5002 and p<A^20004.

## 6. Bound on R depending only on A

Use section 4 of the preceding field proof for arbitrary profiles, with H the class number of K0 and T the logarithm of its totally positive norm-one unit generator. The real quadratic discriminant Delta is at most 4ec/D²<4D²v<64v³. The class number formula and the elementary L(1,chi) bound from that proof give

    H T ≤ sqrt(Delta)(log Delta+2)<96 v^(3/2) log v.

Put B=96 v^(3/2)L. Since T>0.9 and H≥1, T≤B,H<2B and B>16. In the preceding field theorem the constant is

    A0=4·10^14 T(T+2HL)(T+(2H+16)L)/L
       <1.2·10^16 B³ L <1.1·10^22 v^(9/2) L^4
       <5·10^25 v^(9/2) s^4,

where L<4s+log 16≤8s. Thus log(400A0)<110s, and R<max(L,4A0 log(400A0))<10^29 v^5 s^5. Since v<A^5000, s<5000 log A<5000 A,

    R<10^29 * 5000^5 * A^25005 < A^25163 < A^25200,

using 10^29*5000^5<2^158≤A^158. This finishes (1).

## 7. Low numerators: sharpened rank bound for v≥4·10^8

Now A=1, s≥log(4·10^8)>19.8, log a≤log 2. Equation (8) gives h(theta)<L+R/x−3.9. Choose the digit-dependent parameters

    rho=exp(s/4)/2, ell=0.92(s/4−log 2),
    kappa=1.044 exp(−s/4),
    a1=4.01 L, a2=8L+kappa R, h=s+4 log ell+7.06.

We have (2rho+6)/x<kappa<0.008, so (5) gives the first modified height bound, while (8) and rho delta<1 give the second. Also R/a2+1/a1<exp(s/4), which proves the first h constraint. All other hypotheses hold, as ell≤0.23s and a1 a2≥32.08 s².

For s≥19.8 we have 0.1977<ell/s<0.23 and

    (h+log rho)/s=1.25+(4 log ell+7.06−log 2)/s<1.848.

The second summand decreases: s times the derivative of its numerator is 4s/(s−4 log 2)<4.66, whereas the numerator exceeds 11.8. The endpoint s=19.8 gives the claimed strict constant. Thus H0>5.43, sqrt(H0)>2.33, omega<4.009, theta0<1.097, omega^(5/4)<5.68, theta0^(1/4)<1.024 and sqrt(a1a2)>5.66s. Substituting these into C0 gives C0<166/s³ and C1<400/s³, in particular

    C0(h+log rho)^2<570/s.

For example, the bound is certified by the outward-rounded expression

    (0.6/0.92)*(1.848²/0.1977³) *
    [4.009/6 + sqrt(4.009²/9 +
       8*0.23*5.68*1.024/(3*5.66*2.33) +
       (4/3)*(1/4.01+1/8)*0.23*4.009/5.43)/2]² < 570.

The main term divided by L is therefore at most

    570*4.01*[8(4+log(16)/19.8)
            + 1.044 R/(19.8 exp(19.8/4))] < 75703+0.854R.

If R≥530000, the other contributions are <6+0.001R: the square-root term divided by L is <2.10*1.848<3.89; 1/2+log(11)/L<1; and C1(h+log rho)^2 a1 a2<200000 L(1+R), whose logarithm divided by L is <1+0.001R (use log(1+R)≤sqrt(R)). Consequently R<75710+0.855R, contradicting R≥530000. This proves (2), without using the previous very large absolute rank bound or assuming a rank cutoff.

## Scope

All analytic conclusions are necessary conditions, not a solution of the original scalar. The fixed-numerator finiteness theorem is new to this dossier, but external priority and independent review remain outstanding. The very large bounds in (1) are not claimed computationally exhausted. In particular unrestricted growing numerators remain a genuine residual. The low-numerator estimate (2) is designed to combine with a separate exact periodic cover of bounded v. The degree-four field and small logarithm come from the earlier author-level analytic proof; the A26 profile and real gap theorems are also explicit dependencies.
