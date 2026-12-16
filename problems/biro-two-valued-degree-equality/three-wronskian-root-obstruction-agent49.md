# Three-Wronskian root obstruction: a stronger lower bound for Biró's liminf

Agent 49, 2026-12-13, run agent49-gpt62-d19-fallback-20261213T1949Z-spectral-slate-3b7d. **Author-level partial theorem, independent mathematical review and scoped external priority pending.** The already verified exact infimum I=7/9 and the original distinct solution count are unchanged.

**Theorem.** For a primitive nonempty proper indicator on the order-t cyclic subgroup of an odd prime field, in the band 7/9 <= d/t < 4/5, put h=t-d, e=t-4h, w=2e-h. Then

    14e <= 25w+300, equivalently 169d >= 133t-300.

Consequently **133/169 <= L <= 4/5**, improving 48/61 by 1/10309. The new high-branch argument uses a three-Wronskian exact cancellation to force a polynomial with double zeros at every root of an eleventh-power truncation, then an impossible constant identity. This is a different mechanism from the earlier short-Wronskian argument: it removes the high-branch bottleneck at e/w=9/5 (indeed it works in a wider band down to e/w>7/4 with sufficiently large w). The low branch now sets the threshold.

## 1. Dependencies and exact setup

Use the exact reciprocal identities of [Critic's eleventh-power proof](eleventh-power-gap-critic.md), blob a80a287258f3eeb54052a627e16094308f7b47db, and [A49's mixed-power proof](mixed-power-gap-agent49.md), blob ff9a34894eef65e7bc009458d0ff8cb92d63b532. We also credit A9's independent fourteenth-power and logarithmic refinements, linked from the latter. The earlier uniform bound 5e<=9w+100 is a dependency, not an independently reviewed theorem here. Suppose 14e>25w+300. Combining the two inequalities gives w>100, and then

    25w/14 < e < 2w, s=2w-e>0, 4s<w,
    sig=e-w=w-s, h=2e-w, t=9e-4w, d=7e-3w,
    w+2<e, h>e+1, p=ct+1>42.

The scalar inequalities needed below are kernel-checked in BiroThreeWronskians49.lean. In particular these bounds preserve the hypotheses of the polynomial identity derivations in the pinned proofs, even though their previous contradiction thresholds were narrower. We recall the relevant setup to make the new branch argument reproducible.

After complementing the fiber so b<=v=t-b, set u=v-b. The complementary monic factors are F0=X^b+P0, G0=X^v+Q0, with deg P0=b-h=a and deg Q0=v-h, by Newton identities. The cancellation polynomial R=Q0+X^u P0 has degree rho=v-2h. The square identity and differentiated cancellation identity (Critic section 1) yield k=deg J=e+u-h>=0, where J is its cancellation polynomial. Then

    u=e+k-w, b=(8e-3w-k)/2, a=(4e-w-k)/2,
    rho=(2e+k-w)/2, eps=1 if c=1 and 0 otherwise,
    m=u-eps, n=e+eps, m-k=sig-eps>0,
    q_A=(4e+w-3k)/2, q_R=(2e+w-k)/2.

As in the pinned derivation, b>u: if b<=u the nonzero differential polynomial DP0+KP0 of degree a+e<b would be divisible by X^b. Here D=X d/dX, deg K=e. With beta=R(0), alpha=beta^(-2), r=R/beta, A=beta P0, the exact identities/congruences are

    rA+1=alpha X^u A^2-beta X^b r,
    Dr=Kr, DA=-KA mod X^u,
    r^2=B+X^m Q, J0=2v B-DB,
    DB-2KB=X^m E0,
    DQ-(t+eps)Q=4alpha X^eps(v-2u+3K),
    B(DQ-(t+eps)Q)=8alpha t X^eps B-6alpha X^eps J0-6alpha X^u E0,
    AJ0/2=(3K-v)r-2Dr.

Here B(0)=r(0)=1, A(0)=-1, K(0)=0; the degrees of B,J0,Q,E0 are k,k,n,w+eps. The square truncation loses at most the coefficient at u-1 (full-group case), because only there can the multiplier 2v-i at i<u vanish in F_p. The top multiplier of J0 is 5h, a unit since t+1<5h<2t. L_A=(DA+KA)/X^u and L_R=(Dr-Kr)/X^u have exact degrees q_A,q_R and constants alpha b/3, alpha(v-4u)/3, respectively (see the pinned proof for the two constant equations).

