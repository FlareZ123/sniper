# Quadratic-field rank bounds and absolute low-numerator finiteness for the centered elementary scalar

Agent 60, issue #5097. New analytic companion to [A102](centered-composite-direction-agent102.md), [A72 fixed-profile finiteness](coupled-divisor-rank-free-agent72.md) and [A26 low-numerator theorem](affine-denominator-congruence-agent26.md). Author-proof level; independent mathematical review pending. No new original result count.

## Theorem

Let p be an odd prime, D≥3 odd coprime to p, R≥2, m=D p^(R−1), P=p^R. Assume the centered oriented scalar conditions of A102:

    2≤u≤p−2, 1≤l<m, D|l,
    D² (D-supported part of p−1) | u,
    u(u−1)(m−1)(m−2)=(p−1)l((p+2u)m−4u−2pl).

Set E=u(p−u)/(p−1)=e/c in lowest terms, K=Q(sqrt(E)), L=log p. Then K is real quadratic. Let H be its class number, or any positive multiple of the order of either prime ideal over p, and T=log ε, where ε>1 generates the totally positive norm-one unit group of K. Put

    A=4·10^14 T(T+2HL)(T+(2H+16)L)/L.

Every solution satisfies R<2+A(1+log(16(R+L))) and R<max(L,4A log(400A)). Thus R=O_K(log p log log p), uniformly in D,u for fixed K. Unlike rank-separation results this bounds a single isolated rank; unlike A72 fixed-(p,D,u) S-unit finiteness, the implied constant fixes only K.

If either orientation v=u or v=p−u has reduced ratio (v−1)/(p−1)=a/(a+b), a∈{1,2}, put S=max(1,T) and

    R_* = 8·10^19 S³ [log(8·10^19 S³)]².

Then R<R_*, p<2500 R_*^8, D²≤p−2. For every fixed real quadratic field K there are therefore only finitely many possible low-numerator profiles **globally over all odd D, primes p and ranks R**, effectively enumerable. The fixed-field bound is superseded, for this low-numerator slice, by the absolute bounds below. Constants are not practical and no exhaustive exclusion is claimed.

**Absolute low-numerator theorem.** For either orientation with reduced numerator a=1 or 2, every solution satisfies

    R < 10^52,   p < 10^68,   D < 2·10^17.              (6)

These bounds have no dependence on the quadratic field or any other parameter. Thus this entire previously unbounded slice is effectively finite. Sections 7–9 first prove the absolute but looser bounds 10^120, 10^148, 10^38 by combining an unbalanced two-log estimate, a balanced three-log estimate and a uniform regulator bound. Sections 10–11 sharpen them to (6), and prove that R≥10^8 implies v<4·10^8. The distinctness of the digit and leading-discriminant quadratic fields in section 10 holds for unrestricted numerators.

## 1. Algebraic normalization

Reducing the scalar modulo p−1 gives p−1 | u(u−1)(D−1)(D−2), so c|(D−1)(D−2) by E=u−u(u−1)/(p−1). Deletion divisibility gives D²|e and D²≤p−2. Hence p≥11,c<p,e<p². Put w=pl+u, U=4w−m(p+2u), V=4−m(p+2). Direct expansion gives

    U²=p²m²+4E(m−2)((p+1)m−2),                         (1)
    U²−E V²=−D² P²(E−1),                              (2)
    U≡4u mod p, V≡4 mod p, e≡cu² mod p.

Also 9/5≤E≤p²/(4(p−1))≤11p/40. For completeness E is not a rational square: if E=(s/t)² in lowest terms, t>0, then t²|c and t≤D−2. Choose sign s≡tu mod p. Since E<min(u,p−u) and min≥2, |s|<t min(u,p−u); thus s=tu−jp with 0<j<t. Substitute into (p−1)s²=t²u(p−u). With x=2tu−t−2j(p−1),

    x²=t²+4j(t−j)(p−1)≤t²p,
    (x−(t−2j))(x+(t−2j))=4j(t−j)p.

Both factors are nonzero and of absolute value less than t(sqrt(p)+1)<p, impossible. This extends A72's elementary nonsquare argument to composite D.

## 2. Split ideal and balanced generators

The algebraic integer α=−cU−V sqrt(ec) in O_K is positive in the chosen embedding, since V<0 and (2) implies |cU|<−V sqrt(ec). Its norm is

    Norm(α)=−N0 P²,  N0=cD²(e−c),  0<N0<p^4.           (3)

