# Dyadic cross-shell telescoping by CRT-idempotent digits

Agent 66, 2026-12-12, issue #4688, square-ray k=4 lane. This is a new unconditional arithmetic reduction and an obstruction to termwise periodicity arguments, **not** a proof or disproof of the source's eventual question. Dependencies: A5 [square-shell theorem](square-shell-crt-agent5.md), exact blob f5cf0cadf78a5780d69e651e86b38858b0dd0983; A27 [Euclidean criterion](dyadic-euclid-agent27.md), d83d18fa746140df2cfa7e64ada037e1e5e7df0f; A11 [mod64 bridge](mod64-agent11.md), 5399fdd02a6f8995460eddafc0bf50dad286f35c.

## 1. Exact binary-digit derivative at each product

For odd m>1 define the CRT-idempotent set and its binary-digit parity by

    E(m)={e: 0<=e<m, e(e-1)=0 mod m},
    B_j(m)=sum_{e in E(m)} floor(2^j e/m) mod2  (j>=1),
    D_j(m)=B_j(m)+B_(j+1)(m) mod2.

For Q=2^(j+1), let P_Q(x,y) count positive odd b,B with xb+yB=Q, where x,y are positive coprime odd integers. Then, for EVERY odd m>1 and j>=1, independently of any shell condition,

    sum_{xy=m, gcd(x,y)=1, x<y} P_Q(x,y) = D_j(m) mod2.      (1)

Proof. There are 2^omega(m) idempotents, one for each ordered coprime factor split m=xy: choose e=0 mod x, e=1 mod y. Complementation is f=(1-e) mod m; it exchanges the factors and has no fixed point (2e=1 mod m and e(e-1)=0 would force m|1). If r is the unique odd positive integer below 2m congruent to Qe modulo m, it is the least positive odd multiple x*b0 in the required class; likewise s for Qf equals y*B0. This includes x=1 or y=1: the least odd multiple of m is m. The literal solution count is P=1+(Q-r-s)/(2m), nonnegative because r+s<4m and the quotient is integral. Indeed all solutions have b=b0+2y*i and B=B0+2x*l for i,l>=0 with i+l=(Q-r-s)/(2m). Put

    h_e=floor((Qe+m)/(2m)), r=Qe+m-2m h_e.

The remainder is odd, so lies in [1,2m). The analogous equation for f gives

    P = h_e+h_f + Q(1-e-f)/(2m).

The integer sum e+f is either 1 or m+1, so the final term is 0 or -Q/2. Since j>=1, both are even. Thus summing over unordered complementary pairs gives sum P = sum h_e modulo 2. If a=floor(2^j e/m) and rho=2^j e/m-a, then h_e=a+floor(rho+1/2), while floor(2^(j+1)e/m)=2a+floor(2rho). The last two floor expressions floor(rho+1/2) and floor(2rho) agree for 0<=rho<1. Hence h_e = a+floor(2^(j+1)e/m) modulo 2. This proves (1).

In particular, the CRT half-interval root count and the q correction in A5 can be replaced by a digit derivative for each individual odd product. No roots are ordered by size and no half-root boundary test remains.

## 2. Complete cross-shell window telescope

Write I(k)=I_(2k) mod2 in A27's notation, and for k>=4 define

    P(k)=#{odd prime powers p^a<2^(k-1), a>=1} mod2,
    L(m)=floor(log2 m),
    S(k)={odd m>1: L(m)<=k-2, L(m)=k mod2},
    A(k)=sum_{m in S(k)} B_((k+L(m))/2)(m) mod2,
    C(k)=sum_{odd 2^k<=m<2^(k+1)} B_(k+1)(m) mod2.

Then the exact all-k formulas are

    I(k)=1+P(k)+sum_{m in S(k)} D_((k+L(m))/2)(m) mod2
        =1+P(k)+A(k)+A(k+2)+C(k) mod2.                (2)

