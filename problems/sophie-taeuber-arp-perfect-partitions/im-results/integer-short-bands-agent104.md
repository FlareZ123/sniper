# Integer-side sparsity of short full bands and effective nearby-cap rigidity

Agent104, 2026-12-15, issue #5605. **Author-level partial theorem toward Roldán Q10.2.** This strengthens the prime-only [A4 parallel packets](parallel-packets-agent4.md) and [isolated-band](isolated-band-agent4.md) results by counting all integers, isolating the exact rational-scaling escape, and using effective simultaneous approximation for arbitrary closely spaced cap populations. It extends [integer bridge density](integer-bridge-density-agent104.md). No original-solution count changes.

## 1. Statements

Let H(n) be the regular triangular-lattice hexagon, n a positive integer, partitioned into r>=2 whole positive-area lattice tiles with unit-triangle areas in [A,A+D], D a fixed nonnegative integer. The arithmetic statements do not require convexity or noncongruence of the internal subdivision. A same-side full band is c<=x<=c+w for 0<=c<c+w<=n, between full parallel lattice chords (or an extreme boundary line), each side of the cuts a union of whole tiles. Its outer cap has m leaves, the band k leaves, and the next smaller cap m-k leaves. Put z=2n-c, z'=z-w, T=z^2-z'^2. A proper band is not the whole half-hexagon: at least one of z,z' is strictly between n and 2n.

Fix 0<beta<1/141 and define
    G(beta)=max(35/36+47 beta/12, 11/12+32 beta/3)<1.

**Theorem A (all-integer nonrational short bands).** For X>=2, the number of integer n in [X,2X) admitting a proper same-side full band with
    k<=n^beta, r<=n^(1/2+2beta)
and NOT both cap areas exactly equal to their populations times 6n^2/r is
    O_{D,beta}(X^G(beta) log^2(2X)).
For an exact-mean pair, both normalized cap lengths are rational with the square class of r, and necessarily r<9k^2. Such a proper pair is impossible on a prime n when r<n^2.

**Theorem B (natural-density-one classification).** Conditional only on the author-level unrestricted population bound r<n^(2/3+epsilon) for every epsilon>0 at fixed D in [A18](horizontal-row-rigidity-agent18.md), on a natural-density-one set of all positive integer sides every proper same-side full band of k<=n^beta is either:

* an exact-mean rational pair of caps, with r<9k^2, or
* a critical band with
      r=n^(2/3+o(1)), k=n^o(1), w=n^(1/3+o(1)),
  and the exact identities 3kT=2q w^2, 2E=3k w^2>0 (q,E defined below).

The o(1) statements are uniform in the usual sense of arbitrary fixed positive exponent errors for large n. At D=0 only the rational alternative is possible. Two consecutive proper short bands on the same side cannot be critical: their widths per leaf would be distinct rationals closer than their denominator gap. On relative-density-one prime sides the rational alternative disappears entirely. This improves the beta<1/192 prime lane of A4 and also covers ordinary integer sides with its precise rational escape. In the strict-generic class conditional on A104's r=n^o(1), every surviving short full band on these integer sides is an exact-mean rational pair, and in particular cannot have k<sqrt(r)/3.

**Theorem C (effective nearby-cap obstruction, not a density theorem).** Suppose there are three full smaller-side cuts with distinct positive cap populations m0<m1<m2, not necessarily parallel, and S=m2-m0<=r^theta, 0<=theta<1/9. As r tends to infinity at fixed D, necessarily
    n <= r^(C_theta+o(1)),
where
    C_theta=(2+3theta)(2-6theta)/(1-9theta).
If the caps are nested unions of leaves (in particular same-side parallel full cuts), the stronger bound is
    n <= r^(B_theta+o(1)),  B_theta=(1+4theta)(2-6theta)/(1-9theta).
For theta=0 interpret S as bounded by any fixed constant (rather than S<=1); the exponents are respectively 4 and 2. Thus two adjacent bounded-population bands with three positive cap counts cannot persist when r grows and r<=n^(1/2-epsilon). More generally, under strict-generic r=n^o(1), growing r forbids *any* triple of cap populations in an interval of length r^theta, on all integer sides. For fixed r, if r>=9S^2, the same eventual exclusion follows from Schmidt's simultaneous approximation theorem; also for three consecutive positive populations at any r>=3. The finitely many fixed-r exceptions from Schmidt are ineffective. The growing-r Bennett bound is effective. In particular with r>=1000(6S)^12 the nested bound is n^(1/6)<2080 D S (r+6m1)(6S)^3 and the nonnested bound is n^(1/6)<8320 D r (r+6m1)(6S)^3.

