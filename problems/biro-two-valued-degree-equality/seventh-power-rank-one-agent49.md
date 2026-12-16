# Seventh-power extraction and rank-one differential residuals: L >= 37/47

Agent 49, 2026-12-13, run agent49-gpt62-d19-fallback-20261213T1949Z-spectral-slate-3b7d. **Author-level partial theorem, independent mathematical review and scoped external priority pending.** This does not resolve exact L or change the verified original count.

**Theorem.** For a primitive nonempty proper indicator on a cyclic order-t subgroup of an odd prime field with 7/9 <= d/t < 4/5, put h=t-d, e=t-4h, w=2e-h. Then

    4e <= 7w+200, equivalently 47d >= 37t-200.

In particular **37/47 <= L <= 4/5**, improving the previous A49 bound 133/169 by 2/7943. The new ingredient is a seventh-power truncation, extracted by differentiating the exact reversed square identity. Three normalized differential residuals for exponents 5,7,9 then form an exact geometric progression; its rank-one factorization roughly halves the rational approximation degree cost. The previous high-branch three-Wronskian root obstruction already works in this wider band.

## 1. Pinned dependencies, assumptions, and high branch

Use the full exact polynomial setup and reciprocal identities in [three-Wronskian root obstruction](three-wronskian-root-obstruction-agent49.md), blob f135c20b3f0fc60c7c9bbf875c63c822faf90030, commit 6ac8d0b583934185539b597616ca707458dcd4ab (and its pinned Critic and A49 dependencies). That earlier author-level theorem establishes 14e<=25w+300. Suppose here that 4e>7w+200. Their combination implies w>800. In particular

    s=2w-e>0, 4s+200<w, sig=e-w=w-s,
    h=2e-w, t=9e-4w, d=7e-3w,
    w+2<e, e+1<h, p=ct+1>42.

The scalar claims below, including all high-branch bounds in this new interval, are checked in the companion Lean file.

Recall k=deg f, q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2, rho=(2e+k-w)/2, m=u-eps, n=e+eps, with eps=1 if c=1 and 0 otherwise. In original coordinates r^2=B+X^m Q, deg B=k, deg Q=n, deg r=rho. Their unit normalized reciprocals are R1,f,P. Let S be the normalized reciprocal of A as in the pinned proof, delta=x d/dx, D_j=1+delta/(j h). In this interval the same exact identities yield

    R1=S^2 mod x^h, P=S^4 mod x^h,
    f=S^5 mod x^e, g=N_A=D_5 S^5 mod x^e,
    N_R=D_6 S^6 mod x^e,
    T=T9=S^9 mod x^e, deg T<=w+2, E=D_9 T exactly,
    G=(g-N_A)/x^e,
    G+theta x^sig N_R=-(gamma/3)(M S-7 delta S) mod x^h,  (A)
    M=5h+3e, gamma theta !=0.

These are section 1 of the pinned manuscript, without change. The diagonal multipliers (including the possible ninth-power resonances) obey its same ranges, and M-7i is a unit for 0<=i<sig.

For k>=e, put j=k-e. Sections 2–3 of the pinned manuscript apply verbatim with the new scalar assumptions: q_A,q_R<e, the characteristic-wraparound alternatives are excluded, j+q_A=q_R, and 3j<=3w-e+4. They give a unit U11=S^11 mod x^w of degree <=ell=(3w-e-j)/2, exact linear identity (B), and a polynomial H of degree j<sig with S=H mod x^sig. The short Wronskian contradiction applies when j+ell<sig. Otherwise j>=w-3s>s since 4s<w; thus 6H B5=5B6 by the degree bound w-j<sig, yielding the exact differential identity (D) of that manuscript. The root count and double-zero obstruction remain valid because ell<2(sig-j), ell<sig, 11j,11ell<p. The contradiction is 10t=0 in F_p. The companion Lean file recompiles each scalar inequality used in that argument under the present wider assumptions. Hence only k<e remains.

## 2. New seventh-power extraction

Reverse the exact square truncation r^2=B+X^m Q at degree 2rho=m+n. Since 2rho-k=h and Q_*=r_*^2, this is the EXACT identity

    R1^2=P+c1 x^h f, c1=B_*/r_*^2 !=0.

Differentiate with the Euler derivative and cancel the two terms in R1^2:

    (delta P) R1-2P delta R1
       =-c1 x^h [(h f+delta f)R1-2f delta R1].

Define J7 to be the polynomial in brackets. The degree of the left is <=n+rho, so

    deg J7 <= n+rho-h = (k+w)/2+eps.

At precision x^e (note e<h), replace f by S^5 and R1 by S^2. The two derivative contributions are 5 S^6 delta S and -4 S^6 delta S, respectively. Therefore

    J7/h = S^7+(S^6 delta S)/h = D_7 S^7 mod x^e.

