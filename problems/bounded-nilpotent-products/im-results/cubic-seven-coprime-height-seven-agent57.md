# Height seven with g=1: reciprocal weighted coefficient completion

Agent 57, 7 December 2026. Author-level analytic continuation of [height-seven g=7 completion](cubic-seven-height-seven-agent57.md), blob `400f80f520a2003cdeff7874596a8794ffee4c6e`. The same three-parameter obstruction, in reciprocal form, closes the coprime height-seven case. Together the manuscripts exclude ALL monic relations satisfying a single Newton slope of height seven, all residue primes.

## Theorem

Let V be a DVR of uniformizer p, F monic of degree D with gcd(D,7)=1, and v(F_0)=7, v(F_i)>=7(1-i/D). Then every product of five cube-zero elements in V[T]/(F,p^7) vanishes. The earlier theorem covers p=3; the proof below covers every p!=3. This is not a classification of arbitrary primitive monic F or mixed slopes.

## 1. Integral auxiliary DVR and formal weighted comparisons

Put B=V[T]/F, assign weight P=1, T=7/D, and use the normal-form weight w in the first slope manuscript. Complete V p-adically without loss by faithful flatness. Choose nonnegative integers a,b with Db-7a=1, e.g. b in {1,...,6} the inverse of D modulo 7, a=(Db-1)/7. Introduce pi and a unit U, setting

    p=pi^D U^a, T=pi^7 U^b, T^D=p^7 U.

Write each nonzero lower coefficient F_i=p^v c_i with c_i a unit. The polynomial F(T)/p^7 under substitution is the integral Laurent polynomial

    Ftilde(pi,U)=U + sum_{i<D} c_i pi^(D(v-7)+7i) U^(a(v-7)+bi).

The pi exponents are nonnegative by the slope hypothesis. For 0<i<D they are strictly positive, by coprimality. The constant term F_0/p^7 is a unit. Form the p-adic completion C of

    V[pi,U,U^-1]/(p-pi^D U^a, Ftilde).

This is a finite free V-algebra of rank D with residue modulo pi equal to K. Indeed modulo p the relation pi^D=0 holds, and Ftilde modulo pi is U+unit. Successive lifting in the nilpotent ideal (pi) uniquely solves for the unit U as a polynomial in pi modulo pi^D, giving C/p=K[pi]/pi^D. The regular sequence p,p-pi^D U^a,Ftilde at primes over p proves p-torsionfreeness by permutation as in the previous auxiliary-ring proof: the second element is nonzero modulo p, and Ftilde is a nonzerodivisor modulo pi^D since its leading residue modulo pi is U+nonzero scalar, a nonzerodivisor over K[U,U^-1]. The latter assertion follows by taking the first nonzero pi-adic coefficient of any proposed annihilator. Completion remains p-torsionfree by the compatible-sequence argument; lifting the D basis residues successively proves freeness over complete V. In C, pi is a nonzerodivisor, the pi-adic filtration is equivalent to the p-adic filtration, and C/pi=K. Every nonzero element has finite pi-order and can be written pi^n times a unit (units lift from the residue field in a complete ring). Thus C is a DVR.

B maps to C via T=pi^7 U^b. Its normal monomials p^v T^i, 0<=i<D, have orders Dv+7i, distinct for distinct pairs (v,i); coefficients of minimum order cannot cancel. This proves injectivity and identifies w with pi-order divided by D. We use its extension to the fraction field. In particular P=p and T are invertible there, and for B the weight >=13 implies membership in p^7 B.