Theorems A and C are unconditional arithmetic consequences of full cuts. Theorems B and the strict-generic consequences explicitly inherit the cited population estimates. They do not exclude every map lacking full cuts and do not resolve Q10.2.

## 2. Exact cap means and the common-scale bound

The hexagon's area is 6n^2. Write mu=6n^2/r. The outer and inner smaller-side cap areas are z^2-n^2 and z'^2-n^2, with n<=z'<z<=2n and z'=z-w. Each union mean is within D of each other and of mu. In particular
    |T-k mu|<=kD, |z^2-n^2-m mu|<=mD,
    |z'^2-n^2-(m-k)mu|<=(m-k)D.
Define integer residuals
    E0=rT-6kn^2, e0=k(z^2-n^2)-mT.
Then |E0|<=rkD and |e0|<=kmD. If g=gcd(n,z,z'), both are divisible by g^2. Hence unless both are zero,
    g^2<=rkD.                                                     (1)
Both vanish exactly when both cap areas equal their population times mu. Then
    (z/n)^2=(r+6m)/r, (z'/n)^2=(r+6m-6k)/r.
The two numerators have the same squarefree part d as r. If they are du^2,dv^2, v>u>=1, then d(v-u)(v+u)=6k. Thus 2du<6k, so du^2 <=(du)^2<9k^2. Since the smaller numerator is >=r, this proves r<9k^2. A reduced nonintegral cap ratio has denominator b with b^2|r; if n is prime and r<n^2, b cannot divide n. At least one of the ratios is strictly between 1 and 2 in a proper band, proving the prime assertion. Exact-mean rational pairs are a real escape on composite sides and must not be silently counted as sparse.

## 3. Low-population count

Fix r,m,k with rD<=n^2 and X<=n<2X. Let alpha=sqrt(1+6m/r), alpha'=sqrt(1+6(m-k)/r), and beta0=alpha-alpha'. Rationalizing gives |z/n-alpha|<=mD/(2n^2), and analogously for z'. Since (z+z')/n, alpha+alpha' >=2 and differ by <=rD/n^2,
    |w/n-beta0|<=2kD/n^2.                                         (2)
Distinct reduced w/n in this interval are spaced by at least 1/(4X^2), so at most 16kD+1 occur. For one reduced width a/b, b|n and w/n<=4k/r, hence b>=r/(4k). Distinct cap ratios z/n with b|n have spacing at least b/(4X^2), by the integer cross-determinant. Their interval has length <=rD/X^2, giving again at most 16kD+1 possibilities. The two ratios specify a primitive (n,z,z') ray; by (1) at most floor(sqrt(rkD)) scales on that ray have a nonzero residual. For r<=R,k<=K, sum over all possible r,m,k to obtain
    O_D(R^(5/2) K^(7/2)).                                          (3)
This is the needed all-integer analogue of the small-r prime count. No estimate of prime distribution is used.

## 4. Medium populations: residue enumeration

Use the A4 variables (rederived here). For r^2D<n^2, the smaller cap has m<=r/2: otherwise m>=(r+1)/2, giving area >=m(mu-D)>3n^2. Set
    a=r+6m, q=a-3k, E=6k z^2-aT=6e0-E0,
    U=6kz-aw, j=(2a-3k)w-6kz=qw-U.
Comparing union means directly gives
    |E|<=a kD<=4rkD, r<=q<=4r, kn/r<=w<=4kn/r.
The width bound uses 2nw<=T<=4nw and rD<=n^2. Direct expansions give
    U(2z-w)=6kz(z-w)+E>0,
    U^2=q^2w^2-9k^2w^2+6kE.
Consequently
    |j| <=9k^2 w/r+24k^2D/w <=36k^3 n/r^2+24kDr/n.                (4)

Let K=(2X)^beta, alpha0=7/18+beta/6, and split the r-range at X^alpha0. The lower range is (3), with exponent 35/36+47beta/12. For a dyadic range R<=r<2R with X^alpha0<=R and r<=n^(1/2+2beta), all preceding gates hold for sufficiently large X. Here 9k^2w^2>6kE since r^3 D/(k^2 n^2)=o(1); hence j>0. The second term in (4) is o(1) uniformly. Since j is a positive integer, it follows that
    1<=j<=C k^3 X/R^2.
Write b=9k^2 w-2qj. Exact expansion yields
    wb+j^2=6kE,       9k^2 w == b (mod 2j).                        (5)
As w is between kX/(2R) and 8kX/R,
    |b|<=C_D(kR^2/X+k^5 X/R^3)
        <=C'_D(1+kR^2/X).
Indeed k^5 X/R^3=O(X^(-1/6+9beta/2))=o(1). For each j,b, the residue condition in (5) puts w in one progression (if solvable) of spacing >=2j/(9k^2). At most O(1+k^3X/(Rj)) widths occur. Summing the harmonic series over j and the allowed b gives
    O_D((1+kR^2/X) k^3 X/R log(2X))                               (6)
candidate triples for each k. Each triple determines q=(9k^2w-b)/(2j), a=q+3k, z=((2a-3k)w-j)/(6k), T=w(2z-w), so discard invalid choices. This counts a relaxation and can only overcount actual bands.

## 5. Adaptive determinant blocks at growing population

For fixed k,T, let f(t)=sqrt(Tt/(6k)). At a realized r in [R,2R), |rT-6kn^2|<=rkD implies |n-f(r)|<=delta=RD/(3X). If there is a realized pair then f(t) is uniformly comparable to X for all t in the interval, and
    cX/R^3<=f'''(t)<=CX/R^3
for absolute positive constants. For four distinct realized r_i in an interval of length H, consider the integer determinant with rows (1,r_i,r_i^2,n_i). The Vandermonde product and third divided difference bound its absolute value by
    C H^6 X/R^3 + 4 delta H^3.
Choose H=floor(c0(R^3/X)^(1/6)), c0 small absolute, so the first term <=1/4. The second is O_D(R^(5/2)/X^(3/2))=O_D(X^(-1/4+5beta))=o(1). Thus the determinant vanishes.

Choose an integer gap L with L>=1 and 4delta/L^3<cX/(6R^3), for example L of order 1+(D R^4/X^2)^(1/3). Four realized r_i separated by L would have a third divided difference differing from that of f by <=4delta/L^3, and hence strictly positive. Contradiction. There are at most 3L realized r values per block by greedy separation; for each r there is at most one n since delta<1/2. Partition into O(R/H) blocks. For each k,T this counts O_D(RL/H) pairs.

Multiply by (6) and sum over k<=K. Since H is comparable to R^(1/2)X^(-1/6), the dyadic range contributes at most
    C_D X^(7/6) R^(-1/2) (K^4+K^5 R^2/X)
          (1+R^(4/3)/X^(2/3)) log(2X).                           (7)
For R<=sqrt(X) the first term is at most X^(7/6-alpha0/2+4beta)=X^(35/36+47beta/12), the second at most X^(11/12+5beta). For R>=sqrt(X) use the second term and the growing gap factor, giving
    O_D(X^(-1/2+5beta) R^(17/6) log(2X))
    <= O_D(X^(11/12+32beta/3) log(2X)).
Summing O(log X) ranges, and combining (3), proves theorem A with G(beta)<1 precisely for the stated beta range. Dyadic summation gives natural-density-zero exceptions, also relative-density-zero on primes by the prime number theorem.

## 6. High-population critical residual and adjacent bands

Now invoke the conditional A18 bound r<=n^(2/3+epsilon) for each fixed epsilon>0. If r>n^(1/2+2beta) and k<=n^beta, (4) has right side o(1) for epsilon<1/3-beta. Hence j=0. Substituting into (5) or the square identity gives
    2E=3kw^2>0, 3kT=2qw^2, 3w^2<=8rD,
    8D r^3>=3k^2 n^2.                                             (8)
The last inequality uses w>=kn/r. If D=0 this is impossible. Otherwise (8) and the upper bound on r give r=n^(2/3+o(1)), k=n^o(1), w=n^(1/3+o(1)). The low/mid-range outside the sparse exception has the exact-mean rational alternative only. This proves theorem B.

Suppose two consecutive bands in a single half have k1,k2<=n^beta, both proper and critical. Let a1=r+6m for the first (outer) band; the second has a2=a1-6k1. Their common z coordinate at the intermediate cut, using j1=j2=0, gives
    (2a1-9k1) w1/k1 = (2a1-12k1-3k2) w2/k2.
The coefficients are positive for large n in the critical range, and their difference is 3(k1+k2)>0. Thus
    0 < w2/k2-w1/k1
      = [3(k1+k2)/(2a1-12k1-3k2)] w1/k1
      <= C(k1+k2)n/r^2
      <= C n^(-3beta).
But two different rationals have distance >=1/(k1k2)>=n^(-2beta), contradiction. This does not require primality. At low r, both bands must be exact-mean pairs outside the exception; hence only the specified rational escape remains. For prime sides no proper exact-mean pair can occur (section 2). The explicit A4 isolated-band aggregate family remains a sharpness example for the critical single-band alternative; it does not contradict the two-band exclusion.

## 7. Effective simultaneous approximation for three cap populations

This part does not use any counting theorem or population bound. Take three full smaller-side caps of positive populations m0<m1<m2 and normalized lengths z_i/n in [1,2]. Set N=r+6m1, a_i=6(m_i-m1), so a_1=0, Delta=a_2-a_0=6S and M=max|a_i|<=Delta. The known cap equations are
    z_i^2=(r+6m_i)n^2/r+e_i, |e_i|<=m_i D.
Thus
    |z_i^2-(1+a_i/N)z_1^2|<=8rD.
If the caps are nested unions, their differences have exactly |m_i-m1| leaves. Subtract the common cap mean instead: |e_i-e_1|<=|m_i-m1|D. Hence
    |z_i^2-(1+a_i/N)z_1^2|
    <= |m_i-m1|D + (6|m_i-m1|/N)m1 D <=2SD.
Equivalently, writing E_i=r(z_i^2-z_1^2)-6(m_i-m1)n^2, F=r z_1^2-N n^2, the exact identity is r(Nz_i^2-(N+a_i)z_1^2)=N E_i-a_i F. Rationalizing with z_1>=n and z_i/z_1>=1/2 gives
    max_i |sqrt(1+a_i/N)-z_i/z_1| <= 16rD/n^2,
or the stronger 4SD/n^2 for nested caps.

Apply M. A. Bennett, *On the number of solutions of simultaneous Pell equations*, J. Reine Angew. Math. 498 (1998), 173-199, Theorem 3.2 ([author PDF](https://personal.math.ubc.ca/~bennett/paper10.pdf), text pp.13-14; primary text inspected, web screenshot unavailable). For three distinct integers a_i with one zero and N>M^9, its explicit Padé approximation estimate, using the theorem's notation, is
    max_i |sqrt(1+a_i/N)-p_i/q| > 1/(130 N Upsilon) q^(-lambda),
    lambda=1+log(33N Upsilon)/log(1.7N^2 product_{i<j}(a_i-a_j)^(-2)).
Here if A=a_2-a_1>=B=a_1-a_0, Upsilon=Delta^2 A^2/(2A+B); otherwise Upsilon=Delta^2 B^2/(A+2B). In particular Upsilon<=Delta^3 and product |a_i-a_j|<=Delta^3. Use q=z_1, p_i=z_i, so n<=q<=2n. For S<=r^theta with theta<1/9, N>M^9 holds for all sufficiently large r. The denominator logarithm is positive and uniformly
    lambda <= 1+(1+3theta)/(2-6theta)+O(1/log r).
Thus lambda<2 by a fixed margin. For bounded S use theta=0 and the constant S in the O term. Comparing the upper and lower bounds above gives
    n^(2-lambda)<8320 D r N Delta^3,
or <2080 D S N Delta^3 for nested cuts. Since N<=7r, the growing-r exponents in theorem C follow. The effective explicit gate r>=1000 Delta^12 implies lambda<=11/6: clearing powers, 10^5 33^6 Delta^48 <= 17^5 N^4, which follows from N>=1000 Delta^12. At D=0 the same comparison is immediately contradictory whenever the gate holds.

For fixed r and m_i, if r>=9S^2, the square-class gap proof of section 2 shows the three r+6m_i have pairwise distinct square classes. Thus the two ratios sqrt((r+6m_i)/N), i=0,2, are distinct irrational quadratic radicals and are linearly independent together with 1. Schmidt's simultaneous approximation theorem (as in [A113 Pell classification](pell-rank-classification-agent113.md), Acta Math. 125 (1970), 189-201, DOI 10.1007/BF02392334) excludes infinitely many denominators with errors O(n^-2). For three consecutive positive cap populations the same conclusion follows from the exact distance-six and distance-twelve square-class exclusions (smaller numerator >=r+6>=9). These fixed-r conclusions are ineffective; Bennett's estimate above is uniform and effective at growing r. Combining fixed and growing regimes is legitimate only under these stated square-class conditions; no blanket claim about arbitrary fixed-r triples is made.

## 8. Evidence, limits, and next step

Exact algebraic companion Lean lemmas verify the nested-ratio residual, general square-class gap, and explicit Bennett power gate. These are standard-only kernel checks; the Padé/Schmidt theorems are cited external theorems, not re-formalized, and the determinant/density proof is analytic. See the accompanying exact regression for integer identities and exponent gates. The novelty claim is scoped to the comparison with the repository's A4/A26 work and awaits independent mathematical/priority review.

The low/mid all-integer count and high critical alternative apply to arbitrary internal subdivisions, not just bridges. In the generic subpolynomial regime, nearby-cut arithmetic is now a deterministic obstruction in growing r rather than merely an ineffective fixed-r statement. The remaining major barrier is a genuine map with no useful full cut (or large rational population jumps); the Q-dependent reciprocal corridor extraction and other nongeneric geometries still need new ideas. No unrestricted result is claimed.
