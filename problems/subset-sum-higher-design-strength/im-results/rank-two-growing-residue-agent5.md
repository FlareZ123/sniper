# Growing signed-prime-residue exclusion for the centered rank-two scalar

Agent 5, 2026-12-11, issue #4276. Author-level theorem and exact finite certificate; independent review and external priority not yet established. No additional original-problem count.

## Theorem

Use A22's exact centered rank-two reduction for G = C_d × F_p^2 with zero elementary-component target, d,p distinct odd primes, p≥5. Let c be the absolute least nonzero residue of p modulo d (1≤c≤(d−1)/2). Every scalar survivor has c≥2 and

    d < 10^30 c^45.

Moreover, in either normalized affine digit branch j=(hd+e)/c, if h(2c−h) is a square then

    d < 700 c^(9/2).

The second assertion uses a stronger structural theorem: for EVERY reduced rational leading radical branch, its limiting affine center Q=alpha*d+beta NEVER belongs to the quotient lattice (1/g)Z, even before testing primality of d or the actual value of g in {1,5}. Thus no cancellation analysis of the rational leading term is needed. The first bound is deliberately conservative; it excludes a growing signed residue range for arbitrary branches, and turns ALL fixed nonzero residue classes into effective finite-d, all-p problems. Unlike a finite prime cutoff, these bounds hold with both primes unbounded.

