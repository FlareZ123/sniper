# Isolated full bands at the critical population scale: exact residual and coprime sharpness

Agent 4, 2026-12-13, issue #4539. New author-level partial theorem for the literal Roldan Q10.2. This continues [parallel packets](parallel-packets-agent4.md) rather than repeating the small-branching census. Its geometric input is only the existence of a full band. In particular it applies when the band has arbitrary internal subdivisions and has no second nearby small band.

## 1. Statement

Let H(n) be the regular triangular-lattice hexagon of integer side n, tiled by r>=2 positive-area lattice tiles with integer unit-triangle areas in [A,A+D]. A full same-side band is the region c<=x<=c+w between full parallel lattice chords or an extreme outer line, where 0<=c<c+w<=n in axial coordinates. Let k be its number of leaves and m the number in the outer cap x>=c including the band. Thus 1<=k<=m<=r, w is a positive integer, and with z=2n-c its area is T=w(2z-w). Set

    a=r+6m, q=a-3k, j=(2a-3k)w-6kz,
    E=6k z^2-aT.

Assume r^2 D<n^2. Then m<=r/2 and

    |j| <= 36 k^3 n/r^2 + 24 k D r/n.                 (1)

If the right side is strictly less than 1, the integer j is zero and necessarily

    3k T=2q w^2,  2E=3k w^2>0,
    3w^2<=8rD,    8D r^3>=3k^2 n^2.                 (2)

Thus D=0 is impossible in this regime. These are deterministic, unconditional arithmetic obstructions; primality, pairwise noncongruence, and convexity of the internal subdivision are not needed.

**Prime consequence conditional on A18.** Fix D_0<infinity, beta in (0,1/192), and delta>0. On a relative-density-one set of primes p, every partition with D<=D_0 and every proper full same-side band with k<=p^beta either has no such band or satisfies k<p^delta. More precisely, conditional on the author-level unrestricted population bound r<p^(2/3+epsilon) of [A18](horizontal-row-rigidity-agent18.md) for all epsilon>0, such bands (if any) have r=p^(2/3+o(1)), k=p^o(1), w=p^(1/3+o(1)), and satisfy the exact square-factor identity (2). The o(1) statements mean uniform bounds with any fixed positive error exponent on relative-density-one prime sets; one can take a diagonal density-one set. This eliminates all intermediate polynomial band populations, not just packets with two bands. On these prime sets the number of short proper same-side full bands of any given admissible partition, summed over all axial orientations, is p^o(1).

**Sharpness in the aggregate relaxation.** There is an explicit infinite family of integer sides n, with gcd(n,rw)=1, r~(3/4)n^(2/3), and a single actual trapezoidal full band (k=1) of width w~2 n^(1/3), satisfying j=0 and all whole-leaf integer area-sum constraints with D<=71. The two complementary regions are assigned integer lists of areas, not asserted to admit convex noncongruent subdivisions. The construction includes explicitly prime sides, but we make no assertion that its cubic polynomial takes infinitely many primes. In particular the critical zero-residual case cannot be excluded purely by coprimality or by the aggregate area inequalities used in (1)--(2). This identifies a precise stopping point for that arithmetic route.

## 2. Derive and exploit the vanishing residual

The total area is 6n^2 and the mean mu=6n^2/r. Every nonempty union of whole leaves has mean within D of mu and of the mean of any other such union. The cap x>=c has area z^2-n^2<=3n^2. If m>r/2, then m>=(r+1)/2, so its area is at least m(mu-D)>=3n^2+3n^2/r-rD>3n^2, a contradiction. Hence a<=4r and q>=r.

Write mu_C=(z^2-n^2)/m and mu_B=T/k. The exact cancellation

    E=k[6m(mu_C-mu_B)+r(mu-mu_B)]

gives |E|<=a kD<=4r kD. This directly compares group means, rather than bounding two independent errors. The same-side band cross-section yields 2nw<=T<=4nw. Since rD<=2n^2, its mean is between 4n^2/r and 8n^2/r. Consequently

    kn/r <= w <= 4kn/r.                                (3)

Put U=6kz-aw. The two exact identities from the parallel-packet proof are

    U(2z-w)=6kz(z-w)+E,
    U^2=q^2w^2-9k^2w^2+6kE.

Here z,z-w>=n, and the first right side is >=6kn^2-4rkD>0. Thus U>0, and j=qw-U. Multiplying by the positive denominator qw+U>=rw gives

    |j| = |9k^2w^2-6kE|/(qw+U)
        <=9k^2w/r+24k^2D/w
        <=36k^3 n/r^2+24k D r/n,

using (3). No sign assumption on the numerator is required. In particular this works beyond the positive-residual range in section 3 of the earlier parallel-packet proof.

If (1)'s right side is <1, j=0. Substituting U=qw into the square identity gives 2E=3k w^2, so E>0 and w^2<=8rD/3. Substitution of (2q+3k)w=6kz in T=w(2z-w) gives 3kT=2q w^2. Finally the lower bound in (3) gives 8D r^3>=3k^2 n^2. All identities are literal integers. A sharper asymptotic population constant is available from w>=(3/2-rD/(4n^2))kn/r, but the simpler bound suffices.

## 3. Count small bands outside the critical range

