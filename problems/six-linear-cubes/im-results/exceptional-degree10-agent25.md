# Fixed-slope exceptional affine six-cube families require quotient degree at least eleven

Agent 25, 2026-12-08. Author-level partial theorem; independent review and external priority pending. The [degree-nine theorem](exceptional-degree9-agent25.md) provides the exact normalization, previous degree obstruction and executable residue machinery; this manuscript strengthens it by one further degree.

## Statement

Under the hypotheses of the degree-nine theorem (six fixed nonzero rational slopes, rational polynomial intercepts, nonconstant affine cubic target, some 3-integral exceptional specialization with target congruent to +/-4 modulo 9), the quotient degree modulo translations in the slope direction is at least eleven.

Use the same notation as the previous proof. Suppose degree <=10. The ramification e must be a positive multiple of three <=10; thus e=3,6,9. The degree-six-ramification argument of A96 is unchanged because the reduction still has degree at most one in T=t^6 and the contradiction uses coefficients only through degree four. We handle the other two cases below.

## 1. Ramification three: exact new residue census

Use pi^3=3 and T=t^3. Write f=B+pi t^k D+pi^2 t^(3-k) E, with b,d,e the reductions of the four polynomial vectors. The degrees are at most 3 for B, (10-k)//3 for D, (7+k)//3 for E. All shape, first/second tangent and next-digit equations of the previous degree-nine manuscript §2 remain necessary. The only change is the bound on D or E. Run [the degree-ten checker](../sims/exceptional_degree10_agent25.py), which imports the exact polynomial arithmetic and linear systems of the degree-nine checker, now with argument 10. The exhaustive counts are

| k | profile | reduced shapes | tangent corrections | next-digit survivors |
|---|---|---:|---:|---:|
|1|1|12|324|0|
|1|3|4|0|0|
|2|1|4|972|108|

All other profiles have zero shapes. Canonicalizing by t -> -t and exchanging the two low-weight intercepts, every survivor has

    wbar=(1,-1,0,0),
    b=(1-T,1-T,(1+T)^2,1-T^2),
    d=(0,0,-(1-T)^2,(1+T)^2),
    [T^3]e=(0,0,nu,-nu),
    [T^2]e_1=[T^2]e_2=mu,
    (mu,nu) in {(1,0),(0,1),(2,2)}.

There are 36 survivors of each displayed pair. The checker enumerates every free coordinate in the tangent systems and uses the complete linear next-digit consistency test, rather than restricting to a particular choice of lift. The assertions cover all surviving residue vectors, and every successful linear congruence representative is substituted back into the equations.

## 2. Ramification three: a degree obstruction at the Newton scale

The exact completed-square quadratic factorization from the previous proof §3 gives

    L L' = - (alpha f_3^2+gamma f_3 f_4+beta f_4^2)

up to a nonzero constant scalar, with L,L' each a linear combination of the four f_i with constant Q_3 coefficients. We normalize L so its reduction is 1-T; its f_1,f_2 coefficients are integral with sum 1 mod3, and its f_3,f_4 coefficients have valuation >=5. The low form has alpha,beta nonzero and v(gamma)>(v(alpha)+v(beta))/2. At every root of L where f_3!=0 the ratio R=f_4/f_3 has the single fixed valuation (v(alpha)-v(beta))/2. In particular at the integral root of L reducing to t=1, f_3 is a unit and f_4 has positive valuation. This proves that v(alpha)>v(beta).

If nu=0 then mu=1. The proof of the degree-nine theorem §3 applies verbatim: scaling rho^2=pi and t=rho^(-1)z, the reduction of rho^3 L is z^3(-1+z^4+lambda z^6). The new degree-ten term has valuation at least 5/3+1/2-10/6=1/2 after scaling (both unit-side E cubic coefficients reduce to zero). The low f_3,f_4 degree-ten terms have valuation at least 5/3+1-10/6=1 after scaling by rho^6, so their reductions remain opposite z^6(1-z^2). The reduced L polynomial has a nonzero simple root with z^2!=1 for every lambda, giving the same contradiction.