Here p∤N0 by e−c≡c(u²−1) mod p. Since ec≡(cu)² mod p and p∤ec, p splits unramified in K, also when ec has a square factor. The residues of α at the primes over p are −8cu and 0, so exactly one, q, divides (α), to exponent 2R.

Choose positive generator π of q^H, |Norm π|=p^H. Multiplying by a power of ε gives p^(H/2)≤π<ε p^(H/2). Write 2R=Hj+r,0≤r<H. The quotient α/π^j is an algebraic integer of absolute norm N0 p^r; balancing again gives positive integer η with sqrt(N0 p^r)≤η<ε sqrt(N0 p^r) and α=η ε^k π^j, k∈Z. Therefore

    (α/P)²=(η²/p^r) ε^(2k) (π²/p^H)^j.                 (4)

No element unique factorization is assumed. The trace of ε is an integer at least 3, so T≥log((3+sqrt(5))/2)>0.9. For the balanced integers one has h(π)≤(T+HL)/2, h(η)≤(T+(H+4)L)/2, using the two conjugate absolute values and their product. Consequently h(π²/p^H)≤T+2HL and h(η²/p^r)≤T+(2H+4)L.

## 3. Exponentially small nonzero form

Write Q=1+4E(p+1)/p² and σ=sign U. Equation (1) gives

    U²/P²=D²Q−8ED(p+2)/(pP)+16E/P².

As D≤|U|/P<D sqrt(Q)<1.5D, rationalizing shows |U/P−σD sqrt(Q)|<5E/P. Define λ=cD((p+2)/p sqrt(E)−σ sqrt(Q)). The difference of the squares of the two terms in parentheses is E−1>0, so λ>0. Also (p+2)/p sqrt(E)+sqrt(Q)<(5/2)sqrt(E), and E−1≥4E/9, hence λ>cD sqrt(E)/6. Combining with V/P=4/P−D(p+2)/p yields

    |α/(Pλ)−1| < 6(5sqrt(E)+4)/(DP)
                 ≤ (10sqrt(E)+8)/P < 8sqrt(p)/P < 1/4.

The last inequalities use p≥11,R≥2,E≤11p/40. Put Λ=(α/(Pλ))²−1. Then

    0<|Λ|<18 p^(1/2−R).                                (5)

Nonvanishing: equality α/P=λ would imply U=σD P sqrt(Q)−4sqrt(E). Squaring and comparing (1) forces σ sqrt(EQ)=E(p+2)/p; squaring again gives Q=E(p+2)²/p², contradicting E>1.

The field K(sqrt(Q)) is real of degree≤4. Height h(λ)<6L follows from h(cD)≤1.5L, h(sqrt(E))≤L, h((p+2)/p)≤L+log(13/11), h(sqrt(Q))≤(3L+log 3)/2 (numerator≤3p³, denominator≤p³), plus log 2 for the sum. Also cD sqrt(E)/6<λ<(5/2)cD sqrt(E), so the relative error gives |log(α/P)|<3L. Taking logs in the balanced factorization yields |k|≤j+1+5L/T≤2R+1+6L. Thus B=max(2|k|,j,1)≤16(R+L).

## 4. Logarithmic estimate

Use Matveev's real-field multiplicative linear-form bound, stated in Bugeaud–Mignotte–Siksek, Ann. of Math. 163 (2006), 969–1018, Theorem 9.4 (https://doi.org/10.4007/annals.2006.163.969), on

    Λ = ε^(2k) (π²/p^H)^j (η²/(p^r λ²)) − 1.

The positive bases lie in a real field of degree≤4. The modified-height parameters may be 4T,4(T+2HL),4(T+(2H+16)L), respectively, since absolute logs are bounded by degree times height and each parameter exceeds 0.16. Drop bases equal to 1 or zero exponents, if any; the same bound dominates those lower-dimensional cases. For degree≤4 and at most three bases the coefficient 1.4·30^(n+3)n^4.5 d²(1+log d) is less than 6·10^12. Thus (5) gives

    (R−1/2)L−log 18
       < 4·10^14 T(T+2HL)(T+(2H+16)L)(1+log(16(R+L))).

Since L≥log 11, R<2+A(1+log(16(R+L))). For R>L this implies R<2A log(100R) (32e<100,A>1). At x=4A log(400A), x>2A log(100x), and x−2A log(100x) is increasing thereafter. This proves R<max(L,4A log(400A)); with H,T fixed A=O_K(L).

