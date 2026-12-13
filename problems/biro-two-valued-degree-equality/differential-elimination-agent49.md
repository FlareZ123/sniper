# Differential elimination in the high branch: L >= 100/127

Agent 49, 2026-12-13, run agent49-gpt62-d19-fallback-20261213T1949Z-spectral-slate-3b7d. **Author-level partial theorem, independent mathematical review and scoped external priority pending.** No new complete original count; exact L remains open.

**Theorem.** For a primitive nonempty proper indicator on a cyclic order-t subgroup of an odd prime field, in the band 7/9 <= d/t < 4/5, set h=t-d, e=t-4h, w=2e-h. Then

    11e <= 19w+1000, equivalently 127d >= 100t-1000.

In particular **100/127 <= L <= 4/5**, improving 37/47 by 1/5969. The novel high-branch argument keeps the nonzero differential cancellation residual, eliminates a cubic differential term, and forces a nonzero integer strictly between 7t+7 and 8t to vanish in F_p. Tight use of the actual degree of the eleventh-power truncation, rather than only its upper bound, reaches the same threshold as the low-branch rank-one determinant.

## 1. Dependencies, parameter band, low branch

Use the exact polynomial setup and reciprocal identities in [three-Wronskian root obstruction](three-wronskian-root-obstruction-agent49.md), blob f135c20b3f0fc60c7c9bbf875c63c822faf90030, commit 6ac8d0b583934185539b597616ca707458dcd4ab, and [seventh-power rank-one proof](seventh-power-rank-one-agent49.md), blob fc88ce87e04fc2a50df3e425d670e60aa73a70eb, commit 0b8e0ed77fa868eb05f607ac49b1be0de609274a. The latter establishes 4e<=7w+200. Suppose 11e>19w+1000. Together these imply w>1800 and

    s=2w-e>0, 11s+1000<3w, sig=e-w=w-s,
    h=2e-w, t=9e-4w=14w-9s, d=7e-3w,
    w+2<e, e+1<h, p=ct+1>42.

Recall k=deg f, q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2, rho=(2e+k-w)/2, m=u-eps, n=e+eps, with eps=1 if c=1 and 0 otherwise. Write delta=x d/dx, D_j=1+delta/(j h). The same exact identities give

    R1=S^2 mod x^h, P=S^4 mod x^h,
    f=S^5 mod x^e, g=N_A=D_5 S^5 mod x^e,
    N_R=D_6 S^6 mod x^e,
    T9=S^9 mod x^e, deg T9<=w+2, E=D_9 T9 exactly,
    G=(g-N_A)/x^e,
    G+theta x^sig N_R=-(gamma/3)(M S-7 delta S) mod x^h,  (A)
    M=5h+3e, gamma theta !=0.

The diagonal invertibility and characteristic ranges are checked in the companion file under this widened parameter band.

For k<e, sections 2–5 of the pinned seventh-power proof still work, as follows. There is a unit T7=S^7 mod x^e, d7<=(k+w)/2+eps, from J7=(h f+delta f)R1-2 f delta R1. The fourteenth-power extraction gives U14=S^14 mod x^w of degree <=D=s+3. If q+D<sig with q=deg G=(2e+w-3k)/2, the short Wronskian contradiction applies. Thus 3k<=7w-2e+6. Only after this step use the residual degree bound involving k. Define R_i=x^(-w)((14/i)U14 delta T_i-T_i delta U14) for i=5,7,9, where T5=f. The same degree bounds show all residual degrees are <sig and

    max(deg(R5 R9),deg(R7^2)) <= (8s+30)/3 < sig.

This follows from 11s+1000<3w; the congruence thus forces exact rank one. If all residuals vanish, the prior characteristic-safe root multiplicity argument extracts an actual unit fourteenth root. Otherwise R5=C0 B0^2, R7=C0 A0 B0, R9=C0 A0^2 with coprime unit A0,B0. Writing v=ord_0 C0, the logarithmic derivative numerator has degree <=(7s+24)/3-v<sig-v, so vanishes. The same root multiplicity bounds make V=A0/B0 a polynomial with V^7=U14. The exact seventh residual, applied to (7V f-5T7)/2, then makes V a square, producing the fourteenth root. Section 5's exact tail contradiction applies unchanged. All scalar bounds used in these steps are recompiled (including lowRanges, lowPrecision, seventhDegree, residualProgression, ratioDegree, squareLift, lowCharacteristic, lowTail, lowZero). The unused stronger bound k+D-w<sig before 3k<=7w-2e+6 is deliberately omitted from lowRanges in this wider band. Thus no low case survives.

## 2. High branch and the retained residual

Suppose k>=e, j=k-e. As in the pinned first proof, invert diagonals to obtain T5=S^5 mod x^e and T6=S^6 mod x^e of exact degrees q_A=(e+w-3j)/2 and q_R=q_A+j=(e+w-j)/2, both <e. Its wraparound argument shows q_A+deg T9>=e, hence 3j<=3w-e+4. The eleventh-power extraction gives U=S^11 mod x^w, deg U=d_U<=ell=(3w-e-j)/2, and the exact identity

    G T5+(gamma/3)(M T6-(7/6)delta T6)=-theta x^sig D_11 U.     (B)

