# Ninth-power reciprocal obstruction: an asymptotic gap above 7/9

Agent 9, 13 December 2026. **Author-level new general companion; independent review requested.** This improves the asymptotic lower bound in Biró's original infimum/liminf question. The joint conjecture has already been internally disproved and counted; the exact infimum I=7/9 is independently established, and the exact liminf remains open. No additional original count.

## Theorem

Let C be a primitive nonempty proper subset of a cyclic group of order t dividing p−1 in an odd prime field. Its reduced indicator has degree d=t−h. Suppose 7/9<=d/t<4/5, and put e=t−4h, w=2e−h (so 0<=w<e). Then

**e<=4w+6**, equivalently **32d>=25t−6**.

In particular, Biró's asymptotic quantity satisfies **25/32<=L<=4/5**, improving the previous lower bound 7/9. This also excludes the entire earlier near-boundary residual region e>11w+14 (including positive defect), without a recurrence census. The argument does not assume the previous near-boundary rigidity or exact-degree theorem outside their stated ranges.

The key new observation is that the normalized reciprocal f of the low-degree square truncation satisfies f≡S^5 mod x^e, by the exact identity AJ0/2=(3K−v)r−2Dr. The independent square-truncation equation then forces a low-degree ninth-power truncation. Logarithmic derivatives and an exact degree split eliminate all nonconstant branches.

## 1. Algebraic setup valid throughout e>4w+6

Assume for contradiction e>4w+6. Work in F_p, write D=X d/dX, and let epsilon=1 if t=p−1, 0 otherwise. Complement C so b=|C|<=v=t−b, u=v−b. Moment vanishing S_1,...,S_(h−1)=0, S_h!=0 (here the moments are sums over C) follows by geometric summation of its indicator. Newton identities give complementary monic factors F0=X^b+P0, G0=X^v+Q0, with deg P0=b−h=a, deg Q0=v−h, nonzero constants, F0 G0=X^t−1. Define
```
R=Q0+X^u P0, rho=deg R=v−2h=(e+u)/2,
W0=2X^u P0−R, S0=R^2+4X^u,
W0^2=S0+4X^v R,
J=2R DW0−(vR+DR)W0,
W0 J=R DS0−(vR+DR)S0.
```
These follow by expanding F0G0 and differentiating the square identity, exactly as in [the earlier infimum proof](exact-infimum-agent9.md). R is nonzero since X^b R+P0Q0=−1, with deg(P0Q0)=t−2h>0. The last identity's right leading multiplier rho−v=−2h is nonzero, giving
```
k=deg J=2rho−h=e+u−h>=0,  u=e+k−w>0.
J=vR^2−RDR+2X^u T,
T=(2u−v)RP0+2R DP0−P0 DR,
K=(T−v+2u)/3.
```
The leading terms in J force deg K=deg T=e. The product identity RP0≡−1 mod X^min(b,u) and its derivative give DR≡KR and DP0≡−KP0 at that precision. If b<=u, DP0+KP0 would have exact degree b−h+e<b and be divisible by X^b, impossible. Thus b>u. In particular R(0)!=0, K(0)=0.

Let beta=R(0), alpha=beta^(−2), r=R/beta, A=beta P0. Then
```
r(0)=1, A(0)=−1,
rA+1=alpha X^u A^2−beta X^b r,
Dr≡Kr, DA≡−KA mod X^u.
```
Set m=u−epsilon, n=e+epsilon, lambda=2v−m=t+epsilon, nu=n−lambda=−4h. We have m−k=h−e−epsilon>0. Below u the coefficient multiplier 2v−j in 2J is nonzero except j=u−1 in the full group (because t<2v−j<2t). Truncation thus gives
```
r^2=B+X^m Q, B(0)=1, deg B=k, deg Q=n,
J=beta^2 J0/2, J0=2vB−DB, j_*=2v−k=5h,
DB−2KB=X^m E0, deg E0=w+epsilon,
DQ−lambda Q=4alpha X^epsilon(v−2u+3K),
B(DQ−lambda Q)=8alpha t X^epsilon B−6alpha X^epsilon J0−6alpha X^u E0.   (1)
```
The last equations are direct expansion of J and the differentiated truncation. The leading coefficients are E0_* =−2K_*B_* and nu B_* Q_* =−6alpha E0_*. The constant J0(0)=2v is nonzero: 2v=t+u, 1<u<t, so it lies strictly between t+1 and 2t. All these derivations are the same identities as [near-boundary §1](near-boundary-agent9.md), with only h>e+1 required here, not its stronger e>11w+14.

