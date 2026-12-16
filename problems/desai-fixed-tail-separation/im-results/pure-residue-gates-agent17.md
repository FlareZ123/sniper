# Cubic/quintic effective residue gates and exact product-CRT for odd pure residuals

Agent17, 2026-12-09, issue #4107. Author-level partial theorem, independent review pending. This is the odd two-law cutoff companion, not another solution of Desai's already verified fixed-tail original.

## Theorems

Let two distinct odd cycle profiles (each with an odd number of even nontrivial cycle lengths) have equal I_0. Cancel their maximal common multiset rho of mass C, leaving equal residual mass N and minimum differing length L. Write d=L+1, M=N+C, c=c_2(rho), u=c_3(rho), s=C-2c, h=d-C-2, q=d(d+1), Q=q(d+2). Assume d>=5.

* If N>=256 d^3, the first exact residue gate (equation (2) of A26's [effective residue theorem](effective-residue-agent26.md)) holds.
* If N>=2^18 d^5, both residue gates hold, including all the congruences (2),(5),(6),(7) of that theorem. Thus the near-maximal-tail exclusions of [A26](near-maximal-tail-agent26.md), including C<=L-3 for even L>=10, hold at the new quintic threshold instead of 10^19 L^8. The earlier quadratic saturation theorem and arbitrary-order effective certificates remain distinct.
* Keeping the entire product d(d+1)(d+2) yields a stronger exact joint CRT test (Section 4), including the alpha-count parity. In particular if d is even, C=d-3, c=0 and d>=144, then at the quintic threshold **no collision is possible for d congruent to 2,4,8,16,18,22 modulo 24**. For the other six even classes there are at most two pairs of possible second-gate quotient and triple-density branch (Section 5). This does not claim existence in those classes.

The new thresholds follow by expanding the *ratio* of the folded beta integrals after the adjacent-singleton cancellation, rather than bounding the original numerator and dividing its remainder by z^2. The CRT refinement retains the factor of 2 lost by separately reducing modulo d and d+2 when d is even.

Dependencies: [A50 folded residual theorem](folded-residual-single-moment-agent50.md) 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d; [A17 quadratic saturation](pure-saturation-agent17.md); [A17 growing-count bound](pure-growing-count-agent17.md); A26 effective theorem b9aded15d201825fa9794c50f3214ec33ed85eed. These are written mathematical dependencies, not asserted to be newly independently reviewed here.

## 1. Uniform normalized equality

Already for N>=256d^2, the cited results give alpha=(d-1,d^(r-1)), N=rd-1, r>=256d>=1280, C<=d-3, and min(beta)=d+1. Write B=d+1, b=c_B(beta), b2=c_(B+1)(beta), b3=c_(B+2)(beta). Use G_j, the nonnegative folded beta integral with the common weight, and its established ratio bound G_j/G_a<=binom(N,a)/binom(N,j) for a<=j<=N/2.

Put H=(G_(d-1)-(r-1)G_d)/G_B, g1=G_(B+1)/G_B, g2=G_(B+2)/G_B. The signed folded equation, after isolating these five singleton types, gives
    b = H + b2*g1 - b3*g2 + E,  |E|<=64/r^2.               (1)
Here is an explicit budget. For alpha q0-subsets, q0>=2, the two nonnegative envelopes are
    A_q0=binom(r-1,q0-1) binom(N,B)/binom(N,q0*d-1),
    D_q0=binom(r-1,q0) binom(N,B)/binom(N,q0*d).
Every actual representative has q0<=floor(r/2); an overcount at the central index is harmless. By expanding the binomial quotient, A_2<=r(2/(r-2))^(d-2)<=9/r^2, D_2<=(r^2/2)(2/(r-2))^(d-1)<=9/r^2. The consecutive ratios, as in the saturation proof, are at most
    ((q0+1)/q0)((q0+1)/(r-q0))^(d-1),
    ((q0+1)/(r-q0-1))^(d-1),
respectively. Both are <=1 through the midpoint and <=1/8 through floor(r/4). The geometric head plus central tail is <2 times each initial term: with K=floor(r/4), the tail multiplier is at most (r/2)8^(-(K-1))<=1/2 since 4K+3<=8^(K-1). Alpha costs <=36/r^2. For beta, S=floor(N/B)>=floor(r/2), the nonincreasing binomial envelope of A17 growing-count Section 2 bounds all nonsingletons by (S^2(S-1)/4)(2/(S-1))^B<=16 S^2/(S-1)^5<=256/r^3<=1/r^2 (B>=6, S>= (r-1)/2, r>=1280). The unretained beta singleton types have length >=B+3 and collectively cost <=r(2/(r-2))^3<=9/r^2. All five retained singleton lengths are below half mass. Relative signs alternate with singleton length, giving (1).

## 2. Analytic ratio expansion with uniform remainder

Set z=1/M, and extend the following rational functions to complex z. Write
    J(j)=(M-2j) j! (M-j)!/(M+2)!,
    f_j(z)=J(j+1)/J(j)=(j+1)z(1-(2j+2)z)/((1-jz)(1-2jz)).
Let P_rho(t)=prod_(ell in rho)(1+(-1)^(ell+1)t^ell)=sum p_i t^i, so p_0=1,p_1=0,p_2=-c,p_3=u. For d-1<=j<=d+3 define
    R_(j,i)=prod_(a=0)^(i-1) f_(j+a), Q_j=sum_i p_i R_(j,i).
The empty product is 1. Reflection of the folded integral, using odd total parity, gives exactly G_j=2J(j)Q_j at z=1/M (as in the quadratic saturation proof). Every j+i<=2d. Define
    H0=(J(d-1)-(r-1)J(d))/J(B), T=J(d-1)/J(B).
Then the exact analytic identity, with r=(M-C+1)/d, is
    H=H0 + [H0(Q_d-Q_B)+T(Q_(d-1)-Q_d)]/Q_B,
    H0=a/z+k0+R0(z), a=(C+2)/q, k0=(-Cd+2C+6)/q,
    R0(z)=(d+2)(2C+2d+6)z/[q(1-(2d+2)z)],
    T=(1-(d-1)z)(1-dz)(1-(2d-2)z)/[q z^2(1-(2d+2)z)].
These identities follow by multiplying out the three neighboring J ratios; in particular the H0 numerator decomposition is exact.

Use radius rho0=1/(16 d sqrt(d)), y=d|z|<=1/32, t=3d|z| on this disk. All displayed rational denominators apart from the explicit powers of z are nonzero. We have |f_j|<=3d|z| for the needed j<=2d-1, by using |1-jz|>=1-2y, |1-2jz|>=1-4y and the factorization (1-(2j+2)z)/(1-2jz)=1-2z/(1-2jz). Hence |R_(j,i)|<=t^i. For adjacent j, the product quotient telescopes to
    R_(j+1,i)/R_(j,i) =
      (1+i/(j+1))(1+i z/(1-(j+i)z))
      (1-4 i z^2/[(1-2(j+i)z)(1-2(j+1)z)]).
The absolute values of the three increments are <=i/d,i/(16d),i/(16d). For 0<=x<=1, (1+x)(1+x/16)^2-1<=2x (expand, bound x^2,x^3 by x). Therefore |R_(j+1,i)-R_(j,i)|<= (2i/d)t^i, also at z=0 by continuity.

The positive majorant P_+(t)=prod(1+t^ell) satisfies P_+<=exp(Ct^2/2)<=1+Ct^2<=17/16 since Ct^2<=9/256. Also sum i|p_i|t^i<=tP_+'(t)<=Ct^2 P_+. Consequently
    |Q_j-1|<=Ct^2<=1/16, |Q_j|>=15/16,
    |Q_(j+1)-Q_j|<=3t^2.                                  (2)
We have |k0|<=1, |R0|<=6|z|<1 and |z^2 T|<=2/d^2, the latter by (1+y)^2(1+2y)/(1-3y)<2. Thus |H0-a/z|<=2, |H0|<=1/(d|z|)+2. The products in H-H0 satisfy |H0(Q_d-Q_B)|<=27(y+2y^2)<1 and |T(Q_(d-1)-Q_d)|<=54. The regular function H-a/z is holomorphic throughout the disk (the apparent pole in the latter product is removable) and has modulus at most 2+55*16/15<64.

The coefficients of H-a/z at degree zero and one are
    K1=k0+2c/d=(-Cd+2C+2cd+2c+6)/q,
    H1=(d+2)(2C+2d+6)/q + 2c + 4c/d - 3u(d+2)/d + 2c a(d+2).
To see this directly, f_j=(j+1)z[1+(j-2)z+O(z^2)], so R_(j,2)=(j+1)(j+2)z^2[1+(2j-3)z+O(z^2)], and R_(j,3)=(j+1)(j+2)(j+3)z^3+O(z^4). In Q_(d-1)-Q_d the p2 term is 2c(d+1)z^2+6c(d+1)(d-1)z^3, the p3 term is -3u(d+1)(d+2)z^3. Since T=(1+(5-2d)z+O(z^2))/(qz^2), this contributes constant 2c/d and linear 2c+4c/d-3u(d+2)/d. The H0(Q_d-Q_B) linear term is 2c a(d+2); Q_B=1+O(z^2). The remaining linear coefficient comes from R0. In particular |K1|<=2 and |H1|<=3d+11<=6d, using 2c,3u<=C<d and a<=1/d.

For actual z=1/M, M>=256d^2 implies z<=rho0/2. Cauchy's coefficient bound on the disk yields
    |H-aM-K1-H1/M|<=128(z/rho0)^2=32768 d^3/M^2.        (3)
This is the crucial uniform bound; it controls arbitrary growing common-tail support without bounding a normalized inverse product of degree O(d).

For g1=f_B Q_(B+1)/Q_B and g2=f_B f_(B+1)Q_(B+2)/Q_B, we use the elementary exact numerator identity
    (1-(2j+2)z)-(1-jz)(1-2jz)(1+(j-2)z)
      =(j^2-6j)z^2-2j^2(j-2)z^3.
For j=B,B+1 and actual y=d/M<=1/1024, j<=1.4d, j+1<=1.6d. The denominator (1-jz)(1-2jz)>0.99; the quotient error after 1+(j-2)z is <=2j^2 z^2. Combining with (2) gives |Q_(B+1)/Q_B-1|<=29 d^2 z^2. Thus
    |g1-(d+2)z-(d+2)(d-1)z^2|<=100 d^3 z^3.
Each factor f_j/((j+1)z) differs from 1 by <=2y, their product by <=5y, and Q_(B+2)/Q_B differs from 1 by <=58y^2. The combined relative error is <=5y+(1+5y)58y^2<=6y. Since (d+2)(d+3)<=2.24d^2,
    |g2-(d+2)(d+3)z^2|<=20 d^3 z^3.
The exact signed equality (1), b2,b3<=M/d, and M<=d(r+1), 1/r^2<=2d^2/M^2 give the joint expansion
    b = aM + K1 + H1/M + (d+2)b2/M
           + (d+2)(d-1)b2/M^2 -(d+2)(d+3)b3/M^2 + E2,
    |E2|<=2^16 d^3/M^2,                                   (4)
since 32768 d^3+248 d^2<2^16 d^3. All estimates above use nonnegative absolute envelopes rather than any assumption about the omitted signs.

## 3. Exact lattice gates

Put Boff=b-aM and R=q(Boff-K1), an integer. Equation (4) gives
    |Boff-K1-(d+2)b2/M|<=9d/M+2^16 d^3/M^2.
At N>=256d^3 this is <=64d/M, so |Boff|<=4. From the total mass,
    0<=(d+2)b2/M <= h/d -(C+(d+1)Boff)/M <= h/d+6d/M.
The endpoints for R differ from 0 and h(d+1) by at most 70q d/M<1, since q<=6d^2/5 and M>=256d^3. R is integral; hence
    0<=R<=h(d+1).
The identity R=q b-(C+2)M-qK1, M=rd+C-1, gives
    R = s-h^2 (mod d),    (h+1)(M+3)=R (mod d+1).           (5)
This proves the first exact gate.

Set a2=R/Q, B2=b2-a2 M, K2=-H1/(d+2)-(d-1)a2. Then (4) yields
    |(1+(d-1)/M)B2-K2-(d+3)b3/M|<=2^16 d^2/M.             (6)
The compact second numerator is
    P=-Q K2=(d+2)[2(c+1)(C+d+3)-3u(d+1)]+(d-1)R.          (7)
It is integral. This is algebraically the same K2 as A26's formula. We have |K2|<=7, since |H1|<=6d and (d-1)a2<=1. At N>=2^18 d^5, (6) gives |B2|<=9. The next mass constraint is
    0<=(d+3)b3/M <= [h(d+1)-R]/q -(C+(d+1)Boff+(d+2)B2)/M
                    <= [h(d+1)-R]/q+19d/M.
Let S=Q(B2-K2)=Q b2-R M+P, integral. From (6), the endpoint errors for S are at most Q(2^16 d^2+28d)/M <= Q(65542)d^2/M<1, since Q<=2d^3 and M>=2^18 d^5. Therefore
    0<=S<=(d+2)(h(d+1)-R).
Reduction of (7) modulo d gives
    S = (h+2)R + 4(c+1)(1-h)-6u (mod d).
Modulo d+1, the stronger relation before eliminating M is
    S = -(M+2)R -2(c+1)(h+1) (mod d+1).
Combining with (5) gives A26's congruence
    (h+1)S = -R^2+(h+1)R-2(c+1)(h+1)^2 (mod d+1).        (8)
These prove all previously published interval/congruence gates at the stated smaller thresholds.

## 4. Full-product CRT, including parity

The two integral counts require congruences modulo q and Q, not merely their separate linear factors. Given the interval gates, the following is an exact elimination of M for those two integrality conditions (NOT sufficient for equality of actual moments). Let Hc=h+1, x=M+3=rd+C+2, and
    W=2(c+1)(C+d+3)-3u(d+1)+R,
    Z=((d+2)W-S-R(C+2))/d.
Use the mod-d congruences in (5),(8) (the mod-d second congruence is the one preceding (8)); they ensure Z is integral. Put g=gcd(Hc,d+1). The joint conditions modulo d+1 are Hc*x=R and R*x=R-2(c+1)Hc-S. Require g divides R and choose x0 satisfying Hc*x0=R modulo d+1, e.g. by inverting Hc/g modulo (d+1)/g. All solutions differ by (d+1)/g, and R is divisible by g, so the second equation is either true for all or false for all. The exact test is
    R*x0 = R-2(c+1)Hc-S (mod d+1).                         (9)
Multiplication by Hc as in (8) can lose information when g>1.

From S=Q b2-RM+P and P+3R=(d+2)W we have R x=(d+2)W-S modulo d(d+2). Insert x=rd+C+2 and divide by d exactly. This yields
    R r = Z (mod d+2).                                    (10)
In particular gcd(R,d+2) divides Z. This retains the full modulus d(d+2), including its repeated factor 2 when d is even. If e_rho denotes the number of even parts of the common multiset, odd total parity requires e_rho even for odd d, and r=e_rho modulo 2 for even d. Thus the exact test for (10) is gcd(R,d+2)|Z for odd d (also e_rho even), or
    gcd(2R,d+2) divides Z-R*(e_rho mod 2)                  (11)
for even d. Conversely (9) yields a class of r modulo a divisor of d+1 and (10),(11) a class modulo a divisor of d+2 for odd d, or r=e_rho+2t and a class of t modulo a divisor of d+2 for even d. Since d+1,d+2 are coprime (and d+1 odd in the latter case), ordinary CRT supplies r satisfying both, arbitrarily large. Along with the two mod-d constraints this is necessary and sufficient for the two affine count integrality conditions and odd alpha+rho parity. It does not impose the full remaining beta mass or further moment equations.

## 5. Infinite near-maximal-tail exclusions

Let d be even, C=d-3, so h=1. The nontransposition mass s is odd and >=3. Equations (5) force R=s-1=d-4-2c. Write S=v d-(12+6c+6u); the second interval and (8) give
    ceil((12+6c+6u)/d)<=v<=2c+5+floor((10c+6u+22)/d),
    2v=4c^2+20c-12u+19 (mod d+1).
Now the exact product condition adds
    Z=(4c+4)d+8c-3du-9u-v+11
      =(d+2)(4c+4-3u)+(3-3u-v),
    gcd(2(c+3),d+2) divides 3-3u-v.                         (12)
If desired (11) imposes an additional parity test for any specified tail.

For d>=16(c+3)^2 the quotient of 2v-4c^2-20c+12u-19 by d+1 is an odd integer k equal to 1 or 3. Indeed the interval first gives 1<=v<=2c+7, using 3u<=d-3-2c; the numerator is strictly between -(d+1) and 5(d+1). Then
    12u=k(d+1)+4c^2+20c+19-2v,
    (k+1)/2 <= v <= 2c+5+(k-1)/2.                         (13)
For the bounds substitute the expression for 6u into the floor and ceiling above. Their scaled arguments become k/2 plus, respectively, [2c^2+20c+(k+63)/2-v]/d and [2c^2+16c+(k+43)/2-v]/d; each correction lies strictly between 0 and 1/2 by v<=2c+7 and the stated d threshold. Thus (12),(13) give a constant-size (in d for fixed c) exact residue sieve.

For c=0, d>=144, the test is 12u=k(d+1)+19-2v, k=1,v=1..5 or k=3,v=2..6, and gcd(6,d+2)|v+3u-3. It depends only on d mod 24: u increases by 2k on adding 24 to d, so divisibility and admissible v are unchanged. Direct integer reduction gives the following complete list for this necessary test, ignoring the extra parity (11):

| d mod 24 | surviving (k,v) |
|---:|:---|
|0|(1,4)|
|2|none|
|4|none|
|6|(1,1),(3,2)|
|8|none|
|10|(1,3)|
|12|(3,5)|
|14|(1,5),(3,2)|
|16|none|
|18|none|
|20|(1,2),(3,5)|
|22|none|

For a short independent verification of the exclusions, gcd(6,d+2) always contains 2 and also contains 3 iff d=4 mod 6. Thus v+3u is odd and, in those latter classes, v+3u=0 mod 3. These two conditions, the literal equation in (13), and the finite v bounds imply all six exclusions; the [Lean theorem](../sims/PureResidue17.lean) checks this symbolically for every integer d, u, v, k (not a bounded numerical d search).

## Evidence and remaining work

[Lean scalar and integer CRT core](../sims/PureResidue17.lean), expected blob 7628b1a0cc8612269cb032ae95c8790b78395503: Lean 4.36.0-rc2, 11 named declarations PASS, all only standard axioms propext, Classical.choice, Quot.sound. In particular product cancellation and six forbidden residue classes are kernel checked. The beta integral identity, complex Cauchy bound and subset majorants are written proofs, not end-to-end Lean.

[Exact diagnostic](../sims/check_pure_residue17.py), expected blob 1b198239d989a92e2d2d9d14bb4ffe30cab8cda8: 600 exact rational beta expansions and compact second numerators; 2,400 exact product-CRT vs full-period brute checks; 1,128 near-maximal c=0 residue tables PASS. Fixed seed, no floating-point comparison or probabilistic proof assumption.

The existing A26 arbitrary-order integer CRT already enforces full integrality; the new Section 4 is an explicit two-gate projection and yields the symbolic Section 5 exclusions. The improved finite thresholds and near-maximal residue corollaries are new relative to the cited repository work. No external-priority or complete-injectivity claim. The odd K=3 question remains open for smaller common masses, remaining residue classes, and lower residual-count regimes; next investigate higher gates in the remaining near-maximal classes or stronger uniform mass budget inequalities. No original count change.