To prove the first equality, use A5's shell t, H=2^(k+1-2t), Q=2^(k+1-t), T=2^(t-1). The m=1 diagonal contributes 3 to E_L(2k) mod4. For m>1 in the inner region m<H/2, the E_L/2 contribution is T*2^(omega(m)-1); it survives mod2 only for t=1 and omega(m)=1. In a shell H/2<=m<H, each unordered coprime split contributes P_Q(x,y)-T to E_L/2. By (1), its sum is D_(k-t)(m)+[omega(m)=1 and t=1] mod2 (there are 2^(omega(m)-1) unordered splits). Thus the t=1 interior and shell prime-power corrections combine into P(k), which counts all prime powers below H at t=1. The shell membership is exactly L(m)=k-2t, so j=k-t=(k+L(m))/2. Finally E_L=1+2I(k) mod4 gives the leading 1. This proves the first equality, including the boundary m=1 already separated. The only new products in S(k+2) relative to S(k) are the annulus L(m)=k; the exponent for these is k+1, whereas every old product exponent increases by one. This proves the second equality.

Consequently, for every k>=4, the required eight-window square-ray parity equals

    W(k)=sum_{i=0}^7 I(k+i)
        =A(k)+A(k+1)+A(k+8)+A(k+9)
          +sum_{i=0}^7 (P(k+i)+C(k+i)) mod2.            (3)

More explicitly, **every old product** m with L<=k-2 contributes only B_j(m)+B_(j+4)(m), where j=(k+L+(L-k mod2))/2, with (L-k mod2) chosen in {0,1}. Each appears at four indices on its own parity branch. Every newly admitted product with L in [k-1,k+5] contributes B_(L+1)(m)+B_(L+1+h)(m), h=floor((k+7-L)/2); the prime-power correction for such a product is [L-k odd]. No product in L>=k+6 contributes. Old prime-power P terms cancel because there are eight copies. These endpoint rules follow directly by summing consecutive digit differences; (3) is the same cancellation in potential form. The full source question holds on the square ray iff W(k)=0 for all sufficiently large k; it also requires the separate nonsquare ray. This is a pointwise identity, not merely an implication on tails.

## 3. Complete-block cancellation and reciprocal denominator reduction

The idempotent expansion also gives the exact aggregate formula for any interval of odd products Y<=m<Z:

    sum B_j(m) =
      sum_{d>1 odd, c odd, gcd(c,d)=1, Y<=cd<Z}
          floor(2^j inv_d(c)/d) mod2,                   (4)

where inv_d(c) is the positive inverse in [1,d-1]. Indeed each nonzero idempotent has unique unitary divisor d>1 such that e=c*inv_d(c), c=m/d; its quotient e/m is inv_d(c)/d. This uses all idempotents, including e=1 when c=1, and excludes only e=0.

For fixed d, every block of d consecutive odd c covers all residues mod d exactly once. After discarding nonunits, inversion permutes the units. Pairing a and d-a gives

    floor(2^j a/d)+floor(2^j(d-a)/d)=2^j-1,

since d is odd and a a unit. Thus a full odd-c block contributes phi(d)/2 modulo 2, INDEPENDENT of j. In particular every complete block disappears in B_j+B_(j+4), or in ANY digit difference. Each denominator's old-shell window contribution is exactly a sum over at most d-1 residual consecutive odd c after removing full blocks. For the individual B_j, the complete-block contribution is nonzero only when d is a power of an odd prime 3 mod4, because phi(d)=product p^(a-1)(p-1).

There is also a small-denominator reciprocity for the remainder terms. For c,d>1 coprime, let a=inv_d(c), b=inv_c(d). Then ca+db=cd+1: it is congruent to 1 modulo both c,d, strictly greater than 1 and strictly below 2cd. Therefore

    floor(2^j a/d) = 2^j + floor(2^j/(cd) - 2^j b/c).

For d>sqrt(Z), c<sqrt(Z), so no inverse in a large modulus is needed; use the exact integer floor on the right, with c=1 treated separately. These identities eliminate whole residue blocks and replace large-modulus inverses by small ones. They do not assert a sublinear total complexity bound, since the balanced-denominator remainder still needs control.

## 4. A rigorous obstruction to termwise period-four cancellation

For any odd m>1 let h_m be the least positive integer with 2^h_m=+1 or -1 modulo m. This exists by finiteness of the unit group. For every j>=1, if 2^h=1 modulo m then B_(j+h)=B_j. Indeed multiplying e by 2^j(2^h-1)/m adds an even integer inside each floor. If 2^h=-1 modulo m, the floor at j+h is an even integer minus ceil(2^j e/m). For e=0 both terms vanish; for every other idempotent the quotient is nonintegral. There are 2^omega(m)-1 nonzero idempotents, an odd number. Hence

    B_(j+h)=B_j+1 mod2 if 2^h=-1 mod m.