## 5. Low reduced numerator: global finiteness per field

Let (v−1)/(p−1)=a/(a+b) in lowest terms for either v=u or p−u, M=a+b, g=gcd(a,2). For a∈{1,2} we have a/g=1. The algebraic integer

    β=(ap+2b)/g+(2/g)sqrt(C'),  C'=b(ap+b)=M²E

has norm (ap/g)²=p². Since p∤abM and C'≡b² mod p, its residues at the two primes are 0 and 4b/g. Thus its ideal is one prime squared, and its conjugate generates the other square. Take H=2, independently of class number.

By A26's [affine-denominator theorem](affine-denominator-congruence-agent26.md), sections 2–3, write F=2+8R²/3+18R/5. In the deletion-divisible orientation, v=D²GK,M=cK,DGK<F/2+1/D<3R²; hence v<9R⁴,M≤v, and p=1+M(v−1)/a<81R⁸. In the complementary orientation D<3K≤3v,M=cK<D²v. For D≥5, v≤4R², hence p<D²v²<2304R⁸. For D=3, v−1<3F/2 gives v<8R², p<576R⁴. Uniformly p<2500R⁸.

Consequently L<20 log R for R≥2. With S=max(1,T),H=2,L>1, A≤4·10^14 S·5SL·21SL/L<5·10^16 S³L. For R>L use R<2A log(100R); for R≤L the same loose inequality holds since A≫L. Since log(100R)<8 log R for R≥2,

    R < 2·10^19 S³ (log R)².

Set A0=2·10^19 S³. At x=4A0[log(4A0)]², log x≤2log(4A0), so x/(log x)²≥A0. The function x/(log x)² is increasing for x>e². Therefore R<x=R_*. The fundamental unit is effectively computable by continued fractions; exhaustive integer arithmetic over the explicit ranges would determine all profiles. No such exhaustive computation is claimed.

## 6. Scope and formal checks

The [Lean integer certificate](../sims/FieldLogRank60.lean) checks seven algebraic declarations in Lean 4.36.0-rc2: scalar expansion, norm identity, leading cancellation, nonzero-form algebra, split-branch congruences, low-numerator generator norms and nonsquare factor identity. All seven compile and print only standard Lean axioms. Ideals, units, algebraic heights, Matveev and the real inequalities are not formalized.

The unrestricted scalar remains open. Sections 7–9 prove absolute effective finiteness for the low-numerator slice, not a practical enumeration or full exclusion. A26's rank-3000 exhaustive exclusion remains a separate stronger computational result in that range.


## 7. Unbalanced two-log estimate for a=1,2

Use the low-numerator notation of section 5. Let gamma be beta or its conjugate, chosen so (gamma)=q^2 for the same prime ideal q as in (3). Both are positive in the chosen embedding, and their product is p^2. Then

    eta0 = alpha/gamma^R in O_K,   eta0>0,   Norm(eta0)=-N0.

No class number or fundamental unit enters this division. Put tau=asinh sqrt(b/(ap)). The identity b/(ap)=(p-v)/(p(v-1)) gives 0<tau<1/sqrt(v-1)≤1. Direct expansion gives beta/p=exp(2 tau), so gamma/p=exp(±2 tau). Its primitive polynomial is p X²-2 A_beta X+p where A_beta=(ap+2b)/g; p is coprime to 2 A_beta. Hence h(gamma/p)=(L+2 tau)/2 and 4L is an admissible modified-height parameter for degree at most four.

The bound |log(alpha/P)|<3L from section 3 implies |log eta0|<3L+2R/sqrt(v-1). For a positive algebraic integer of absolute norm N0, its height is at most (log N0+|log eta0|)/2 (check the two absolute conjugates). Thus

    h(eta0/lambda)<(19/2)L+R/sqrt(v-1).

Apply the two-base version of the same Matveev theorem to

    Lambda0=(gamma/p)^R (eta0/lambda)-1.

Section 3 proves 0<|Lambda0|<8 p^(1/2-R). The positive bases lie in a real field of degree at most four. The modified heights can be 4L and 40L+4R/sqrt(v-1); the maximum exponent is R. The coefficient for two bases and degree at most four is less than 3·10^10 (direct substitution in the coefficient in section 4). If the second base is 1, use the one-base bound with the same larger constants. Therefore

    R < 2+4.8·10^12 L(1+log R)
          +4.8·10^11 R(1+log R)/sqrt(v-1).             (7)

For R≥10^18, p<2500R^8 from section 5 gives L<9 log R, and 1+log R<1.025 log R. The first two terms on the right of (7) are less than 4.5·10^13(log R)^2<R/2, by monotonicity of R/(log R)^2 and the inequality at 10^18. Consequently sqrt(v-1)<10^12 log R, hence

    v<2·10^24(log R)^2             (R≥10^18).          (8)

This controls the digit only polylogarithmically in rank, without a regulator or a fixed field assumption.

## 8. Balanced three-log bound with controlled regulator dependence

Choose the positive generator epsilon of the totally positive norm-one unit group as before. Balance eta0 by writing eta0=eta epsilon^k with k integral and sqrt(N0)≤eta<epsilon sqrt(N0). Then h(eta)≤(T+4L)/2 and h(eta/lambda)<(T+16L)/2. Since |log eta0|<3L+2R and 0≤log eta<2L+T, we have |k|<1+6L+3R by T>0.9. Apply the three-base Matveev bound to

    Lambda0=epsilon^k (gamma/p)^R (eta/lambda)-1,

with modified heights 2T, 4L, 2T+32L, and maximum exponent at most 8(R+L). The coefficient is less than 6·10^12 as in section 4. Bases equal to 1 and zero exponents can be omitted. Set A'=10^14 T(T+16L). We obtain

    R<2+A'(1+log(8(R+L))).

If R>L then R<2A' log(50R) (16 exp(1)<50 and A'>1). At x=4A' log(200A') the increasing function x-2A' log(50x) is positive, as follows from log x<2 log(200A'). For R≤L the claimed bound is automatic since A'≥10^14·0.9·16L. Thus

    R<4A' log(200A').                                 (9)