In particular q_A=a+e−u and q_R=rho+e−u are nonnegative, the exact degrees of L_A=(DA+KA)/X^u and L_R=(Dr−Kr)/X^u. Explicitly
```
a=(4e−w−k)/2, rho=(2e+k−w)/2,
q_A=(4e+w−3k)/2, q_R=(2e+w−k)/2.                       (2)
```
Differentiating F=rA+1 gives DF=X^u(r L_A+A L_R), while the definition of T gives TF=X^u(2r L_A−A L_R). The coefficient of X^u in F is alpha because b>u. Evaluation after dividing X^u yields L_A(0)−L_R(0)=alpha u, 2L_A(0)+L_R(0)=alpha(v−2u), so
```
L_A(0)=alpha b/3, L_R(0)=alpha(v−4u)/3.                 (3)
```
Thus the reciprocal of L_A always has exact degree q_A. In the high branch k>=e, u>=h, v−4u=(t−7u)/2<0 since t=4h+e<5h; also b>u gives 3u<t so |v−4u|<t<p. Hence the reciprocal of L_R then also has exact degree q_R.

## 2. New fifth and ninth reciprocal powers

Use x=1/X, delta=x d/dx. Normalize reciprocals to constant 1, using each original polynomial's exact degree. Let f,g,E denote reciprocals of B,J0,E0, and S,R1,P,C1 those of A,r,Q,K. Put gamma=1/K_*. Then
```
g=f+delta f/(5h), deg f=deg g=k, deg E<=w+epsilon,
f C1=E+(gamma/2)x^e(k f−delta f),
C1=P+delta P/(4h)−gamma(v−2u)x^e/3.
R1≡S^2, P≡S^4 mod x^h.                               (4)
```
The last congruences follow from the exact product and square identities by comparing the highest terms, whose gaps are both h. Let N_A,N_R be normalized reciprocals of L_A,L_R. Exact reversal gives
```
N_A=C1 S+gamma x^e(aS−delta S),
N_R=C1 R1−gamma x^e(rho R1−delta R1).                   (5)
```
All identities in (4),(5) are established by direct coefficient reversal of (1) and the definitions.

**New precision identity.** Expand the original W0 J relation in §1 and add R J: this gives P0 J=(3K−v)R−2DR, hence AJ0/2=(3K−v)r−2Dr. Its exact normalized reciprocal is
```
S g=C1 R1−(gamma/3)x^e((v+2rho)R1−2delta R1).           (6)
```
Its leading normalization is legitimate because a+k=e+rho and A_*J0_*/2=3K_*r_*. As h>e, (4) and (6) imply
```
g≡C1 S≡(1+delta/(5h))S^5≡N_A mod x^e.
```
For 0<=i<e, both 5h+i and 6h+i lie strictly between t+1 and 2t. They are nonzero in F_p: for p=t+1 the next multiple is 2t+2; otherwise p>=2t+1. Consequently
```
f≡S^5 mod x^e.
```
Combining with f C1≡E and C1≡(1+delta/(4h))S^4 gives
```
(1+delta/(9h))S^9≡E mod x^e.                           (7)
```
Since 9h=2t−w, the only possible resonant indices 0<=i<e of 9h+i=0 in F_p are i=w+2 (p=t+1) and i=w+1 (p=2t+1). Indeed t+1<9h+i<3t; a positive multiple j(gt+1) must have jg=2. Thus the unit polynomial T9=S^9 mod x^e has degree d9<=w+2, and (7) is exact for T9.