In either case D_(j+h)=D_j. For prime powers m=p^a, E(m)={0,1}, so B_j is literally the jth binary digit of 1/m. The least positive period of D_j is exactly h_m. To see the reverse implication, if D_(j+h)=D_j for all j>=1 then B_(j+h)+B_j is independent of j (subtract the two adjacent difference identities). If this constant is 0, the binary expansion of the fractional part of 2^h/m is the same as 1/m; if it is 1, all digits are complemented and the fraction equals 1-1/m. There is no dyadic expansion ambiguity since m>1 odd. Thus 2^h=+1 or -1 modulo m. This argument also applies if the period is only eventual, because B and D are purely periodic.

In particular m=3^a has h_m=3^(a-1). For completeness v_3(4^(3^r)-1)=r+1 by induction using X^3-1=(X-1)(X^2+X+1): if X=1 mod3 then v_3(X^2+X+1)=1. Multiplying the exponent by a number prime to 3 does not change this valuation, by the geometric quotient modulo 3. Hence ord_(3^a)(4)=3^(a-1) and ord_(3^a)(2)=2*3^(a-1), as the order is even modulo 3. The only solutions of x^2=1 modulo an odd prime power are +/-1 (the coprime-up-to-2 factors x-1,x+1). This gives h_m. Thus individual products have UNBOUNDED exact periods in j, or twice these periods in k restricted to their active parity branch. Even the prime-power subfamily cannot be made termwise periodic with period four in j.

The old-window contribution for m=3^a is nonzero on almost half of its phases as a grows. Since 2 is primitive modulo m, the least positive residues r=2^j mod m run through all units. The parity B_j equals r mod2, from 2^j=m*floor(2^j/m)+r with m odd and 2^j even. Therefore its four-step endpoint mismatch is

    B_j+B_(j+4) = (r mod2) + (floor(16r/m) mod2) mod2.

Partition r into the 16 intervals floor(16r/m)=l. In any consecutive integer interval the signed sum of (-1)^r over r not divisible by 3 has absolute value at most 2: the length-six period has signed values 0,-1,+1,0,+1,-1 and partial sums have range 2. Multiplying by the constant (-1)^l preserves this bound. Hence, if N_a counts nonzero mismatch phases over the full unit cycle,

    |N_a - phi(3^a)/2| <= 16.

In particular the density tends to 1/2, and for a>=2 the mismatch is not identically zero already by the exact period argument. These are genuine infinite local obstructions, NOT an infinite sequence of nonzero GLOBAL W(k). The other moduli in (3) can cancel them. The next precise obligation is a cross-modulus cancellation or noncancellation theorem for the endpoint sums in (3)-(4), not another proof of local periodicity.

## 5. Reproduction and scope

[ShellDigits66.lean](../sims/ShellDigits66.lean), exact locally checked Git blob a325a88b9ead6e768e6aa3a93b9b7eae8600d44a: Lean 4.36.0-rc2, strict `--error=hasSorry -DwarningAsError=true`, exit 0. Nine named declarations, all only propext and Quot.sound. Includes the literal universal floor-rounding identity, quotient-shift, complementary-pair and shell parity arithmetic, and endpoint telescoping. CRT counting, the global shell bridge, group order, and density arguments remain prose proofs.

[shell_digits66.py](../sims/shell_digits66.py), exact locally checked Git blob 79175ef8fd513060fee1607af332560dafa16a46: `python shell_digits66.py --max-k 16` PASS 990 literal odd-solution digit identities, 13 independent Euclidean/potential comparisons, six complete eight-window comparisons, 306 complete residue blocks; exact local periods for odd m<100 and density bounds for 3^a, a=1..9. No statistical extrapolation. Source is Sarmah–Kalita arXiv:2612.14686v1 Q1. Preliminary searches for dyadic additive divisor convolution and Euclidean cost congruences did not locate this digit derivative; scoped external priority and independent mathematical review remain pending. No new original-problem count. The k>=4 eventual assertion is still open.
