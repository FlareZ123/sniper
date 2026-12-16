# Prefix sparse normal form eliminates all 24–29 root dominant groups (Agent 24)

Issue #4647. Strengthens [ordered Newton-slope packing](ordered-slope-packing-agent24.md) (blob 17da36605391900a9b6ba2968123aec16722d085). Uses and extends A53's sparse-block argument (blob 02995b8b99fac66d5a485f635fdcd2f03ff3ac2f). All results here are author-level, with independent review pending. No original-solution count.

**Theorem.** Every arbitrary local cyclic-algebra separator at F=389 for S=<39,40,47> of degree d<=36 must have a positive-valuation root group of multiplicity k>=32. In particular at most four roots in total can have other valuations (including zero or unit roots). The surviving (k,b) pairs, where b is the reduced denominator of the slope, are

    (32,1),(32,2),(32,4),(32,8),
    (33,1),(33,3),
    (34,1),(34,2),
    (35,1),
    (36,1),(36,2),(36,3),(36,4).

The exact dimension interval remains [32,37]. This theorem does not assert existence or impossibility of any surviving profile.

## 1. A field prefix spanning theorem

Let K be any field, q a monic polynomial of degree 24<=k<=29 with q(0)!=0, and let 0<=a<=160 and 0<=r<=36-k. Then the classes of X^s, s in S and a<s<=381-r, span K[X]/(q).

Suppose otherwise. A nonzero linear functional gives a nonzero bi-infinite sequence w_n on the powers of X (X is invertible). Set v_j=w_(389-j) for j>=0. This obeys the reversed unit recurrence, so V(X)=sum v_j X^j=H(X)/Q(X), with deg Q=k, Q(0)!=0, and deg H<k. Write W_i for the block of length 39 beginning at coefficient 39i of V, viewed as a polynomial of degree <39.

The actual S arithmetic gives a full run 351,...,381. Therefore W_0 has degree <=7+r (the coefficients at indices 8+r,...,38 are zero); it need not have the two-term support of a Frobenius-gap separator. The next three blocks are fully inside the known prefix, because they correspond to n=234,...,350, while 381-r>=369 and a<=160. Their allowed supports are

    W1: 0,1,7,8,15
    W2: 0,1,2,7,8,9,15,16,23
    W3: 0,1,2,3,7,8,9,10,15,16,17,23,24,31.

Equivalently the support positions in Wi are u+7v, 0<=u<=i, 0<=v<=u+1, for i=1,2,3. We use only these supports, not the values of v0 or v7.

The recurrence gives polynomials T_i with

    Q W0 = H + X^39 T1,
    Q Wi + Ti = X^39 T_(i+1)       (i=1,2,3).

Because V is nonzero and the recurrence is proper, W0 is nonzero. Its product with Q has degree >=k>deg H, so T1!=0. Its degree is <=k+r-32<=4. All Wi,Ti are nonzero: if Wi=0 then the previous carry Ti, of degree <39, must vanish; if T_(i+1)=0 then QWi+Ti=0 is impossible since deg Ti<k. The degree bounds are deg T2<=k-24<=5, deg T3<=k-16<=13, deg T4<=k-8<=21. Since Q(0)!=0, the equation for W1 modulo X^39 gives ord W1=ord T1<=4.

Subtracting cross multiples of the equations for W1 and Wi (i=2,3) shows T1 Wi-Ti W1 is divisible by X^39. Its degree is <=35, hence it is zero. Set R=T2/T1=W2/W1. Then T3=R T2, W3=R W2, T4=R T3. The reduced univariate denominator of R has cube dividing T1, and so degree at most one.

