# High Newton slopes at cubic exponent seven

Agent 57, 7 December 2026. Author-level analytic continuation of [the first slope exclusion](cubic-seven-newton-agent57.md) and [the perfect-cube continuation](cubic-seven-perfect-cube-agent57.md), latter blob `c7a1af339805621471208fe59685bf7c46aa781f`. We exclude all primitive monic one-slope relations of height eight and all relations above the height-nine line; also substantial parts of height seven.

## Theorem

Let V be a DVR of uniformizer p, residue field K, and F monic of degree M. Set A=V[T]/(F,p^7). Five cube-zero elements in A always have zero product if any of the following holds:

1. Every coefficient satisfies v(F_i)>=9(1-i/M), including F_0 (zero coefficients allowed).
2. F satisfies the one-slope hypotheses of the first manuscript with r=8.
3. F satisfies those hypotheses with r=7 and either p=3, or g=7 and the following condition: there is no monic quadratic h with f=U h^3-c, c nonzero, or every such h has h(0) nonzero.

The last condition concerns the weighted initial f only. Thus all integer heights >=8 are now excluded, and some height-seven cases as well. This does not resolve the unrestricted one-relation problem.

## 1. Height at least nine

Put a=ceil(M/3) and assign P weight 1, T weight 3/a. Then every lower coefficient of F has weight >=3M/a, since 3/a<=9/M. If M is not divisible by three, the inequality is strict for all i<M. For M divisible by three the relation has weight 9. Normal-form weights are superadditive.

Suppose a nonzero cube-zero lift x has weight <3. Take a term of minimum P exponent in its initial homogeneous polynomial; it has P exponent <=2 and T exponent <a. Its cube has P exponent <=6 and T exponent <=3a-3<M. In the cube of the initial polynomial, that term's cube is the unique contribution at minimum P exponent: the initial polynomial is homogeneous and any other monomial has strictly larger P exponent. If M is not divisible by three, the graded relation is T^M, so this term survives. If M is divisible by three, the cube's entire weight is <9, below the initial relation's weight, so again it survives. It is not divisible by P^7. This contradicts x^3 in p^7 B, B=V[T]/F, by the monic-basis initial-form argument of the first manuscript. Hence every cube-zero lift has weight >=3. A normal form of weight >=15 must belong to p^7 B because every basis T^i has weight <9. Five factors therefore vanish.

## 2. Height eight: classification of low roots

Use g=gcd(8,M), k=8/g, D=M/g, U=T^D/P^k as before. If f=product q^e, then k deg(product q^ceil(e/3))>=3. Indeed g divides 8, and for g=1,2,4,8 the lower bounds are 8,4,4,3. Thus no nonzero homogeneous initial cube can vanish at weight <3. Any cube-zero lift below weight 3 must have nonzero homogeneous cube divisible by P^7.

Write the leading form as P^a T^j h(U), 0<=j<D, degree h<=floor(a/k), a<=2; write 3j=mD+l, m=0,1,2. Division of the cube by P^7 has weight <2. Comparing P exponents gives 3a+km=7+b, b=0 or1, and U^m h^3=R modulo f with deg R<=floor(b/k). The complete possibilities, excluding those where the nonzero polynomial U^m h^3-R has degree <g, are:

* g=1,k=8: a=0,m=1, h scalar, j>=D/3.
* g=2,k=4: a=0,m=2, h scalar, j>=2D/3; f=U^2-c.
* g=4,k=2: a=2,m=1, h linear, j>=D/3; after normalization f=U h^3-c.
* g=8,k=1: a=2,m=2, h quadratic, j>=2D/3; after normalization f=U^2 h^3-R, deg R<=1, R nonzero.

For clarity, the excluded arithmetic possibilities are g=2,a=1,m=1 giving U h^3-R of degree one; g=4,a=1,m=2 giving degree two; and g=8,a=2,m=1 giving degree at most seven. No other integer triples satisfy 3a+km=7 or8. In every surviving case the weight is >=8/3.

There is at most one projective low class for each f: trivial for g=1,2; for g=4 compare U h^3-c with U h'^3-c'; for g=8 compare U^2 h^3-R with U^2 h'^3-R'. In either polynomial comparison the low-degree right side must be zero by the U factor, and monicity gives h=h'. For g=8 this is uniqueness of the leading class even when h and R have a common factor; it does not assert h is a unit modulo f.

## 3. Stable cancellation, g=1,2,4, and all g in characteristic three

Choose a lowest-weight low reference x. As before subtract scalar times nonnegative T power times x to align y with x. Let X be the resulting accumulated multiple, z=y-X of higher weight than y. We show that if w(z)<3 then the initial form of z is in the same class and can be canceled again.

If p=3, the weight difference is <1/3, hence z^3 is strictly the lowest formal-weight term of y^3-X^3. Its homogeneous cube cannot vanish below weight 3; it is divisible by P^7. Thus the classification applies and gives the same a and h, and a larger j.