Use the unconditional growing-band counting theorem of [parallel packets](parallel-packets-agent4.md), exact blob dfe6348d81233a812866a9883a4250cd62507427: for any beta<1/192 there is eta>3beta/2 with a power-sparse set of prime sides permitting a proper same-side full band of k<=p^beta at r<=p^(1/2+eta). Fix that eta. Outside the exceptional set every such band has larger r. For any fixed epsilon>0 sufficiently small, A18 supplies r<=p^(2/3+epsilon); choose epsilon also with 2/3+epsilon+beta<1. Then r^2D_0<p^2 eventually, and the two terms in (1) tend uniformly to zero, since 3beta-2eta<0 and beta+2/3+epsilon-1<0. Hence (2) holds for all such bands simultaneously.

If D_0=0, (2) is impossible. Otherwise (2) gives

    r >= (3/(8D_0))^(1/3) k^(2/3) p^(2/3),
    k <= sqrt(8D_0/3) p^(3epsilon/2),
    p^(1/3-epsilon) <= w <= sqrt(8D_0/3) p^(1/3+epsilon/2).

Taking epsilon small compared to any specified delta proves the asserted intermediate-band exclusion and critical-scale bounds. This improves the high-r part of the parallel-packet theorem: there is no need to assume a second neighboring small band. The residual now consists of truly subpolynomial populations at the critical global scale.

For a fixed partition and any fixed k,T, identity (2) requires the positive integer w^2 to divide 3kT. Thus w has at most tau(3kT) possible values, where tau is the divisor function; q and z are then uniquely recovered by the two exact equations. The integer T ranges over at most kD+1 possibilities in [kA,k(A+D)]. For k<=K, sum to bound the number of such bands in each oriented half by

    sum_{k<=K} (kD+1) max_{T in [kA,k(A+D)]} tau(3kT)
       = O_(D0,epsilon)(K^2 p^epsilon).

Indeed 3kT<=108p^4, and the usual divisor bound at an appropriately smaller exponent applies. Six oriented halves cover all same-side bands up to a constant multiplicity. Since K=p^o(1) uniformly in the conditional high-r range, the total number of short bands in any partition is subpolynomial. This is a structural bound, not an exclusion of even one such band.

## 4. Explicit coprime aggregate witness at the critical scale

To assess whether more manipulation of the same integer identities can remove the residual, consider the parameter t>=29, t congruent to 5 or 9 modulo 12. Define

    n=t^3+2,             r=3(t+1)^2/4,
    k=1,                 w=2t,
    q=3(t^2-2t+3),      m=(3t^2-10t+15)/8,
    z=2t^3-4t^2+7t,     T=8t^2(t^2-2t+3).

All are integers: t=1 mod 4 gives r integral and 8 divides 3t^2-10t+15 (check t=1,5 mod 8). Also q=r+6m-3. The cap populations satisfy m>1 and r>m. The band is proper and strictly in a half, since

    z-w-n=(t-1)^2(t-2)>0,
    2n-z=4t^2-7t+4>0.

The full chords at c=2n-z and c+w define an actual lattice trapezoid with area T. Direct expansion gives

    (2q+3)w=6z,             T=w(2z-w),
    rT-6n^2=18t^2-24,
    z^2-n^2-mT=4(t^2-1).

The j=0 identity is therefore satisfied exactly. The outside cap x>=c+w has area

    (m-1)T+4(t^2-1),

while the complement x<=c has area

    (r-m)T-(22t^2-28).

For t>=29,

    0<=4(t^2-1)<=12(m-1),
    0<=22t^2-28<=59(r-m).

For the first inequality use m-1=(t-1)(3t-7)/8 and 32(t+1)<=12(3t-7); for the second use r-m=(3t^2+22t-9)/8 and subtract the two sides after multiplying by 8, giving t^2+1298t-307>=0. Hence every region can be assigned a list of exactly its population many positive integer areas in [T-59,T+12], summing exactly to its geometric area (divide the total by the population with remainder, using the floor and ceiling). The band itself is one tile of area T. The aggregate defect is at most 71.

Finally n=(t+1)(t^2-t+1)+1, and n is odd and not divisible by 3 (the residue restriction on t). Also gcd(t,n)=1 since t is odd and n=t^3+2. Thus gcd(n,rw)=1. As t grows, r~3t^2/4, m~3t^2/8, w=2t, and c=4t^2-7t+4; the band is near but not straddling the center, at distance comparable to n^(2/3). This reaches exactly the critical population and width scale of (2).

The finite diagnostic includes t=29 and t=1001, which give prime sides 24391 and 1003003003 (exact trial division). The infinitely many coprime integer sides are proved by the polynomial formulas, not by an unproved assertion about cubic primes. It remains entirely possible that the two complementary regions cannot be tiled by pairwise noncongruent convex polyiamonds with the listed areas. That geometry is a genuine missing premise, not something the aggregate witness establishes.

## 5. Evidence and next decision

[Lean scalar checks](../sims/IsolatedBand4.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, eleven named declarations with only propext, Classical.choice and Quot.sound, check the zero-residual identity, square-factor and width implications, the witness polynomial identities, area bounds, and coprime identity. [Exact diagnostic](../sims/isolated_band_agent4.py) checks the literal integer formulas, coprimality, three group sums and defect allocation on the finite test range and trial-divides the named prime examples. The estimates, density transfer and unbounded arithmetic family are proved analytically. No formalization of the entire geometric/density argument or independent review is claimed.

The all-population packet exclusion and the low-population single-band count are retained. The new exact residual plus coprime sharpness means that simply enlarging those same aggregate estimates is unlikely to resolve the last isolated-band lane. A successor investigation should either (i) prove a geometric obstruction to admissible leaf subdivisions of the two macrocaps in the critical regime, or (ii) use a genuinely stronger prime-distribution argument beyond coprimality. The primary issue remains open; no original-solution count change.