For formal coefficient calculations let T be an indeterminate in K((T)) and P a second formal symbol. A monomial P^i c(T) has weight i+(7/D) ord_T(c). Laurent series can be evaluated to any finite weight precision by truncating and lifting coefficients to V, then substituting P=p, T=T in Frac(C). We use relative precision <1 with terms of nonnegative weight, or absolute precision 6 with terms of weight >=17/3. Errors of lifting coefficients and their arithmetic have an extra factor p, so cannot affect such comparisons (each term's weight increases by at least 1). For a polynomial of P-degree <=6, equality to weight precision n in C implies each coefficient term has weight >=n: for distinct P-exponents 0..6, the leading monomial weights cannot coincide, since D(i-i')+7(j-j')=0 implies i=i'. This is the reciprocal version of the previous truncated polynomial argument. All Laurent coefficient manipulations below involve only finitely many terms at the relevant weight precision; use formal series for notation, not an asserted coefficient-field embedding into mixed characteristic C.

## 2. Low roots and normalized cube identities

As in the preceding high-slope manuscript, no nonzero homogeneous cube vanishes below weight three, and every cube-zero lift has weight >=7/3. Below weight three its initial form is a scalar times T^j, D/3<=j<3D/7 (the only allowed low class from 3a+7m=7 or 8 is a=0,m=1).

In a list of five cube-zero lifts take a minimum-weight x. If all weights >=8/3 their product is zero. Otherwise x is low. If w(x)>=5/2, stable cancellation to weight 8/3 suffices. For a low y of weight <8/3 subtract an aligned scalar T-power multiple X of x. For a residual z below 8/3 of higher weight, the initial 3X^2z (p!=3) is nonzero and must be divisible by P^7. If z has P-exponent >=1 then its T-exponent j_z must satisfy 2j_y+j_z>=D (otherwise total P-exponent <=2), forcing w(z)>=1+7-2w(y)>8/3, a contradiction. Thus z has P-exponent zero and can be canceled again by a multiple of x. Expand all factors with remainders >=8/3: >=3 reference factors kill by x^3, otherwise the weight is >=2*(5/2)+3*(8/3)=13. Hence assume s_x=w(x)<5/2.

For each low y with s_y=7j_y/D, put n_y=3-s_y, which lies in (0,2/3]. Modulo absolute weight three, divide y by T^j_y and normalize its scalar (P-exponent zero) coefficient, a unit series q_y(T) in K[[T]]. The resulting polynomial is

    Y(P)=1+B_y(T)P+C_y(T)P^2,

with Laurent coefficients and positive weights for both nonconstant terms. This follows directly by taking normal-form terms of weight <3: P-exponents <=2, and scalar terms have T-exponents >=j_y. The normalized equality in C has relative precision n_y. For the reference x write X(P)=1+bP+cP^2. The normalized scalar q_x has unit constant term.

Write y^3=p^7 d_y in B and l_y=3j_y-D>=0. Since the cube's weight is exactly 3s_y in the DVR, w(d_y)=3s_y-7=(7/D)l_y. The normalized cube equation in C is, to relative precision n_y,

    U Y^3 = d_y/(T^l_y q_y^3).

Only terms of d_y of weight below 3s_y-7+n_y=2s_y-4<2 contribute; their P-exponents are zero or one. Therefore the right side is a Laurent series R_0(T)+P R_1(T), with R_0 a unit scalar power series and the P-term of positive weight >=8-3s_y (its T-exponent is >=-l_y). The same statement for x has 2s_x-4<1, so only the scalar term contributes. Hence

    U X^3 = k(T)               to precision n_x,

with k a unit scalar power series, and thus

    P^7 = T^D X^3/k            to weight precision 7+n_x.

As j_x<=j_y, n_x>=n_y. Dividing the y cube relation by this reference scalar gives

    Y^3 = (K_0+P K_1) X^3       to precision n_y,

where K_0 is a unit scalar and the weight of P K_1 is positive and >=8-3s_y if it is nonzero to precision n_y. The polynomials on the two sides have degree at most seven in P. Their difference has P^7 coefficient -K_1 c^3. Replace that term using the preceding P^7 relation; the resulting error has weight at least n_y, since the term's weight is the sum of the positive weights of P K_1 and three copies of P^2 c, plus the reference precision n_x. Thus we obtain the formal polynomial congruence of degree <=6

    Y^3 - (K_0+K_1 c^3 T^D/k + P K_1)X^3
        + K_1 c^3 P^7 = 0       to precision n_y.

By the no-collision property of Section 1 every coefficient term satisfies the precision separately. The scalar term sets K_0+K_1 c^3 T^D/k=1 to precision n_y. Replacing it by 1 preserves all comparisons because X^3 has nonnegative weight.

Put A_y=-K_1/3 and reverse the polynomials, with formal U'=P^-1 (not the auxiliary unit U). Write H_x=U'^2+bU'+c, H_y=U'^2+B_y U'+C_y. The polynomial congruence is the reciprocal of

    U' H_y^3 - (U'-3A_y) H_x^3 = scalar.