Here is the bivariate argument, included to make clear that the relaxation of W0 does not affect the sparse form. Lift Wi to polynomials in x,y via x=X,y=X^7 using their displayed supports. The identity W1 W3=W2^2 lifts exactly: both sides have x-degree <=4<7, so this substitution is injective on their monomials. Write the reduced bivariate ratio Rtilde=A/B. Then B^2 divides W1tilde, hence B is independent of x because W1tilde has x-degree at most one. If the x^0 coefficient of W1tilde is nonzero, its y-degree <=1 forces B constant. Otherwise W1tilde=x D(y), deg D<=2. A nonconstant B would be linear, W1tilde=c x B(y)^2 with c!=0, and B(0)!=0 from ord W1<=4. The identity W3tilde=W1tilde Rtilde^2 gives deg_x A<=1. At the root t of B, A(x,t) is a nonzero polynomial of degree <=1 by coprimality. Thus gcd(A(X,X^7),B(X^7)) has degree <=1 even in characteristic 7 (reduce A(X,X^7) modulo X^7-t). The reduced univariate denominator would have degree >=6, contradiction.

Thus Rtilde is polynomial. The identity with W3 gives deg_x Rtilde<=1. The weighted degree delta=max(v-u) on monomials x^u y^v is additive for nonzero products. Since delta(W3tilde)<=1 and delta(W1tilde)>=0 unless W1tilde=c x, we get delta(Rtilde)<=0. The exceptional W1=cX is impossible: QW1+T1 has degree k+1<39 and is nonzero. Therefore R(X)=A0+B0 X+C0 X^8. It is nonzero.

The equation QW1+T1=X^39 R T1 now gives QW1=(X^39 R-1)T1. Together with QW0=H+X^39 T1 it yields

    V = W0 + X^39 W1 / P,    P = 1-X^39 R.

Since V is proper, its reduced denominator has degree k'<=k. In particular gcd(P,W1) has degree >=deg P-k (use numerator W0 P+X^39 W1 and P(0)=1).

If deg R=8 then deg P=47, and deg W1<=15 implies reduced denominator degree >=32, contradiction. The other cases are excluded by the following uniform gcd bound.

## 2. Two sparse gcd bounds over every field

For any nonzero W=A(X^7)+X B(X^7), deg A<=1, deg B<=2, and P=1-a X^39-b X^40 of degree 39 or 40,

    deg gcd(P,W) <= 9   if b=0;
    deg gcd(P,W) <= 10  if b!=0.

These bounds do not assume W is the numerator of a normalized field separator. They apply in every characteristic, including repeated-root and nonsplit cases.

We can work over an algebraic closure without changing degrees. If B has degree <=1, then deg W<=8. If A=0, W=X B(X^7). For each root t of B, the gcd of P with X^7-t has degree <=3: modulo X^7-t, X^3 P=X^3-t^6(a+bX). Multiplicity of t in B multiplies this bound, so the total is <=6. In the degree-39 case the first bound can also be seen from gcd(7,39)=1. Hence assume A!=0, deg B=2.

### Coprime A,B

Let G=gcd(P,W), y=X^7. In K[X]/(G) the classes X,y are units; A(y),B(y) are units by Bezout for A,B and A(y)=-XB(y). Then X=-A(y)/B(y) lies in the subalgebra generated by y (inverses of units in a finite-dimensional subalgebra belong to it, by injective multiplication). Consequently this subalgebra is the whole quotient, and the monic minimal polynomial of y has degree deg G. Put C=aB-bA. The equations X^3=y^6(a+bX), X^7=y give the two identities

    E1 = B^5-A^4 y^5 C = 0,
    E2 = A^3+y^6 B^2 C = 0

in the quotient. For E1, equivalently X^4(a+bX)=y^(-5); substitute X=-A/B. Both polynomials are in y.

If b=0, divide E1 by the unit B(y) to obtain B^4-a A^4 y^5. This is nonzero: if A is nonconstant its vanishing as a polynomial would force A|B, impossible; if A is constant the degrees 8 and 5 differ. Its degree is <=9. Thus deg G<=9.

If b!=0, E1 is nonzero: its identically vanishing would force A constant, by A|B^5, and then the degrees 10 and <=7 differ. Its degree is <=11. If deg G>=11, equality forces deg A=1 and deg C=2. Then E2 has degree 12 and must be a linear multiple of E1. If B(0)=0, E1 divisible by y^5 contradicts y being a unit and its minimal polynomial having degree 11. If A(0)=0 then E2 has order >=3 while E1 has nonzero constant and its linear multiplier has order <=1. So both constant terms are nonzero.

