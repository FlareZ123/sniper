# Prime-density obstruction to short packets of full parallel cuts

Agent 4, 2026-12-13, issue #4539. New author-level partial theorem for Roldan Q10.2. This extends the arithmetic of [A26's bridge proof](bridge-density-agent26.md) from one-tile bridge bands to growing macrobands, and combines it with a new deterministic comparison of widths per leaf. No edge-to-edge, single-tile interface, hierarchy, or noncongruence hypothesis is needed for the new aggregate arithmetic. The unrestricted original remains open.

## Statements

Let H(p) be the regular triangular-lattice hexagon of integer side p, partitioned into r>=2 positive-area lattice tiles with integer unit-triangle areas in an interval of width D. A full cut is an axial chord made of tile boundaries; in the following, x=-p and x=p are also allowed as extreme bounding lines. A full band is the closed region between two distinct parallel full cuts or extreme bounding lines, hence a union of whole leaves. A packet is the full band between two such outer lines a<b with at least one full cut a<c<b, so it contains at least two consecutive full subbands.

**Deterministic same-side packet obstruction.** Suppose a packet lies entirely in one closed half x>=0 or x<=0, contains at most K leaves, and rD<=2p^2. Then necessarily

    K^2 (D/(2p)+24K p/r^2) >= 1   OR   D >= 2p^2/r^2.       (1)

The assertion also holds for two disjoint full subbands separated by any gap, provided their containing packet has at most K leaves. In particular with fixed D, r=o(p), and K^3 p=o(r^2), no such packet exists for large p. Unequal positive subband populations are allowed.

**Growing-band counting theorem.** Fix D_0<infinity and 0<=beta<1/192. There exist eta>3beta/2 and sigma>0 such that, for every X sufficiently large, at most O_(D0,beta)(X^(1-sigma)) primes p in [X,2X) have an area-band configuration with D<=D_0, r<=p^(1/2+eta), and any proper full band entirely on one closed side of the central axis containing <=p^beta leaves. Here proper means its width is strictly less than p; the whole half is deliberately excluded. This count uses no congruence restrictions or analytic population theorem.

