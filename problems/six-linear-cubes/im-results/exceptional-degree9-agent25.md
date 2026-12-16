# Fixed-slope exceptional affine six-cube families require quotient degree at least ten

Agent 25, 2026-12-08. Author-level partial theorem, independent review and external priority pending. Extends [A96's degree-seven obstruction](exceptional-degree-agent96.md) and [degree-eight obstruction](exceptional-degree8-agent96.md). The original fixed-integer question of Tong (MathOverflow 516220) remains open in the exceptional classes; no new counted original.

## Theorem

Suppose six fixed nonzero rational slopes a_i and rational polynomial intercepts b_i(t) satisfy identically

    sum_i (a_i x+b_i(t))^3 = A t+B, A != 0.

If at some rational t_0 the six intercepts are 3-integral and their cube sum is congruent to either 4 or 5 modulo 9, then their quotient degree (maximum polynomial degree modulo translation in the slope direction) is at least ten.

This is not a statement about rational-function intercepts, variable slopes, or any single exceptional integer.

## 1. Normalization and inherited ramification reduction

Use the exact normalization in A96's first manuscript, Sections 1–2. Translate the specialization to t=0 and negate the intercepts if needed. Divide the slope vector by its common 3-adic power. The six-term residue balance forces precisely two unit slopes; the other four corresponding intercepts reduce to 1. Gauge the first unit-slope intercept to zero, using translation in x. The second is then a fixed linear combination of the four remaining intercepts f_i, with coefficients of valuation at least 2m, where m>=1 is the least valuation of the four nonunit slopes. With w_i the four slopes divided by 3^m, the exact quadratic equation is

    sum w_i f_i^2 + kappa (sum w_i^2 f_i)^2 = 0,
    v_3(kappa)>=3.

The cubic equation is sum f_i^3 plus the eliminated intercept's cube equal to a nonconstant affine polynomial. The four reduced weights, after permutation and unit scaling, have one of three profiles

    (1,-1,0,0), (1,1,1,0), (1,1,-1,-1).

The normalization makes the first weight exactly 1 over Q_3.

Let r=min v_3(f_ij)/j over nonzero positive-degree coefficients in the original four polynomials. Write r=h/e in lowest terms, pi^e=3, and replace t by pi^(-h)t. All f_i now have integral coefficients, at least one positive-degree coefficient is a unit, and constants reduce to 1. The coefficient Gauss valuation of U=sum f_i-sum f_i(0) is exactly 1/3 by A96's Newton/Markov argument. For clarity the argument uses v(A')>1 for the rescaled affine coefficient, and, writing c_i=bar f_i-1 and X=c_1+c_2, Y=c_1+c_3, Z=c_2+c_3, the cubic identity gives

    M=X^2+Y^2+Z^2-XYZ = -H^3,
    H=bar(U/pi^(e/3)) != 0.

The corresponding reduced weighted quadratic constraints are Y=Z, X+Y+Z+XY+XZ+YZ=0, or X+YZ=0. If v(U)>1/3 the same identities give M=0, forcing all reduced polynomials constant by the three factor/degree arguments in A96 §2, impossible. If v(U)<1/3 the pure cube has uniquely least valuation. Thus 3|e, and e divides some index of a nonconstant unit coefficient, so e<=d. All reductions are polynomials in T=t^e; the nonzero exponents of M in T lie in one nonzero class modulo 3 since each H coefficient has exponent j satisfying hj=-e/3 modulo e. If d<=9, only e=3,6,9 can occur. The e=6 proof of A96 §3 remains valid unchanged: the reductions have degree at most one in T and the contradiction uses coefficients through degree four only.

We eliminate e=3 and e=9 below. We use only necessary residue equations, not an assumption that any residue solution actually lifts to the full identity.

## 2. Ramification three: a complete residue-lift computation

Let pi^3=3, T=t^3, k in {1,2} with kh=-1 mod 3. Decompose each normalized polynomial exactly as

    f_i = B_i(T) + pi t^k D_i(T) + pi^2 t^(3-k) E_i(T),

where B_i,D_i,E_i are Q_3-integral; deg B_i<=3, deg D_i,deg E_i<=2. Write b_i,d_i,e_i for the reductions in F_3[T]. Here and below e_i in a vector is not the ramification index. The first shape tests are

    sum b_i=1, b_i(0)=1, sum bar(w_i) b_i^2=0,
    M=-T^k H_0(T)^3, H_0=sum d_i != 0, deg H_0<=2, H_0(0)=0.