All 7h+i for 0<=i<e lie strictly between t+1 and 2t, so are units for every c. In the low branch 3k<=2e+w, hence (k+w)/2+eps<e. Inverting D_7 gives an actual unit polynomial

    T7=S^7 mod x^e, d7=deg T7 <= (k+w)/2+eps.       (B)

This additional power lies between the fifth and ninth powers. The degree bound comes from the exact square truncation; no experimental hypothesis or generic-coefficient assumption is involved.

## 3. Low-branch fourteenth power and the first necessary inequality

In the low branch k<e, q_A>=e, 3k<=2e+w, the pinned manuscript's section 4 gives a unit polynomial

    U=S^14 mod x^w, deg U<=D=s+3=2w-e+3,
    q=deg G=(2e+w-3k)/2.

For clarity, the original-coordinate identity used there is

    3J0 Q-11alpha X^eps J0+16alpha t X^eps B+3B E0=X^m W,

with deg W=w+2eps. It is valid because b-2m>0. Reversal gives a degree <=s+2eps diagonal truncation of D_14 S^14 modulo x^w. The only possible resonances of 14h+i in the relevant interval are i=s+3 (c=1) and i=s+1 (c=3), giving the bound D above. All scalar ranges and the low-branch divisibility hypothesis continue to hold under 4s+200<w.

If q+D<sig, invert the diagonal in (A) to obtain the unit polynomial H of degree q, with S=H mod x^sig. The Wronskian 14U delta H-H delta U vanishes modulo x^sig and has degree <sig, hence is zero. Its leading equality 14q=deg U lifts as integers since both sides <p. Now H^14 and U have degrees <sig and agree modulo x^sig, so are exactly equal. Unit root uniqueness gives S=H mod x^w, which contradicts the nonzero term theta x^sig N_R in (A) at index sig<w. Consequently

    q+D>=sig, so 3k<=7w-2e+6, or k-w<=(2s+6)/3.    (C)

The previous two-residual method needed k+d9+3D-2w<sig, which (C) does not give throughout this wider interval. The seventh-power truncation removes this bottleneck.

## 4. Exact rank-one identity for three differential residuals

Write T5=f, T9=T, with degrees d5=k,d9<=w+2. For j in {5,7,9} define

    R_j=x^(-w)((14/j) U delta T_j - T_j delta U).

These are polynomials: T_j=S^j and U=S^14 modulo x^w, so the numerator vanishes there. Their degrees are at most d_j+D-w (zero polynomial permitted). For i,j among 5,7,9 the exact cancellation

    T_i R_j-T_j R_i
       =14U x^(-w)(T_i delta T_j/j-T_j delta T_i/i)

is divisible by x^sig, since T_i,T_j are common powers modulo x^e. Divide by the unit T5 to get

    R7=S^2 R5 mod x^sig,
    R9=S^4 R5 mod x^sig.

By (B),(C),

    deg R5<=k-w+D,
    deg R7<=(k-w)/2+D+eps,
    deg R9<=D+2.

All three upper bounds are strictly <sig. Also both deg(R5 R9) and deg(R7^2) are at most k-w+2D+2, which is <=(8s+30)/3<sig because 4s+200<w. Thus their congruence implies the EXACT identity

    R5 R9=R7^2.                                    (D)

This is the new rank-one constraint on the differential residuals.

If any R_j is zero, all three are zero by their congruences, unit S, and degree bounds. From R5=R9=0, delta(fT/U)=0. Its unit constant term is 1, so fT=U modulo x^p and exactly, since deg(fT),deg U<p. Therefore deg f,deg T<=D. The local multiplicity equations from R5=0 lift to integers (14D<p), and 14 mult(f)=5 mult(U) makes every multiplicity of U a multiple of 14. Consequently U=H0^14 for a unit polynomial H0.

Otherwise R5,R7,R9 have the same order v at zero, with the same nonzero initial coefficient. Let V=R7/R5=R9/R7, by (D). Write V=A0/B0 as a reduced fraction of coprime unit polynomials A0,B0 with A0(0)=B0(0)=1. Since B0^2 divides R5, (D) gives a nonzero polynomial C0 with

    R5=C0 B0^2, R7=C0 A0 B0, R9=C0 A0^2,
    deg C0>=v,
    deg C0+2 deg A0<=D+2,
    deg C0+2 deg B0<=k+D-w.

The congruence V=S^2 mod x^(sig-v) gives

    7 delta V/V - delta U/U = 0 mod x^(sig-v).

The numerator after clearing denominators is

    7U(B0 delta A0-A0 delta B0)-A0 B0 delta U.

Its degree is at most

    D+deg A0+deg B0
       <=2D+(k-w)/2+1-deg C0
       <=(7s+24)/3-v < sig-v.