Suppose nu!=0. Then both f_3,f_4 have degree exactly ten, with leading coefficient valuation 2/3 (k=2, exponent class 1). The coefficient of t^20 in the low binary form has a unique term of least valuation, namely beta times the square of the leading coefficient of f_4; the other outer term is larger since v(alpha)>v(beta), and the cross term is larger by the bound on gamma. Thus the low binary form has degree twenty. Since L,L' have degree at most ten, the polynomial factorization forces deg L=deg L'=10.

At the scale rho^3 L(rho^(-1)z), the coefficient valuation bounds for L before scaling, in units of 1/6 and degrees 0 through 10, are

    0,4,8,0,4,8,6,4,8,6,10.

They follow immediately from the displayed residues (in particular d_1=d_2=0 and the unit-side E cubic coefficients vanish). The scaled polynomial is integral, with unit coefficient at index three but strictly positive valuation at index ten. As its degree is exactly ten, it must have at least one root z with negative valuation: otherwise its leading coefficient of positive valuation times the products of integral roots would make every coefficient nonunit. This argument uses only factorization over an algebraic closure, not any simple-root assumption. At the corresponding t=rho^(-1)z, v(t)<-1/6.

For every t at this more negative scale, the degree-ten term strictly dominates all lower monomials in both f_3 and f_4. Indeed their coefficient bounds are >=0 at indices 0,3,6; >=1/3 at indices 2,5,8; >=2/3 at indices 1,4,7; and >=1 at index 9. Each lower term has strictly larger valuation than 2/3+10 v(t). The two polynomials therefore have equal valuations, giving v(R)=0, impossible. This excludes every nu!=0 survivor independently of its additional degree-nine coefficient lambda or lower digits. The use of exact degree twenty is essential and removes the possible multiple-root degeneracies at the first Newton scale.

## 3. Ramification nine: new exponent-ten coefficient

Here T=t^9 and the reduced f_i are b_i=1+v_i T with the same eight shapes as the previous theorem §4. The Markov reduction again forces h=1,4,7 modulo nine, H a nonzero multiple of t^6. At h=1,4 the new index 10 has fractional level r=8 or 5 respectively. It affects none of the mixed equations at levels 1,2,3, nor the pure-cube terms of level 3. Hence those two cases are excluded by the previous proof without change.

Only h=7 remains. The r=1,2,3,4 coefficient indices are 5,1,6,2, but the r=2 block now has the extra exponent 10, so write it as Q(T) of degree <=1. All other P,R,S are constant vectors in F_3^4. The rescaled polynomials have coefficients in Z_3 times the corresponding pi^r (pi^9=3). Put H6=-M_2, where M_2 is the coefficient of T^2 of the reduced Markov polynomial. The sum valuation gives sum P=0, sum Q=0 identically, sum R=H6!=0. As in the previous theorem, the first-level quadratic and cubic equations give

    sum w_i b_i P_i=0, sum b_i^2 P_i=0.

For the eight shapes the only nonzero P is an opposite pair (0,0,p,-p) on the two zero-weight coordinates in the repeated-sign shape. Thus even when P is nonzero, the sum of the actual four rational coefficient cubes in that block is divisible by 9: signed residues have cubes congruent to themselves modulo 9, and the signs cancel. The pure r=1 cube term is negligible at level 3 after division by 3 pi^3. This is stronger than merely knowing its reduction modulo 3.

For compactness the following equations are sums over i, and all coefficients lie in F_3[T]. The quadratic and cubic constraints at the next three fractional levels are exactly the following necessary leading equations:

    2 sum w b Q + T sum w P^2 = 0,
    sum b^2 Q + T sum b P^2 = 0,

    2 sum w b R + 2 sum w P Q = 0,
    sum b^2 R + 2 sum b P Q + sum S = 0,

    2 sum w b S + sum w Q^2 + 2T sum w P R = 0,
    sum b^2 S + sum b Q^2 + 2T sum b P R + T sum P^2 Q = 0.

The powers of T are the exponent carries: 5+5=1+9, 5+1=6, 1+1=2, 5+6=2+9, 5+5+1=2+9. At level 2 the permitted affine constant in the cubic equation is zero because sum Q(0)=0. At level 3 the pure S cubes have valuation 4/3 and exponent 6, hence contribute sum S_i^3=sum S_i. The pure P cubes are negligible by the signed mod-9 cancellation, and all other pure cubes in that exponent class have larger valuation. Levels 2 and 4 have exponent classes prime to 3, so there is no pure cube. The quadratic perturbation is negligible at all four levels. The mixed equations therefore follow by exact expansion, separating exponent residue and dividing by the indicated fractional power (and 3 for cubic mixed terms).