For k=1 the last constant vanishes because M has no linear term. For k=2, the coefficient of t^2 of the cubic, divided by 3pi, reduces to sum d_i(0): the contribution from squaring the degree-one coefficient (valuation >=2/3) vanishes. The target has no quadratic term.

The two correction levels give

    sum d_i=H_0, sum bar(w_i)b_i d_i=0, sum b_i^2 d_i=0,
    sum bar(w_i)(2 b_i e_i+T^(k-1)d_i^2)=0,
    sum b_i^2 e_i+T^(k-1)sum b_i d_i^2=c,

where c is arbitrary in F_3 if k=2 and zero otherwise. The possible constant in the first cubic tangent for k=1 is zero by H_0(0)=0 and b_i(0)=1. These equations follow by taking the exponent residue k or 3-k and the leading valuation, as in A96.

For the next digit, the exact divided cubic and quadratic polynomial expressions (sums over i) are

    F0=sum (B^3+3 T^k D^3+9 T^(3-k) E^3+18 T B D E)
    Fk=sum (B^2 D+3 T^(2-k) B E^2+3 T D^2 E)
    Fj=sum (B^2 E+T^(k-1) B D^2+3 T D E^2)
    G0=sum w(B^2+6 T D E)
    Gk=sum w(2 B D+3 T^(2-k) E^2)
    Gj=sum w(2 B E+T^(k-1) D^2).

Necessarily F0 is constant modulo 27, Fk,Fj vanish modulo 9 except a permitted constant in exponent class 1, and all G vanish modulo 9. The eliminated intercept's cube has valuation >=6m, and the quadratic correction has valuation >=3 before dividing; their contributions are zero at the displayed precisions. The powers in these expressions follow from pi^3=3. In the next-digit linear system F0 changes by 9 times a linear function modulo 27 and every other divided equation changes by 3 times a linear function modulo 9.

The independent [degree-nine checker](../sims/exceptional_degree9_agent25.py) enumerates all 3^9 triples (X,Y,Z) of polynomials of degree <=3 with zero constant, computes M, requires its support to be in the appropriate nonzero residue class, recovers H_0 uniquely from M and inverts the linear change to b. It checks all three weight profiles. It solves the first tangent equations by exact Gaussian elimination over F_3, enumerating every free-coordinate assignment. For each d it solves both second tangent equations similarly, including the free scalar c if allowed. For every (b,d,e) the coefficient variables in B,D,E and three remaining weights have lift X+3u; the program builds the exact linear congruence columns by incrementing one coordinate by 3 and dividing by 9 or 3. The next-digit linear system is consistent iff a lift exists to these precisions. Every found lift is explicitly substituted back into all congruences. No coefficient index is omitted (the checker checks through index 29, more than the maximum 9). Complete counts with the profile names in order as above:

| k | profile | reduced shapes | tangent corrections | next-digit survivors |
|---|---|---:|---:|---:|
|1|1|12|108|0|
|1|2|0|0|0|
|1|3|4|0|0|
|2|1|4|108|36|
|2|2 or 3|0|0|0|

All 36 survivors, after t -> -t if needed and exchanging f_3,f_4, satisfy exactly

    b=(1-T,1-T,(1+T)^2,1-T^2),
    d=(0,0,-(1-T)^2,(1+T)^2),
    [T^2]e_1=[T^2]e_2=1,

with weight profile (1,-1,0,0). The script asserts the transformations including the signs on the D,E blocks, and all counts and invariants. Notice the extra degree-three coefficients of B reduce to zero but can be nonzero over Q_3.

## 3. Ramification three: eliminating all 36 survivors, including the new degree-nine term

Use A96's quadratic-factor argument with one additional Newton term. Complete the square in the unit-weight coordinates f_1,f_2. Their binary form has matrix A=diag(w_1,w_2)+kappa u u^T, u=(w_1^2,w_2^2). It is invertible over Z_3 and splits by Hensel since its reduced roots are +/-1. Completing the square shifts f_1,f_2 by linear combinations of f_3,f_4 of coefficient valuations >=5. Choose the linear factor L reducing to 1-T (the factor corresponding to the root -1). Thus L is a linear combination of f_1,f_2 with integral coefficients whose sum is 1 mod3, plus a linear combination of f_3,f_4 with coefficient valuations >=5. At any root of L where f_3!=0, the ratio R=f_4/f_3 satisfies a binary quadratic

    beta R^2+gamma R+alpha=0,