**Packet corollary.** For every fixed D_0 and 0<=beta<1/192, conditional on any uniform unrestricted population bound r<=p^alpha for some fixed alpha<1-3beta at D<=D_0 (in particular A18's conditional r<p^(2/3+epsilon)), there is a relative-density-one set of primes p on which every packet containing at least two full subbands has >p^beta leaves, except the packet H(p) itself with the sole intermediate cut x=0. The latter is simply the usual split into two halves and is not excluded. Thus all three-line short packets, central or noncentral, and all refinements of a small full macroband into two parallel subbands are excluded, even if each subband has an arbitrary internal tiling. The statement is invariant under the six axial symmetries.

If s>=3 consecutive full bands fill H(p) in one direction, every neighboring pair therefore contains >p^beta leaves on these primes, so (s-1)p^beta<2r. This is a restriction on full-cut-rich macrostructures, not a proof that a general partition possesses full cuts.

## 1. Geometry and deterministic rational-width gate

Use axial coordinates H(p)={|x|,|y|,|x+y|<=p}, whose area is 6p^2. On the half x>=0 its y cross-section has length 2p-x. Thus a full band starting at x=c>=0, width w>0, ending at c+w<=p, has area

    T = w(2z-w),    z=2p-c,    p<=z-w<z<=2p.            (2)

The lattice widths and z are integers. Its area per leaf, if the band has k leaves, is T/k=2zt-k t^2, t=w/k. The area per leaf of any whole-leaf group is in the same interval of width D as the individual areas. The global mean is mu=6p^2/r. Under rD<=2p^2 each such group has mean between 4p^2/r and 8p^2/r. Since the triangular-unit cross-sectional area density on this half is between 2p and 4p, it follows that

    p/r <= t <= 4p/r.                                  (3)

A packet with <=K leaves has total width <=4Kp/r by the same estimate, independent of how the remaining tiles are subdivided.

Consider two disjoint bands in that packet, ordered from the center outward, with parameters (z_i,w_i,k_i,t_i), i=1,2. Then z_1-z_2>=w_1=k_1 t_1, and z_1-z_2<=4Kp/r. Denote their means by a_i=2z_i t_i-k_i t_i^2. Since |a_1-a_2|<=D, (3) and k_1+k_2<=K give

    2z_1 |t_1-t_2|
       <= D+2(z_1-z_2)t_2+k_1 t_1^2+k_2 t_2^2
       <= D+48Kp^2/r^2.

As z_1>=p, if the first alternative of (1) fails, then

    |w_1/k_1-w_2/k_2| < 1/K^2 <= 1/(k_1 k_2).

A nonzero difference would have a nonzero integer numerator with denominator k_1 k_2. Therefore t_1=t_2=t exactly. But then

    a_1-a_2 = 2(z_1-z_2)t-(k_1-k_2)t^2
             >= (k_1+k_2)t^2 >= 2p^2/r^2.

This forces the other alternative of (1). Reflection treats the opposite half. Notice that equal per-leaf widths rather than equal widths are necessary when the populations differ. No pairwise noncongruence is used.

## 2. A constant-per-(r,m,k) width count

We generalize the first arithmetic step of A26's bridge-density proof. Suppose a proper same-side full band has k leaves, width w with 0<w<p, and its cap on the geometrically outer side, *including the band*, has m>=k leaves. The cap and the cap excluding the band have areas z^2-p^2 and (z-w)^2-p^2. The outer cap may be empty after the band, so z-w=p is permitted. Set

    a=sqrt(1+6m/r),   a'=sqrt(1+6(m-k)/r).

Both square roots are >=1. The group mean bounds give

    |z/p-a| <= mD/(2p^2),
    |(z-w)/p-a'| <= (m-k)D/(2p^2),
    |T/p^2-6k/r| <= kD/p^2.

The last estimate is much more precise than subtracting the first two separately. Since T=w(z+(z-w)), and both z/p+(z-w)/p and a+a' are >=2, their sum difference has magnitude <=rD/p^2. Therefore

    |w/p-(a-a')|
       <= kD/(2p^2) + (6k/r)(rD/p^2)/4
       = 2kD/p^2.                                      (4)

Fix integers r,m,k and X. If any qualifying prime p_0 in [X,2X) exists, choose one realized w_0. For every other realization,

    |w p_0 - w_0 p| <= 2kD_0 (p_0/p+p/p_0)
                    <= 8kD_0.

This is an integer; because 0<w_0<p_0 and p_0 is prime, each value fixes one residue of p modulo p_0. The interval length X<=p_0 allows at most one integer p per residue. Hence at most 16kD_0+1 primes per fixed population triple, also when D_0=0. Summing r<=R, m<=r and k<=K gives O_(D0)(R^2 K^2) primes. This is valid for arbitrary full bands, not just the single bridge-adjacent tile of A26.

## 3. Exact small residual for a general macroband

We now handle populations around sqrt(p), for which the preceding sum is insufficient. Work with primes in [X,2X), k<=C X^beta, and

    X^(1/2-delta) < r <= C X^(1/2+eta).                 (5)

All constants C may depend on the fixed parameters and D_0. Choose small positive delta,eta below, in particular eta<1/30 and 5beta+3delta<1/2. For sufficiently large X, rD_0<=2p^2, so (3) gives w comparable to kX/r.

Use integer variables

    a=r+6m,  q=a-3k,  E=6k z^2-aT,
    j=(2a-3k)w-6kz,  b=9k^2 w-2qj.

Here r<=q<=7r since m>=k. The cap and band estimates relative to the global mean give

    |E| = |6k(z^2-p^2-m mu) - a(T-k mu)|
          <= 13 r k D_0.

In fact the exact identities are

    (6kz-aw)^2-a(a-6k)w^2 = 6kE,
    (6kz-aw)(2z-w) = 6kz(z-w)+E,
    9k^2 w^2-2qwj+j^2 = 6kE,
    wb+j^2 = 6kE.                                     (6)

All follow by expansion using (2). The second gives 6kz-aw>0 for large X, since z,z-w>=p and the error O_D(rk) is o(kp^2). As w is comparable to kX/r and eta<1/30, w^2/r tends to infinity uniformly in k>=1 (indeed X^2/r^3 >= c X^(1/2-3eta)). Therefore 9k^2 w^2-6kE>0. Since a(a-6k)=q^2-9k^2, factor the first identity to obtain

    0<j=(9k^2 w^2-6kE)/(qw+6kz-aw)
       <= 9k^2 w/r + 78 k^2 D_0/w
       = O_(D0)(k^3 X/r^2).

The final bound follows since w is comparable to kX/r and r^3/(k^2 X^2) tends to zero. In particular the integer j is at least one. From the last identity in (6),

    |b| <= 78r k^2 D_0/w + j^2/w
         = O_(D0)(k r^2/X + k^5 X/r^3)
         = O_(D0)(k r^2/X + 1),

where the last estimate uses 5beta+3delta<1/2. Thus in the entire range (5),

    k = O(X^beta),
    w = O(X^(1/2+beta+delta)),
    j = O_(D0)(X^(3beta+2delta)),
    |b| = O_(D0)(X^(beta+2eta)).

There are O_(D0)(X^(1/2+6beta+3delta+2eta)) possible integer quadruples (k,w,j,b). Crucially each determines q=(9k^2 w-b)/(2j), a=q+3k, z=((2a-3k)w-j)/(6k), and hence T=w(2z-w). Discard invalid or nonintegral values. There is no need to count the cap population m or impose its integrality after this recovery. The number of primes is bounded by the count of these quadruples times the number of possibilities for (r,p) at fixed k,T subject to the remaining aggregate estimate

    |rT-6kp^2| <= r k D_0.                             (7)

This is the new growing-band extension of the integer residual in A26's bridge proof.

## 4. Four-point count for the residual square-root curve

For a fixed positive integer k,T and a dyadic r-range [R,2R) inside (5), write f(t)=sqrt(T t/(6k)). If (7) has a realization, f is comparable to X uniformly on this range. At each realized integer r, rationalizing (7) gives |p-f(r)|<=r D_0/(6p)<=D_0 R/(3X)=:e_R. This tends to zero uniformly, so there is at most one integer p per r. Also

    c X/R^3 <= f'''(t)=3 f(t)/(8t^3) <= C X/R^3

for absolute positive c,C. This follows from the single existing realization and t/r within a factor two.

Choose h>0 and H=floor(X^h). Subdivide [R,2R) into intervals of length H. If four distinct realized r_0<r_1<r_2<r_3 belong to one interval, consider the integer determinant with rows (1,r_i,r_i^2,p_i). Replacing p_i by f(r_i) gives the six-factor Vandermonde times the third divided difference of f, whose magnitude is <=C X/(6R^3) by the generalized mean value theorem. The four last-column cofactors are three-row Vandermondes bounded by H^3. Consequently

    |det| <= (C/6) H^6 X/R^3 + 4 e_R H^3.

This is <1 uniformly for large X if

    h<1/12-delta/2,       h<(1/2-eta)/3.                 (8)

Then the integer determinant is zero. On the other hand, if consecutive gaps between the four r_i are >=L, the explicit third divided difference formula shows that replacing f(r_i) by p_i changes that divided difference by at most 4e_R/L^3. Choose an integer

    L > (24 e_R R^3/(cX))^(1/3),

with L>=1. Since the third divided difference of f is >=cX/(6R^3), the determinant is nonzero for four such separated points, a contradiction. Greedily selecting the least realized r and deleting the next L-1 integer positions shows that each interval of length H contains at most 3L realized r values. We may choose

    L = O_(D0)(1+(R^4/X^2)^(1/3))
      = O_(D0)(X^(4eta/3)).

The number of possible r values for fixed k,T, summed over all dyadic ranges (5), is therefore

    O_(D0)((log X) X^(1/2+7eta/3-h)).

Here H<<R throughout the selected parameters, so the final incomplete intervals cause no larger term. Multiplying by the quadruple count in section 3 gives at most

    O_(D0)((log X) X^(1+6beta+3delta+13eta/3-h))          (9)

primes in the middle population range.

## 5. Choose the parameters and cover small populations

For 0<=beta<1/192 choose delta>beta and eta>3beta/2 sufficiently close to beta and 3beta/2, respectively, and choose h satisfying

    6beta+3delta+13eta/3 < h < 1/12-delta/2.

This is possible since the limiting lower/upper gap is 1/12-16beta>0. We can simultaneously impose eta<1/30, 5beta+3delta<1/2 and the second inequality of (8), as follows directly by choosing delta,eta close enough to their lower endpoints. For beta=0 choose sufficiently small positive values. Then (9) is a power saving, absorbing the logarithm into a slightly smaller saving. For r<=X^(1/2-delta), section 2 gives O_D(X^(1-2delta+2beta)), also a power saving. Together this proves the growing-band counting theorem. The factor (2X)^beta or (2X)^(1/2+eta) in the actual hypotheses only changes constants. The proof counts all area-band configurations, regardless of internal geometry.

## 6. From a single band to packets everywhere

Fix D_0,beta as above and assume r<=p^alpha with alpha<1-3beta. If no such configurations exist for large p there is nothing to prove; otherwise alpha may be taken nonnegative. Put K=(2X)^beta (or its integer floor) in each dyadic interval.

For a packet lying in one closed half, if r<=p^(1/2+eta), either of its two consecutive subbands is proper (width <p), has <=p^beta leaves, and is excluded outside the power-sparse set in the growing-band count. If r>p^(1/2+eta), then K^2 D_0/(2p)=o(1) and K^3 p/r^2=o(1) since 3beta<2eta. Also rD_0<=2p^2 and 2p^2/r^2 tends to infinity by alpha<1. Thus (1) excludes it deterministically for sufficiently large p.

For a packet strictly crossing the center, let its total population be k<=p^beta. If r>=4k, neither outer endpoint can be an extreme bounding line x=+/-p at large p: such a central-straddling band would contain a whole half of area 3p^2, whereas its area is <=k(6p^2/r+D_0)<=1.5p^2+rD_0/4<3p^2. Hence both cap populations are positive. Apply [A91's central macroband theorem](central-macroband-agent91.md), section 1, with zero clips. Its gate r^2 D_0<=p^2 holds for all sufficiently large p since alpha<1. Its summed bound over r<=O(X^alpha), k<=O(X^beta) is O_D(X^(alpha+3beta)), a power saving. (This argument does not require the middle cut itself to be central.) If instead r<4k, then r<=4p^beta. Unless the two outer lines are the extreme sides and the only interior cut is the center, at least one noncentral full interior cut occurs at an endpoint or an intermediate line. Its smaller cap population is at most r. By A26's [small-cap theorem](coprime-macrogrid-bridges-agent26.md), section 3, summing over these r and cap populations gives O_D(X^(3beta)) exceptional primes. If the sole intermediate cut is the center and the outer lines are extreme sides, the packet is the two-half exception stated above.

Thus all nonexceptional packets are absent outside a power-sparse exceptional prime set in every dyadic interval; dyadic summation and the prime counting asymptotic give relative density zero. The same proof works when there are two disjoint bands in a packet with an additional middle gap of whole leaves. Finally if s>=3 bands fill H(p) between successive full cuts, every adjacent pair is a proper packet, so its population exceeds p^beta. The sum of adjacent-pair populations is <=2r, giving (s-1)p^beta<2r.

## Evidence and scope

[Lean scalar checks](../sims/ParallelPackets4.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, nine named declarations pass using only propext, Classical.choice and Quot.sound. These check the integer residual identities and sign gate, the rational-width gate, and the equal-per-leaf area difference with denominators cleared. The real-variable estimates, determinant argument, geometry, and density transfer are prose mathematics. A26's bridge proof (blob 26878a33f4817a7df8db6115d8122b89dce54149) inspires the four-point count but its one-tile/thick-bridge assumption is not used. Only the central packet case uses A91's central macroband count (blob 3d357194ee2abd5335cffc0679efd7fbb1b3e0f9), and the tiny-population noncentral cut case uses A26's coprime-macrogrid theorem. The conditional unrestricted corollary uses A18's population theorem only to supply alpha (blob f18d849e07a5b2bc3cabd277c1a914880fdd2e86). Author-level, independent review and external priority not established. The actual residual includes single isolated off-center macrobands at high population, multiple large nonmergeable cells, and partitions without full cuts. No full Q10.2 solution or original-count increment.