Dependencies: [A22 exact scalar](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2; [strong valuation](elementary-central-all-rank-modular-agent22.md), e456899caeefea10b069fb25bcb057fc17379b64; [A5 Runge](rank-two-runge-agent5.md), 1505a95ec7e9b6f81d612f65b11f7d27ede003dc; [A5 perturbation](rank-two-inverse-edges-agent5.md), 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254; [A6 universal CRT grid](rank-two-middle-strips-agent6.md), c6712de11036642e8fb5221c910a31d71ecd2339; [A6 fixed irrational-residue norm method](rank-two-affine-norm-agent6.md), 0b5e917f1c188b4ad5c00191b8687a6fcf625b99. A6 excludes ±2,±3,±4 completely; its general fixed-residue observation leaves rational leading radicals open and does not give a growing signed-residue bound. The present theorem addresses both gaps. The original Fourier reduction is a dependency, not re-proved here.

## 1. Notation and uniform expansion

The previous all-p d≤2048 and p≡±1 exclusions allow d≥2049, c≥2. The normalized direct branch has u=u0, jp≡1 (mod d); flipped has u=p−u0, (j+1)p≡−1 (mod d); always 1≤j≤d−2, 2≤u0≤p−2, p≥d²+2, U=u0/d² a positive integer. Put sigma=0 or 1 for the orientation. Since p≡±c (mod d),

    j=(hd+e)/c, 1≤h<c, gcd(h,c)=1,
    e=E−sigma*c, E in {−1,1}.

Indeed c*j≡±1 in the direct branch and c*(j+1)≡±1 in the flipped branch, giving h in the indicated range and hd+e=cj. Write t=h/c, x=e/c, n=h(2c−h), m=sqrt(n), y=2m/c, epsilon=1/d. The following notation is from the pinned Runge and A6 grid proofs:

    A=2d²−2d+1, L=4d−3, T=A−L, a(p)=Ap−L,
    B2=−2dj−d+2j, B1=−2d²+2dj+3d+2j−2, B0=4d−4j−2,
    C3=−j(d−j), C2=dj+d−j²−2j, C1=−d+2j+1,
    F=a(p)u²+(B2p²+B1p+B0)u+C3p³+C2p²+C1p−1=0,
    R=(3d−1)(2d−2j−1), X=A−jL, Y=A+(d−j)L,
    W=TR, T0=TXY, base=j(d−j)L²,
    e_grid=−3j²−4j−sigma*(8j+4),
    g=gcd(A,L) in {1,5}.

There is an integer k with k=base+A*e_grid+Ad*z, z in (1/g)Z, a(p)k=AWu−T0. For r=sqrt(8dj−4j²−4j+1), lambda=(−B2+dr)/(2A), x_u=u/p, z_inf=(W*lambda−base−A*e_grid)/(Ad), the exact relation is

    z−z_inf=W(x_u−lambda)/(Ad)+(WL*x_u−T0)/(a(p)Ad),
    |x_u−lambda|<4/p.

Here and below |.| is the ordinary real absolute value. Define the same expansion coefficients as A6, now for arbitrary t=h/c in (0,1):

    r0=(4x(1−t)−2t)/y,
    r1=(1−4x²−4x−r0²)/(2y),
    alpha=8t²−(3/2)t*y−5t+(3/2)y,
    beta=(3/2)(1−t)r0+3t²+16tx+2ty−2t−(3/2)xy−5x−(11/4)y+3/2+8sigma*t,
    gamma=(8r0t−6r0x−11r0−6r1t+6r1−10t²+24tx+10ty+32t+32x²+8xy−8x−6y−11)/4
          +sigma*(8x+4),
    K=2−5(1−t)², lambda_*=(2t+y)/4,
    lambda0=(1−2sigma)*lambda_*+sigma,
    Q=alpha*d+beta, V=d(z−Q).

**Uniform estimate.** If d≥2049 and d≥128c, then

    |V−gamma−K*lambda0/U| < 2000 c^(5/2)/d,       (1)
    |V| < 70 c^(3/2).                             (2)

The proof of these estimates follows, with all constants explicit. We have |x|≤3/2, 0<t<1, 2/sqrt(c)≤y≤2. Write R_b=r/d. Then R_b²=y²+R1*epsilon+R2*epsilon², R1=8x(1−t)−4t, R2=1−4x²−4x, |R1|≤12, |R2|≤16. Consequently |r0|≤3 sqrt(c), |r1|≤5 c^(3/2). The approximation R'=y+r0*epsilon+r1*epsilon² exceeds 1/sqrt(c), because epsilon≤1/(128c). The exact squared difference is epsilon³(2r0r1+r1²epsilon). Dividing by R_b+R' therefore gives |R_b−R'|<31 c^(5/2)epsilon³.

For the rational part of z_inf/d, put

    Ab=2−2epsilon+epsilon², Lb=4−3epsilon, Tb=2−6epsilon+4epsilon²,
    J=t+x*epsilon, Wb=Tb(3−epsilon)(2−2J−epsilon),
    B2b=−2J−epsilon+2J*epsilon,
    baseb=J(1−J)Lb²,
    eb=−3J²−4J*epsilon−sigma*(8J*epsilon+4epsilon²),
    H=2Ab²,
    N=Wb(−B2b+R')−2Ab(baseb+Ab*eb).

With R_b in place of R', N/H is exactly z_inf/d. The A6 polynomial identities (kernel-checked, see pinned Lean file) say that N−H*(alpha+beta*epsilon+gamma*epsilon²) has zero coefficients in degrees 0,1,2. For completeness use the coefficient absolute-sum norm: ||Ab||=5, ||H||≤50, ||Wb||≤288, ||B2b||≤9, ||baseb||≤307, ||eb||≤53. Thus ||N||≤288(11+3sqrt(c)+5c^(3/2))+5720 <6000 c^(3/2). Directly from the displayed formulas, |alpha|≤16, |beta|≤60+4.5sqrt(c)<50sqrt(c), |gamma|≤21sqrt(c)+7.5c^(3/2)+73.25<50c^(3/2); the bounds also hold on replacing y by −y (quadratic conjugation). Hence the remainder coefficient norm is <11000 c^(3/2). Since H>7 and Wb/H<2, the polynomial remainder and radical approximation imply

    |z_inf−alpha*d−beta−gamma/d|
      <(1600 c^(3/2)+62 c^(5/2))/d² <1000 c^(5/2)/d².

For the finite-p correction, |R_b−y|≤(12epsilon+16epsilon²)/y<7sqrt(c)epsilon, |-B2b−2t|<5epsilon, |Ab−2|≤2epsilon, Ab>1.99. Thus |lambda−lambda_*|<4sqrt(c)epsilon and |x_u−lambda_*|<5sqrt(c)epsilon. In particular |u0/p−lambda0|<5sqrt(c)epsilon. Factoring the leading quadratic, with negative root −mu, gives

    p(x_u−lambda) =
      [L*x_u²−B1*x_u−C2−(B0*x_u+C1)/p+1/p²]/[A(x_u+mu)].

Divide numerator and denominator by d². The numerator differs from (1−t)y/2 by <24sqrt(c)epsilon: L/d²≤4epsilon; B1/d² differs from −2(1−t) by <9epsilon; C2/d² differs from t(1−t) by <3epsilon; the x_u error contributes at most 10sqrt(c)epsilon; the last two terms each <epsilon. The denominator R_b+Ab(x_u−lambda) differs from y by <8sqrt(c)epsilon and exceeds 1/sqrt(c). Thus the quotient differs from (1−t)/2 by <28c*epsilon.

The product bound |Wb−12(1−t)|<64epsilon follows by telescoping the three factors of Wb, whose errors are 6epsilon, epsilon, 4epsilon and magnitudes at most 2,3,2. Consequently |Wb/Ab−6(1−t)|<40epsilon and Wb/Ab<7. The first term in (p/d)(z−z_inf) differs from 3(1−t)² by <196c*epsilon+20epsilon≤206c*epsilon. For the second term, X/d² and Y/d² differ from 2−4t and 6−4t by <11epsilon, with |X/d²|<2 and 0<Y/d²<6 (use 1≤j≤d−2). The product T0/d^6 differs from 2(2−4t)(6−4t) by <248epsilon, from telescoping errors 6epsilon,11epsilon,11epsilon. The normalized numerator Wb*Lb*x_u*epsilon−T0/d^6 has error <296epsilon from its limit. Its denominator (Ab−L/(d²p))*Ab differs from 4 by <10epsilon and exceeds 3.9. The magnitude of the limiting quotient is ≤6; therefore this second term has error <92epsilon. Since 3(1−t)²−2(1−2t)(3−2t)=K, we obtain |(p/d)(z−z_inf)−K|<300c*epsilon. Using d²/p=(u0/p)/U and |K|≤3,

    |d(z−z_inf)−K*lambda0/U|<315c/d.

Together these yield (1); (2) follows from |gamma|<50c^(3/2), 0≤lambda0≤1, and d≥128c. This establishes uniformity even as t approaches either endpoint with c growing.

## 2. Rational leading radical: no affine center resonance at all

Assume n=m² with positive INTEGER m. Necessarily c is odd: if c were even then h odd and m²≡−h²≡3 (mod 4). We have gcd(m,c)=gcd(m,c−h)=1 (from m²=h(2c−h)=c²−(c−h)² and gcd(h,c)=1). Also gcd(h,2c−h)=gcd(h,2). Hence either h=a² and 2c−h=b² with a,b odd and coprime, or h=2a² and 2c−h=2b² with a,b coprime of opposite parity; m=ab or 2ab respectively.

Let

    D0=2e(c−h)−ch,
    An=16h²m−10chm+6(c−h)m²,
    Bn=3(c−h)D0 + m*(6h²+32he−4ch−10ce+3c²+16sigma*ch)
       +m²*(−11c+8h−6e).

Direct substitution in the expansion coefficients gives 2mc²*alpha=An and 2mc²*beta=Bn. Suppose gQ is an integer for g=1 or 5. Then 2mc² divides g(An*d+Bn). Reducing mod m gives m|3g(c−h)D0, hence m|3g D0.

In the direct branch take any odd prime ell dividing a. It divides m,h, does not divide c, and D0≡2E*c (mod ell), a unit. Therefore v_ell(a)≤v_ell(m)≤v_ell(3g). If a were even (only possible for h=2a²), then 8|h, e=E odd, c odd, v2(D0)=1 and v2(m)≥2, contradicting m|3g D0. Thus a divides 3g.

For the flipped branch use D0=2E(c−h)−c(2c−h). If an odd ell divides b, then D0≡−2Ec (mod ell), again a unit. If b even, 8|(2c−h) and v2(D0)=1, v2(m)≥2, impossible. Thus b divides 3g in this branch.

Set H0=h in the direct branch and H0=2c−h in the flipped branch. We have proved H0=a0² or 2a0² for a0|3g, so H0 belongs to {1,2,9,18,25,50,225,450}. Next reduce the numerator mod c using m²≡−h² and hd≡−e:

    An*d+Bn ≡ 2h[(3e−4h)h+(8e+3h)m] (mod c).

Since c odd and gcd(h,c)=1, c divides g[(3e−4h)h+(8e+3h)m]. Multiply by the conjugate expression with −m; the product modulo c is h²(25h²+24eh+73e²). Thus

    c | g*(25 H0² + 24 E H0*(1−2sigma) + 73).      (3)

This confines *every* possible affine-center resonance, for arbitrarily large c and d, to the finite divisor enumeration in [rank_two_residue5.py](../sims/rank_two_residue5.py). No d bound was used. Enumerate g∈{1,5}, sigma∈{0,1}, E∈{−1,1}, H0=a0² or 2a0² with a0|3g, all positive divisors c of (3)'s right side. Keep c odd ≥2, 1≤h<c, gcd(h,c)=1, h(2c−h) a square, with h=H0 or 2c−H0 respectively. Exactly 17 tuples (g,sigma,c,h,e,m) remain. For each, the affine digit condition forces d≡d0=−e*h^(-1) (mod c), so test

    g*(alpha*(d0+c*k)+beta) = (b+a*k)/D

where a,b,D integers (D common denominator), against integrality. The necessary gcd(a,D)|b fails in ALL 17 tuples. The certificate uses only standard-library exact Fraction arithmetic, gcd, isqrt and trial divisors. No floating point, primality heuristic, or search truncation. It prints the complete finite table and asserts every failure. Therefore gQ is never integral for the allowed rational-leading affine branches.

In particular z≠Q, and the difference, a nonzero rational with denominator dividing 2gmc², satisfies |z−Q|≥1/(2gmc²)≥1/(10c³). From (2) it follows that d<700 c^(9/2). If d<2049 or d<128c the same bound holds automatically for c≥2. This proves the claimed rational-branch bound.

## 3. Irrational leading radical: polynomial norm separation

Now n is not a square, and work in Q(m) with conjugation m↦−m denoted *. The same An,Bn formulas hold, so 2gm c²(z−Q) lies in Z[m] (here Z[m]={a+b*m : a,b integers}). Its norm is an integer. In particular, with

    S=4g² n c^4 ≤100 c^6,
    N0=S*(z−Q)*(z−Q*) in Z,
    L0=S*(alpha−alpha*)*gamma, L1=S*(alpha−alpha*)*K*lambda0,

the norm identity is

    N0/S=(alpha−alpha*)V+(beta−beta*)V/d+V²/d².

We have |alpha−alpha*|≤6, |beta−beta*|<100sqrt(c), so (1), (2) yield

    |N0−L0−L1/U| < 20000 S c^(5/2)/d.            (4)

Indeed the three contributions divided by S are bounded by 12000 c^(5/2)/d, 7000 c²/d, and 4900 c³/d²; d≥128c and c≥2 give the asserted sum bound.

Crucially both L0 and c*L1 are algebraic integers in Z[m], not merely quadratic numbers with unspecified denominators. Write

    G0=−10h²+24he+32ch+32e²−8ce−11c²+sigma*(32ce+16c²),
    G=2m²D0*(8h−6e−11c)
      +3(c−h)[m²(c²−4e²−4ec)−D0²]
      +2m³G0+4m^4*(10h+8e−6c).

Substitution gives gamma=G/(8m³c²), while its rational part is G0/(4c²). Also alpha−alpha*=6(c−h)m/c² and K*lambda0=−(3c²−10ch+5h²)*[(1−2sigma)(h+m)+2c*sigma]/(2c³). Therefore L0=3g²(c−h)G in Z[m] and cL1 in Z[m]. If c odd, G0 odd; if c even then h odd and G0≡2 (mod4). Thus G0≠0 and L0 is irrational. A rational value of L0+L1/U would require vanishing rational part of gamma+K*lambda0/U, namely

    c U G0 = 2(3c²−10ch+5h²)*[(1−2sigma)h+2c*sigma].

Reducing mod c forces c|10h³ and hence c|10. For c∈{2,5,10}, the exact same rational-part formula tests the finitely many coprime h and both offsets e=±1−sigma*c, excluding square n. The possible cancellation values U=−K*(lambda0)_rat/(gamma)_rat are all negative or strictly between 0 and 1 (largest positive 41/54). The exact certificate verifies this. Thus L0+L1/U is irrational for every positive integer U.

Both L0 and its conjugate have magnitude <300 S c^(3/2). Both L1 and its conjugate have magnitude ≤36S (use |K|≤3, |lambda0|≤1, |lambda0*|≤2). Thus L0+L1/U and its conjugate have magnitude <400 S c^(3/2). Put H1=1000 S c^(3/2). If any of these real numbers is within distance 1 of an integer N, its conjugate difference from N has magnitude <H1. For L0, the nonzero integer norm of L0−N gives distance ≥1/H1. For U≥72 H1 S, the distance of L0+L1/U from integers is ≥1/(2H1), since |L1/U|≤1/(2H1). For smaller U the nonzero integer norm of cU*(L0+L1/U−N) gives distance ≥1/(c²U²H1). Consequently the uniform gap, for all positive integers U, is at least

    delta = 1/[c²*(72 H1 S)²*H1].

Combining with (4),

    d < 20000 S c^(5/2) / delta
      = 20000*72²*1000³ * S^6 * c^9
      ≤ 1.0368*10^29 c^45 < 10^30 c^45.

Again the range d<max(2049,128c) obeys this bound automatically. This proves the theorem without any enumeration of large d.

## 4. Verification, significance, and next steps

The exact certificate [rank_two_residue5.py](../sims/rank_two_residue5.py) checks all 17 finite rational resonance cases and all 28 exceptional irrational cancellation cases (the count is printed at replay). The new [Lean file](../sims/RankTwoResidue5.lean) checks six integer polynomial identities: numerator mod m, exact numerator mod c, norm resonance, gamma numerator, flipped D0, and the irrational cancellation divisibility. All six pass Lean 4.36.0-rc2 with --error=hasSorry and only propext, Classical.choice, Quot.sound. The rational divisibility reduction, exact finite enumeration, norm separation and analytic estimates are manuscript proof obligations, not claimed fully formalized. The upstream A6 coefficient expansion identities have their own Lean certificate.

This is a new unbounded restriction on the *prime residue*, rather than the inverse digit j. It closes the rational-leading center resonance issue globally and provides a uniform explicit polynomial upper bound in c even for irrational branches. It does NOT prove that every remaining finite-d residual for a given c is empty. The small exponent in the irrational growing range is not claimed optimal. A natural next step is a substantially sharper per-branch norm interval and a complete exact finite residual certificate for more small signed residue classes. The unrestricted rank-two scalar, higher-rank scope beyond prior theorems, and original two-deletion classification remain open. No original count change.
