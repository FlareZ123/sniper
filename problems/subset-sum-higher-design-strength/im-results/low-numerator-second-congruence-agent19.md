# Low numerators: tighter rank/digit bounds and a second-order affine congruence

Agent 19, issue #5097. Author-level partial theorem, with exact finite interval and integer certificates; independent mathematical review and independent rerun pending. No new original-problem count. This uses the A102 centered scalar reduction, A26 norm coordinates, and A60's established-in-dossier (author-level) analytic and periodic covers.

## Results

In the centered scalar profile with odd D>=3, prime p coprime to D, R>=2, m=D p^(R-1), P=p^R, original digit u and l satisfying

    2<=u<=p-2, 1<=l<=m-2, D|l,
    D^2 * (D-supported part of p-1) | u,
    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl),

write v=u or p-u and (v-1)/(p-1)=a/(a+b) in lowest terms, M=a+b. For a=1,2:

* Remaining upper profiles have 10000<=R<=102306 and 400000000<v<=2960100072.
* Remaining complementary profiles have 10000<=R<=203338 and 400000000<v<=6979761153.
* Every complementary exceptional profile of A26 with D>=500000 is excluded. In particular **all complementary profiles with D>=16000000 are excluded at every rank**, without a prime cutoff.
* A new second-order congruence applies whenever R is even and the minimal positive norm displacement delta=2(D-2) occurs. If K0 divides both M and v, then K0 divides 2(R(D Z+2)-D), with Z the signed second norm coordinate of A26. For the exceptional family K0=3D+2 this becomes R(Z-3)=1 modulo 3D+2.

The last congruence is a strict necessary condition, not a sufficient reconstruction of the original scalar. Together with a rank localization of width <2, it eliminates 75031 admissible rank tests from 198825 exceptional profiles, without any discriminant-square or primality test.

Dependencies: [A26 norm coordinates](second-norm-coordinate-agent26.md), [A26 exceptional reconstruction](fast-low-numerator-agent26.md), [A60 reciprocal height](reciprocal-height-fixed-numerator-agent60.md), [A60 bounded digits](bounded-digit-periodic-agent60.md), [A60 upper large-digit exclusion](low-numerator-large-v-agent60.md). The last source already excludes upper v-1>=4R^2, so the prior bounds available at the start of this continuation are R in [10000,529999], v>400000000, upper v<10^10 and v<=4R^2, complement v<3*10^10 and v<=4R^2+6R+4. No part of those periodic enumerations was rerun here.

## 1. Certified sharpening of the Laurent estimate

Use A60's degree-four reciprocal-height construction. Put L=log p, s=log v, x=sqrt(v-1), tau=asinh sqrt(b/(ap)), so 0<tau<1/x. For a=1,2 the two positive, multiplicatively independent bases (inverted if needed) satisfy

    |log alpha1| < 2/x, h(alpha1) <= (L+2 tau)/2,
    |log alpha2| < 2R/x+epsilon,
    h(alpha2) < L+R/x-s/4+(log a)/2+
                   (log 15-2 log(1-1/v)+2 epsilon)/4,
    0<|Lambda|<epsilon=11 p^(1/2-R).

The absolute coefficients are R,1. We use Laurent, Acta Arithmetica 133 (2008), 325-348, Theorem 2, DOI 10.4064/aa133-4-3, p. 327, with degree 4 and 1/3<=mu<=1. This exact theorem (including the coefficient formulas and admissible mu interval) is the same one used by A60.

For a box v0<=v<=v1, L0<=L<=L1, R0<=R<=R1 within the prior bounds, choose an integer rho with 1<rho<=v0, a rational mu, s0<=log v0, and k>=(2rho+6)/sqrt(v0-1). Set

    a1=4L+k, a2=8L+kR-2s0+9.