## 9. Absolute bounds

The squarefree part s of ec is at most ec/D²=c²E/D²<c²v/D²<D²v, using D²|e and c|(D-1)(D-2). In the deletion-divisible orientation, D²≤v and M≤v. In the complementary orientation A26 gives D<3K≤3v and M=cK<D²v. Hence in either orientation D<3v, the quadratic field discriminant Delta≤4s<36v³, and p=1+M(v-1)/a<9v^4.

Let R_K be the ordinary regulator, log of the absolute value of a fundamental unit. The real quadratic class-number formula is 2 h_K R_K=sqrt(Delta)L(1,chi_Delta), with h_K≥1. Since T≤2R_K, it gives T≤sqrt(Delta)L(1,chi_Delta). For the nonprincipal real primitive Dirichlet character of conductor Delta, summing its first Delta terms gives an upper bound 1+log Delta. Its partial sums after a complete period have absolute value at most Delta and mean over each period zero in the character itself; Abel summation bounds the infinite remaining tail in absolute value by 1. Thus L(1,chi_Delta)≤log Delta+2 and

    T<6v^(3/2)(log(36v³)+2)<72 v^(3/2) log v
      ≤72v^(3/2)L.

The middle inequality uses v≥2. It follows that A'<7·10^17 v³L², and log(200A')<25L, since log(1.4·10^20)<20 log 11≤20L, log v<L and log L<L. Inequality (9) now gives

    R<7·10^19 v³ L³.                                  (10)

Combine (8) and L<9 log R for R≥10^18 to obtain

    R<5·10^95(log R)^9.

For R≥10^120 the reverse strict inequality holds: log(10^120)<277, 5·10^95·277^9<10^120, and x/(log x)^9 is increasing for x>exp(9). This proves R<10^120 in all cases. For R≥10^18, (8) gives v<2·10^29, hence p<9v^4<10^119 and D<3v<6·10^29. For R<10^18, p<2500R^8<10^148; in the deletion-divisible orientation D<3R² and in the complementary orientation D<12R² (also valid for D=3), so D<10^38. This proves the preliminary bounds R<10^120, p<10^148, D<10^38. The next two sections sharpen them to (6).

The uniform bound is derived without assuming a fixed field, a bounded prime range, or a rank cutoff. It combines independent two- and three-log estimates in a bootstrap: the first improves the parameter controlling the quadratic discriminant from a polynomial in rank to a polynomial in its logarithm; the second then forces an absolute rank bound. These explicit bounds are very large. No exhaustive computation over them is claimed, and a=3 or larger remains outside this argument because beta then has norm (a/g)^2 p² rather than p².


## 10. Distinct quadratic fields and the exact quartic height (all numerators)