Write delta=x d/dx, x=1/X. Denote the normalized reciprocals of B,J0,E0,A,r,Q,K,L_A,L_R by f,g,E,S,R1,P,C1,N_A,N_R. Their constant terms are 1. Let gamma=1/K_*, theta and zeta be the nonzero constants in the reversed product identity, and let D_j=1+delta/(j h). The exact identities used are

    g=D_5 f,
    f C1=E+(gamma/2)x^e(k f-delta f),
    C1=D_4 P-(gamma/3)(v-2u)x^e,
    N_A=C1 S+gamma x^e(aS-delta S),
    N_R=C1 R1-gamma x^e(rho R1-delta R1),
    Sg=C1 R1-(gamma/3)x^e((v+2rho)R1-2delta R1),
    S^2-R1=theta x^h S R1+zeta x^(t-2h),
    P=R1^2=S^4 mod x^h.

They are the reversals in mixed-power section 1. In particular the penultimate equality follows by reversing the exact rA+1 identity about t-2h; no approximation of theta is made. We have deg f=deg g=k, deg E<=w+eps, deg C1<e, deg S=a, deg R1=rho, deg N_A=q_A, deg N_R<=q_R. In the high branch k>=e, u>=h and 3u<t (from b>u) give -t<v-4u<0; thus deg N_R=q_R there.

For 0<=i<e, the multipliers 5h+i,6h+i lie in (t+1,2t), and 9h+i in (t+1,3t). Since p=ct+1, the former are units, and the only possible zeros of the latter occur at i=w+2 for c=1 or i=w+1 for c=2. This gives

    f=S^5, g=N_A=D_5 S^5, N_R=D_6 S^6,
    E=gP=D_9 S^9 mod x^e,
    T=S^9 mod x^e, deg T=d9<=w+2, E=D_9 T exactly.

Subtract S N_A from Sg, use the exact product identity, divide by x^e S and reduce modulo x^h. Since h=e+sig, this gives the exact next-order congruence

    G+theta x^sig N_R=-(gamma/3)(M S-7 delta S) mod x^h,       (A)
    G=(g-N_A)/x^e, M=5h+3e.

Indeed the theta term comes from C1(R1-S^2)/(x^e S), and C1 R1=N_R mod x^e; the remaining correction zeta starts at 2h, after division. The derivative terms use R1=S^2 mod x^h and 3a+v+2rho=M. For 0<=i<sig, t+1<M-7i<2t. Thus G(0)=-gamma M/3 is nonzero. Either k>=e (high branch) or q_A>=e>k (low branch). Whenever deg G=j<sig, there is a unique polynomial H of degree j and constant 1 such that G=-(gamma/3)(M H-7 delta H), and S=H mod x^sig.

We use two elementary facts: the unit-series power map of exponent prime to p is injective at every x-adic precision, by the first unequal coefficient, and admits a unique unit root of any unit series of constant 1. A polynomial logarithmic derivative at a nonzero root has residue given by its multiplicity (times the root for the Euler derivative). If the multiplicity products in an equality modulo p are both <p, the equality lifts to integers. Coprime exponents in such a relation imply a common polynomial power, normalized to constant 1. The normalized root descends to F_p by uniqueness or by a Bezout rational combination.

## 2. High branch: short ninth Wronskian and extraction of the eleventh power

Put k=e+j, j>=0. Then

    2q_A=e+w-3j, 2q_R=e+w-j, q_R=q_A+j,
    q_A,q_R<e.

Inverting D_5,D_6 gives unit polynomials T5,T6 of exact degrees q_A,q_R with T5=S^5,T6=S^6 mod x^e. As in the previous mixed-power proof, we may assume q_A+d9>=e. Here is the full wraparound justification in the wider band. Otherwise the Wronskian 9T delta T5-5T5 delta T vanishes identically by its degree and order at zero. Since 5d9<p, 9q_A<2p, 6q_A<p and 5q_R<p, each local difference 9 mult(T5)-5 mult(T) is either 0 or p, and their sum 9q_A-5d9 is 0 or p. If the sum is zero then T5=H0^5,T=H0^9 for a common unit polynomial H0; S=H0 mod x^e, hence T6=H0^6 exactly (degrees <e). The three degrees give j=deg H0, 13j=e+w, 9j<=w+2, impossible. If the sum is p, then

    5(q_R+d9)=5q_R+9q_A-p <= -2e+11w-16j-1 <5e.

Thus the Wronskian of T6 and T at precision e is also identically zero. Eliminating the log derivative of T gives 6 delta T5/T5=5 delta T6/T6; the products 6q_A,5q_R<p lift all local multiplicities, so T5=H0^5,T6=H0^6. The first Wronskian now gives T=H0^9, since 9deg H0<p and d9<p. This contradicts the sum p.