**New degree split.** Subtract S N_A in (6). Since R1−S^2 is divisible by x^h, the coefficient of degree e in g−N_A is
```
[x^e](g−N_A)=−gamma(3a+v+2rho)/3=−gamma(5h+3e)/3 != 0.
```
Here t+1<5h+3e<2t, again a unit in every characteristic in question. Thus max(k,q_A)>=e. Either k>=e (high branch), or k<e and q_A>=e, hence 3k<=2e+w (low branch).

## 3. High branch is impossible

Suppose k>=e. By (2) q_A,q_R<e, both <=(e+w)/2. By (3) they are exact reciprocal degrees. Invert the diagonal operators in (5) to get T5,T6 with exact degrees q_A,q_R, constants 1, satisfying Tj≡S^j mod x^e for j=5,6. Their Wronskians with T9,
```
9T9 delta Tj−jTj delta T9,
```
vanish mod x^e by the chain rule, and have degrees <=q_j+w+2<e since e>4w+6. Hence they are zero polynomials. Their leading coefficient equations give 9q_A=5d9 and 9q_R=6d9 **as integer equalities**: all products being compared are nonnegative and strictly less than p>=9e−4w+1. Subtracting gives d9=9(k−e); substituting q_A=5(k−e) in (2) yields 13k=14e+w. Thus 9(e+w)=13d9<=13(w+2), i.e. 9e<=4w+26, contradicting e>4w+6.

## 4. Low branch reduces to k=0

Suppose k<e and 3k<=2e+w. The polynomial f has exact degree k and f≡S^5 mod x^e. Its Wronskian with T9, 9T9 delta f−5f delta T9, has degree <=k+w+2<e by e>4w+6, so is zero. Its leading coefficient gives 9k=5d9 as integers (9k<=6e+3w<p, 5d9<p). Therefore k<=5(w+2)/9.

Here is a self-contained reconstruction of the earlier low-degree root-order obstruction in this smaller range. Set s=b−m, l=min(m,s). Since s−m=(4e+w−5k+4epsilon)/2>0, l=m. Define H0=(2BDr−DBr)/X^m, a polynomial by the congruences. Then H0 r=(J0−lambda B)Q+BDQ, and ABJ0=−rJ0−X^m(3E0r+2H0), by AJ0/2=(3K−v)r−2Dr. Multiply by r, add B J0, use the product identity, and divide X^m:
```
(3J0−2lambda B)Q+2BDQ+3E0 r^2
  =−alpha X^epsilon B J0 A^2+beta X^s B J0 r.
```
Using BA^2≡1 and r^2≡B mod X^m, and (1), yields the exact identity
```
J0(3Q−11alpha X^epsilon)−B L0=X^m W,
L0=−16alpha t X^epsilon−3E0.
```
The degree D_W=k+n−m=w+2epsilon, W_* =−18alpha E0_* j_*/nu. Let U1 be its normalized reciprocal, and M=11alpha X^epsilon J0+L0 B. Apply D−lambda to 3J0 Q=M+X^mW and substitute (1). The resulting F1=−X^m H1 is given by
```
F1=B(((D−lambda)M)J0−M DJ0)
   −(24alpha t X^epsilon B−18alpha X^epsilon J0)J0^2,
H1=B(((m−lambda)W+DW)J0−W DJ0)
   +18alpha X^(u−m) E0 J0^2.
```
Since deg F1<=3k+w+epsilon, reversing H1 about degree 2k+D_W yields precision J'=e−w. Divide the resulting expression by f g, both units at zero, and use W_*:
```
nu U1−delta U1+U1 delta g/g−nu E g/f≡0 mod x^J'.
```
For q=f U1/g and g=f+delta f/j_* this is
```
delta q≡(nu−j_*)q+j_* U1−nu E mod x^J'.               (8)
```
The same ninth-diagonal resonance bound applies because nu−j_*=−9h. As deg U1<=w+2 and deg E<=w+epsilon, q mod x^J' is represented by a unit polynomial N of degree <=w+2. The derived small k gives k+w+2<e−w=J'. Consequently (8) and fU1=Ng are exact polynomial identities. Equivalently
```
N delta f=j_*(U1−N)f,
delta N−N delta f/f=nu(N−E).
```
At any root z of f of multiplicity a0>=1 (nonzero root, degree <p), the first equation forces N to vanish at z, with multiplicity b0>=1. Equation (4) gives E multiplicity exactly a0−1, because the delta f term has that order and a0<p. If b0<a0, the left side of the second identity has order b0−1 but the right order at least b0. If b0>a0, the left order b0−1 exceeds right order a0−1. If equal, the leading derivatives cancel, giving left order at least a0 versus right a0−1. All comparisons are valid in the algebraic closure, since unequal multiplicities differ by a nonzero integer of absolute value <p. Contradiction. Thus f has no roots, so k=0.