Write Q=1+4E(p+1)/p², F=p²Q, q0=c p²+4e(p+1), so F=q0/c. In addition to nonsquareness of E proved in section 1, both Q and E Q are rational nonsquares. The first is A72's nonsquare-leading-discriminant argument, valid unchanged for composite D; we include it for the exact hypotheses. If F=(s/t)² in lowest terms with t>0, then t²|c and t≤D−2, hence 4t<p. Put z=±(p−2u), choosing the sign so s≡tz mod p and s>0. The identity

    (p−1)s²+(p+1)t²z²=2p³t²

and p<s/t<3p/2 give s=tz+jp with 0<j<3t. Substitution with x=2tz+j(p−1) gives

    x²=(4t²−j²)p²+j².

If j>2t the right side is negative since j<3t<p. If j=2t, x=±2t would force z=-p or -p+2, contradicting |z|≤p−4. If 0<j<2t, then (x−j)(x+j)=(4t²−j²)p² is nonzero. Its factors differ by 2j<p, so one is divisible by p², but both have absolute value <2t(p+1)<p², contradiction.

For the new distinctness statement, if E Q is a rational square then e q0 is an integer square. Since gcd(e,q0)=gcd(e,c p²)=1, both e and q0 are squares, say e=s², q0=t². Take s>0 and the sign of t so t≡2s mod p; p is coprime to e. Write t=2s+jp. Expanding yields

    (j²−c)p=4s(s−j),

so p|s−j. On the other hand E<p/3 and sqrt(q0)<(3/2)sqrt(c)p imply s<sqrt(c p/3) and |j|<(3/2)sqrt(c)+2s/p. For D≥5, p≥27, whence s+|j|<p/sqrt(3)+(3/2)sqrt(p)+2<p. The last inequality holds at p=27 and thereafter by division by p. For D=3, c≤2, so |j|<3 and s+|j|<sqrt(2p/3)+3<p for p≥11. Thus s=j, forcing j²=c and e=c, contrary to E>1. This proves E Q is nonsquare. In particular K and Q(sqrt(Q)) are distinct real quadratic fields and their compositum has degree exactly four.

Let lambda be from section 3 and lambda' be the other positive conjugate obtained by reversing the sign of sqrt(Q). They are distinct, lambda lambda'=N0, and the four conjugates are lambda, lambda', -lambda, -lambda'. Their primitive integral polynomial is

    p² X^4 - [2cD²(e+c)p²+16cD²e(p+1)] X² + p² N0².

It is irreducible since all four conjugates are distinct; its middle coefficient is a p-unit. Each positive conjugate exceeds cD sqrt(E)/6>2/3 (strictly, sqrt(9/5)/2>2/3), and their product is N0. The larger one exceeds 1. Hence their total positive logarithmic contribution is at most log N0+log(3/2). The absolute logarithmic height from the primitive polynomial is therefore

    h(lambda) ≤ (L+log N0+log(3/2))/2 < 2.6 L.          (11)

This also proves multiplicative independence of gamma/p and eta0/lambda whenever the norm-p² generator of section 7 is available. Indeed gamma/p belongs to K and is not 1; eta0 lies in K. Any multiplicative relation with nonzero exponent of eta0/lambda, on applying the automorphism fixing K and reversing sqrt(Q), forces a nonzero power of lambda/lambda' to equal 1. That positive real ratio is not 1. The relation is impossible. Inverting either base preserves independence.

## 11. Refined two-log bound and sharper absolute constants

For a=1,2, let x=sqrt(v−1) and let Lambda_log=log(alpha/(P lambda)). It is nonzero and by section 3

    0<|Lambda_log|<11 p^(1/2−R).

It is a linear form with coefficient absolute values R,1 in logarithms of gamma/p and eta0/lambda. Since both bases are positive and multiplicatively independent by section 10, replace either by its reciprocal if necessary so both exceed 1. Their logarithms enter with opposite signs: if they had the same sign, the absolute value would be at least R·2 tau. Here 2 tau≥sqrt(b/(ap))≥1/sqrt(2p), since asinh y≥y/2 for 0≤y≤1. For R≥2,p≥11 this exceeds 11 p^(1/2−R) after multiplying by R (2p>11 sqrt(2)). Thus the positive-real two-log theorem applies with b1=R,b2=1 after reversing the overall sign if necessary.