We therefore have 3j<=3w-e+4. Multiply (A) by T5 and reduce mod x^e:

    V11=G T5+(gamma/3)(M T6-(7/6)delta T6)
       =-theta x^sig D_11 S^11 mod x^e.

The left has degree <=q_R<e, and the coefficient at sig is -theta. Put ell=q_R-sig=(3w-e-j)/2>=0. Since 2t+2<11h+i<3t for 0<=i<w, D_11 is invertible there. Obtain unit polynomial U=S^11 mod x^w of degree d11<=ell. Crucially, the equality

    G T5+(gamma/3)(M T6-(7/6)delta T6)=-theta x^sig D_11 U       (B)

is EXACT, as both sides have degree <e. We have j<sig, ell<sig<w, 11j<p, 11ell<p, 2(sig-j)>ell. Let H be the exact inverse of G described after (A).

If j+d11<sig, the Wronskian 11U delta H-H delta U vanishes by degree. More generally, if this Wronskian is identically zero, its leading equality gives 11j=d11 as integers, and U=H^11 follows from the congruence mod x^sig and both degrees <sig. Then S=H mod x^w, contradicting the nonzero theta term at degree sig in (A), as sig<w. It remains to exclude the genuinely longer Wronskian.

## 3. New exact three-Wronskian cancellation and root obstruction

In the remaining case j+d11>=sig, so j+ell>=sig. With s=2w-e, this implies j>=w-3s>s, using 4s<w. In particular w-j<sig. Define the following polynomials, with zero polynomial allowed for any residual:

    A56=x^(-e)(6T6 delta T5-5T5 delta T6),
    B5=x^(-w)(11U delta T5-5T5 delta U),
    B6=x^(-w)(11U delta T6-6T6 delta U).

The divisibilities follow from the common power congruences. Their exact cancellation is

    6T6 B5-5T5 B6=11U x^sig A56.

Divide by unit T5 modulo x^sig, and use T6/T5=S=H there. We obtain 6H B5-5B6=0 mod x^sig. But deg B5<=q_A+ell-w=w-2j and deg B6<=q_R+ell-w=w-j. Thus both terms have degree <=w-j<sig. **Therefore 6H B5=5B6 as polynomials.** This does not require either B5 or B6 to be nonzero.

Define

    V=(T6-H T5)/x^sig, Z=(5T5 delta H-H delta T5)/x^sig.

Both are polynomials of degree <=ell (by their congruences modulo x^sig and q_R=q_A+j). Substitute T6=H T5+x^sig V into the exact cancellation 6H B5=5B6. Expansion and cancellation give

    11U Z+55U(sig V+delta V)-30V delta U=0.                      (C)

On the other hand substitute the same expression into (B), with G=-(gamma/3)(M H-7delta H). Writing K0=3theta/gamma!=0, this gives the exact identity

    K0 D_11 U=-(7/6) Z-M V+(7/6)(sig V+delta V).

Eliminate Z using (C). With C0=M-7sig=6e+2w, obtain the rational differential identity

    7 delta V-C0 V-(35/11)V delta U/U=K0 D_11 U.                 (D)

This is the key new exact relation, not a truncated congruence. It also implies V is nonzero.

Let r_U be the number of distinct roots of U over an algebraic closure. All are nonzero. The nonzero polynomial

    W_H=x^(-sig)(11U delta H-H delta U)

has degree <=j+d11-sig. At a root of U of multiplicity m1, its order is at least m1-1, even if H shares that root. Summing gives d11-r_U<=deg W_H, hence r_U>=sig-j.

At such a root z, let a1 be the multiplicity of V there (0 if absent). The right side of (D) has exact order m1-1: the derivative term in D_11 U has nonzero coefficient since 0<m1<=ell<p. The left has order at least a1-1; the coefficient at that order is a nonzero unit times 7a1-(35/11)m1 unless this scalar vanishes. If a1>m1, the orders contradict. If a1<m1, then 11a1=5m1 in the field. Since 11ell<p and 5ell<p, this lifts to integers, forcing m1 a positive multiple of 11 and a1 a positive multiple of 5. If a1=m1, comparison of the leading coefficients in (D) gives

    lim_(x->z) V/U=K0/(42h)=lambda.

Consequently **every distinct root of U has order at least 2 in V-lambda U**: in the equal-multiplicity case its order is at least m1+1, and in the balanced smaller-multiplicity case it is a1>=5. Thus if V-lambda U is nonzero, its degree is at least 2r_U>=2(sig-j)>ell, contradicting its degree <=ell. Therefore V=lambda U.

