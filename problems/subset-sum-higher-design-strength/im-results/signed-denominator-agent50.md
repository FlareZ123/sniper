# Signed denominator gate and the complete reduced-denominator 64 barrier

Agent 50, issue #5097. Author-level companion to the centered scalar classification; no new original-problem count. The proof uses the precise inherited hypotheses of [A26](affine-denominator-congruence-agent26.md), [second norm coordinates](second-norm-coordinate-agent26.md), [A19 normalization](normalized-denominator-agent19.md), [A60 all-numerator bounded-digit exclusion](bounded-digit-periodic-agent60.md), and (only for the last sixteen denominator values at rank two) [A26 composite Runge](rank-two-composite-runge-agent26.md). The inherited statements are author-level and independent review of the present result remains open.

## 1. Statement

In either orientation of the centered elementary scalar, use the reduced numerator a, M=a+b, g=gcd(a,4), A=a/g, W=A^R and integral norm coordinates Y,Z of A19. Define d=gcd(W,Y)=gcd(W,Z), w=W/d, y=Y/d, z=Z/d. Then:

* d divides D^2 t-c and a a', where a' is the reduced numerator for the opposite orientation.
* d/gcd(d,2) divides Dz-y; if g is 1 or 2, the stronger d divides Dz-y holds.
* For every odd prime q dividing w with q dividing C-M^2, the exact valuation of Dz-y is v_q(C-M^2). If 2 divides w, the exact valuation of Dz-y is v_2(a)-1.
* If q divides A but not p-2, then v_q(w) >= max(0,R v_q(A)-v_q(a)); in particular for even A, (R-1)v_2(A) <= 2+v_2(w).
* In the large-digit regime v-1>=4R^2, A^R < 72 w^3 R^3 in the deletion-divisible orientation, and A^R < 72 w^3 R in the complementary orientation.
* Every surviving profile has w>=65 in BOTH orientations. This last assertion is conditional on the cited inherited complete exclusions; it uses an exact finite cover, not a prime cutoff.

The problem remains open for unbounded reduced denominators. In particular this is a restriction on the existing centered elementary scalar branch, not an exclusion of other unresolved group-theoretic branches.

## 2. Setup and signed divisibility

Let D>=3 be odd, p odd prime coprime to D, R>=2, m=D p^(R-1), P=p^R. In the deletion-divisible orientation, the scalar and inherited divisibility conditions are

    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl),
    2<=u<=p-2, 1<=l<=m-2, D|l,
    D^2 * (D-supported part of p-1) | u.

For either orientation v=u or p-u, with the corresponding quotient l or m-l-1, write

    (v-1)/(p-1)=a/M, M=a+b, gcd(a,b)=1,
    p=1+Mn, v=1+an, p-v=bn, n>=1,
    E=bv/M=D^2 t/c, gcd(c,t)=1, c|(D-1)(D-2),
    C=bMv=b(ap+b)=M^2 E,
    beta=(ap+2b)/g+(2/g)sqrt(C), g=gcd(a,4), A=a/g,
    beta^R=(L+B sqrt(C))/kappa, W=A^R,
    kappa=2 if g=4, else 1.

When g=4, use the integral basis element omega=(b+sqrt(C))/2, satisfying omega^2=b omega+A b p. Then beta=A p+omega, beta^R=x+B omega, L=2x+bB. For either normalization gcd(B,A)=1. Put U=4(pl+v)-m(p+2v) and V=4-m(p+2). The A19 identities are

    L^2-CB^2=kappa^2 W^2 P^2,
    D M B Z-LY=kappa W^2 V,
    c(Z^2-W^2)=t(Y^2-D^2 W^2),
    d=gcd(W,Y)=gcd(W,Z) | C-M^2.

The quantities D,c,t,M are all coprime to a. Y>0; Y-DW is a nonzero D-unit. Define w=W/d, y=Y/d, z=Z/d, Delta=y-Dw. Then

    gcd(w,y)=gcd(w,z)=1, gcd(D,Delta)=1,
    c(z^2-w^2)=t Delta(2Dw+Delta), z^2!=w^2,
    D M B z-Ly=kappa d w^2 V.

First suppose g=1 or 2. The substitution sqrt(C)=-M is a ring evaluation modulo d, because d|C-M^2. The value of beta is A(p-2), whose Rth power is divisible by W and hence by d. Therefore d|L-MB. For g=4 put h0=d/gcd(d,4). The integral-basis polynomial evaluated at omega0=-a/2=-2A has defect

    A b p+b omega0-omega0^2=(C-M^2)/4,

divisible by h0. The evaluation is thus a ring homomorphism modulo h0. It sends beta to A(p-2), so h0|x+B omega0. Consequently 2h0|L-MB; in particular h=d/gcd(d,2) divides L-MB. In both cases h divides the right side of the normalized inverse identity. As BM is coprime to d (it is coprime to A), cancellation gives h|Dz-y. No unlicensed square-root evaluation modulo an even modulus is used. The stronger d|Dz-y when g<4 follows by the same cancellation.