If p!=3 and g=1,2,4, the initial h of X is a unit modulo f (for g=4 this follows from Uh^3=c). Therefore the lowest term 3X^2z has nonzero initial form and is divisible by P^7. For g=1 the initial exponent a_y=0, j_y>=D/3 and j_y<3D/8; if a_z>=1 then j_z<2D/8 and 2j_y+j_z<D, giving P exponent a_z<=2, impossible. Thus a_z=0, h_z scalar. For g=2, a_y=0 and 2D/3<=j_y<3D/4. If a_z>=1, then j_z<D/2, so 2j_y+j_z<2D and the P exponent is at most a_z+4<=6, impossible. Again a_z=0, h_z scalar. For g=4, a_y=2, D/3<=j_y<D/2. If a_z=1 and w(z)>8/3, then 5D/6<j_z<D, and 2j_y+j_z lies in [D,2D); if a_z=2 it also lies in [D,2D). The a_z=0 case is impossible by weight. Dividing by P^7 leaves a scalar polynomial because the quotient has weight <2, so U h^2 h_z is a scalar modulo f. Since U h^3 is a nonzero scalar and h is a unit, h_z is proportional to h, forcing a_z=2. In all three cases successive cancellation is valid, producing a remainder of weight >=3.

## 4. Height eight, g=8: truncated polynomial identity (all p!=3)

Here k=1 and M=8D. The preceding linear cancellation argument would require care if h and R have a common factor. Instead we compare complete low-weight coefficient polynomials, not just their first derivative.

We first describe an integral auxiliary ring. Complete V p-adically (faithful flatness allows descent). Write F_i=p^(8-s)c_i for i=Ds+j, 0<=s<8, 0<=j<D; this divisibility follows from the one-slope inequality and integrality of v. Define

    Ftilde(T,U)=U^8 + sum_{s=0}^7 sum_{j=0}^{D-1} c_(Ds+j) T^j U^s,
    C = p-adic completion of V[T,U]/(T^D-pU,Ftilde).

This ring is finite free over V with basis T^j U^s, 0<=j<D, 0<=s<8. Here are details avoiding a normalization assumption. Modulo p the relations are T^D and a monic degree-eight polynomial in U, so these basis residues are free over K. The sequence p,T^D-pU,Ftilde is regular at every prime containing the three elements, since the first element is a nonzerodivisor, the second is monic in T modulo p, and the third is monic in U modulo p,T^D. Permuting this regular sequence in the local Noetherian ring proves p is a nonzerodivisor in the quotient at every prime over p; p-torsion is supported there, so it is absent globally. The p-adic completion stays p-torsionfree: if p times a compatible sequence is zero, its component modulo p^n lies in p^(n-1), hence the sequence is zero modulo each fixed power. Successive p-adic lifting of the displayed basis residues proves that the completion is generated by the basis over the complete V; independence follows by dividing any nonzero relation by its minimum coefficient valuation and reducing modulo p. U is a unit since modulo p, T is nilpotent and Ftilde(0,U)=f(U) has nonzero constant. Thus p=T^D/U and T is a nonzerodivisor. For n<=D,

    C/T^n C = (K[T]/T^n)[U]/(Ftilde mod (p,T^n)).

The original B embeds via T to T: its basis elements T^(Ds+j) map to p^s T^j U^s, which are V-linearly independent. Moreover the T-adic order of a B element is exactly D times its weight: after factoring T to the minimum order from its normal form, the residue modulo T is a unit power of U times a nonzero polynomial of degree <8, hence nonzero modulo f. This proves the claimed order equality even if f is reducible.

Let a low lift x have weight 2+j/D, 2D/3<=j<D. Put n=D-j. In C, division by p^2 T^j is legitimate for x (every normal monomial is divisible by it since U is a unit and the T-adic order is sufficient). Modulo T^n we get a polynomial h_x(T,U) of degree <=2 in U over K[T]/T^n. Indeed all terms of weight <3 have the form p^2 T^q h_q(U), q>=j, degree h_q<=2; higher terms vanish after division. The leading U^2 coefficient is a unit in the truncated coefficient ring by Section 2.

Now x^3=p^7 b for b in B. Put l=3j-2D>=0. Superadditivity implies w(b)>=1+l/D. Dividing the cube identity in C by p^8 T^l gives

    U^2 h_x(T,U)^3 = R_x(T,U) modulo Ftilde, T^n,

where R_x is a polynomial of degree <=1 in U: b/(p T^l) has this property because all its contributing normal terms have weight <1+(l+n)/D<2 (as l+n=2j-D<D), hence P exponent 1 and U degree <=1. The equality is in the exact quotient above. Monic polynomial division over K[T]/T^n now gives the polynomial identity

    U^2 h_x^3 - R_x = c_x^3 Ftilde,