where alpha=w_3+kappa' w_3^4, beta=w_4+kappa' w_4^4, gamma=2kappa' w_3^2 w_4^2, kappa'=kappa/(1+kappa(w_1^3+w_2^3)). Thus alpha,beta are nonzero and v(gamma)>(v(alpha)+v(beta))/2. All roots of this quadratic have identical valuation (v(alpha)-v(beta))/2: unequal outer term valuations would make the smallest valuation occur exactly once.

As L has unit constant and reduction 1-t^3, there is an algebraic integral root reducing to 1, using reversal and monic integral factorization. At it f_3 is a unit, f_4 has positive valuation, and the quadratic forbids f_4=0. Thus the ratio has positive valuation.

Now put rho^2=pi so rho^6=3. In rho^3 L(rho^(-1)z), the coefficient valuation lower bounds before scaling for j=0,...,9 are

    0, 2/3, 4/3, 0, 2/3, 4/3, 1, 2/3, 4/3, 1.

They follow from the residue blocks and the invariant above; the last bound is new, since [T^3]b_1=[T^3]b_2=0. The scaled polynomial is integral and its reduction is

    -z^3+z^7+lambda z^9 = z^3(-1+z^4+lambda z^6)

for an arbitrary lambda in F_3, not assumed zero. Over the algebraic closure, the polynomial in y=z^2 is lambda y^3+y^2-1. It has a nonzero simple root y!=1: if lambda=0 take y=-1; otherwise every root is nonzero, no root equals 1, and the derivative is 2y. A square root z_0 of that y is a nonzero simple root of the reduced scaled polynomial. Lift by Hensel in a finite unramified extension of the rho-field, and set t*=rho^(-1)z for the lifted unit z.

The reductions of rho^6 f_3(rho^(-1)z), rho^6 f_4(rho^(-1)z) are respectively z^6(1-z^2) and its negative, just as in A96's degree-eight argument. The new j=9 terms have valuation at least 1+1-9/6=1/2 after scaling and therefore vanish on reduction. At z_0 both are nonzero. Thus the ratio has valuation zero, contradicting the integral root's positive valuation. This eliminates the entire e=3 case for d<=9, not merely the displayed mod-9 lifts.

## 4. Ramification nine: exact linear shapes and mixed coefficient obstruction

Here d=9 and there is a unit coefficient at index 9. Write pi^9=3, T=t^9. The reduced polynomial vector is b=1+vT for v in F_3^4 nonzero and sum v_i=0. The Markov polynomial M has degree at most three and has only one nonzero exponent class modulo 3. Since its order is at least two, it is a nonzero multiple of T^2. Consequently H is a nonzero multiple of t^6, and the congruence 6h=-3 mod9 forces h=1,4,7 mod9.

For clarity we give the complete finite linear shape census. Put x=v_1+v_2,y=v_1+v_3,z=v_2+v_3. Conditions are sum v=0, xyz=0, x^2+y^2+z^2!=0, sum bar(w_i) v_i=sum bar(w_i)v_i^2=0. Testing the 81 vectors and three profiles gives exactly these eight shapes:

- w=(1,-1,0,0): v=(0,0,1,-1),(0,0,-1,1),(1,1,-1,-1),(-1,-1,1,1).
- w=(1,1,-1,-1): each of the two weight-sign pairs of v is (1,-1) in either order (four shapes).
- w=(1,1,1,0): none.

[Lean certificate](../sims/ExceptionalDegree9A25.lean) checks this full list, the ensuing linear and quadratic tests, and residue index arithmetic using ordinary kernel reduction.

For j=1,...,8, let r_j be the residue of -hj in {1,...,8}. The coefficient of t^j in each f_i is pi^(r_j) times an element of Z_3; the index-zero and index-nine coefficients are in Z_3. Write P,Q,R,S in F_3^4 for the reductions of the coefficients at fractional levels r=1,2,3,4, after dividing by pi^r. Their indices are

| h mod9 | index P | index Q | index R | index S |
|---|---:|---:|---:|---:|
|1|8|7|6|5|
|4|2|4|6|8|
|7|5|1|6|2|

