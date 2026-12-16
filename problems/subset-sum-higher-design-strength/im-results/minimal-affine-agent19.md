# Full minimal-displacement exclusion and the residual nonminimal box

Agent 19, issue #5097. Author-level new partial theorem; independent review pending. This does not resolve the unrestricted original problem and does not increase the original-problem count. It builds on [A26's second norm coordinate](second-norm-coordinate-agent26.md), [A60's absolute fixed-numerator and bounded-digit results](reciprocal-height-fixed-numerator-agent60.md), and [A19's sharper finite bounds](low-numerator-second-congruence-agent19.md).

## Result

In the centered scalar profile of those manuscripts, write a=1 or 2, M=a+b, E=bv/M=D²t/c in lowest terms, F=(D-1)(D-2)=cQ, and K=gcd(M,v). Let Y=D+delta and Z be the two integral norm coordinates (W=1). There is **no solution with R even and Y=3D-4**, in either orientation, at any prime, odd deletion order or rank. This is the minimal positive displacement delta=2(D-2) whenever the full M-congruence makes that the smallest positive residue.

The remaining low-numerator case necessarily has J=(Y-s(3D-4))/M nonzero, s=(-1)^R. It has the sharpened bounds M<=242338559 in the upper orientation, M<=148812356 and D<=12198 in the complement. The accompanying grid also bounds delta/D in each of 400 disjoint residual boxes. These are finite reductions, not an exclusion of the nonminimal branch.

## 1. Two new exact congruences

Use n=(v-1)/a, p=1+Mn, k=2/a, C=bMv and beta=p+kb+k sqrt(C); write beta^R=A0+B0 sqrt(C). Its norm is P², P=p^R, so A26's inverse coordinate identity is

    V0=D M B0 Z-A0 Y,   V0=4-D p^(R-1)(p+2).

Because Mv=ap+b, C=b² modulo p. Evaluation of the quadratic algebra at sqrt(C)=+b and -b is valid modulo p. Thus

    A0+b B0=(4b/a)^R mod p,
    A0-b B0=0 mod p.

Multiply the inverse coordinate identity by 2b, use V0=4 mod p and these two evaluations. This gives a new necessary condition, valid for either orientation and any rank in a=1,2:

    (4b/a)^R (D M Z-b Y) = 8b mod p.                 (PC)

No inversion or cancellation of a possibly nonunit is required.

For either sign s=(-1)^R, the first M-congruence gives Y=s(3D-4)+JM. In the quadratic algebra beta=-1+M(n+k)+k sqrt(C). Since K divides M and v, C is a multiple of MK. Expand the power:

    A0 = s(1-R M(n+k)) mod MK,
    B0 = -s R k mod K,
    V0 = 4-3D-D M n(3R-2) mod MK.

Substitute these and Y=s(3D-4)+JM into the inverse equation. Cancel the common factor M (the modulus is MK, not M) and multiply by a, using an=v-1=-1 mod K and ak=2. The result is

    s a J+2(R(s D Z+2)-D) = 0 mod K.                 (SC)

This includes both parities and does not require the minimal-displacement hypothesis. For the minimal case s=1,J=0, it reduces to the preceding A19 congruence. A26's D-residue for delta gives p^R=1 mod D in that case, since D is odd and delta=2(D-2)=-4 mod D.

[Lean algebraic checks](../sims/GeneralAffine19.lean) prove the PC implication from the two evaluation witnesses and the inverse equation, and the final SC simplification from the reduced integer congruence. Lean 4.36.0-rc2 with --error=hasSorry passed both declarations; their only axioms are propext, Classical.choice, Quot.sound. The analytic bounds and search are proved separately below, not asserted formally verified.

## 2. A short rank interval for each minimal profile

