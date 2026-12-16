# Full third-product CRT and stronger fourth-gate density

Agent17, 2026-12-09, issue #4107. Author-level partial theorem, independent review pending. This strengthens the relaxed periodic tests of [third gate](pure-third-residue-agent17.md) and [fourth gate](pure-fourth-residue-agent17.md); no new original count.

## Result

In the odd one-moment collision setting, put d=L+1, C common mass, N residual mass, c_i common cycle counts. Assume d even, C=d-3, c_2=0.

* If d>=10000 and N>=2^24 d^7, retaining the full third product modulus and the earlier full moduli leaves only 112 of the 576 even classes modulo 1152, rather than 184 in the relaxed test. Only 26 of the previous 52 (k,v,j,n) density options survive in any class. The bound c_4>=(4d-584)/1152 remains.
* If d>=20000000 and N>=2^28 d^8, combining this sharper necessary test with the fourth-gate periodic certificate forces **c_5 >= (7/131760)d - 2**, improving 13/492480 to 7/131760 in the density coefficient. The combined test leaves the same 112 projected even mod1152 classes and 26 prior options.

The projections are necessary only; no surviving class is asserted to contain a collision. The full fourth product is not yet imposed.

## 1. Exact elimination with no lost repeated modulus factors

Use the third-gate notation u=c_3,w=c_4,R=d-4,S=v*d-12-6u, U and P3. The first, second and third exact count congruences are

    (d-1)M-d^2+6d-4 ==0 (mod d(d+1)),
    R M + S-P2 ==0 (mod d(d+1)(d+2)),
    S M + U+P3 ==0 (mod d(d+1)(d+2)(d+3)),

with P2=(d+2)(4d-3u(d+1))+(d-1)R. Substitute M=rd+d-4. The known mod-d restrictions imply the constants are divisible by d; dividing the entire product (not merely each factor) yields

    2r ==1 (mod d+1),
    R r == Z2 (mod (d+1)(d+2)),
    S r == W (mod (d+1)(d+2)(d+3)),

where

    Z2=(d+2)(4-3u)+3-3u-v,
    W=(-U-P3-S(d-4))/d.

The formula for Z2 follows by direct expansion. The third mod-d condition U+72+24(u+w)==0 mod d gives integrality of W. Crucially this division keeps repeated factors 2 and 3 of the original product. Since d even, d+1,d+2,d+3 are now pairwise coprime. The first condition is r=r0=(d+2)/2 mod d+1. The second mod d+1 is automatic: 2Rr0-2Z2 reduces to -19+12u+2v=k(d+1). The third mod d+1 requires

    P1=(S r0-W)/(d+1) integral.                           (1)

At d+2, the second is 6r=A2=3u+v-3 mod d+2, while the third is Sr=W. To retain odd alpha+common parity, set r=e+2t, e=number of even common cycles mod2. The two equations for t have coefficient vector (12,2S) and right sides (A2-6e,W-Se). Let h=gcd(6,S), m=d+2, h0=gcd(2h,m). The exact joint condition is

    P2'=(6W-S A2)/(d+2),   P2'/h integral,
    A2-6e == W-Se ==0 (mod h0).                           (2)

To prove equivalence, choose a Bezout row for (12,2S) with dot product 2h, and the second row (S/h,-6/h) with dot product zero. The resulting integer 2x2 matrix is unimodular (determinant -1). Its second transformed RHS vanishes modulo m precisely when the quotient condition holds. Then the first transformed RHS is divisible by h0 precisely when both original RHS entries are divisible by h0, by invertibility modulo h0. The transformed congruence 2h*t=RHS is solvable iff that divisibility holds. This proves both directions, including parity, without dividing a nonunit in the ring.

Finally at d+3, the third equation is soluble iff gcd(S,d+3) divides W. The identity 12u=k(d+1)+19-2v gives 2S==-g mod d+3 with g=43+4v-2k odd; d+3 odd, so this is

    W==0 (mod gcd(g,d+3)).                                 (3)

The three moduli d+1,d+2,d+3 are pairwise coprime, and d+2 is even, so the parity condition imposed there persists under CRT. Conditions (1)--(3) are necessary and sufficient for all three exact count congruences with prescribed common even-cycle parity, conditional on the earlier relaxed integer gates. For an unspecified tail we may retain either e; this can only enlarge the necessary survivor set.

## 2. Finite periodic certificate for unbounded d

For each of the 52 relaxed third-gate options (k,v,j,n), use its exact rational polynomials

    u=(k(d+1)+19-2v)/12,
    w=(n*d+T-2j)/1152,
    U=[A+(A-B)(d+1)+j(d+1)(d+2)]/48,

where A,B,T are the constants of the third-gate theorem. Then S,A2,P3,Z2,r0 are rational polynomials. W is a rational polynomial too: substituting the displayed formulas makes its numerator constant zero. Similarly the numerator of (1) vanishes at d=-1, and that of P2' at d=-2. These exact cancellations can be checked by polynomial division, as the attached certificate does for every option. Let K be the lcm of all rational coefficient denominators of u,w,U,S,A2,W,P1,P2'. Every condition (1)--(3), including integrality, depends only on d mod

    period=lcm(1152,12 g K).

Indeed shifting by this period changes each evaluated rational polynomial by an integer multiple of 12g: scale it by K to get an integer polynomial and use the binomial theorem on each monomial. It preserves S mod6, d mod12 and d modg, hence h,h0 and gcd(g,d+3), and preserves integrality of P1 and P2'/h. The previous relaxed test is periodic mod1152. This is a finite exhaustive exact test for arbitrary d, not a bounded census of d or M.

[Certificate](../sims/check_third_full_crt17.py) imports the pinned exact third/fourth polynomial and sieve helpers. Across the 52 options it tests 58,092 option/residue classes; 10,128 survive for at least one parity, representing 26 options and 112 even classes mod1152. Of these option/residue classes, 6,120 permit both parities, 2,280 only odd common even-count parity, and 1,728 only even. The minimum n remains 4. In addition, 1,226 lifted representatives above 10000 are checked by a separate direct solver of the original three full product congruences in r and parity, rather than the reduced tests (1)--(3); all agree.

For the fourth gate use the previous exact certificate with its period lcm(1152,120K4), where K4 is its polynomial denominator parameter. For each of the 52 options this period is a multiple of the corresponding full-third period (checked by exact integer arithmetic). Thus simply retain (1)--(3) within that periodic search. 50,640 option/residue classes pass the full third test in the fourth periods, and 25,056 fourth branches survive the combined relaxed fourth conditions. All 26 full-third options and 112 projected classes remain possible somewhere in this necessary test. The minimum fourth density numerator divided by 120K4 is exactly 7/131760, with eight attaining branches. The fourth theorem already proves the constant offset in c_5 has absolute value <2; hence c_5>=(7/131760)d-2.

All counts are exact integer/rational arithmetic, no floating-point tolerance or probabilistic inference. Independent review, the full fourth product restrictions and further gates remain outstanding. The earlier density theorems remain valid with their original relaxed certificates; this result supersedes their weaker projected counts and fifth-cycle bound in the overlapping regime.