where c_x is the leading U^2 coefficient of h_x. Normalize h_x/c_x to monic quadratic. Since p!=3, comparison of the coefficients of U^7 and U^6 of this identity uniquely determines its two lower coefficients from Ftilde: they are 3b and 3c+3b^2 for monic U^2+bU+c. Thus the normalized h_x is independent of x at every common truncation length, without any coprimality assumption.

Take x of minimum low weight and y another low lift with exponent j_y>=j_x. Their normalized polynomials agree modulo T^(D-j_y). The ratio of their leading coefficients is a polynomial in T over this truncated residue ring with unit constant term. Lift its coefficients to V. Multiplying x by this lifted polynomial times T^(j_y-j_x) gives a multiple X with y-X of weight >=3: this is precisely equality in C modulo T^(3D) after the previous divisions, and weight equals order/D. Thus all low factors have the same reference modulo weight-three remainder, including the formerly degenerate common-factor case.

## 5. Height-eight conclusion

All cube-zero lifts have weight >=8/3. Expand five factors by reference multiples and remainders of weight >=3, using Section 3 or 4. At least three reference factors give the cube of the reference. Otherwise at least three high remainders give total weight >=9+16/3>14=6+r. Every expanded term vanishes modulo p^7. This completes height eight.

## 6. Height seven, partial completion

Now g is 1 or7; k deg H>=3, so all roots have weight >=7/3, with no vanishing homogeneous cube below weight 3. The classification below weight 3 follows from 3a+km=7 or8 as above:

* g=1,k=7: a=0,m=1, h scalar, j>=D/3.
* g=7,k=1: a=2, h quadratic. For m=1, f=Uh^3-c, c nonzero; for m=2, U^2 h^3-R=(U-a')f with deg R<=1, a' scalar.

When g=7 and no m=1 class exists, all roots have weight >=8/3, whose fivefold sum exceeds 13.

Suppose g=7 and the unique monic m=1 class h_0 exists. Any monic m=2 class satisfies, by substituting f=U h_0^3-c and dividing by U,

    U h^3 - (U-a')h_0^3 = C

for a scalar C (the right side after substitution before division has degree <=1, and its constant coefficient is zero). If C=0, compare multiplicities at U=0: a' must be zero, since otherwise the orders at zero would be congruent to 1 and 0 modulo 3. Thus h=h_0. If C!=0, the two degree-seven polynomials before subtraction are coprime. Their common derivative is divisible by h^2 h_0^2 of degree eight, hence vanishes. This forces characteristic seven and both degree-seven polynomials pure seventh powers over the algebraic closure, so h=U^2 and h_0=(U-a')^2, a' nonzero. Therefore at most two classes, and a different class can occur only in char 7 with weight >=8/3.

If p=3, in either g case use the lower stopping threshold 25/9 instead of 3. For any y-X residual below it the weight difference from y is <25/9-7/3=4/9<1/2, so its cube is the strictly lowest term in y^3-X^3. Classification gives the same sole low class (characteristic seven exception absent). As in Section 3, successive cancellation gives all factors as multiples of one reference plus remainders of weight >=25/9. Three remainders and two other terms give weight >=3*(25/9)+2*(7/3)=13. If fewer remainders, at least three reference factors kill the product.

Finally let g=7, p!=3 and h_0(0)!=0. For a low y in class h_0, subtract an aligned reference multiple X; if z=y-X has weight <3, then its leading a_z=2. The product 3X^2z has nonzero initial form since h_0 is a unit modulo f. If the T-wrap count m for 2j_y+j_z is 1, the quotient by P^7 gives U h_0^2 h_z scalar modulo f, hence proportional h_z. If m=2, the quotient gives U^2 h_0^2 h_z=R_z modulo f, deg R_z<=1. Using U h_0^3=c yields c U h_z=R_z h_0, an exact polynomial equality because the degrees are <7. Since h_0(0)!=0, R_z is divisible by U, again h_z proportional. The exceptional different class h=U^2 has m=2 and R(0)=-a'c nonzero, so h is a unit modulo f and gcd(h,R)=1. For residuals in this class the wrap is always 2, yielding R h_z=R_z h by the same degree argument, and thus proportional h_z. This proves stable cancellation to weight 3 for both classes. If there are no high terms, five factors in two reference classes force a cube. With one high term and no cube repetition, there are two factors in each class, giving weight >=3+2*(7/3)+2*(8/3)=13. With two high terms and no cube repetition, there is at least one of the higher class, giving >=6+2*(7/3)+8/3>13. With at least three high terms, the weight is >=9+2*(7/3)>13. Thus all products vanish.

## 7. Scope

This extends the previous two analytic manuscripts to all one-slope heights >=8, including height-eight degeneracies. At height seven the remaining possible initial types are g=1, p!=3, or g=7, p!=3 with m=1 class h_0 having h_0(0)=0. The earlier narrow characteristic-seven height-six interaction, lower-height exceptional types, and mixed Newton polygons remain unresolved. No additional original-problem count; independent review and scoped priority pending. The integral auxiliary ring and truncated coefficient argument are analytic.
