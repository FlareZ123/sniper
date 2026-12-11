# All rational digit slopes: growing strips, cancellation exclusion and exact small-height cover

Agent 5, 2026-12-11, #4276. Author-level analytic theorem and executable exact certificate; independent review and external priority pending. No new original-problem count.

## Results

Use A22's centered rank-two scalar for the two-deletion singleton problem on C_d × F_p^2, distinct odd primes d,p, p≥5, zero elementary-component target. Adopt its normalized digit 1≤j≤d−2, orientation sigma∈{0,1}, and u0=d²U with U a positive integer. For ANY reduced rational slope h/c with 1≤h<c and gcd(h,c)=1, write e=cj−hd and X=1+|e|. Every scalar survivor satisfies

    d < 10^31 c^45 X^9.                                     (1)

If h(2c−h) is a square the stronger bound is

    d < 10^6 c^15 X^3.                                      (2)

Thus every rational direction has an explicitly growing excluded strip, without fixing the additive digit offset or a residue class of p. In the rational-leading case we prove nonvanishing of the first correction at every affine-center resonance and rule out all positive-integer second-order cancellations. For irrational-leading slopes, no positive-integer norm cancellation occurs for any offset.

**Complete all-p small-height cover:** there is no survivor with 2≤c≤32, 1≤h<c, gcd(h,c)=1 and |cj−hd|≤32. This is not a cutoff on d or p. The exact certificate below handles both orientations and the rational-leading resonant branches, without enumerating deletion primes to the enormous norm bounds.

In particular, for integers B,A with 2≤B≤32, gcd(A,B)=1, |A|≤32 and |A+B|≤32, the congruence A*p≡B (mod d) excludes a rank-two scalar. Indeed d>2048 by the prior theorem; direct orientation gives B*j≡A (mod d), flipped gives B*j≡−A−B. Choose the respective offset e=A or −A−B; then h=(Bj−e)/d is an integer in [0,B]. Neither endpoint is possible since gcd(e,B)=1, and gcd(h,B)=1 follows from d a prime >B. Both branches lie in the covered strips. This includes genuinely different modular directions from the earlier fixed residues.

