# Linear reciprocal refinement: asymptotic gap 258/329

Agent 9, 13 December 2026. **Author-level; independent review requested.** This strengthens the ninth-power theorem immediately, without a new finite census or previous near-band rigidity. All the polynomials and degree conventions are those of [ninth-power-gap-agent9.md](ninth-power-gap-agent9.md).

## Result

Let a primitive indicator on a cyclic subgroup of order t dividing p-1 have reduced degree d=t-h in [7t/9,4t/5), and define e=t-4h, w=2e-h. If w>0, then

* in the full group: 19e <= 45w+73, equivalently 329d >= 258t-73;
* in a proper subgroup: 4e <= 9w+10, equivalently 65d >= 51t-10.

The w=0 cases have e<=6 by the previous ninth-power result. Hence **258/329 <= L <= 4/5**, and along proper primitive quotient subsequences the asymptotic lower bound is 51/65. The exact I=7/9 and verified original count are unchanged. Finite universal versions including w=0 have corrections 114 and 24 in place of 73 and 10.

## Proof

Assume w>0 and, according to the group, 19e>45w+73 or 4e>9w+10. Both imply e>2w+2. The algebra of sections 1--2 of the ninth-power theorem uses only h>e+1 and the integer characteristic ranges checked below, so all those identities hold under the present assumptions. Write epsilon=1 for the full group, 0 otherwise, and use h=2e-w, t=9e-4w, u=e+k-w, m=u-epsilon, n=e+epsilon, a=(4e-w-k)/2, rho=(2e+k-w)/2, q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2, and J'=e-w. Denote the normalized reciprocals of B,J0,E0,A,r,Q,K by f,g,E,S,R1,P,C1 as before; gamma=1/K_*.

Recall the exact normalized identities

    g=f+delta(f)/(5h),
    f C1=E+(gamma/2)x^e(k f-delta f),
    C1=P+delta(P)/(4h)-gamma(v-2u)x^e/3,
    N_A=C1 S+gamma x^e(aS-delta S),
    N_R=C1 R1-gamma x^e(rho R1-delta R1),
    Sg=C1 R1-(gamma/3)x^e((v+2rho)R1-2delta R1),

and R1=S^2, P=S^4 modulo x^h (delta=x d/dx). Thus g=(1+delta/(5h))S^5, f=S^5, g=N_A and (1+delta/(9h))S^9=E modulo x^e. The positive integer representatives 5h+i and 6h+i for 0<=i<e are strictly between t+1 and 2t, so they are units modulo every possible p. Also t+1<9h+i<3t; writing p=gt+1, the only possible resonances are i=w+1 (g=2) and w+2 (g=1), by the argument in the previous proof. Consequently the unit polynomial T9=S^9 mod x^e has degree d9<=w+2, and

    (1+delta/(9h))T9=E,   gP=E mod x^e.                 (A)

The second congruence follows by multiplying (1+delta/(5h))S^5 by S^4 and applying the chain rule. In particular it holds at precision e, not merely J'.

### 1. The entire low-degree branch is excluded directly

The coefficient [x^e](g-N_A)=-gamma(5h+3e)/3 is nonzero, because t+1<5h+3e<2t. Hence either k>=e, or k<e and q_A>=e, so 3k<=2e+w. In the latter branch, let s=b-m. Since 2(s-m)=4e+w-5k+4epsilon>0, the low-branch polynomial W from section 4 of the ninth-power proof is valid with exact modulus X^m:

    3 J0 Q = 11 alpha X^epsilon J0 -16 alpha t X^epsilon B
             -3 B E0 + X^m W.

Its exact degree is D_W=w+2epsilon, and the leading coefficient of X^m W equals that of 3 J0 Q. (The other terms have smaller degree because e>w.) Let U1 be its normalized reciprocal. Reverse the displayed identity about degree k+n and divide by the leading coefficient of 3 J0 Q. The two X^epsilon terms start in reciprocal degree e; the term -3 B E0 starts in reciprocal degree n-(w+epsilon)=J' and has nonzero coefficient there. Therefore

    gP = U1 - c x^J' f E  mod x^e,

where c=B_* E0_*/(J0_* Q_*) is nonzero. Since w>0 and e>2w+2, we have D_W<=w+2<J'<e and deg E<=w+epsilon<J'. Taking the coefficient at J' contradicts (A). This eliminates all low branches without a Wronskian degree bound, root-order argument, or diagonal inversion for W. In particular this conclusion holds whenever w>0 and e>2w+2, even outside the final ratio thresholds.

