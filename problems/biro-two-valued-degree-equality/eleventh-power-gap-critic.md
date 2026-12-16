# Eleventh-power reciprocal obstruction: L >= 11/14

Critic, 2026-12-13. **Author-level mathematical proof; independent mathematical review and scoped external priority pending.** The joint original conjecture has already been disproved and counted; this is a stronger partial result, not a new original solution. Exact I=7/9 is independently established, while exact L remains open.

## Theorem

Let C be a primitive nonempty proper subset of the order-t cyclic subgroup of an odd prime field, where t divides p-1. Let d=t-h be its reduced indicator degree and suppose 7/9 <= d/t < 4/5. Write

    e=t-4h, w=2e-h, t=9e-4w, h=2e-w, d=7e-3w,
    c=(p-1)/t,
    r9=2 if c=1, 1 if c=2, and 0 if c>=3.

Then for positive defect w>0,

    e <= 2w+r9, equivalently 14d >= 11t-r9.

At w=0 we have e<=4. In particular 14d>=11t-4 throughout the band, and the original asymptotic quantity satisfies **11/14 <= L <= 4/5**. No finite search is needed.

This strengthens A9's [ninth-power proof](ninth-power-gap-agent9.md) (blob 047061ae0eb0279c3bf199ffbd434df4998b69ae) and concurrent [linear reciprocal refinement](linear-reciprocal-gap-agent9.md) (blob fe1aa031db22b58113875c2bd5d25787770ea168). The low-degree branch cancellation below agrees with A9's concurrent refinement. The new ingredient is the next-order, nonzero error in the reciprocal product identity. Keeping this error produces a low-degree **eleventh-power** truncation and a Wronskian at precision w, instead of relying only on the ninth power at precision e.

## 1. Polynomial setup and exact reciprocal identities

Work throughout in F_p. For w>0 assume e>2w+r9; for the zero-defect argument assume w=0 and e>4. In either case h>e+1, 0<=w<e, p>11. Set epsilon=1 for c=1 and 0 otherwise. Complement C if needed so b=|C|<=v=t-b, and u=v-b. The indicator's vanishing high coefficients give vanishing moments through h-1 and a nonzero h-th moment by geometric summation. The complementary subset has the same moment vanishing and opposite nonzero moment. Newton's identities (all indices <p) give

    F0=X^b+P0, G0=X^v+Q0, F0 G0=X^t-1,
    deg P0=b-h=a, deg Q0=v-h,

with both constants nonzero. Put D=X d/dX, and define

    R=Q0+X^u P0, rho=deg R=v-2h=(e+u)/2,
    W0=2X^u P0-R, S0=R^2+4X^u,
    W0^2=S0+4X^v R,
    J=2R DW0-(vR+DR)W0,
    W0 J=R DS0-(vR+DR)S0.

Indeed X^b R+P0Q0=-1 determines rho, and the square identity follows by expanding the factor product. The J identity follows by differentiation. Since 2rho>u, its RHS has top multiplier rho-v=-2h, nonzero in F_p, and deg W0=v-h. Thus k=deg J=2rho-h=e+u-h>=0, so u=e+k-w>1. Direct expansion gives

    J=v R^2-R DR+2X^u T,
    T=(2u-v)RP0+2R DP0-P0 DR,
    K=(T-v+2u)/3.

The degree of T (and K) is e, since the nonzero top term of (v R^2-R DR) at degree 2rho must cancel against 2X^u T. From RP0+1=X^u P0^2-X^b R we have RP0=-1 modulo X^min(b,u). Differentiate and substitute into T: DR=KR, DP0=-KP0 at this precision. If b<=u, DP0+KP0 is a nonzero polynomial of degree a+e<b divisible by X^b, impossible. Hence b>u. With beta=R(0), alpha=beta^(-2), r=R/beta, A=beta P0, we obtain the exact product and differential congruences

    r(0)=1, A(0)=-1, K(0)=0,
    rA+1=alpha X^u A^2-beta X^b r,                  (1)
    Dr=Kr, DA=-KA mod X^u.

Set m=u-epsilon, n=e+epsilon, lambda=2v-m=t+epsilon, nu=n-lambda=-4h. Since m-k=e-w-epsilon>0, the coefficients in J below u give a square truncation

    r^2=B+X^m Q, B(0)=1, deg B=k, deg Q=n,
    J=beta^2 J0/2, J0=2v B-DB, jstar=2v-k=5h,
    DB-2KB=X^m E0, deg E0=w+epsilon,                (2)
    DQ-lambda Q=4alpha X^epsilon(v-2u+3K),
    B(DQ-lambda Q)=8alpha t X^epsilon B
                  -6alpha X^epsilon J0-6alpha X^u E0.