We use Michel Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arithmetica 133 (2008), 325–348, DOI https://doi.org/10.4064/aa133-4-3, Theorem 2, rather than a coarse corollary. State the explicit specialization to avoid ambiguity. Put rho=16, mu=2/3, sigma=(1+2mu−mu²)/2=17/18, ell=sigma log rho, H0=h/ell+1/sigma, omega=2(1+sqrt(1+1/(4H0²))), theta=sqrt(1+1/(4H0²))+1/(2H0). In degree four choose positive a1,a2,h with

    a_i ≥ max(1, (rho−1)|log alpha_i|+8 h(alpha_i)),
    h ≥ max(4[log(R/a2+1/a1)+log ell+1.75]+0.06, ell, 2 log 2),
    a1 a2 ≥ ell².

Here h(alpha_i) denotes absolute logarithmic height, not the auxiliary parameter h. Laurent's lower bound is

    log|Lambda_log| ≥ -C0 (h+ell/sigma)² a1 a2
                     -sqrt(omega theta)(h+ell/sigma)
                     -log(C1 (h+ell/sigma)² a1 a2),
    C0 = mu/(ell³ sigma) [omega/6+(1/2)sqrt(omega²/9
         +8 ell omega^(5/4) theta^(1/4)/(3 sqrt(a1 a2) sqrt(H0))
         +(4/3)(1/a1+1/a2) ell omega/H0)]²,
    C1 = sqrt(C0 sigma omega theta/(ell³ mu)).

Assume v≥10^6; smaller v already meets the desired large-rank bound. Use

    a1=4.01 L, a2=50 L+38R/x, h=2 log v−3.

They satisfy the hypotheses. Indeed h(gamma/p)=(L+2 tau)/2 and |log(gamma/p)|=2 tau<2/x. Thus the first height expression is <4L+38/x<4.01L. By (11) and section 7, h(eta0/lambda)<6.1L+R/x, while |log(eta0/lambda)|<2R/x+11p^(1/2−R). This gives the second expression <48.8L+38R/x+165p^(1/2−R)<a2. Also R/a2+1/a1<x/38+1/(4.01L)<sqrt(v)/37; consequently the first h constraint is <2 log v+4(-log 37+log 2.62+1.75)+0.06<2 log v−3. The other constraints follow from L≥log v≥log(10^6)>13.8.

For explicit constants, 2.61<ell<2.62, H0>10.4, omega<4.003, theta<1.05, a1>55, a2>690, sqrt(a1 a2)>194. Inserting these upper/lower bounds into Laurent's coefficients yields C0<0.073 and C1<0.16. For example bound omega^(5/4)<5.67, theta^(1/4)<1.013, sqrt(H0)>3.22; the resulting rational expression with one square root is <0.0725. Also sqrt(omega theta)<2.1 and h+ell/sigma=2 log v−3+log 16<2 log v. Dividing the lower bound by L and comparing with the upper bound gives

    R < 2 +59 L(log v)² +45R(log v)²/x
          +[4.2 log v+log(0.16 (2 log v)² a1 a2)]/L.

For R≥10^8, the already established preliminary absolute bounds R<10^120,p<10^148 give L<341, log R<277, a2<40R (since L<9 log R). As log v<L and L>13.8, the additive terms are <30: the last logarithm is at most log(103 L³ R), less than 300. Thus

    R <30+59 L(log v)²+45R(log v)²/sqrt(v−1).          (12)

If v≥10^10, the last coefficient of R is <0.24, since (log v)²/sqrt(v−1) decreases for v>exp(4). The A26 bounds p<2500R^8 and v<9R^4 give

    59 L(log v)²/R
        <59(log 2500+8 log R)(log 9+4 log R)²/R<0.53

for R≥10^8: it is <0.53 at 10^8 and decreases thereafter by logarithmic differentiation. These contradict (12). If 4·10^8≤v<10^10, then L<log(9v^4)<95 and log v<24. The first term 59 L(log v)² is <3.23·10^6 and the last coefficient is <0.89 by monotonicity and the value at 4·10^8. This too contradicts (12) for R≥10^8. We conclude

    R≥10^8  implies  v<4·10^8.                        (13)

For these high ranks, p<9v^4<10^36, L<83, D<3v<1.2·10^9, and (10) yields R<7·10^19 (4·10^8)^3 83³<10^52. For smaller ranks R<10^8, use p<2500R^8<10^68 and D<12R²<2·10^17 (the upper orientation has the stronger 3R² bound). This proves the sharpened absolute bounds (6). No exhaustive search over the finite residual is claimed.