Also

    t(Dz-y)(Dz+y)=(D^2 t-c)(z^2-w^2).

The right side is nonzero: E>1 and z^2!=w^2. In particular Dz-y cannot vanish, even if z is negative.

## 3. Defect, opposite orientation, and prime-adic consequences

Since c(C-M^2)=M^2(D^2 t-c), and d is coprime to c,M,

    d | D^2 t-c,  0<D^2 t-c=c(E-1)<D^2 v.

The A60 profiles give D<=sqrt(v) in the upper orientation, D<4v in the complement. Thus

    W=d w<16 w v^3.                                             (1)

This improves the previous v^8-based common-factor size bound, without a restriction on the numerator. The equality

    C-M^2=a M (bn-1)

also gives d|a(bn-1). The opposite reduced numerator is a'=(bn-1)/gcd(bn-1,p-1); the denominator in that quotient gcd is gcd(bn-1,M), because p-1=Mn and gcd(bn-1,n)=1. Since d is coprime to M, it follows that d|aa'. Writing g',A',W',d',w' for the opposite orientation, we therefore obtain

    w w' >= (AA')^(R-2)/(gg')^2.

This is a simultaneous necessary inequality, not an assumption that the orientations have equal denominators.

For q|A with q not dividing p-2, v_q(C-M^2)=v_q(a) follows from C-M^2=a(bp-a-2b) and gcd(a,b)=1. Since d|C-M^2 and W=dw, this yields the claimed local lower bound for w. If A is even then g=4 and v_2(a)=2+v_2(A); p-2 is odd. This proves the displayed 2-adic inequality.

For odd q|w and q|C-M^2, the same evaluation at -M works modulo q, including the integral basis because 2 is invertible. The inverse equation has right side divisible by q, hence Dz-y=0 modulo q. Both y,z and D,t are q-units, so Dz+y and z^2-w^2 are q-units. The product identity gives v_q(Dz-y)=v_q(D^2 t-c)=v_q(C-M^2). For 2|w, write e=v_2(A)>=1. The defect has valuation e+2. Evaluating the integral basis at -2A modulo 2^e gives 2^(e+1)|L-MB. The inverse equation has right side divisible by 8 because kappa=2 and w even (if v_2(w)=1 then kappa*w^2 is already divisible by 8). Consequently Dz-y=0 modulo 4. D,z,y are odd, so Dz+y has valuation exactly one, while t and z^2-w^2 are odd. The product identity gives v_2(Dz-y)=e+1, as asserted.

## 4. Uniform analytic bounds for any reduced denominator

Let F_R=2+8R^2/3+18R/5 and F'_R=2+12R^2/5+18R/5. For v-1>=4R^2, dividing the A19 real estimates by d gives

    (v-1)|Delta| < D w F_R,
    |z| < w(3R+3),

with F'_R replacing F_R when D>=5. In particular F_R<5R^2 for R>=2. Dividing the affine congruences by the unit d gives, with s=(-1)^R,

    y = s w(3D-4) mod M,
    Delta p^R = -4s w mod D (upper),
    Delta p^R = -4w mod D (complement).

When D>=5 and M>=w(6D-8), the least absolute allowed value of Delta is at least 2w(D-2), for either parity. Then

    v-1 < (5/6)F'_R < 4R^2,

a contradiction. The last inequality follows from 2R^2+3R+5/3<4R^2 for R>=2. Thus in the complementary orientation, where M>=D^2+a, D<6w (also true for D=3). In the upper orientation D^2<=v and |Delta|>=1 give D^2-1<DwF'_R if D>=5, hence D<wF'_R+1. The uniform upper bound D<6wR^2 follows as well.

Furthermore y<=Dw+|Delta|< (9/4)Dw, so

    |Dz-y| < Dw(3R+6).

Because h=d/gcd(d,2) divides this nonzero integer, we have

    A^R = d w < 2D w^2(3R+6).                                (2)

Using D<6wR^2 or D<6w respectively and 3R+6<=6R proves the two bounds in the statement. In particular small w forces A and R simultaneously into a small finite search, in contrast to just bounding the numerator.

## 5. Exact reduced-denominator cover

A19 already excludes w=1. A60 excludes every digit v<=200000 for both orientations and every numerator. Let 2<=w<=64. From (1) and A>=2 we obtain R<10+3 log_2(v). For k=floor(log_2 v)>=17, R<13+3k, and 4(13+3k)^2<2^k-1: the inequality holds at k=17 and propagates because the quadratic's successive ratio is less than two (indeed the stronger 4(13+3k)^2+1<2^k propagates directly). Thus v-1>=4R^2. Now 2^41>72*64^3*41^3, and 2^R/R^3 is strictly increasing for R>=4, so (2) forces R<=40. All digit estimates and denominator bounds of section 4 are applicable.

Enumerate w and R in these proved finite ranges. Set

    Dmax=max(3,floor(w F'_R)+1) (upper), 6w-1 (complement);
    A^R < 2 Dmax w^2(3R+6);
    w|A^R, d=A^R/w, h=d/gcd(d,2);
    a=gA for g in {1,2,4} with gcd(a,4)=g.

The 2-adic inequality and h<Dmax*w*(3R+6) give safe further filters. The global gap requires D>200000/(wF_R), and |Delta|<Dmax*w*F_R/200000.

For each |z|=1,...,w(3R+3)-1 coprime to w, set N0=z^2-w^2, and enumerate positive t|abs(N0) coprime to W. (The z=0 case is impossible for w>=2.) In the upper orientation, t=Gb with b positive, M=a+b=cK, v=D^2 G K, so enumerate b|t and c|a+b. In the complement, t=BH, b=D^2 B, M=cK, v=K H, and A26 proves c|(a+B)(a+4B), so enumerate B|t and those c. Require c coprime to a,t. Let N=c N0/t. The norm equation is Delta(2Dw+Delta)=N. Since y>0, the factor 2Dw+Delta is positive; Delta has sign N. Enumerate k=|Delta| dividing abs(N), with the preceding cap, and recover

    Delta=sign(N) k,  D=(N/Delta-Delta)/(2w).

Check odd D>=3, exact bounds, gcd(D,a)=gcd(D,Delta)=1, c|(D-1)(D-2), y=Dw+Delta>0, gcd(w,y)=1, d|D^2t-c and h|Dz-y for at least one sign of z. All these conditions are necessary, and ignoring other possible restrictions only enlarges the search. Recover M,b,K,v,p; enforce integrality, p odd and coprime to D, p>v+1, v>200000, large-digit gap, M gate and both affine residues. Finally the original scalar demands a square

    c^2 p^(2R)+4ct(m-2)((p+1)m-2)=(c U/D)^2,

where D|U. Check the right-side square condition modulo the listed primes 3 through 97. No compositeness or probable-prime test is used.

For w>=49 the rank-two subrange is omitted using A26's complete all-p D<=35000 Runge cover: at R=2, Dmax<=1204 (upper) and <=383 (complement), both well below 35000. All other ranges include rank two. This avoids repeating a large established census and is an explicit dependency of the threshold 64.

The following exact runs all terminated with status zero. Case counts enumerate (w,R,a), D counts are after the signed gates, profile counts after all remaining arithmetic filters. There was exactly one pre-square profile and no unresolved profile.

| w interval | min R | upper cases | upper D | upper profiles | comp cases | comp D | comp profiles |
|---|---:|---:|---:|---:|---:|---:|---:|
|2..16|2|239|385|0|2|5|0|
|17..24|2|363|28|0|7|0|0|
|25..32|2|2932|1635|1|159|524|0|
|33..40|2|1997|56|0|100|11|0|
|41..44|2|798|9|0|343|0|0|
|45..47|2|1032|23|0|585|7|0|
|48..48|2|536|24|0|302|1|0|
|49..53|3|235|183|0|134|111|0|
|54..58|3|132|37|0|75|9|0|
|59..64|3|289|2595|0|167|1810|0|

The single relaxed profile is upper (w,R,a,D,b,c,t,|z|,y)=(27,7,6,137,7,1,7,323,3701), v=243997,p=528659. Its required square is 14 modulo 17, impossible.

Reproduce with [small_den50.cpp](../sims/small_den50.cpp), blob 350154da61c32027f07e6cad9e40c378bcf912bc:

    g++ -O3 -std=c++17 small_den50.cpp -o small_den50
    for s in '2 16 2' '17 24 2' '25 32 2' '33 40 2' '41 44 2' \
             '45 47 2' '48 48 2' '49 53 3' '54 58 3' '59 64 3'; do
        ./small_den50 $s || exit 1
    done

All factorization is by an exact smallest-prime-factor sieve; divisor generation from factorizations is complete. There are no floating-point comparisons. The rank-bound proof gives conservative arithmetic limits: R<=40, w<=64, Dmax<260000, A^R<2^39, a<2^22, |z|<8000, |N0|<64 million. Upper c<=a+b with b<=|N0|; complementary c<36w^2. All enumerated |N| and divisor products fit signed 64-bit, the sieve index fits a signed int, and the final digit, gap and modular products are computed in signed 128-bit (v<2^38, M<2^44, p<2^82). The capped integer-power loop does not overflow because it stops at each step once the cap is reached. The finite proof is author-level, not a claim of independent verification.

Seven supporting integer identities are kernel-checked by Lean 4.36.0-rc2 with --error=hasSorry in [LinearDenominator50.lean](../sims/LinearDenominator50.lean), blob 5fd3c65699ce03c421706ca7591fd94e27bc5570; each reports only propext, Classical.choice and Quot.sound. These check the algebraic recurrences, root-defect, inverse-coordinate and norm factorizations, and Bezout cancellation, not the complete analytic argument or finite census.

## 6. Next frontier

Use the simultaneous denominators and exact signed prime valuations to constrain the large-numerator case. A promising direction is reducing the norm problem to one small signed linear factor with a prescribed prime-power part of D^2t-c, then using the opposite orientation before enumerating any remaining parameters. The original issue remains open; no new original problem or full mixed-prime classification is claimed.