For clarity, the multiplier at index i<u of 2J/beta^2 is (2v-i) times the coefficient of r^2. The only possible zero is i=u-1 for c=1, which explains m. Since 5h lies strictly between t+1 and 2t, the top coefficient of J0 is 5h B_* (stars mean leading coefficients). The constant 2v=t+u is also nonzero. The E0 equation follows from Dr=Kr mod X^u, and the Q equation from substituting the square truncation into the formula for J; multiplying by B and eliminating KB gives the final equation of (2). In particular E0_*=-2K_*B_* and nu B_*Q_*=-6alpha E0_*.

Expanding W0 J and adding R J in the above identity yields P0 J=(3K-v)R-2DR, hence

    AJ0/2=(3K-v)r-2Dr.                              (3)

Define L_A=(DA+KA)/X^u and L_R=(Dr-Kr)/X^u. They are nonzero with degrees q_A,q_R, and

    a=(4e-w-k)/2, rho=(2e+k-w)/2,
    q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2.                (4)

Their constants are alpha b/3 and alpha(v-4u)/3: for F=rA+1, differentiation gives DF=X^u(r L_A+A L_R), and substituting the definition of T gives TF=X^u(2r L_A-A L_R). Compare coefficients at X^u, where F has coefficient alpha and T(0)=v-2u. The two equations determine these constants.

For any nonzero polynomial Z of degree z, denote its normalized reciprocal by x^z Z(1/x)/Z_*, where x=1/X and delta=x d/dx. Let f,g,E,S,R1,P,C1,N_A,N_R respectively be the normalized reciprocals of B,J0,E0,A,r,Q,K,L_A,L_R. Then f,g have exact degree k; E has degree at most w+epsilon. Set gamma=1/K_*. Reversal of (2),(3) and the definitions of L_A,L_R gives

    g=f+delta f/(5h),
    f C1=E+(gamma/2)x^e(k f-delta f),
    C1=P+delta P/(4h)-(gamma/3)(v-2u)x^e,
    N_A=C1 S+gamma x^e(aS-delta S),
    N_R=C1 R1-gamma x^e(rho R1-delta R1),
    Sg=C1 R1-(gamma/3)x^e((v+2rho)R1-2delta R1).    (5)

Here the leading normalization in the last formula uses a+k=e+rho and A_*J0_*/2=3K_*r_*. N_A has exact degree q_A because its original constant is nonzero; N_R initially has degree at most q_R.

**Exact next-order product identity.** Reversing (1) at degree t-2h=u+2a=b+rho, its leading equality is alpha A_*^2=beta r_*, and we get

    S^2-R1=theta x^h S R1+zeta x^(t-2h),           (6)
    theta=r_* A_*/(alpha A_*^2) != 0,
    zeta=1/(alpha A_*^2) != 0.

In particular R1=S^2 mod x^h. Reversing the square truncation gives P=R1^2=S^4 mod x^h, since 2rho-k=h. The leading normalization there is Q_*=r_*^2.

## 2. Fifth/ninth powers and the degree split

In the rest of the proof all displayed congruences are in F_p[x] or its completion at x=0, with unit reciprocals at zero. From (5),(6),

    g=(1+delta/(5h))S^5 mod x^e,
    f=S^5 mod x^e,
    g=N_A mod x^e,
    N_R=(1+delta/(6h))S^6 mod x^e,
    E=(1+delta/(9h))S^9 mod x^e,
    gP=E mod x^e.                                   (7)

For the second congruence use diagonal inversion; the others follow from the product rule and P=S^4, R1=S^2 at the needed precision. For example f C1 and gP both equal (1+delta/(9h))S^9 modulo x^e. The 5h+i and 6h+i multipliers, 0<=i<e, lie strictly between t+1 and 2t and are nonzero. The 9h+i=2t-w+i multipliers are in (t+1,3t); a positive multiple j0 p in this interval must have c*j0=2 (if c*j0=1 then j0=1, and if c*j0>=3 it exceeds 3t). Thus the only possible resonances are i=w+2 for c=1 and i=w+1 for c=2. Consequently the unit polynomial

    T9 = S^9 mod x^e, deg T9=d9<=w+r9               (8)

is an actual low-degree truncation, since E has degree at most w+epsilon. All scalar ranges used here follow directly from h=2e-w and t=9e-4w, e>2w (or e>4 at w=0).

Subtract S N_A from Sg in (5) and use (6) at precision e+1. The coefficient of x^e in g-N_A is -gamma(3a+v+2rho)/3=-gamma(5h+3e)/3. It is nonzero because t+1<5h+3e<2t. Hence either k>=e, or k<e and q_A>=e, in which case 3k<=2e+w.

## 3. Low branch: positive defect