The previous A19 bounds and A60's all-rank digit exclusion leave only 400000001<=v<=2960100072 and 10000<=R<=102306 in the upper orientation, and 400000001<=v<=6979761153, 10000<=R<=203338, D<16000000 in the complement. The prior digit/rank gates are v<=4R² and v<=4R²+6R+4 respectively.

Put r=b/M, y0=sqrt(b/(ap)), tau=asinh(y0), y=2R tau, alpha=-V0/(DP) and eta=U/(DP sqrt(E)). Then

    1/3<=r<1, E=rv, y0²=1/(v/r-1),
    1<alpha<1+2/p, |eta|<1.5/sqrt(E),
    Y/D=alpha cosh(y)+eta sinh(y),
    Z=(U/(DP)) cosh(y)+alpha sqrt(E) sinh(y).

For the minimal case A=Y/D=3-4/D>=5/3. Since |Y/(D cosh y)-1|<2/p+1.5/sqrt(E), and v>=400000001, p>v+1, the inequalities 2 sqrt(E)/p<0.0001 and sqrt(E)>11547 imply

    |cosh(y)/A-1| < 1.5003/sqrt(E) < 0.00014.

The derivative of arcosh at points between cosh(y) and A is at most 1.251/A: indeed A>=5/3, the points are >=0.99986 A, and 1/sqrt(0.99986²-(3/5)²)<1.251. Hence

    |y-arcosh(A)| < 1.878/sqrt(E).

Moreover cosh(y)>1.66, so sqrt(E) tanh(y)>1.5 and Z>0. Let c_D=arcosh(A)/2=atanh(sqrt((D-2)/(2(D-1)))). Using y0-tau<=y0³/6 and y0²<1/(v-1),

    |R-c_D sqrt(ap/b)|
        < 0.939/r + R/(6(v-1)) < 1/r = M/b.         (RW)

The last strict inequality uses R<=203338 and v>=400000001. Thus we need at most a handful of even ranks for each exact profile, not all ranks in a global interval.

The implementation computes integer outward enclosures: scale c_D by 10^12, start with the integer sqrt of 10^24(D-2)/(2(D-1)), and sum the first 60 terms of atanh. Each successive odd power multiplies by (D-2)/(2(D-1)) with outward integer rounding. The omitted tail is at most 2^-60/(121(1-1/2))<10^-12. Scale sqrt(ap/b) by 10^9, using ap/b=(v-1)+a v/b. The integer sqrt gives the exact floor and one-unit upper enclosure. The resulting product interval is expanded by M/b (or an outward-rounded upper bound) and intersected with the known rank interval. No floating-point comparison rejects a profile.

## 3. Complete divisor enumeration and results

For minimal Y, the norm gives Z²=1+8tQ. Thus Z is positive odd and

    w=(Z²-1)/8=tQ=(F/D²)(b/M)v < v.

Since F/D²>=2/9 and b/M>=1/3, w>=2v/27. In the complement b>=D²>=9 and a<=2, so w>=2v/11. The programs enumerate every odd Z in the corresponding interval, using a complete SPF factorization of (Z-1)(Z+1)/8.

Upper: v=D²GK, M=cK, t=Gb. For each b|w enumerate Q|w/b, put G=w/(bQ), then each a=1,2 coprime to b, M=a+b, and c|M. The equality F=cQ=(D-1)(D-2) is tested by the exact square 1+4cQ=(2D-3)². Recover D,K,v,p; retain the profile constraints, parity and p coprime D. Test every even rank in RW and the upper digit/rank gate, then SC, D-residue, PC.

Complement: v=KH, M=cK=a+D²B, t=BH. For each B|w, Q|w/B, put H=w/(BQ). For a=1,2 coprime to B, enumerate c| (a+B)(a+4B), as proved by A26, then recover D from cQ=F. Require D<16000000, M divisible by c, K=M/c, B<K, Q<K, gcd(c,BH)=gcd(D,H)=1, and retain the other profile, parity and unit conditions. Apply RW, the complementary digit/rank gate, SC, D-residue, PC.