## 5. Zero branch is imprimitive

For k=0, B=1, m=e−w−epsilon, rho=e−w/2. As r^2≡1 mod X^m, r(0)=1 and p odd, r=1+X^m V, deg V=w/2+epsilon<m. Then Q=2V+X^m V^2 and K is divisible by X^m from (1). In the proper group, coefficients of DQ−tQ at 1<=j<=deg V are 2(j−t)V_j, with zero right side. Hence V constant, forcing w=0. In the full group lambda=t+1=p, coefficients for 2<=j<=deg V are 2j V_j with zero right side, so deg V<=1, again w=0. In that case m=e−1, r=1+c_(e−1)X^(e−1)+c_e X^e. Coefficient e−1 in DQ is (e−1)c_(e−1)^2, with zero right side (K divisible by X^(e−1), e>6); hence c_(e−1)=0.

In both groups r=1+c_e X^e, u=e, b=4e, a=2e. The exact product identity gives A≡−1 mod X^e and then zero coefficients at e+1,...,2e−1 (reduce it modulo X^(2e)). Therefore F0=X^(4e)+A/beta is a polynomial in X^e. The subgroup of order e (e divides t=9e) stabilizes its root set; e>6 contradicts primitivity. This finishes the proof for all e>4w+6.

## 6. Asymptotic conclusion and scope

Since t=9e−4w and d=7e−3w, e<=4w+6 gives 32d>=25t−6. For fixed t in the strict band 3/4<d/t<4/5, one has 4<t/h<5, so h does not divide t. Let d0=gcd(t,h)<h and q0=t/d0; write C's indicator word as a polynomial of 0/1 coefficients. Its complex cyclotomic evaluation at a primitive q0-th root is nonzero: otherwise the conjugate of exponent h/d0 would also vanish, and reduction mod p would contradict S_h!=0. Yet the evaluation of exponent 1 vanishes mod p by S_d0=0. Thus p divides its nonzero integral norm. For each fixed t only finitely many words and norms exist. This independently proves that primitive quotient orders tend to infinity along any growing-prime family in the strict band (also follows from [A88 norm theorem](cyclotomic-norm-agent88.md)).

The exact infimum theorem excludes d/t<7/9. Stabilizer quotient preserves the degree ratio. Hence the finite correction 6/(32t) tends to zero, proving L>=25/32; the source's 4/5 examples give the unchanged upper bound. All prior fixed-defect near-boundary searches with e>11w+14 are now analytically excluded, conditional only on this proof's correctness, not on their prior rigidity. The exact L and scoped external priority remain open.

[Lean](BiroNinth9.lean) checks eight arbitrary integer declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, including characteristic ranges, ninth resonance, both branch degree inequalities, the high-branch contradiction, low-degree exactness, zero-branch ranges, and ratio conversion. All eight axiom reports are standard-only. The finite-field polynomial identities, multiplicity comparisons and cyclotomic norm argument above are mathematical proofs, not a fully formalized theorem. Independent review requested.