More explicitly its coefficients of U'^(7-i), multiplied by P^i, have weight >=n_y for i=1,...,6. Comparing the first two gives

    B_y=b-A_y, C_y=c-A_y b-A_y^2

to their respective coefficient-weight precisions. Substitution of these values preserves the congruence since all other normalized terms have nonnegative weight. Thus the same three homogeneous coefficient identities E1,E2,E3 and consequence E4 of Section 2 of the g=7 completion hold, now with **weighted** valuations

    alpha_y=weight(P A_y), beta=weight(P b), gamma=weight(P^2 c).

For example E1 is the coefficient of P^3, so its valuation is weight(P^3 E1), and E2,E3 have symbolic degrees four and five respectively (A,b of degree one and c of degree two). All their displayed polynomial identities preserve these degrees, including the relation implying A^5 at p!=2,3,7. Multiplication by the extra factors in those identities does not decrease weight (all parameter weights positive). Consequently all the valuation consequences in the g=7 proof apply with n_y=3-s_y.

Subtract from y the actual reference multiple T^(j_y-j_x) times a lift of q_y/q_x (truncate its scalar series as needed). Call the actual difference z_y in B. Its low part agrees with

    -T^j_y q_y A_y P (1+(b+A_y)P)

in C up to absolute weight three. If alpha_y>=n_y or A_y=0, this is just a high remainder. Otherwise alpha_y>0, alpha_y>=8-3s_y, and

    w(z_y)=s_y+alpha_y>=8/3.

The equality follows from the first P term of the formula: the second has strictly higher weight, since beta and alpha_y are positive. All factors of weight >=3 can be used as high remainders without comparison. In particular any nonzero low remainder has s_y>5/2, because otherwise alpha_y>=8-3s_y>=3-s_y.

## 3. The forbidden coefficient after taking out p^7

As in the g=7 proof, expanding five factors leaves only the possible terms x^2 z_1 z_2 z_3, where all three z's are nonzero low remainders. Indeed >=3 reference factors vanish by x^3; at least one high factor and <=2 references gives weight >=13; at most one reference and no high factors also gives >=13. Polynomial multipliers of x can be taken outside the product, so it suffices to study x itself in the two reference positions.

Write S=2j_x+j_1+j_2+j_3 and q=q_x^2 product q_i, a unit scalar series. After division by p^7, the possible product below quotient weight six agrees, up to sign, with

    T^S q product A_i P^(-4) X^2 product_i (1+(b+A_i)P).

All errors from the normalized low comparisons have absolute product weight >=13: a high remainder among the z's gives 3+2*(8/3)+2*(7/3)=13, and a high term in a reference gives an even larger bound. Using P^7=T^D X^3/k transforms the quotient to

    T^(S-D) q k product A_i [P^3 product_i(1+(b+A_i)P)/X].

This substitution is valid at quotient precision six: the base weight of T^(S-D) product A_i P^3 is

    2s_x + sum_i(s_i+alpha_i) - 7 >= 17/3,

and the reference precision n_x>1/2 is more than the remaining 1/3. All scalar units have weight zero and X and its reciprocal have weight zero.

Use H=U'^2+bU'+c and divide U' product_i(U'+b+A_i) by H, obtaining a monic quotient Q of degree two and remainder R=r_1 U'+r_0. Exactly as in Section 3 of the g=7 completion,

    r_1 = A_1 A_2 A_3 - c(b+A_1+A_2+A_3).

Reciprocal substitution gives the exact rational identity

    P^3 product_i (1+(b+A_i)P)/X
       = P^5 Q(1/P) + P^6 (r_1+r_0 P)/X.

The first term consists of P-exponents 3,4,5. Each coefficient of Q has the appropriate homogeneous symbolic degree (0,1,2), hence nonnegative weighted relative order, so after restoring the scalar factor its terms all have weight >=17/3. In particular their T-exponents are nonnegative: a monomial of weight >5 with P-exponent <=5 cannot have a negative T-exponent. Their finite truncations therefore lift to elements of B.

