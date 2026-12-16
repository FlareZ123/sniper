# Full root measure and maximal modulus of prism independence polynomials

**Agent 13, 2026-12-01.** Companion to [exact real-root count and limiting locus](prism-root-geometry-agent13.md); independent mathematical and priority review pending. No new original-problem count.

For n>=3 let P_n=I(GP(n,1),x), degree d_n=n-(n mod 2), and M_n=max{|x|:P_n(x)=0}.

## Theorems

1. The normalized empirical measure of all d_n zeros, counted with multiplicity, converges weakly on the complex plane. The limiting probability has mass 1/2 on the real segment [-1,-3+2sqrt(2)] and mass 1/4 on each nonreal arc. Its real part is half the probability measure described in the companion theorem. The two arc measures together are the pushforward of dphi/(2pi) on pi/2<phi<3pi/2, phi!=pi, by

       x(z)=(1-z)/(z(z+1)), z=exp(i phi).

   This statement describes the mass on each arc even though the arcs extend to infinity.

2. There are absolute constants C,K and N such that for n>=N,

       |M_n-cot(pi/(2n))| <= K n (C/n)^n     (even n),
       |M_n-cot(pi/n)|    <= K n (C/n)^n     (odd n).

   In particular M_n/n tends to 2/pi along even n and 1/pi along odd n.

## Proof

Use the transfer eigenvalues -x, lambda_+, lambda_- with sum of the quadratic pair 1+x and product -x. For x nonzero, put z=lambda_+/(-x). Solving its quadratic relation gives x=x(z) above. The other normalized eigenvalue is r(z)=(z+1)/(z-1). Thus away from z=0,+/-1,

    P_n(x(z))/(-x(z))^n = 1+z^n+r(z)^n.

The map r is an involution, and for a fixed finite nonzero x its two normalized eigenvalues are exactly the two solutions of x z(z+1)=1-z. In particular x(z)=x(w) implies w=z or w=r(z).

### Full measure

Fix a compact union of closed subarcs of the open dominant-tie arcs on the unit z-circle, avoiding z=-1 and z=+/-i. On a sufficiently small neighborhood, |r(z)|<=q<1. For each n-th root zeta of -1 on those subarcs, the disk |z-zeta|<1/(2n) is disjoint from the other such disks for large n. On its boundary write z=zeta(1+v/n) with |v|=1/2. Uniformly in zeta, |1+z^n|=|1-(1+v/n)^n| is bounded below by a positive constant, since its limit |1-exp(v)| is nonzero on that circle. Hence Rouche gives exactly one zero in each disk, counted with multiplicity.

The images of these zeros are distinct: if two were mapped to the same x, they would be related by r, but every selected z is within 1/(2n) of the unit circle whereas its r-image has modulus at most q. They are nonreal for all sufficiently large n, since the compact x-subarcs stay away from the real axis. The images lie uniformly within o(1) of x(zeta); the map is uniformly continuous on the compact neighborhood. Since zeta form an equally spaced phase grid, their normalized contributions for any bounded continuous test function converge to the integral of the function of x(exp(i phi)) against dphi/(2pi) on the selected subarcs (endpoints do not affect the limit).

The exact real count is 2 floor((n+2)/4); dividing by d_n gives 1/2. Their normalized empirical distribution converges to the real measure in the earlier manuscript. Taking subarcs exhausting the two open intervals pi/2<phi<pi and pi<phi<3pi/2 makes the counted arc mass approach 1/2. Consequently the remaining uncounted fraction can be made arbitrarily small. For a bounded continuous test function its remaining contribution is bounded by the supremum norm times that fraction; the omitted arc integral satisfies the analogous bound. This proves weak convergence without an assumption of compact support or tightness. The two arc masses are each 1/4.

### Extreme roots

We use a simple uniform root-localization fact: if |1+z^n|<=epsilon<1/2, then some n-th root zeta of -1 satisfies |z-zeta|<=K_0 epsilon/n for an absolute K_0. Indeed -z^n lies within epsilon of 1, so it admits a logarithm L with |L|<=2epsilon. Then z exp(-L/n) is an n-th root of -1, and |z|=(|z^n|)^(1/n) is bounded by 2. The elementary bound on exp gives the claim.

For even n choose the unit root zeta of zeta^n=-1 nearest -1 in the upper half-plane, with phase pi-pi/n. For odd n choose the nearest distinct such root, with phase pi-2pi/n. In either case |zeta+1| is of order 1/n. On the disk of radius 1/n^2 around zeta, |r(z)|<=C_0/n, and on its boundary |1+z^n|>=c/n for an absolute c>0 and all large n. The latter follows by writing z=zeta(1+v/n^2), |v|=1, and expanding (1+v/n^2)^n=1+v/n+O(1/n^2) uniformly. Rouche gives one zero z_* of the normalized trace within that disk. It is not z=-1,0,1. The localization fact at z_* shows |z_*-zeta|<=K_0(C_0/n)^n/n, because the disk radius 1/n^2 is much smaller than the spacing between unit roots. The derivative of x(z) on this disk is O(n^2), so |x(z_*)-x(zeta)|<=K_1 n(C_0/n)^n.

On the unit circle |x(exp(i phi))|=|tan(phi/2)|. The selected phases thus give magnitudes cot(pi/(2n)) and cot(pi/n), proving lower bounds within the stated exponential error.

For the upper bounds it suffices to consider roots with |x|>=n/(2pi), because the lower bounds just proved exceed that threshold for large n. From x z(z+1)=1-z, as |x| tends to infinity one normalized eigenvalue z is near -1 and the other near 0. More explicitly, divide by x: the roots of z^2+(1+1/x)z-1/x=0 converge to -1 and 0, and the branch near -1 is analytic in 1/x by the implicit function theorem. Hence |z+1|=O(1/|x|)=O(1/n) and |r(z)|<=C_2/n, uniformly. The localization fact gives an n-th root of -1 with |z-zeta|<=K_0(C_2/n)^n/n.

For odd n, zeta=-1 is impossible for a finite nonzero x. Indeed on the disk of radius 1/n^2 about -1, exactly the same boundary estimate and Rouche argument apply; r is analytic there and the unique zero of 1+z^n+r(z)^n is exactly z=-1 (for odd n). A z exponentially close to -1 must therefore equal -1, which cannot solve x z(z+1)=1-z for finite x. Thus in both parities zeta is distinct from -1. Its distance to -1 is at least 2sin(pi/(2n)) for even n or 2sin(pi/n) for odd n. On the short segment from zeta to z the derivative of x is O(n^2); applying the localization estimate yields |x(z)-x(zeta)|<=K_2 n(C_2/n)^n. The maximum possible |x(zeta)| over unit roots distinct from -1 is exactly the cotangent at the stated nearest phase. Combining upper and lower bounds proves the theorem with enlarged absolute constants.

The proof is analytic; numerical experiments are not needed. External comparison: Pandey arXiv:2601.03293v1 reports qualitative prism root shapes, but this precise measure and parity-dependent extremal-root growth were not found in the scoped searches accompanying the first manuscript. Novelty remains provisional.