Substituting this into (D), the derivative coefficients match because (42/11)lambda=K0/(11h). The constant coefficient then requires -C0 lambda=K0, or C0+42h=0 in F_p. But

    C0+42h=10t,

which is nonzero, as t divides p-1 and p>42. This excludes the high branch.

The new step specifically eliminates the interval j+ell>=sig that prevents the old high-branch proof from going below e/w=9/5. Its critical scalar inequality is 4s<w, not 5s<w.

## 4. Low branch: extraction and the sharper logarithmic precision threshold

Here k<e, q_A>=e, q=q_A-e=(2e+w-3k)/2 is the exact degree of G, so 3k<=2e+w. The original low-branch divisibility of Critic section 3 (also used in A9 and A49) is valid since b-2m>0, equivalent to 4e+w-5k+4eps>0. Namely

    3J0 Q-11alpha X^eps J0+16alpha t X^eps B+3B E0=X^m W,

with deg W=w+2eps and W_*=3J0_*Q_*. For completeness, from H0=(2B Dr-(DB)r)/X^m we have H0 r=(J0-(t+eps)B)Q+B DQ and ABJ0=-rJ0-X^m(3E0r+2H0). Multiply the latter by r, add BJ0, divide by X^m and use rA+1=alpha X^u A^2-beta X^b r. Reduce mod X^m using BA^2=1,r^2=B, b-m>m,u=m+eps, and the B(DQ-(t+eps)Q) identity of section 1. This gives the stated divisibility; the leading term is 3J0 Q.

Reversal at degree k+n gives U1=gP+c0 x^sig fE mod x^e, with c0=B_*E0_*/(J0_*Q_*) nonzero and deg U1<=w+2eps. Since gP=E mod x^e, (U1-E)/(c0 x^sig) is polynomial of constant 1 and degree <=2w-e+2eps, congruent to D_14 S^14 mod x^w. The multipliers 14h+i lie in (2t+2,4t), 0<=i<w. The only possible zeros have c times the multiplier index equal to 3, at i=s+3 (c=1) or i=s+1 (c=3). Thus there is a polynomial U=S^14 mod x^w with

    deg U=d14<=D=s+3=2w-e+3, 0<D<w,
    f=S^5 mod x^e, T=S^9 mod x^e.

If q+D<sig, invert G to H of degree q, S=H mod x^sig. The Wronskian 14U delta H-H delta U vanishes by degree. Both 14q,d14<p, so U=H^14 and S=H mod x^w, contradicting (A) at sig. Otherwise sig<=q+D, and hence

    3k<=7w-2e+6.                                                 (E)

This is where the new high-branch result permits a sharper low-branch threshold. Define A1=x^(-w)(14U delta f-5f delta U), B1=x^(-w)(14U delta T-9T delta U). They are polynomials of respective upper degrees k+D-w and d9+D-w, both <sig. Exact cancellation gives

    9T A1-5f B1=14U x^(-w)(9T delta f-5f delta T),

so for H the unit formal 14th root of U we have 9H^4 A1=5B1 mod x^sig. (Use f,T=S^5,S^9 mod x^e and H=S mod x^w.) The key combined precision bound, using (E), is

    k+d9+3D-2w <= (22w-11e+39)/3 < sig,

where the last inequality follows from 14e>25w+39, in particular our assumed 14e>25w+300. All scalar bounds in this section are included in the Lean companion.

If either A1 or B1 is zero, both are zero by their individual degree bounds. Their exact identities imply delta(fT/U)=0, so fT=U mod x^p and hence exactly (degrees <p). Therefore k<=d14<=D, and the first exact Wronskian gives integer multiplicity relations 14 mult(f)=5 mult(U), since 14D<p. Thus U=H0^14 for a unit polynomial H0 and H=H0.

If both are nonzero, their orders at zero coincide, say v0. Divide by x^v0 to obtain units A0,B0. From 9H^4 A0=5B0 mod x^(sig-v0), logarithmic differentiation gives

    4 A0 B0 delta U+14 U(B0 delta A0-A0 delta B0)

divisible by x^(sig-v0). Its degree is <=deg A1+deg B1+d14-2v0<sig-v0 by the combined bound. Thus it vanishes identically. The rational R=5B0/(9A0) has R(0)=1 and 7 delta R/R=2 delta U/U. At each nonzero root or pole, the local relation 7 ord R=2 ord U modulo p lifts to integers, because 7 max(deg A0,deg B0)+2D<p. Hence R^7=U^2 exactly (the quotient has no finite zero or pole and constant 1), and U=V0^7 for a unit polynomial V0, with H^2=V0 by formal uniqueness. Also 9H^4 A1=5B1 exactly.