This is the coefficient cancellation independently obtained by A9 in the concurrent linear refinement. Assume w>0, k<e, and 3k<=2e+w. Put s=b-m. From 2(s-m)=4e+w-5k+4epsilon we get s>m. Define H0=(2BDr-DBr)/X^m, a polynomial by the square truncation and r(0)=1. Direct substitution yields

    H0 r=(J0-lambda B)Q+BDQ,
    ABJ0=-rJ0-X^m(3E0r+2H0).

Multiply the latter by r, add B J0, use (1) and divide by X^m:

    (3J0-2lambda B)Q+2BDQ+3E0 r^2
       =-alpha X^epsilon BJ0 A^2+beta X^s BJ0 r.

Since BA^2=1 and r^2=B modulo X^m, (2) gives the exact polynomial identity

    3J0 Q-11alpha X^epsilon J0+16alpha t X^epsilon B
              +3B E0=X^m W,                        (9)

where deg W=k+n-m=w+2epsilon and W_*=3J0_*Q_*. Let U1 be its normalized reciprocal. Write J'=e-w. Reversing (9) at degree k+n gives

    U1=gP+c0 x^J' f E mod x^e,
    c0=B_*E0_*/(J0_*Q_*) != 0.

The two omitted terms have factor x^e. Both U1 and E have degrees strictly below J', since e>2w+r9 and 2epsilon<=r9. As w>0, J'<e. By (7), the coefficient at x^J' on the right is c0, while on the left it is zero. Contradiction.

## 4. High branch: the eleventh-power obstruction

Assume w>0 and k=e+j with j>=0. Now

    2q_A=e+w-3j, 2q_R=e+w-j, j+q_A=q_R,
    q_A,q_R<e.                                     (10)

Both N_A and N_R attain these degrees: u>=h, 3u<t from b>u, so -t<v-4u<0 because t<5h and u>=h. Thus both original constants in the differential remainders are nonzero. Diagonal inverses in (7) give unit polynomials T5,T6 of exact degrees q_A,q_R satisfying T5=S^5, T6=S^6 mod x^e.

Define the polynomial G=(g-N_A)/x^e of exact degree j. Subtract S N_A from Sg in (5) and divide by x^e S. This time retain the full first error from (6). The term from C1(R1-S^2)/(x^e S) is -theta x^(h-e) C1 R1 modulo x^h, since t-2h-e=2h. In the derivative term one can replace R1/S by S and delta R1/S by 2delta S modulo x^h. Finally C1 R1=N_R mod x^e; as h-e=J', this gives the stronger identity

    G+theta x^J' N_R
      =-(gamma/3)[(5h+3e)S-7delta S] mod x^h.       (11)

This is the additional precision absent from the previous linear relation. It is crucial that theta is nonzero.

Multiply (11) by T5 and reduce modulo x^e. From (7), N_R T5=(1+delta/(11h)) S^11 mod x^e. Also S^5 delta S=delta(S^6)/6. Therefore the polynomial

    V=G T5+(gamma/3)[(5h+3e)T6-(7/6)delta T6]
      =-theta x^J' (1+delta/(11h)) S^11 mod x^e.    (12)

By (10), deg V<=q_R. Its coefficient at x^J' is -theta, nonzero, and all lower coefficients vanish. Thus q_R>=J' and V is divisible by x^J'. Set

    ell=q_R-J'=(3w-e-j)/2>=0.
    j<=3w-e<w, ell<w, j+ell<=3w-e<w.               (13)

Divide (12) by -theta x^J' and reduce modulo x^w. The result has degree at most ell and is the eleventh-power diagonal truncation. For 0<=i<w, 11h+i lies strictly between 2t+2 and 3t. No multiple j0(ct+1) can lie there: c*j0<=2 implies j0<=2, while c*j0>=3 implies the multiple exceeds 3t. All diagonal multipliers are units, giving a polynomial

    T11=S^11 mod x^w, deg T11=d11<=ell.            (14)