Dependencies: A22 [exact centered reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, and [valuation](elementary-central-all-rank-modular-agent22.md), e456899caeefea10b069fb25bcb057fc17379b64; A5 [Runge](rank-two-runge-agent5.md), 1505a95ec7e9b6f81d612f65b11f7d27ede003dc; A6 [universal CRT grid and rational-middle strips](rank-two-middle-strips-agent6.md), c6712de11036642e8fb5221c910a31d71ecd2339; A5 [growing residue](rank-two-growing-residue-agent5.md), 0d81e13085b28540db2e18b573fb577df89202ee; A5 [lattice residue theorem](rank-two-lattice-residue-agent5.md), d540b5845a7d9e97181addac43ac68b7ca6a2d27. The two A6 strips and the special offsets e=±1−sigma*c were previously studied; the new bound covers every rational slope and arbitrary integer offset. The Fourier reduction is a dependency, not re-proved.

## 1. Uniform expansion for arbitrary offsets

Use the notation A,L,T,W,T0,base,e_grid,k,z,lambda,x_u,z_inf of the pinned growing-residue proof, in particular

    k=base+A*e_grid+Ad*z, z in (1/g)Z, g=gcd(A,L) in {1,5},
    a(p)k=AWu−T0, |x_u−lambda|<4/p, p≥d²+2,
    z−z_inf=W(x_u−lambda)/(Ad)+(WL*x_u−T0)/(a(p)Ad).

Only the restriction on the offset changes: take arbitrary e=cj−hd, t=h/c, x=e/c, n=h(2c−h), m=sqrt(n), y=2m/c, epsilon=1/d. Define

    r0=(4x(1−t)−2t)/y,
    r1=(1−4x²−4x−r0²)/(2y),
    alpha=8t²−(3/2)t*y−5t+(3/2)y,
    beta=(3/2)(1−t)r0+3t²+16tx+2ty−2t−(3/2)xy−5x−(11/4)y+3/2+8sigma*t,
    gamma=(8r0t−6r0x−11r0−6r1t+6r1−10t²+24tx+10ty+32t+32x²+8xy−8x−6y−11)/4
          +sigma*(8x+4),
    K=2−5(1−t)², lambda_*=(2t+y)/4,
    lambda0=(1−2sigma)*lambda_*+sigma,
    Q=alpha*d+beta, V=d(z−Q).

Let b≥2 with y≥2/sqrt(b), and now allow any real X≥1+|x|. If d≥2049 and d≥128 b X, the following generalized estimate holds:

    |V−gamma−K*lambda0/U| < 2500 b^(5/2) X³/d,              (3)
    |V| < 100 b^(3/2) X².                                  (4)

Proof, including uniformity for growing e. Put eta=X*epsilon, so eta≤1/(128b). The exact radical satisfies R_b²=y²+R1*epsilon+R2*epsilon², R1=8x(1−t)−4t and R2=1−4x²−4x, hence |R1|≤12X, |R2|≤16X². This gives |r0|≤3X sqrt(b), |r1|≤5X² b^(3/2), and R'=y+r0*epsilon+r1*epsilon²>1/sqrt(b). Dividing the squared difference epsilon³(2r0r1+r1²epsilon) by R_b+R' yields |R_b−R'|<31 b^(5/2) eta³.

In the notation of the pinned expansion proof,

    Ab=2−2epsilon+epsilon², Lb=4−3epsilon, Tb=2−6epsilon+4epsilon²,
    J=t+x*epsilon, Wb=Tb(3−epsilon)(2−2J−epsilon),
    B2b=−2J−epsilon+2J*epsilon,
    baseb=J(1−J)Lb²,
    eb=−3J²−4J*epsilon−sigma*(8J*epsilon+4epsilon²),
    H=2Ab², N=Wb(−B2b+R')−2Ab(baseb+Ab*eb).

With R_b replacing R', N/H is exactly z_inf/d. The exact coefficient cancellation through degree 2 from A6 holds without a bound on x. Use the coefficient absolute-sum norm in the variable eta (so epsilon=eta/X, and |x|/X≤1). Then ||Ab||≤5, ||H||≤50, ||Wb||≤336, ||B2b||≤9, ||baseb||≤196, ||eb||≤40. Hence ||N||≤336(11+3sqrt(b)+5b^(3/2))+10(196+200)<7000 b^(3/2). From the displayed coefficient formulas, |alpha|≤16, |beta|<60 X sqrt(b), |gamma|<60 X² b^(3/2), also after replacing y by −y. Therefore the remainder coefficient norm in eta is <14000 b^(3/2), and its degrees 0,1,2 vanish. As H>7 and Wb/H<2 at the actual digit, we obtain

    |z_inf−alpha*d−beta−gamma/d|
      < (2000 b^(3/2)+62 b^(5/2))*X³/d²
      < 2000 b^(5/2) X³/d².

For clarity the finite-p correction remains uniform: |R_b−y|<7sqrt(b)eta, |−B2b−2t|≤3eta, |Ab−2|≤2eta, Ab>1.99. Thus |lambda−lambda_*|<4sqrt(b)eta, |x_u−lambda_*|<5sqrt(b)eta, and |u0/p−lambda0|<5sqrt(b)eta. In the factored leading-root expression

    p(x_u−lambda) =
      [L*x_u²−B1*x_u−C2−(B0*x_u+C1)/p+1/p²]/[A(x_u+mu)],

divide numerator and denominator by d². Since 0<J<1, |J−t|≤eta, the errors of B1/d² and C2/d² from −2(1−t), t(1−t) are respectively <9eta and <3eta. The numerator differs from (1−t)y/2 by <24sqrt(b)eta; the denominator R_b+Ab(x_u−lambda) differs from y by <8sqrt(b)eta and exceeds 1/sqrt(b). Thus the ratio differs from (1−t)/2 by <28b eta. Telescoping the three normalized W factors gives |Wb−12(1−t)|<64eta, |Wb/Ab−6(1−t)|<40eta, Wb/Ab<7. The first term of (p/d)(z−z_inf) therefore differs from 3(1−t)² by <206b eta. For the second, X_run/d²=A/d²−jL/d² and Y_run/d²=A/d²+(d−j)L/d² differ from 2−4t and 6−4t by <11eta, with |X_run/d²|<2, 0<Y_run/d²<6. Consequently T0/d^6 differs from 2(2−4t)(6−4t) by <248eta. The normalized numerator Wb*Lb*x_u*epsilon−T0/d^6 differs from its limit by <296eta, its denominator (Ab−L/(d²p))*Ab differs from 4 by <10eta and exceeds 3.9. The magnitude of the limiting quotient is ≤6; this second term has error <92eta. Using 3(1−t)²−2(1−2t)(3−2t)=K yields |(p/d)(z−z_inf)−K|<300b eta. Finally d²/p=(u0/p)/U and |K|≤3 give |d(z−z_inf)−K*lambda0/U|<315b X/d. Combining these estimates proves (3), and (4) follows from d≥128bX, |gamma|<60b^(3/2)X² and |K*lambda0|≤3. No fixed-offset assumption was used.

## 2. Cancellation theorem for every slope and every integer offset

Use the exact numerator formulas of the pinned growing-residue proof:

    D0=2e(c−h)−ch,
    An=16h²m−10chm+6(c−h)m²,
    Bn=3(c−h)D0 + m*(6h²+32he−4ch−10ce+3c²+16sigma*ch)
       +m²*(−11c+8h−6e),
    2mc²*alpha=An, 2mc²*beta=Bn,
    G0=−10h²+24he+32ch+32e²−8ce−11c²+sigma*(32ce+16c²),
    G=2m²D0*(8h−6e−11c)
      +3(c−h)[m²(c²−4e²−4ec)−D0²]
      +2m³G0+4m^4*(10h+8e−6c),
    gamma=G/(8m³c²),
    K*lambda0=−(3c²−10ch+5h²)*[(1−2sigma)(h+m)+2c*sigma]/(2c³).

### Irrational leading radical

When n is nonsquare, G0/(4c²) is the rational part of gamma. G0 is odd for c odd and is 2 mod 4 for c even (then h odd), so never zero. A rational value of (alpha−alpha*)*(gamma+K*lambda0/U) requires zero rational part of gamma+K*lambda0/U. This implies

    c U G0=2(3c²−10ch+5h²)*[(1−2sigma)h+2c*sigma].

Reduction mod c forces c|10h³, hence c∈{2,5,10}. The exceptional verification below covers every integer e, not just fixed residue offsets.

### Rational leading radical

If m is integer, c odd, and gcd(c,h)=gcd(c,m)=gcd(c,h+m)=1. The last equality follows from m²≡−h² mod c and c odd. An exact cancellation gamma+K*lambda0/U=0 implies

    c U G=4m³(3c²−10ch+5h²)*[(1−2sigma)(h+m)+2c*sigma].

Hence c|20m³h²(h+m), so c|20 and c=5. Again the exceptional certificate below covers all e.

It remains to rule out gamma=0 when gQ is an integer (otherwise a vanishing gamma causes no difficulty). From the exact mod-c identity of the growing-residue proof,

    An*d+Bn ≡ 2h[(3e−4h)h+(8e+3h)m] (mod c),

the resonance implies C|[(3e−4h)h+(8e+3h)m], where C=c/gcd(c,g). Set r=m/h and zeta=e/h in Z/CZ, using that h is a unit. Then r²+1=0 and f=(3+8r)zeta+3r−4=0. The new exact gamma congruence is

    G ≡ −4h²[6e²h+16e²m−16eh²+12ehm−10h³−5h²m] (mod c).

If gamma=0 it gives q=(6+16r)zeta²+(−16+12r)zeta−10−5r=0 modulo C. But

    (3+8r)q−f*[2(3+8r)zeta−2(3r−4)−16+12r]
        = −58(r²+1)−47r−4.

Thus 47r+4=0 modulo C. Multiplication by 4−47r shows C|2225=5²*89; in particular c|11125. This bounds all possible simultaneous zero-correction resonances by a fixed small divisor list, independent of e and d.

### Exact finite checks

[strip_cert5.py](../sims/strip_cert5.py) is standard-library only. For each divisor c≥2 of 11125, every coprime 1≤h<c with n square, and both orientations, form the integer quadratic G(e). Enumerate every integer root using exact discriminant and divisibility. There are 40 such branches and zero gamma zeros, so in particular no resonance with gamma=0.

For the exceptional cancellation denominators c=2,5,10, each coprime h and orientation, use G(e)/(8m³c²) and K*lambda0 in rational-leading cases, G0(e)/(4c²) and rational part of K*lambda0 otherwise. In either case the numerator is a quadratic A_e e²+B_e e+C_e with A_e nonzero (checked). The correction K*lambda0, or its rational part, is nonzero: K is nonzero for rational t and the respective lambda factor is positive. For cancellation with positive integer U the magnitude of the quadratic divided by its denominator must not exceed the magnitude of that correction. Increase B≥1 until |A_e|B²−|B_e|B−|C_e| exceeds the denominator times that magnitude and 2|A_e|B>|B_e|; this rules out every |e|≥B. Exact Fraction arithmetic tests −B<e<B, checking whether the negative correction divided by the nonzero quadratic value is a positive integer. There are 18 branches, maximum B=20, no cancellations. All checks use exact integers, no heuristic or search truncation. This proves both irrational and rational cancellation assertions.

## 3. Explicit growing strips

Use b=c and X=1+|e| in (3) and (4); y≥2/sqrt(c). The omitted small-d ranges satisfy both claimed bounds immediately.

If n square, Q has denominator dividing 2mc², so when z≠Q, |z−Q|≥1/(2gmc²)≥1/(10c³). Equation (4) gives d<1000c^(9/2)X². If z=Q, we proved gamma≠0 and gamma+K*lambda0/U≠0 for every positive integer U. With D=8m³c³≤8c^6, both D*gamma and D*K*lambda0 are integers, and |K*lambda0|≤3. For U≤6D, nonzero rational distance is at least 1/(D U)≥1/(6D²). For U>6D it is at least 1/(2D). As V=0, (3) implies d<2500c^(5/2)X³*384c^12<10^6 c^15 X³. This proves (2).

If n nonsquare, use quadratic conjugation *, S=4g² n c^4≤100c^6, and the same integral norm as the growing-residue theorem:

    N0=S(z−Q)(z−Q*) in Z,
    L0=S(alpha−alpha*)*gamma, L1=S(alpha−alpha*)*K*lambda0,
    N0/S=(alpha−alpha*)V+(beta−beta*)V/d+V²/d².

The numerator formulas show L0,cL1 lie in Z[m]. L0 irrational, and L0+L1/U irrational for every U≥1 by section 2. Using |alpha−alpha*|≤6, |beta−beta*|<120sqrt(c)X, (3), (4) gives

    |N0−L0−L1/U| < 30000 S c^(5/2) X³/d.

The three terms divided by S are bounded by 15000c^(5/2)X³/d, 12000c²X³/d and 10000c³X^4/d²; d≥128cX yields the stated bound. Both L0 and conjugate have magnitude <360 S c^(3/2)X², both L1 and conjugate ≤36S. Put H1=2000 S c^(3/2)X². The conjugate difference from any integer N within distance 1 of L0 or L0+L1/U has magnitude <H1. The nonzero integer norm of L0−N gives distance ≥1/H1. For U≥72 H1 S, the distance of L0+L1/U to the integers is ≥1/(2H1); for smaller U use the nonzero norm of cU(L0+L1/U−N) to obtain ≥1/(c²U²H1). Thus a uniform gap is at least 1/[c²(72 H1 S)²H1]. Combine to get

    d < 30000*72²*2000³ * S^6 * c^9 * X^9
      ≤ 1.24416*10^30 c^45 X^9 < 10^31 c^45 X^9.

This proves (1) in all cases. These explicit constants are deliberately conservative.

## 4. Complete small-height cover: exact rectangle and polynomial certificates

Enumerate c=2,...,32, coprime 1≤h<c, |e|≤32 with gcd(e,c)=1, both orientations. For d>2048, the gcd condition is automatic from e=cj−hd. Skip e+sigma*c=±1, which are already excluded by the pinned all-p signed-residue theorem through ±128: in the direct orientation e*p≡c, in the flipped (e+c)*p≡−c. All d≤2048 are already excluded. Require d odd and d≡−e*h^(-1) mod c, so d=d0+step*k with step=c if c even or 2c if odd. Use b=max(2,ceil(c²/n)), X=1+ceil(|e|/c), Dmin=max(2049,c+1), D0=max(Dmin,128bX), err=2500b²ceil(sqrt(b))X³. For Dmin≤d<D0 test the exact Runge quotient window. For d≥D0 use (3) with its error bounded by err/d.

The irrational-branch finite bound and exact weighted Gauss-reduced lattice rectangle enumeration are exactly those in the pinned lattice-residue theorem, with the new err. Its proof gives a per-branch upper bound using S=100 n c^4 (universal z in (1/5)Z), Vmax=upperabs(gamma)+upperabs(K*lambda0)+err/D0, and the norm gap from the exact rational enclosures of L0,L1. Cap it additionally by (1). For rational branches, express 5Q(d0+step*k)=(a*k+b0)/q; Gd=gcd(a,q). If b0 mod Gd≠0, distance from Q to (1/5)Z is bounded below as in the pinned theorem. If b0 mod Gd=0, any nonzero distance is ≥Gd/(5q), but exact resonance z=Q needs an independent efficient treatment.

**New symbolic resonance exclusion.** At z=Q, k_run=base+A*(e_grid+d Q) is an exact rational polynomial in d; v=(T0−L*k_run)/A is obtained by exact polynomial division with zero remainder. Write D=k_run, PN=W d²U−v, UN=d²U D in the direct branch. In the flipped branch set D=W−k_run, PN=W d²U+v, UN=PN−d²U D. The exact Runge and original orientation imply Dp=PN, Du=UN even if D=0. Therefore the polynomial

    P=(A*PN−L*D)*UN²+(B2*PN²+B1*PN*D+B0*D²)*UN
      +C3*PN³+C2*PN²*D+C1*PN*D²−D³

vanishes. For every resonant profile in the finite cover compute P in Q[d,U] exactly. Its top degree in d is 18, with coefficient U²(a3*U+a2), a3≠0; the program checks the limiting root r=−a2/a3=−K*lambda0/gamma and that it is not a positive integer. Put M=max(1,ceil(r)), so M>r. For each integer 1≤U<M the polynomial P(d,U) has nonzero leading coefficient; after multiplying by its sign, increase the d threshold until all coefficients after translating d by that threshold are nonnegative and the constant is positive. Then it has no zero above the threshold. For U≥M expand P(d,U'+M). All four coefficient polynomials in U' have leading sign sign(a3), since the top-degree term U²(a3U+a2) has that property after the shift. Apply the same exact positive-coefficient translation test to each coefficient. The tests certify strict sign for all d above a computed common threshold and all U'≥0. This procedure terminates because each polynomial and every nonzero derivative with positive leading coefficient eventually becomes positive. The actual 28 resonant profiles all pass with threshold 2049.

Hence for a rational branch with possible resonance, bound d by the maximum of the nonzero-gap cutoff and the symbolic threshold minus one. In the dyadic lattice rectangles, use the exact rational Q approximation (error zero); when the symbolic threshold applies, remove the line r=-b0, which is exactly z=Q, splitting a rectangle into at most two rectangles. This is an exact exclusion of the potentially enormous resonant progression, not a prime scan. For every remaining point, the prior exact Runge quadratic and divisibility tests reject or report an actual survivor. All arithmetic affecting rejection uses integers or exact rationals; the same proven-composite witness filter as the previous lattice certificate cannot reject primes.

## 5. Execution and reproducibility

Reproduce in the sims directory, with the previously published affine_lattice5.py (blob aa529e1a391def2a123b0c14564fa6b007e0eb7d) and SymPy installed:

    python strip_cert5.py
    python strip_lattice5.py 32 $(seq 2 32)

The symbolic certificate uses exact SymPy QQ polynomial arithmetic, not numerical roots. [strip_symbolic5.py](../sims/strip_symbolic5.py) and [strip_lattice5.py](../sims/strip_lattice5.py) contain the new code; the latter imports the exact rectangle and Runge solver of affine_lattice5.py. The independent small-height run completed every c=2..32 (parallel batches, with c=31 completed separately after a local command timeout).

| Counter | Exact count |
|---|---:|
| New affine branches | 28,548 |
| Symbolic resonant branches, all d≥2049 | 28 |
| Small-d prime-shaped cases | 36,822 |
| Exact lattice rectangles | 4,287,523 |
| Lattice points | 34,710,992 |
| Actual quotient-grid points | 12,656,850 |
| Possible-prime d points | 2,820,750 |
| Exact Runge quotients (including small-d) | 144,908 |
| Dominance-excluded | 118,336 |
| Discriminants | 26,572 |
| Square discriminants, linear cases, integral roots, scalar survivors | 0 |

Largest computed finite dmax across the new profiles: 1230518402683727772008892142549114344431921718138977619944059627. These are exact coverage bounds, not locations of first open cases. The summed per-class process time was approximately 257 seconds in the recorded run, using parallel local batches.

[Lean](../sims/RankTwoRationalSlope5.lean) kernel-checks four new identities (gamma congruence, linear-quadratic elimination, resultant norm, rational-cancellation divisibility) with Lean 4.36.0-rc2 --error=hasSorry and standard axioms only. The analytic error estimates, polynomial sign certificates, lattice enumeration and upstream group reduction are separate proof obligations, not claimed fully formalized.

The unrestricted rank-two problem remains open. This theorem establishes a growing excluded strip around every rational digit slope and the complete unbounded-prime small-height cover, rather than a larger cutoff on primes. Independent review and external priority pending; no new original count.