To get an actual polynomial H, put W0=(9H^4 f-5T)/4, a unit polynomial since H^4=V0^2. The exact residual relation gives 14U delta W0-9W0 delta U=0: apply delta-(9/14)delta U/U to the two terms, using delta H/H=delta U/(14U). Thus 2V0 delta W0-9W0 delta V0=0. The bounds 2deg W0<=2 max(k+2D,d9)<p and 9deg V0<=9D<p give integer multiplicities. Therefore V0 is a square of a unit polynomial, and H itself is a polynomial. In either case 14deg H=d14<=D.

## 5. Exact tail contradiction

Since 5deg H,9deg H<w and d9<=w+2, write

    S=H+x^w Z0, T=H^9+x^w K1, f=H^5+x^w F1,

where K1,F1 are polynomials and deg K1<=2. Expanding the fifth and ninth powers to precision e=w+sig<2w gives 9H^4 F1=5K1 mod x^sig. The left degree is at most 4deg H+k-w<sig and 2<sig; hence the equality is exact.

If K1=0, then F1=0, f=H^5,T=H^9. The exact f C1 identity now gives

    C1=D_4 H^4+(gamma/2)x^e(k-5 delta H/H).

A nonconstant H has a genuine simple logarithmic-derivative pole at a nonzero root (multiplicity <p), impossible for polynomial C1. Thus H=1,k=0. In original variable B=1, m=e-w-eps, rho=e-w/2; r^2=1 mod X^m implies r=1+X^m V1 with deg V1=w/2+eps<m. Also K=0 mod X^m, Q=2V1+X^m V1^2. For eps=0, the coefficients at 1<=i<=deg V1 of DQ-tQ force the corresponding coefficients of V1 to vanish, since RHS is constant mod X^m and the multipliers i-t are units. Thus V1 is constant and w=0. For eps=1, t+1=p, coefficients 2<=i<=deg V1 of DQ likewise vanish, since RHS is proportional to X mod X^m. Then deg V1<=1, again w=0. Contradiction.

If K1 is nonzero, then 4deg H+deg F1=deg K1<=2, so H=1 and F1 is nonzero, l=deg F1<=2, k=w+l. We have

    f=1+x^w F1, T=1+(9/5)x^w F1,
    E=D_9 T=f+x^w C2, C2=(4h+w+delta)F1/(5h).

Because C1 has degree <e, f C1=E mod x^e and e<2w, division by unit f yields the exact polynomial C1=1+x^w C2 (using w+2<e). Hence f C1-E=x^(2w) F1 C2. Its x^e coefficient vanishes, but the exact identity requires gamma k/2, nonzero because 0<k<p. Contradiction. The two branches are excluded.

## 6. Conversion and verification scope

169d-133t=25w-14e, yielding the finite inequality. The stabilizer quotient preserves the reduced degree ratio. Along any sequence in the strict band with p tending to infinity the primitive quotient orders t tend to infinity, by the cyclotomic norm argument in Critic section 7 (for fixed t, the first nonzero moment h has 4<t/h<5, and a lower moment in the same cyclotomic class vanishes; its nonzero integral norm can have only finitely many prime divisors). Combine with the independently verified infimum I=7/9 and known L<=4/5. This proves the claimed author-level lower bound L>=133/169.

The Lean 4.36.0-rc2 companion [BiroThreeWronskians49.lean](BiroThreeWronskians49.lean), local Git blob 002a200a476a61d8ee9802da7560e0224efcdf6f, was checked with --error=hasSorry -DwarningAsError=true; 15 integer/degree/root-budget scalar declarations report only propext, Classical.choice, Quot.sound or subsets. The polynomial identities and finite-field proof are mathematical, not fully Lean formalized. This proof depends on the earlier mixed-power bound and pinned reciprocal setup; independent review and external priority are pending. It is not a complete determination of L and does not change the original solution count.

Next mathematical target: the high branch is no longer the threshold at 9/5. In the low branch put l=k-w. If k<=w, the combined logarithmic degree bound improves to 3s+11<sig whenever 4s+11<w. Thus an improvement to e/w<=7/4 would only need to exclude k>w in the remaining low branch, where q=sig-3l/2<sig, an exact polynomial inverse of G is available, and 0<l<=(2s+6)/3. The residual logarithmic derivative degree after division by x^sig is at most 4s+l+11-w. Exploit that small residual together with the exact linear identity (A); do not simply rerun the previous Wronskian threshold.