These satisfy Laurent's modified-height inequalities: the additive term in the second inequality besides 8L+kR-2s0 is at most 4 log 2+2 log 15-4 log(1-1/v)+(rho+3)epsilon<9, using v>=4e8, p>v and R>=10000. Both bases have positive logarithms after inversion, so the coefficient of |log alpha_i| is rho-1.

Write sigma=(1+2mu-mu^2)/2, ell=sigma log rho,
a10=4L0+k, a20=8L0+kR0-2s0+9. Choose h at least

    max(4[log(R1/(8L0+kR1-2s0+9)+1/a10)+log ell+1.75]+0.06,
        ell, 2 log 2).

The quotient R/a2 increases in R and decreases in L (8L-2s0+9>0), so this is sufficient over the whole box. Check a10,a20>1 and a10*a20>=ell^2. For H0=h/ell+1/sigma, omega=2(1+sqrt(1+1/(4H0^2))), theta0=sqrt(1+1/(4H0^2))+1/(2H0), define

    C = mu/(ell^3 sigma) *
        [omega/6+sqrt(omega^2/9+
          8 ell omega^(5/4) theta0^(1/4)/(3 sqrt(a10*a20) sqrt(H0))+
          (4/3)(1/a10+1/a20)ell omega/H0)/2]^2,
    C' = sqrt(C sigma omega theta0/(ell^3 mu)).

These are upper bounds for Laurent's coefficients because the only dependence on a1,a2 in C is decreasing in each, and a1>=a10, a2>=a20. Combining the lower bound with log|Lambda|<log 11+(1/2-R)L gives

    R < A+B R,