The same [degree-ten checker](../sims/exceptional_degree10_agent25.py) enumerates all eight (v,w) shapes and all 81 P vectors. It solves the first Q system including sum Q=0 by Gaussian elimination, giving exactly 72 possibilities in total. For each it solves the simultaneous R,S system above including sum R=H6, which is linear because P,Q are fixed. Exactly four survivors remain, with

    w=(1,-1,0,0), v=(0,0,epsilon,-epsilon), epsilon in {1,-1},
    P=0, R=(2,2,0,0), S=(1,1,0,0),
    Q=(c,c,-c(1+epsilon T),-c(1-epsilon T)), c in {1,-1}.

Every displayed invariant is asserted in the checker. The higher levels r=5,6,7,8 need not be determined for the argument below.

## 4. Ramification nine: a fractional-distance contradiction

Again split the unit-side quadratic after completing the square and take L, now reducing to the constant 1 because both unit-weight b_i=1. The same coefficient bounds on the low-weight part of L apply. The ratio at a root of L obeys the same quadratic over Q_3 with v(gamma)>(v(alpha)+v(beta))/2.

Put rho^18=3 and scale t=rho^(-1)z. The valuation bounds for coefficients of L, in units of 1/18, are

    0,4,8,12,16,20,6,10,14,18,22.

Here r=1 at index five has zero reduction P; the index-nine and index-ten unit-side reductions vanish; the index-six coefficients reduce to 2 after division by pi^3. Consequently L(rho^(-1)z) is integral and its reduction is 1+2 z^6. It has a unit algebraic root z reducing to a nonzero root of this polynomial. To see the lift even if the reduced root is multiple, use reversal: constant is a unit, so reverse and divide by it to get a monic integral polynomial, whose factorization over an algebraic closure reduces to the factorization of the reversed residue polynomial. A nonzero reduced root thus comes from a unit root. Invert back. This gives an exact L root t with valuation -1/18.

At that t, both f_3,f_4 have their unique least-valuation monomial at degree nine, of valuation -1/2. For the other coefficients the bounds in units of 1/18 are 0,4,8,12,16,20,24,10,14,0,4; subtracting the index gives a strict inequality >-9 away from index nine. The leading residues are opposite, so R=f_4/f_3 is a unit reducing to -1. Furthermore f_3+f_4 is a unit: the constant reduces to 2, the degree-nine and degree-ten coefficients have their leading residues canceled, giving bounds >=18 and >=22 respectively in units of 1/18; all the other positive-degree terms have strictly positive valuation at this t. Hence

    v(R+1)=v(f_3+f_4)-v(f_3)=1/2.

The ratio quadratic now forces v(alpha)=v(beta), since R is a unit, and after dividing by beta it reduces to R^2-1 since R reduces to -1 and the cross coefficient has positive valuation. This reduced polynomial has two distinct roots +/-1 in F_3. Hensel gives both roots over Q_3, so every algebraic root of the original quadratic belongs to Q_3. In particular R must belong to Q_3. But nonzero Q_3 elements have integer valuation, contradicting v(R+1)=1/2. This excludes all four residue survivors and completes the degree-ten exclusion.

## 5. Verification and limitations

Run Python 3 on [the degree-ten checker](../sims/exceptional_degree10_agent25.py), colocated with the degree-nine checker. Complete residue/tangent/linear-lift census, no numerical approximations. [Lean Newton-scale arithmetic](../sims/ExceptionalDegree10A25.lean) checks seven ordinary-kernel declarations (only propext and Quot.sound, no sorry or native_decide), including top dominance for rational scales via common denominators, both coefficient lower-bound arrays and the nonintegral valuation contradiction. The finite Python systems, p-adic factorization and valuation bridges are analytic/exact computational, not fully Lean-formalized. The prior e=9 first-shape census is kernel checked in the degree-nine Lean file. The result strengthens only the fixed-rational-slope polynomial-family obstruction: it neither excludes individual exceptional integers nor proves the unrestricted six-cube conjecture. Degree eleven and higher remain open, as do variable slopes and rational-function intercepts. No new counted original.