These enumerations include every solution and impose no primality heuristic. Trial division using the SPF sieve and the list of primes through floor(sqrt(1+8 Vhi))+1 suffices for all factors: the complementary factors a+B and a+4B are at most 4 Vhi+2, and the upper M<=Vhi+2. The square-root implementation starts with a floating estimate but corrects by exact integer comparisons. Upper p<8.8e18 fits uint64; the complementary p<1.3e34 fits unsigned 128 bits, and modular products use unsigned 256 bits when necessary. All rank-window products fit unsigned 128 bits (in the complement, the radius is rounded before multiplying by the denominator scale).

Exact local runs, four OpenMP threads, exit 0:

| stage | upper | complement |
|---|---:|---:|
| admissible Z | 69245 | 106090 |
| b or B divisors | 4420282 | 7251525 |
| c,Q pairs tested | 850221117 | 9446472419 |
| odd deletion-order square | 17437111 | 64855977 |
| digit profiles | 5332113 | 7965026 |
| parity and p bounds | 3990989 | 5902594 |
| p coprime D | 2733538 | 5902594 |
| rank tests after SC | 335503 | 13088 |
| rank tests after D congruence | 193425 | 8554 |
| survivors after PC | 0 | 0 |

Reproduction: [upper source](../sims/upper_min19.cpp), [complement source](../sims/comp_min19.cpp).

    g++ -O3 -march=native -std=c++17 -fopenmp upper_min19.cpp -o upper_min19
    g++ -O3 -march=native -std=c++17 -fopenmp comp_min19.cpp -o comp_min19
    OMP_NUM_THREADS=4 ./upper_min19
    OMP_NUM_THREADS=4 ./comp_min19

Git blob hashes of the exact tested source files are 6a03e1c36a4779b42e652e0a01eb2a8a561a6d99 and 66f1f6eb5d550b1c88dbf31d9c90161fc2d5192b respectively. Full ranges Z=3..153885 and Z=3..236300 are the defaults. The exact counts are independent of thread scheduling.

## 4. Reduction of the genuinely nonminimal branch

Now J!=0. From Y=s(3D-4)+JM and Y>D, necessarily M<=Y+3D-4< D(4+delta/D). By the real formula above, alpha+|eta|<1.001, tau<1/sqrt(v-1), so

    delta/D < 1.001 cosh(2R/sqrt(v-1))-1.

Use the same outward-rounded Laurent rank bound as in the previous A19 proof, but partition the remaining v interval into integer bins with upper endpoint ceil(1.1 v0), and M into dyadic bins. Since p=1+M(v-1)/a, each box has log p between log(max(v0,1+M0(v0-1)/2)) and log(1+M1(v1-1)). Three successive certified rank bound passes, or earlier convergence, produce a rank cap. Discard boxes violating the digit/rank gate. Use the resulting cap to bound delta/D from above, rounded outward to multiples of 1/1000. If that cap is d, M<D(4+d). Upper D<=floor sqrt(v1); complementary D²<M, so M<(4+d)². This gives complete smaller M intervals without guessing the rank.

[Grid source](../sims/nonmin_grid19.py) depends on the earlier [interval arithmetic](../sims/interval_affine19.py), and writes disjoint residual boxes with columns orientation,vlo,vhi,Mlo,Mhi,Rhi,ceil(1000 delta/D). Exact outward grid results:

| orientation | nonempty boxes | M upper bound | delta/D upper bound | D upper bound |
|---|---:|---:|---:|---:|
| upper | 283 | 242338559 | 11549.135 | 54406 |
| complement | 117 | 148812356 | 12194.867 | 12198 |

The remaining task is to exploit SC and PC on this finite nonminimal region, where Y=s(3D-4)+JM and the norm gives the exact polynomial square condition Z²=1+t(8Q+2s(3D-4)JK+J²cK²). No claim of exhaustion of this region is made here.