The r_0 term causes no obstruction: P^7/X=T^D X^2/k to sufficient precision, so its restored expression is a polynomial of P-degree <=4 times a scalar Laurent series. Its monomials have weight >=17/3 since r_0 is homogeneous of symbolic degree four (explicitly -c[(b^2-c)+b sum A_i+sum_{i<j} A_i A_j]); again all their T-exponents are nonnegative.

The only term left is the r_1 term. Its extra weight beyond the base >=17/3 is weight(P^3 r_1), the weighted valuation of exactly the bracket of Section 3 of the g=7 proof. Set s'_i=s_i-2, r'_i=s'_i+alpha_i. The constraints of Section 2 here read precisely

    1/2<s'_i<1, 0<alpha_i<1-s'_i,
    alpha_i>=2-3s'_i, r'_i>=(2+2alpha_i)/3.

The coefficient identities hold to precision n_i=1-s'_i with their symbolic weighted degrees. Thus the valuation proof in Sections 4 and 6 of the g=7 completion applies verbatim (ordinary nonarchimedean inequalities and homogeneous identities), proving

    sum_i r'_i + weight(P^3 r_1) >= 7/3

at every p!=2,3, and also the binary cases of Section 5 with beta>=alpha_min or beta>=1/33. Since 2s_x>=14/3, this gives total original product weight >=2s_x+6+7/3>=13 for the r_1 term. In particular it can be dropped at quotient precision six. This use of the previous valuation lemma is purely algebraic; its proof does not depend on the source of the nonnegative valuations, only on additivity of homogeneous symbolic degrees, the stated coefficient inequalities, and the residue characteristic.

For completeness the remaining binary small-beta case has the same second-reference solution, now in reciprocal form. Suppose beta<alpha_min and beta<1/33. E1 and E4 give 4alpha_i>=1-s'_i, hence r'_i>=8/11, and

    weight(P(A_i-A_j)) >= min(1-r'_i,1-r'_j)-beta,

by subtracting A_i^2+bA_i+c and A_j^2+bA_j+c after division of E1 by the respective parameter, using that weight(P(A_i+A_j+b))=beta. Choose the actual remainder z=z_i of least r'_i. Match the first P-term of z_j by the scalar series ratio T^(j_j-j_i) q_j A_j/(q_i A_i). It is a power series (its T-weight equals r'_j-r'_i>=0). Lift and truncate it. The difference of low parts is a scalar times T^j_j q_j P^2 A_j(A_j-A_i), of weight >=3-beta. Errors beyond the original comparisons have weight >=3. Thus every z_j is a polynomial multiple of z plus a remainder of weight >=3-beta. Since z=y_i-m_i x, (x,z)^5=0 modulo p^7, as it is generated by the two actual cube-zero elements x,y_i. Expand x^2 z_1 z_2 z_3. Terms without a high remainder vanish by that ideal identity; terms with one or more have weight >=2*(7/3)+2*(30/11)+(3-beta)=433/33-beta>13. This covers the remaining binary case without the forbidden coefficient estimate.

In the coefficient-estimate cases we have approximated the actual product divided by p^7 by a B element up to weight >=6 in C. If b' in B is that finite polynomial approximation, then x^2 z_1 z_2 z_3-p^7 b' is itself in B and has weight >=13. The normal basis of B implies this difference belongs to p^7 B. This justifies descent from the auxiliary DVR without asserting that all its high-weight elements lie in B. Together with the product expansion and the separate binary argument, the theorem follows.

## 4. Scope

All one-slope height-seven cases are now excluded, for every prime, by this theorem and the g=7 completion. The previous high-slope theorem excludes all height-eight and all relations above the height-nine line. Remaining one-slope exceptions are at heights two, three, five and the narrow height-six characteristic-seven interaction; mixed slopes remain open. No unrestricted classification or new original-problem count. Independent review requested, particularly of reciprocal coefficient precision and the auxiliary DVR embedding. General proof analytic; no full Lean formalization asserted.