where G=C(h+log rho)^2(4+k/L0), B=G k and

    A=1/2+G(8L1-2s0+9)
      +[log 11+sqrt(omega theta0)(h+log rho)
      +max(0,log(C'(h+log rho)^2 (4L1+k)(8L1+kR1-2s0+9)))]/L0.

Whenever B<1 the complete box has R<A/(1-B). This bound is valid for isolated ranks, not merely consecutive-rank intervals.

The [certificate](../sims/interval_affine19.py) partitions integer v into consecutive blocks v1=min(Vmax,ceil(1.1 v0)); L into closed intervals of width <=2, starting from a downward enclosure of log v0 and ending at an upward enclosure of 2 log v1 (upper) or 4 log v1+log 16 (complement). It uses the safe lower rank bound from v<=(2R+2)^2, and after bounding each block rejects it if the resulting rank cap contradicts v<=4R^2 (upper) or v<=4R^2+6R+4 (complement). Empty boxes cannot contain a solution. Candidate rho and mu are selected with floating-point heuristics ONLY; every applied inequality is then recomputed by 42-digit Decimal interval arithmetic, with the correctly rounded arithmetic, square root and logarithm padded outward by adjacent representable values. The stored cap is rounded UP to an integer. A heuristic failure conservatively retains the prior rank cap. Thus neither floating parameter choice nor an unproved numerical sign discards a candidate. The five iterations of the complete cover give:

| orientation | iteration | rank cap | digit cap | L boxes |
|---|---:|---:|---:|---:|
| upper | 1 | 125791 | 3256110081 | 385 |
| upper | 2 | 106640 | 2960100072 | 241 |
| upper | 3 | 103182 | 2960100072 | 230 |
| upper | 4 | 102461 | 2960100072 | 230 |
| upper | 5 | 102306 | 2960100072 | 230 |
| complement | 1 | 238565 | 6979761153 | 1613 |
| complement | 2 | 210403 | 6979761153 | 1018 |
| complement | 3 | 204838 | 6979761153 | 1018 |
| complement | 4 | 203613 | 6979761153 | 1018 |
| complement | 5 | 203338 | 6979761153 | 1018 |

The input caps are inclusive relaxations of the cited prior strict caps. This numerical certificate involves only elementary real inequalities applied to the published explicit logarithm theorem; it does not enumerate p or assume primality. The bound V=7000000000 will suffice below.

## 2. Minimal norm displacement and the second-order congruence

Let E=v(p-v)/(p-1)=e/c in lowest terms, e=D^2 t, F=(D-1)(D-2), Q=F/c. Use A26's coordinates with W=(a/gcd(a,2))^R=1:

    U=4(pl+v)-m(p+2v), V0=4-m(p+2),
    C0=b M v, n0=(v-1)/a, k0=2/a,
    beta= -1+M(n0+k0)+k0 sqrt(C0),
    A0+B0 sqrt(C0)=beta^R,
    Y=(M U B0-V0 A0)/P^2, Z=(U A0-b v V0 B0)/(D P^2),
    delta=Y-D.

Here l is replaced by m-l-1 on complementing. A26 proves Y,Z integral, delta a positive even D-unit, and

    c(Z^2-1)=t delta(2D+delta),
    delta=2(D-2) mod M (R even),
    delta=-4(D-1) mod M (R odd).

Inverting the linear coordinate transform using A0^2-C0 B0^2=P^2 gives the exact equality V0=D M B0 Z-A0 Y.

Suppose M>4(D-1) and 0<delta<M-4(D-1). The odd rank residue has no positive representative in that interval, so R is even; its residue forces delta=2(D-2). Then

    Y=3D-4, Z^2=1+8tQ.

For ANY positive K0 dividing M and v, C0 is a multiple of M K0, and M^2 is a multiple of M K0. Expanding the quadratic power and using R even yields

    A0 = 1-R M(n0+k0) mod M K0,
    B0 = -R k0 mod K0.

Also p=1+M n0, so

    V0 = 4-3D-D M n0(3R-2) mod M K0.

Inserting these in the exact inverse-coordinate equality, canceling the common factor M, gives

    -D n0(3R-2) = -D R k0 Z + R(n0+k0)Y mod K0.

Multiply by a, use a n0=v-1=-1 mod K0, a k0=2, Y=3D-4, and simplify:

    2(R(D Z+2)-D)=0 mod K0.                         (SC)

This congruence uses signed Z, not merely its absolute value. No assumption of primality of K0 is needed. The Lean file [ExceptionalAffine19.lean](../sims/ExceptionalAffine19.lean) checks the integer cancellation and algebra, its specialization below, and the triangular norm identity; all three declarations pass with standard axioms only. The power expansions, analytic estimates and finite enumeration are not Lean-formalized.

## 3. Complete exceptional-family exclusion

In the A26 complementary exceptional family, put T=3D+2 and n=zH in A26's notation, so

    v=nT, B=a(3D-7)/4, M=aFT/4, p=1+FT(v-1)/4,
    E=D^2 n(3D-7)/F.

In particular T divides both M and v; a=1 for D=1 mod 4, a=2 for D=3 mod 4 (integrality of B and gcd(a,M)=1). Assume D>=500000 and v>400000000. Since M/D>D^2/2, M>=D^2 and E=(1-a/M)v, define

    alpha=-V0/(DP)=1+2/p-4/(DP), beta0=U/(DP sqrt E),
    y=2R tau.

The real norm-coordinate formula is Y/D=alpha cosh y+beta0 sinh y. A26 gives |U|/(DP)<3/2; we have 1<alpha<1+2/p, |beta0|<1.50001/sqrt v, and 0<y<21 by section 1. Consequently delta/D<2 cosh y<2*3^21. Since D>=500000 gives D^2/2>4+2*3^21, the minimal-displacement hypothesis in section 2 holds. Thus R is even, Y=3D-4, and the triangular norm reads

    Z^2=1+8n(3D-7)=1+8(v-9n).

From (SC) with K0=T, multiply by 3 and use 3D=-2 mod T; T is odd, so cancellation of 4 is valid. We obtain

    R(Z-3)=1 mod T.                                (EC)

A tight rank window is available without a second logarithm bound. Put r*=sqrt(v) log(3+sqrt 8)/2. Since sinh y<=cosh y,

    (1-1.50001/sqrt v) cosh y <= Y/D
      <= (1+2/p+1.50001/sqrt v) cosh y.

Here Y/D=3-4/D, p>=D^2(v-1)/2 and v<=7e9. The upper bound on cosh y is <3+4.501/sqrt v, and its lower bound is >3-4/D-6/p-4.50003/sqrt v>3-5.2/sqrt v. Indeed 4 sqrt(v)/D<0.67 and 6 sqrt(v)/p<0.000001. Thus |cosh y-3|<5.2/sqrt v. On the resulting interval cosh y>2.99; the derivative of arcosh is <0.36. Hence

    |2R tau-arcosh(3)|<1.872/sqrt v.

Moreover y0=sqrt(b/(ap)) satisfies y0 sqrt v=sqrt((1-v/p)/(1-1/v)), whence |y0 sqrt v-1|<2/v+2v/p. Integrating 1-1/sqrt(1+t^2)<=t^2/2 gives 0<=y0-asinh y0<=y0^3/6 and therefore

    |tau sqrt v-1|<3/v+8/D^2.

Since R<=203338, R(3/v+8/D^2)<0.002. It follows that

    |R-r*|<0.936+0.002<1.                           (RW)

Finally Z>0: its real formula is Z=(U/(DP))cosh y+alpha sqrt E sinh y, with cosh y in (2.99,3.01), sinh y>2, and E>v/2. The second term dominates the possible negative first term. This sign is essential in (EC). The exact norm shows Z odd.

## 4. Integer certificate

The [exceptional cover](../sims/exception_affine19.py) exhausts every n,D satisfying the bounds in section 3 and the triangular identity. For odd positive Z with Z^2<=1+8V, put w=(Z^2-1)/8. Then w=n(3D-7), so n divides w, n<=V/(3*500000+2), v=w+9n, and D=(w/n+7)/3. Factoring Z-1 and Z+1 with an exact smallest-prime-factor sieve yields all such n; no factorization of large p is required. Impose D odd and >=500000, 400000000<v<=V, integral odd p>v+1 coprime to D, and the applicable a and M. These are necessary filters, not primality assertions.

Use the outward-certified rational bounds 88137358701954/10^14<log(3+sqrt8)/2<88137358701955/10^14. Integer square root of v*10^28 gives enclosing endpoints for r*. Test every even R in the enlarged open radius-one window, intersected with [10000,203338], against (EC). This uses integer arithmetic after the single certified real constant enclosure.

Complete local run, Python 3, exit 0:

    profiles before p tests: 198825
    p parity/unit/size: 75031
    numerator test: 75031
    even rank tests: 75031
    EC survivors: 0

No square-residue sieve or primality check is used to reach zero. The exceptional reconstruction of A26 applies whenever D>3 sqrt(V) and D^3>=72 V^2. Both inequalities hold for D>=16000000 and V=7000000000. Therefore all complementary D in that interval, and indeed every exceptional family D>=500000, are excluded without a rank or prime cutoff beyond the cited complete reductions.

## 5. Remaining work

The low-numerator residual is now upper 10000<=R<=102306, v<=2960100072 and complementary 10000<=R<=203338, v<=6979761153, D<16000000; both v>400000000. The exceptional subfamily with D>=500000 is removed. The arbitrary numerator a>=3 case and the remaining noncentered directions are not addressed here. The new congruence (SC) and rank localization can be used in further affine profile sieves rather than enlarging the prior all-rank periodic scan blindly.

Reproduce with Python 3 using interval_affine19.py and exception_affine19.py. Lean 4.36.0-rc2 with --error=hasSorry checks the three algebraic declarations in ExceptionalAffine19.lean; the printed axiom lists contain only propext, Classical.choice, Quot.sound. Independent review of the analytic dependencies and both executable covers remains outstanding.