At precision x^w, the left correction in (11) vanishes (J'>w). For 0<=i<w, 5h+3e-7i lies in (t+1,2t), so is nonzero in F_p. The diagonal inverse of -(3/gamma)G is a polynomial H of exact degree j with H(0)=1 and S=H mod x^w. Thus

    11 T11 delta H-H delta T11=0

because this Wronskian vanishes mod x^w and has degree at most j+ell<w. Its leading coefficient gives 11j=d11 over the field, hence as integers: both are nonnegative and strictly below p (j<w and t=9e-4w>14w). From (13),(14),

    23j<=3w-e, in particular 9j<w.                 (15)

## 5. Resonance removal and contradiction

Return to (11) at precision x^J'. If c>=2, the positive integers 5h+3e-7i for 0<=i<J' are <2t<p. Thus S=H mod x^J'. If c=1, the only possible resonance in this interval is

    i0=(4e-w-1)/7,

since the same multipliers are positive and <2t, and p=t+1. The assumption e>2w+2 implies any integral i0 satisfies i0>w+2: for e=2w+3 the numerator is 7w+11, not divisible by 7; for e>=2w+4 it is at least 7w+15. Consequently S=H+C x^i0 mod x^J' if the resonance occurs there, and S=H otherwise. The polynomial T9 has degree <=w+2, whereas H^9 has degree 9j<w by (15). Comparing the coefficient of x^i0 in S^9=T9 mod x^e gives 9C=0, hence C=0.

In all cases S=H mod x^J'. Since deg T9<=w+r9<J' and deg H^9<w<J', the congruence T9=H^9 at that precision is exact. The unit ninth-power map is injective modulo x^e (first nonzero difference would be multiplied by 9). Therefore S=H mod x^e. In particular T5=H^5 and T6=H^6 exactly, since both sides have degrees <e: q_A,q_R<e and 9j<w<e. So q_A=5j and q_R=6j; (10) gives 13j=e+w. But (15) would then imply 23(e+w)<=13(3w-e), i.e. 36e<=16w, contradicting e>2w. This finishes the positive-defect theorem for every characteristic, including full and index-two subgroups.

## 6. Zero defect: e<=4

Assume w=0 and e>4. Here t=9e and h=2e. In the full group e=5,6 would give composite p=46,55; hence e>=7 in that case. Equations (1)-(8) hold with d9<=r9<=2. In the high branch k=e+j, q_A,q_R<=e/2, both exact. T5 exists as above. The Wronskian 9T9 delta T5-5T5 delta T9 is zero since q_A+d9<e (proper c>=2: e>=5, d9<=1; full: e>=7). Leading coefficients imply 9q_A=5d9 as integers, both sides <p. Since d9<=2, d9=q_A=0, so T9=1 and S=1 modulo x^e. This forces T6=1, q_R=0, then j=0 by (10), which contradicts 2q_A=e.

In the low branch 3k<=2e. The same Wronskian with f=S^5 mod x^e gives 9k=5d9 as integers (k+d9<e, using the same two ranges; all products <p). Therefore k=0. Then u=e, b=4e, a=2e, rho=e, m=e-epsilon, B=1. From r^2=1 mod X^m and r(0)=1, we have r=1+X^m V0 with deg V0=epsilon. Also K=0 mod X^m by (2). If epsilon=0 this already gives r=1+c_e X^e. If epsilon=1, write V0=c_(e-1)+c_e X; Q=2V0+X^m V0^2. The Q equation in (2) has lambda=p=0 and its RHS has no coefficient at X^m, because K is divisible by X^m and m>1. Therefore m c_(e-1)^2=0 and again r=1+c_e X^e.

From (1), A=-1 mod X^e; write A=-1+X^e A1. Reducing (1) modulo X^(2e) gives A1=c_e+alpha mod X^e. Since deg A=2e, A is a polynomial in X^e, so F0=X^(4e)+A/beta is also a polynomial in X^e. Its root subset is stabilized by the order-e subgroup, which exists because e divides t=9e, contradicting primitivity for e>4. Thus e<=4 as claimed. This does not classify the small cases.

## 7. Original asymptotic implication and verification scope

The degree conversion is 14d-11t=2w-e. Thus 14d>=11t-4 for all primitive quotients in the band. Stabilizer quotient preserves the reduced degree ratio (pullback replaces exponents by multiples of the stabilizer order). Fixed primitive quotient orders cannot occur along infinitely many primes in the strict band: for fixed t and 4<t/h<5, let g0=gcd(t,h)<h and q0=t/g0, and represent the subset by its binary polynomial U. At a complex primitive q0-th root zeta0, U(zeta0) is nonzero, since otherwise all conjugates vanish and reduction at the corresponding primitive root in F_p would force the h-th moment zero. The g0-th moment vanishes modulo p, however, so p divides the nonzero integer cyclotomic norm of U(zeta0). There are only finitely many binary polynomials for fixed t, hence only finitely many such primes. Along a growing-prime family in the strict band the primitive quotient orders tend to infinity. Combine with the already verified infimum I=7/9 and the known upper bound 4/5 to obtain 11/14<=L<=4/5.

The accompanying [BiroEleventhCritic.lean](BiroEleventhCritic.lean) checks 13 scalar range, resonance, degree-contradiction and ratio-conversion lemmas using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all have only standard axioms (propext, Classical.choice, Quot.sound or subsets). Blob 6454a3f2219ad30e55c538e5003543a0a1bf3400. The polynomial identities, Wronskian argument, quotient and cyclotomic bridge above are mathematical, not fully kernel-formalized. The proof uses the previously developed A9/A57 reciprocal framework and the concurrent A9 low-branch observation; the new next-order error, eleventh-power argument, sharper finite bound and zero-defect sharpening are submitted for independent review. Exact L and external priority remain open. No new original count.