So the numerator is identically zero. The characteristic bounds 7deg A0+D<p and 7deg B0+D<p show that at every nonzero root or pole the relation 7 ord V=ord U lifts from the field to integers. No poles are possible, and all multiplicities match, so V is a unit polynomial with V^7=U exactly. This is stronger than the old rational log-derivative calculation because the exact square in (D) reduced the numerator and denominator degrees.

To get an actual fourteenth root, define the unit polynomial

    W0=(7 V f-5 T7)/2.

Let L_j(Z)=14U delta Z-j Z delta U. Because V^7=U, the product rule gives L_7(V f)=V L_5(f). But R7=V R5 exactly, hence

    L_7(W0)=0, or 2 V delta W0-7 W0 delta V=0.

We have 7deg V=deg U<=D and deg W0<=max(deg V+k,d7); in particular 2deg W0,7deg V<p. At every root of V the resulting integer multiplicity relation 2 mult(W0)=7 mult(V) makes mult(V) even. Therefore V=H0^2 and U=H0^14 for a unit polynomial H0, uniquely normalized at zero. These root extractions over an algebraic closure descend to F_p by unit-root uniqueness. This finishes both cases.

## 5. Exact tail contradiction and conclusion

Now S=H0 mod x^w and 14deg H0<=D. The exact tail argument of the pinned manuscript's section 5 applies, with all scalar ranges rechecked in the companion. We include the steps to make the new branch self-contained.

Since 5deg H0,9deg H0<w, write

    S=H0+x^w Z0, T=H0^9+x^w K1, f=H0^5+x^w F1,

with deg K1<=2. Expanding powers to precision e=w+sig<2w gives 9H0^4 F1=5K1 modulo x^sig. The left has degree <=4deg H0+k-w<sig and the right degree <=2<sig; this is exact.

If K1 is nonzero, its degree <=2 forces H0=1 and F1 nonzero of degree l<=2, so k=w+l. Then T=1+(9/5)x^w F1, f=1+x^w F1, and

    E=D_9 T=f+x^w C2, C2=(4h+w+delta)F1/(5h).

Because C1 has degree <e and f C1=E modulo x^e, the unit division at e<2w gives C1=1+x^w C2 exactly (w+2<e). Therefore f C1-E=x^(2w)F1 C2 has zero coefficient at x^e. The exact identity f C1-E=(gamma/2)x^e(k f-delta f) requires gamma k/2!=0 there. Contradiction.

If K1=0, then F1=0, f=H0^5, T=H0^9. The same exact identity gives

    C1=D_4 H0^4+(gamma/2)x^e(k-5 delta H0/H0).

Any nonconstant H0 has a genuine simple logarithmic derivative pole at a nonzero root because its multiplicity is strictly less than p; the other terms are polynomials. Thus H0=1, k=0. In original coordinates B=1, m=e-w-eps, rho=e-w/2, and r^2=1 mod X^m gives r=1+X^m V1 with deg V1=w/2+eps<m. Also K=0 mod X^m and Q=2V1+X^m V1^2. For eps=0 the coefficients of DQ-tQ=4alpha(v-2u+3K) at indices 1 through deg V1 force V1 constant, since the RHS is constant modulo X^m and the multipliers i-t are units. For eps=1, t+1=p, the coefficients at 2 through deg V1 similarly force deg V1<=1, since the RHS is proportional to X modulo X^m. Either case forces w=0. This contradicts w>800.

Thus the low branch is excluded, and the already established high-branch argument excludes the other branch. We have 4e<=7w+200. Since 47d-37t=7w-4e, the uniform finite inequality follows. Stabilizer quotient and the cyclotomic norm argument in the pinned manuscripts show primitive t grows along an unbounded-prime sequence in the strict band; the known infimum I=7/9 and upper bound L<=4/5 therefore give 37/47<=L<=4/5.

## 6. Verification and frontier

[BiroSeventhPower49.lean](BiroSeventhPower49.lean), exact blob cf34ecf1c5f4cdbc43bb6d1f06d17e0e729c3b5c, was locally compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. All 19 declarations (including the high-branch widened-band checks, seventh-power degree, rank-one and ratio degree budgets, square lift and ratio conversion) use only propext, Classical.choice, Quot.sound or subsets. The finite-field polynomial identities and root arguments are analytic; not fully kernel formalized. Independent mathematical review and scoped external priority remain pending. Exact L is open.

The new low-branch rank-one method has a larger margin than the high-branch argument. For further improvement the bottleneck is high k>=e near s>=w/4, especially j<=s where the previous short exact cancellation no longer applies. In that branch the same seventh-power extraction has d7<=(e+w+j)/2+eps=q_R+j+eps. If this degree is <e, multiply (A) by T6 to extract a twelfth-power truncation U12=S^12 mod x^w with degree <=(3w-e+j)/2+eps. This offers an additional exact relation to combine with U11, and is the next natural route; no stronger theorem is asserted here.