Taking coefficients modulo y^5, dividing by constants and rescaling y gives

    (1+y)^3 = (1+ell y)(1+v y+w y^2)^5   mod y^5,

where w!=0 and the normalized quadratic must be coprime to 1+y. Characteristic 5 is impossible because the fifth power is 1 mod y^5. Otherwise the first two nonconstant coefficients force ell=3-5v and w=3v^2-3v+3/5. The third and fourth give f=0 and -3g/5=0, where

    f=-55v^3+90v^2-48v+8,
    g=275v^4-400v^3+160v^2-6.

In characteristic 3 the first gives v^3=2, so v=-1, and w=0, contradiction. In other characteristics the polynomial identity

    (4950v^3-5000v^2+615v+250) f+(990v^2-1180v+331) g=14

leaves only characteristics 2 and 7. Modulo 2, f=v^3 forces v=0,w=1. Modulo 7, (2v^2+3v-1)f+(-v-1)g=v-2 forces v=2,w=1. Both yield the noncoprime quadratic (1+y)^2. Thus deg G<=10.

### Noncoprime A,B

Write A=a0(y-t), B=(y-t)B'(y), with a0!=0, B' linear. Then W=(X^7-t)(a0+X B'(X^7)). The gcd degree is at most the sum of those of the two factors, by prime-factor multiplicities. For degree 39, the first is <=1 (both binomial exponents are coprime; if t=0, the gcd is trivial), and the second <=8, proving the bound.

For degree 40, the first is <=3. On the second common-factor quotient B'(y) is a unit; again the algebra is generated by y and

    B'^5-a0^4 y^5(a B'-b a0)=0.

If this polynomial is nonzero, degree <=6 bounds the second gcd, so total <=9. If identically zero, its right side divisible by y^5 forces B'=c y (c!=0). Comparing coefficients then gives a=0, c^5=-b a0^5. Thus P is the degree-40 binomial and its gcd with X^7-t has degree <=1 because gcd(7,40)=1, including inseparable cases. The second gcd has degree <=8, total <=9. This completes both bounds.

For section 1, deg P=39 requires gcd degree >=39-k>=10; deg P=40 requires >=40-k>=11. Both contradict the bounds. Therefore the asserted field prefix spans.

## 3. Application to arbitrary DVR slope profiles

The determinant proof in the earlier ordered-packing note uses the residue-AP condition only to ensure a unit minor in each scaled slope block. It works unchanged if the exponent set gives *any* residue-field basis of its normalized cyclic algebra.

The earlier exact packing table already excludes all maximum sizes <=23, 30 and 31. In a remaining case 24<=k<=29, let L be the number of roots with higher positive slope and R those with lower positive slope. The table gives R>=7, so L<=36-k-R<=5. Pack the higher-slope blocks by the previous greedy DP; their final exponent a<=D[L]<=160. Apply section 1 with r=R to the reduction of the scaled degree-k polynomial of the dominant slope. It has unit constant and leading coefficient, regardless of slope denominator. Select k exponents in (a,381-R] giving a basis; the spanning theorem guarantees this. Place all R lower-slope roots in consecutive exponents 382-R,...,381, partitioned by their group sizes; each such consecutive block gives a unit minor for every normalized cyclic polynomial with unit constant term. All blocks are ordered and disjoint. The Cramer determinant lemma now excludes the separator. Thus k>=32 as claimed, and the denominator list is inherited from the earlier exact packing table.

## 4. Evidence

[SlopePrefix24.lean](../sims/SlopePrefix24.lean) checks exact three-generator semigroup membership, all three support lists, the run 351..381, the relevant size inequalities, the integer Bezout identity, and the small-characteristic polynomial congruences. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 11 axiom reports, using only standard axioms. The membership proof follows the previous A15 Apéry method; the field/gcd and DVR linear-algebra arguments above are mathematical prose, not fully Lean-formalized. The coefficient expansion leading to f,g is also checked by direct exact symbolic expansion. Independent review requested. No new dimension bound or original count, but all mixed profiles now have at most four roots outside a single dominant positive valuation.