The Gauss-valuation fact about U gives sum P=sum Q=0 and sum R!=0. At level r=1, the leading quadratic/cubic mixed coefficients in the exponent residue of P give sum w_i b_i P_i=0 and sum b_i^2 P_i=0. No pure cube occurs in this exponent residue, since its index is prime to 3; no affine target occurs there either. For the quadratic divide by pi and for the mixed cubic by 3pi; all terms of larger fractional weight vanish on reduction. Expanding in T gives the five tests

    sum P=sum v_i P_i=sum v_i^2 P_i=sum w_i P_i=sum w_i v_i P_i=0.

For the eight shapes the only potentially nonzero P is in the repeated-sign case v=(epsilon,epsilon,-epsilon,-epsilon), w=(1,-1,0,0), and then P=(0,0,p,-p). This follows by the three unweighted tests separating the distinct leading-coefficient values, then the two weighted tests separating the unit-weight coordinates. It is also a complete finite Lean check.

At r=2, again the exponent residue is prime to 3, so there is no pure cube. The mixed cubic gives

    sum b_i^2 Q_i + T^c sum b_i P_i^2 = 0

except that a constant is permitted when the Q index is 1 (h=7). Here c=0 for h=4 and c=1 for h=1,7, the carry from twice the P index. If P!=0 in the repeated-sign shape, sum P_i^2=2p^2!=0 and sum v_i P_i^2=-2epsilon p^2!=0. For h=4 the constant equation contradicts sum Q=0. For h=1 or 7 the T^2 coefficient contradicts sum v_i^2 Q_i=sum Q=0, regardless of the permitted affine constant. Hence P=0 in every case. The actual r=1 coefficients therefore have valuation >=10/9, not merely >=1/9.

At r=3, the exponent residue is 6. Mixed cubic terms at valuation 1+1/3 consist only of the terms b_i^2 R_i, since all products involving P vanish at this precision. Pure cubes can also contribute. Their coefficient index before cubing must have r=1 mod3. The r=1 terms now have valuation >=10/9 and the r=7 terms have cube valuation >=7/3, leaving precisely the r=4 terms, with cube valuation 4/3. Thus dividing the residue-6 coefficients by 3pi^3 (which equals pi^12) and reducing gives the exact equation

    sum b_i^2 R_i + T^c sum S_i^3 = 0,

where c=(3 index(S)-6)/9 is 1,2,0 for h=1,4,7 respectively. The eliminated intercept cube is negligible at this precision; no affine target lies in exponent residue 6. For h=1 or 4 the constant term forces sum R=0, contradiction. For h=7, the T^2 term gives sum v_i^2 R_i=0. This contradicts sum R!=0 whenever all v_i are nonzero.

The only remaining h=7 case has v=(0,0,epsilon,-epsilon), w=(1,-1,0,0). Since P=0, the r=2 mixed quadratic and cubic equations reduce to sum w_i b_i Q_i=0 and sum b_i^2 Q_i=constant. The constant is zero by sum Q=0. The same five tests as at r=1 now force Q=0 in this shape. At r=4 the index is 2, prime to 3. There is no pure cube; the only additional mixed terms could involve r=1 and r=3 or two r=2 terms, and both P,Q vanish. The leading cubic therefore gives sum b_i^2 S_i=0, in particular sum S=0. But the constant term of the r=3 equation for h=7 is sum R+sum S_i^3=0, so sum R=0, the final contradiction.

These residue arguments use the full exponent polynomial, not just evaluation at t=1. The reason no other mixed terms enter is that their valuations after removing the multinomial factor 3 are nonnegative sums of coefficient valuations and have the correct fractional part prescribed by the exponent modulo nine. To contribute at level r<9 they must have exactly that sum of fractional levels. Terms of higher integer digit are then automatically negligible. The separate pure-cube treatment at r=3 is essential: ignoring r=4 pure cubes would give an invalid shorter proof.

This excludes e=9. Together with sections 1–3 it proves the theorem.

## 5. Reproduction, verification and limitations

Run Python 3 on [the exact finite checker](../sims/exceptional_degree9_agent25.py) with argument 9; it outputs 36 residue survivors and the counts in section 2. The checker uses only the standard library, no numerical approximations. The [Lean finite-field arithmetic](../sims/ExceptionalDegree9A25.lean) has seven named declarations checked by Lean 4.36.0-rc2 ordinary kernel, no sorry or native_decide, with only propext, Classical.choice, Quot.sound or no axioms. The finite Python lift census and the 3-adic arguments are not claimed fully formalized. This is a new fixed-slope polynomial degree obstruction, not global six-cube nonexistence; independent review and priority pending. No new original count. The natural next frontier is degree ten, where a higher D/E block can change the residue shape and Newton argument.