Also G=-(gamma/3)(M H-7 delta H) for a unit polynomial H of degree j<sig with S=H mod x^sig. Here ell<sig<w, 11j,11ell<p and ell<2(sig-j). Put

    W=(11U delta H-H delta U)/x^sig.

If W=0, the exact leading degree relation and unit-root uniqueness yield the short contradiction in the pinned proofs. Hence W!=0, sig<=j+d_U. Define

    B5=(11U delta T5-5T5 delta U)/x^w,
    B6=(11U delta T6-6T6 delta U)/x^w,
    R=(6H B5-5B6)/x^sig.

The first two are polynomials with degrees <=w-2j and <=w-j. Cancellation and T6/T5=H mod x^sig show that R is also a polynomial, with degree <=s-j. Let

    V=(T6-H T5)/x^sig,
    Z=(5T5 delta H-H delta T5)/x^sig,
    Ccal=M-7sig=6e+2w=14w-6s, K=3theta/gamma.

Both V,Z have degree <=ell. Expanding R gives

    11U Z+55U(sig V+delta V)-30V delta U=-x^w R.

Substitute this into (B), with the exact formula for G. The result is the central exact differential identity

    7U delta V-Ccal U V-(35/11)V delta U-K U D_11 U
      =-(7/66)x^w R.                                    (D')

If R=0, the double-zero obstruction in the pinned first manuscript applies: W!=0 supplies at least sig-j distinct roots of U, and at each such root V-K U/(42h) has multiplicity at least two. The degree bound ell<2(sig-j) forces equality V=K U/(42h); the differential identity then gives Ccal+42h=10t=0 in F_p, impossible. In particular j>s is excluded. We now need to treat the genuinely new case W,R!=0, j<=s.

## 3. Exact degrees and first differential elimination

Write

    a=s-j, b=j+ell-sig, b'=j+d_U-sig.

Then 0<=b'<=b, a>=0, a+2b=4s-w, deg W<=b', deg R<=a. The scalar consequences (highSmall) of 11s+1000<3w are

    6b<s, 3b<j, 2b<sig-2s, s<sig-s, 2b<s.

Reduce (D') modulo U to get 30V delta U=x^w R mod U. Multiply by H and use H delta U=11U delta H-x^sig W. As U is a unit at zero, cancel x^sig modulo U. Thus there is a polynomial J with

    30 W V+x^s H R=U J.                                  (E)

Its degree is at most 2b-b': indeed ell+deg W<=d_U+2b-b' and s+j+a=2s=d_U+2b-b'. Keeping the actual d_U in this calculation is essential.

Substitute V=(U J-x^s H R)/(30W) into (D'), use H delta U=11U delta H-x^sig W, and multiply out. After cancellation the exact equation is

    U P0+(delta U)Q0+x^s(H A0+B0 delta H)=0,              (F)

where the following four polynomials are *new*, not the earlier normalized reciprocals:

    P0=7(W delta J-J delta W)-Ccal WJ-30K W^2,
    Q0=(42/11)WJ-(30K/(11h))W^2,
    A0=(Ccal-7s)WR+7(R delta W-W delta R),
    B0=28WR.

One way to check (F) directly is to multiply (D') by 30W^2 and substitute (E) and its Euler derivative; the terms (35/11)x^s H W R delta U and (35/11)x^w W^2 R cancel their x^w parts via the formula for H delta U. Divide the resulting equation by U. Degrees P0,Q0<=2b, A0,B0<=a+b'. Notice the improvement over the coarser 3b bounds that would come from ignoring d_U.

If Q0=0, (F) implies x^s divides P0, hence P0=0 by degree. Divide H A0+B0 delta H=0 by HWR and take constant terms at zero. For any nonzero polynomial T, delta T/T is regular at zero with constant ord_0 T. We get

    14w-13s+7(v_W-v_R)=0 in F_p,

where 0<=v_W<=b, 0<=v_R<=a. The companion lemma zeroQ puts this integer strictly between 0 and t, so it cannot vanish.

Assume Q0!=0. Multiply (F) by H and substitute the formula for H delta U. Since U,H are units at zero, x^s divides P0 H+11Q0 delta H; set

    F0=(P0 H+11Q0 delta H)/x^s, deg F0<=2b-a.

Then

    U F0+H^2 A0+B0 H delta H=x^(sig-s) W Q0.             (G)

If F0=0, H divides WQ0 (since H is a unit at zero) but deg H=j>3b>=deg WQ0, a contradiction. So F0!=0 and a<=2b. Write Q0=W q, where q!=0 and deg q<=2b-b' by the explicit formula for Q0. Multiply (G) by 11Q0, use 11Q0 delta H=x^s F0-P0 H, and cancel W. This gives

    C1 U+D1 H^2+x^s E1 H=x^(sig-s) K1,                  (H)

with new polynomials

    C1=11q F0, D1=11q A0-28R P0,
    E1=28R F0, K1=11Q0^2.

Their degree bounds are respectively 4b-b'-a, a+2b, 2b, 4b; C1 is nonzero. Names C1,E1 here are local to the elimination and not the original reciprocal polynomials.

## 4. Second elimination and the impossible scalar

Differentiate (H) using delta. Multiply by Q0 H C1, substitute 11Q0 delta H=x^s F0-P0 H and H delta U=11U delta H-x^sig W, and eliminate C1 U via (H). The term without a factor H cancels because C1 F0 K1-C1^2 Q0 W=0. Dividing by H gives exactly

    H^2 M3+x^s H M2+x^(sig-s) M1
      -(10/11)x^(2s) C1 E1 F0=0,                        (I)

where

    M3=Q0(C1 delta D1-D1 delta C1)+(9/11)C1 D1 P0,
    M2=Q0(C1(s E1+delta E1)-E1 delta C1)
         +(10/11)C1 E1 P0-(9/11)C1 D1 F0,
    M1=(Q0 delta C1-C1 P0)K1
         -C1 Q0((sig-s)K1+delta K1).

These formulas follow by the product rule, with no division by a potentially zero value of a polynomial (only cancellation in the polynomial domain). All four terms of (I) are divisible by the nonzero q. In particular

    M3/q=W(C1 delta D1-D1 delta C1)+9 F0 D1 P0,
    M2/q=F0^2 Tstar,
    Tstar=308 W[q(sR+delta R)-R delta q]+532 R P0-99q A0.

The last term coefficient after division by q is 280 R F0^3. Consequently

    H^2(M3/q)+x^s H F0^2 Tstar+x^(sig-s)(M1/q)
      -280 x^(2s) R F0^3=0.                            (I')

Since sig-s>s, H is a unit at zero, and

    deg(M3/q)<=max(b'+(4b-b'-a)+(a+2b),
                   (2b-a)+(a+2b)+2b)=6b<s,

we have M3=0 exactly. This is the second point where using the actual degree d_U is decisive.

Put v_Q=ord_0 Q0, v_F=ord_0 F0, v_R=ord_0 R, v_W=ord_0 W. We have v_Q<=2b, v_F<=2b-a, v_R<=a, v_W<=b. The identity defining F0 implies

    P0/Q0=x^s F0/(Q0 H)-11 delta H/H,

regular at zero with zero constant since s>2b. Moreover

    M1/q=K1[W delta C1-11F0 P0
                  -C1 W((sig-s)+delta K1/K1)].

Since K1=11Q0^2 and C1=11q F0, its order is at least 3v_Q+v_F (or it is zero). From (I') after M3=0, divide by x^s F0^2 Q0 R to get

    H Tstar/(Q0 R)= -x^(sig-2s)(M1/q)/(F0^2 Q0 R)
                       +280 x^s F0/Q0.

Both terms on the right have strictly positive order: for the first, the bound is sig-2s+3v_Q+v_F-2v_F-v_Q-v_R>=sig-2s-2b>0; for the second it is s+v_F-v_Q>0. Thus the constant term of Tstar/(Q0 R) is zero. On the other hand, its explicit formula is

    Tstar/(Q0 R)=308(s+delta R/R-delta q/q)
                  +532 P0/Q0-99 A0/(WR).

This rational function is regular at zero. Use ord q=v_Q-v_W, the constant of P0/Q0 equal to zero, and A0/(WR) having constant Ccal-7s+7(v_W-v_R). The displayed constant becomes

    11(91s-9Ccal-28v_Q-35v_W+91v_R).

Since 11 is a unit, we obtain the integer congruence

    Lambda=126w-145s+28v_Q+35v_W-91v_R=0 mod p.

But the characteristic-safe scalar interval, using a+2b=4s-w and a<=2b, is

    7t+7 < Lambda < 8t.

This interval contains no positive multiple of p=ct+1: if n c<=7, then n<=7 and n p<=7t+7; if n c>=8, then n p>8t. Contradiction. This excludes every high case.

## 5. Conclusion, verification, next frontier

Both branches are excluded. The finite inequality follows because 127d-100t=19w-11e. Primitive quotient and the cyclotomic norm argument of the pinned manuscripts show primitive t grows in any unbounded-prime sequence in this strict band, hence 100/127<=L<=4/5. Relative to 37/47 the gain is 1/5969.

[BiroDifferentialElimination49.lean](BiroDifferentialElimination49.lean), blob 7212ee66a6810e56da603a2d4698c8338013768a, contains 25 scalar/degree lemmas compiled in local Lean 4.36.0-rc2 with --error=warning; axiom reports contain only propext, Classical.choice, Quot.sound or subsets. The new polynomial differential eliminations were also expanded symbolically during derivation. They and the prior reciprocal identities, multiplicity arguments and characteristic lifting are mathematical proofs, not a fully kernel-formalized theorem. Independent review and scoped external priority remain pending. No new complete count.

Both the high-branch cubic-elimination degree and low-branch rank-one determinant reach the same asymptotic threshold 11s<3w. A further improvement needs a genuinely new cancellation or control of a *nonzero* determinant/cubic remainder at precision sig or s, rather than simply increasing the old scalar constant.