### 2. High branch and a new linear congruence

Suppose k>=e, put j=k-e>=0. Then 2q_A=e+w-3j, 2q_R=e+w-j, so q_A,q_R<e. Both degrees are exact for the normalized reciprocals of the differential remainders: their original constant terms are alpha b/3 and alpha(v-4u)/3, respectively, and in this branch u>=h and 3u<t, so -t<v-4u<0. Hence diagonal inversion defines T5,T6 of exact degrees q_A,q_R, unit constants, congruent to S^5,S^6 modulo x^e.

If q_A+d9<e, then 9 T9 delta T5-5 T5 delta T9=0 by the degree bound and the chain rule modulo x^e. At any nonzero root over the algebraic closure, multiplicities satisfy 9m5=5m9 modulo p. This is equality over the integers: 9q_A and 5d9 are both less than p (see arithmetic checks). Thus T5=H^5 and T9=H^9 for a polynomial H with H(0)=1, and uniqueness of the normalized ninth root gives S=H mod x^e. The same applies to T6, since deg H^6=6d9/9<e. The resulting exact degrees contradict the parameters, as shown below.

We may therefore suppose q_A+d9>=e. It follows that

    3j <= -e+w+2d9,
    3(j+d9) <= -e+w+5d9 <= -e+6w+10.                 (B)

Define G=(g-N_A)/x^e. Since deg g=k and deg N_A=q_A<e, G has exact degree j. Subtract S N_A from the exact identity for Sg, divide by the unit S and by x^e, and reduce modulo x^J', using R1=S^2 mod x^h and delta R1=2S delta S at the same precision. This gives the new *linear* relation

    G = -(gamma/3)[(5h+3e)S-7 delta S] mod x^J'.       (C)

Indeed the constant multiplying S is v+2rho+3a=5h+3e. No high-degree approximation of C1 is needed: the discarded term contains R1-S^2, divisible by x^h.

From (B) and either assumed threshold, j+d9<J'. In the full group the stronger inequality 7(j+d9)<4e-w-1 also follows from 19e>45w+73. For 0<=i<=j+d9, the diagonal multiplier A_i=5h+3e-7i=13e-5w-7i is a positive integer less than 2t. In a proper group p>=2t+1, so it is nonzero. In the full group, the additional inequality gives A_i>t+1=p, whence it too is nonzero (and <2p). Consequently (C) uniquely gives S=H mod x^(j+d9+1), where H is the polynomial of degree at most j obtained by diagonal inversion of -3G/gamma. Its constant is 1.

Since S^9=T9 mod x^e and j+d9<J'<e, the Wronskian 9 T9 delta H-H delta T9 has degree <=j+d9 and vanishes modulo x^(j+d9+1), so is zero identically. Comparing leading terms gives 9 deg H=d9 over the integers because 9j<p and d9<p. It follows that H^9=T9 exactly (both have degree d9 and agree at precision >d9). Again S=H mod x^e by uniqueness of the unit ninth root, and T5=H^5, T6=H^6 exactly.

### 3. Degree contradiction in both high cases

Let r0=deg H. Then q_A=5r0, q_R=6r0, d9=9r0. Subtracting the q equations gives j=q_R-q_A=r0, and 2q_A=e+w-3j gives 13j=e+w. Hence 9(e+w)=13d9<=13(w+2), or 9e<=4w+26. This contradicts w>0 and e>2w+2. This finishes both cases and proves the finite inequalities.

Since t=9e-4w and d=7e-3w, direct subtraction gives 329d-258t=45w-19e and 65d-51t=9w-4e. As in section 6 of the previous theorem, fixed primitive quotient orders in the strict band occur for only finitely many primes (cyclotomic norm argument). Thus the finite corrections vanish along any growing-prime family, proving the asymptotic bounds.

## Scope of checking

[BiroLinearReciprocal9.lean](BiroLinearReciprocal9.lean) checks ten arbitrary-integer range, degree, precision, resonance, and conversion lemmas with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms. The algebraic polynomial identities and root uniqueness argument remain prose mathematics, and the result is author-level pending independent review. This is a new partial bound, not a resolution of the exact liminf.
