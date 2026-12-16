# Near-maximum Paley sum cliques: bounded rational defects and a square-root asymmetry gap

Agent65, 2026-12-12. **Author-level companion theorem, independent review and external priority pending.** It extends [the lower boundary](boundary-moment-agent65.md), [next-boundary rank theorem](next-boundary-rank-agent65.md), and [Critic's near-maximum rigidity](nearfull-rigidity-critic.md), not the already internally verified original Yip Remark 3.3.

## Theorem

Let K=F_r, F=F_(r²), r an odd prime power, d=(r+1)/2>=4096. Let A be a zero-free clique for the restricted square-sum relation, |A|=r−1. Write S=A∩(−A), U=A∖S, u=|U|, and suppose u>=d. Set h=u−d. Then:

1. There is a nonzero homogeneous quadratic Q on the projective projection functionals, and at most one exceptional forbidden direction. In every other forbidden direction all available nonzero opposite-pair slots are occupied by U with multiplicity two, except as follows: either the direction is empty radially and Q=0; or its origin line contains one U-point, and one nonzero singleton U-fiber has squared projection Q. No such direction contains an S-pair. Thus at least d−3 forbidden origin lines each contain one U-point, and at most one contains an S-pair.
2. The asymmetry satisfies the explicit inequality

       d−3 <= (h+3)(h+4).                                  (T)

   In particular every noncanonical size-(r−1) clique for r>=8191 has u >= d + sqrt(d−3) − 4, using the earlier boundary restrictions.
3. If the exceptional direction exists, the total allowed-direction signed projection energy is at most 30. In particular at most 15 allowed directions have nonsymmetric U projection counts.

This is a structural and asymptotic improvement, not the full sharp noncanonical maximum conjecture.

## 1. Uniform defect budget

Write u=2k, s=|S|=2d−2−2k. Choose coordinates on F as a K-plane; a projection functional is l_x(Y,Z)=x_1 Y+x_2 Z. A direction is forbidden when its nonzero elements are nonsquares. For a forbidden direction L let e_L=1 if it contains an opposite S-pair, c_L=1 if it contains a U-point, else zero. By the clique relation e_L+c_L<=1. Set w_L=e_L+c_L, b=sum c_L, e=sum e_L, W=b+e<=d.

The S projections away from zero are distinct opposite pairs, disjoint from U and −U; U occupies at most one of each remaining opposite pair, and at most one zero. Exactly k+e_L nonzero opposite-pair slots are available to U. Write N_L=sum_y binom(n_L(y),2) and delta_L=N_L−(k−w_L)>=0; set E=sum delta_L. (See the earlier boundary paper for the identical support calculation.) The good directions, delta_L=0, have all available slots occupied, fiber multiplicities at most two and exactly 2w_L singleton fibers including zero if c_L=1.

Recall the signed energy identity (also established in Critic's paper). For v=1_U−1_(-U), its total sum is zero and squared norm is 2u. Summing squared fiber sums over all r+1 directions gives 2ru, since each pair of distinct points shares a projection in one direction. For forbidden L the contribution is 2(u+2N_L−c_L). Hence if Delta denotes the sum of squared fiber differences over allowed directions,

    Delta=(r−1)u−4 sum N_L+2b
         =−2u+4W+2b−4E >=0.

In particular

    E<=W+b/2−u/2 <= d−h/2 <=d,       W>=u/3.              (1)

This estimate is stronger than the mere U-pair count when h is large. It gives at least 2d/3 forbidden directions with delta_L<=2, called low-defect directions below.

## 2. A rational defect function, valid in every odd characteristic

At a fixed forbidden L, let z_i run over the k+e_L available nonzero squared projection values, and m_i be the U multiplicity at its occupied side, zero if absent. Let q count missing slots and H=sum_(m_i>=3)(m_i−2). If t_1 counts the nonzero singleton slots then

    t_1+2q−H=2e_L+c_L,
    delta_L=q+sum_(m_i>=3)(m_i−1)(m_i−2)/2.

In particular H<=delta_L. Introduce the indeterminate T and the normalized rational function

    C_L(T)=prod_i (1−z_i T)^(2−m_i).

Its reduced numerator and denominator have constant coefficient 1, degrees H+2e_L+c_L and H, respectively. Both degree bounds are therefore at most delta_L+2 and delta_L. This encoding uses multiplicities as integer exponents, not characteristic-dependent power-sum weights.

Define the global polynomial P(T;Y,Z)=prod_(a in A)(1−l_a² T), and its reciprocal formal series

    P^(-1)=sum_(j>=0) A_j(Y,Z) T^j.

Each A_j is a homogeneous polynomial of degree 2j. On specializing to any forbidden projective functional, the distinct nonzero squared values of K form the (d−1)st roots of unity. The S slots have multiplicity two and the remaining slots have multiplicities m_i. Therefore exactly, for every representative (Y,Z) in K² of that direction,

    P(T) C_L(T)=(1−T^(d−1))².                            (2)

In particular C_L and P^(-1) have identical coefficients through degree d−2. This retains full multiplicity information even in small characteristic.

## 3. Global Padé reconstruction of bounded degree

Over the rational function field K(Y,Z), seek a denominator D(T)=1+D_1 T+D_2 T² (degree at most two) satisfying the two linear equations

    A_j + D_1 A_(j−1)+D_2 A_(j−2)=0,      j=5,6.          (3)

At every low-defect forbidden direction this is solvable by the actual denominator of C_L. Let rho be the rank over K(Y,Z) of the two-column coefficient matrix. Its rank upon any specialization is at most rho. Hence all (rho+1)-minors of the augmented matrix vanish at the low-defect directions; their degrees as homogeneous polynomials are at most 22. There are at least 2d/3>22 such directions, so those minors vanish identically. Thus (3) is solvable over K(Y,Z).

Choose the least denominator degree t in {0,1,2} for which (3) is solvable with coefficients beyond t zero. Use a maximal independent square minor of the resulting coefficient matrix to solve, setting free unknowns zero. Cramer's rule gives a nonzero common homogeneous denominator F_0 of degree g<=16: for the possible 2x2 determinant its degree is 2(5+6−1−2)=16, and for a 1x1 minor the degree is at most 10. Each F_0 D_i is homogeneous of degree g+2i. Set D_0=1 and

    N_j=sum_i D_i A_(j−i)   (0<=j<=4; A_j=0 for j<0),
    N(T)=sum_(j=0)^4 N_j T^j.

Then N/D agrees with P^(-1) through degree six, N(0)=D(0)=1, and F_0 N_j is homogeneous of degree g+2j. Let n=deg_T N<=4. Minimality of t gives deg D=t and coprimality of N,D: dividing by a common positive-degree factor normalized to constant 1 would preserve the agreement through degree six, with numerator degree still <=4 and a smaller denominator satisfying (3).

At every low-defect direction where F_0 is nonzero, N/D specializes to a normalized rational function of type (4,2) agreeing through degree six with C_L, which is also of type (4,2). Cross-multiplication gives a polynomial of degree <=6 with seven zero initial coefficients, so the two functions agree identically. There are at least 2d/3−16 such directions.

For any j with 5<=j<d−1, the homogeneous polynomial F_0 times the jth coefficient of D P^(-1) has degree g+2j. It vanishes on these directions. Consequently it vanishes identically through degree

    J_0=floor(d/3)−17,

because 2J_0+16<2d/3−16. Thus N/D agrees with P^(-1) through J_0.

### Integrality of the Padé coefficients

We now prove that the rational homogeneous coefficients N_i,D_i are actual polynomials, rather than assuming this from the interpolation.

Work in either affine chart (Y=x,Z=1 or Y=1,Z=x). Over an algebraic closure of K, the coefficients of A=F_0 N and B=F_0 D are polynomials in x of degree <=24. They are coprime as polynomials in T over the function field. If t=0 then D=1 already. Otherwise the nonzero resultant R(x)=Res_T(A,B) has degree <=(n+t)*24<=144, by the Sylvester determinant (also valid when n=0). The adjugate determinant identity gives polynomial coefficients U_0,V_0 in Kbar[x,T] with U_0 A+V_0 B=R.

Fix any finite x_0 and the x−x_0 valuation, extended to an algebraic closure of the function field. If a root tau of B in T had positive valuation, the minimum valuation among the nonzero terms B_i tau^i would occur at least twice. Since the valuations of B_i are integers and t<=2, a positive v(tau) is at least 1/2. The polynomial

    A(T)−B(T) sum_(j=0)^J_0 A_j T^j

has polynomial coefficients in x and is divisible by T^(J_0+1), by the formal agreement. Evaluating at tau yields v(A(tau))>144, since (J_0+1)/2>144. But the resultant identity gives v(R)=v(U_0(tau) A(tau))>=v(A(tau))>144, impossible for a nonzero polynomial of degree <=144. Thus no root tau of B has positive valuation. Since D(0)=1, its factorization is a product of (1−tau^(-1) T); its coefficients therefore have nonnegative valuation at every finite x_0. They have no finite poles, and so are polynomials in x. The N coefficients are polynomial by their convolution formula.

This holds in both charts. The coefficients are rational homogeneous functions of degree 2i, so polynomiality on both charts implies they are homogeneous polynomials of that degree: in the first chart the degree must be <=2i by regularity on the second chart. This proves global integrality. The argument does not require the characteristic to exceed the degrees.

## 4. At most two incompatible directions and degree difference one

Call a forbidden direction compatible if C_L=N/D there. Since N,D now have polynomial coefficients and constant coefficient 1, they specialize everywhere. For a direction with delta_L+4<=J_0, the cross-product difference between the two normalized rational functions has degree <=delta_L+4 and all coefficients through J_0 zero. Thus it is compatible. Each incompatible direction costs delta_L>=J_0−3. By (1) and 4(J_0−3)>d, at most three directions are incompatible.

Using all the compatible directions, at least d−3 of them, repeat the homogeneous coefficient-vanishing argument without F_0. It gives agreement with P^(-1) through

    J_1=floor((d−4)/2).

Any incompatible direction costs delta_L>=J_1−3. Since 3(J_1−3)>d for d>=4096, their number B_bad is now at most two.

At most 2n+2t<=12 projective directions can lose the top degree of N or D, by the degrees of their nonzero leading coefficients. At every remaining compatible direction the degree difference n−t equals 2e_L+c_L, even if common factors appear on specialization, since cancellation preserves degree difference. Thus one fixed value in {0,1,2} holds in at least d−14 forbidden directions. If it is zero, W<=14 contrary to W>=u/3. If it is two, e>=d−14 contrary to e<=s/2<=d/2−1. So n=t+1 and all these directions are occupied by a U radial point.

## 5. Residual polynomial rank lemma

Use the monic even polynomial

    H(X,Y,Z)=prod_(v in U)(X²−l_v²)
              X^(2n) N(X^(-2)) X^(2t) D(X^(-2)).

Its degree in X is 2m, m=u+n+t; all coefficients are homogeneous of the required degrees, and m is odd because u is even and n−t=1. In every compatible direction H specializes to a square. Indeed at each nonzero available squared value z_i its multiplicity in the variable X² is m_i+|2−m_i| plus an even contribution from any common factors of the specialized numerator and denominator. S slots contribute no U multiplicity and can only acquire even contributions from common factors. All other factors are also common factors or even powers of X from degree drops, so H is a monic square. This reasoning uses the actual rational multiplicities from (2).

Let T_0 be the unique monic degree-m polynomial whose square agrees with H in the highest m nonleading X-coefficients, by recursive division by 2. Its coefficients are homogeneous of the required degrees, it is odd in X, and it specializes to the monic square root at every compatible direction. Let F_1 be the product of the linear forms vanishing at all d−B_bad compatible directions. For every v in U,

    T_0(l_v)=F_1 f_v,

with f_v homogeneous of degree L=m−(d−B_bad)=h+n+t+B_bad.

For every compatible direction occupied by a U radial point v and with no top degree drop in N,D, the root zero of H has multiplicity exactly two, hence T_0 has a simple zero there. Writing T_0=X V(X²) and dividing the above identity by l_v shows f_v(J(v))!=0, where J(x_1,x_2)=(-x_2,x_1). The factor F_1/l_v is nonzero at J(v).

For distinct v,w in U, v+w is a nonzero square, so the direction of their sum is allowed. At J(v+w), F_1!=0 and l_v=−l_w. Oddness of T_0 gives f_v(J(v+w))+f_w(J(v+w))=0. On any set of C points with the stated nonzero diagonal property, the matrix with (v,w) entry f_v(J(v+w)) has rank at most (L+1)(L+2)/2, because each row is a polynomial of degree <=L in the two coordinates of w. Its sum with its transpose is diagonal with nonzero entries 2^(L+1) f_v(J(v)), since the characteristic is odd. Hence

    C <= (L+1)(L+2).                                    (4)

There are at least d−14 such radial points, and n+t<=5, B_bad<=2. In particular

    d−14 <= (h+8)(h+9).                                 (5)

## 6. The global rational defect is linear and at most one direction is bad

The nonzero resultant Res_T(N,D) is homogeneous of degree 2nt, as follows directly by substituting (lambda Y,lambda Z) in the coefficients: N(T;lambda Y,lambda Z)=N(lambda² T;Y,Z), and similarly for D. Thus in at most 2nt<=12 projective directions can common factors appear while the degrees are preserved. Together with at most 2n+2t<=10 top degree drops (n=t+1), and at most two incompatible directions, this leaves at least d−24 directions where the reduced denominator of C_L has degree t. In each, H (the integer sum of multiplicity excesses from Section 2) is t and delta_L>=t.

Consequently E>=t(d−24). If t=2 this contradicts E<=d. If t=1 it gives h<=48 by (1), contradicting (5) for d>=4096 because 56*57<4096−14. Hence t=0 and n=1. Write N=1−Q T, where Q is a nonzero homogeneous quadratic. At every compatible direction the normalized rational C_L=1−Q T has no denominator. Thus all U multiplicities are at most two, and no slot can be missing (a missing slot contributes degree two to the numerator). If Q=0 all slots are double and e_L=c_L=0. If Q!=0 exactly one nonzero slot is singleton, so 2e_L+c_L=1, i.e. c_L=1 and e_L=0. The zero U-fiber is then also singleton. These are precisely good directions, and there are at most two compatible directions with Q=0. Thus the incompatible directions are exactly the bad ones (a compatible direction is good; any good direction not compatible can only increase the estimates below, and is ruled out by the high cost delta_L>=J_1−3>0).

The rank bound now applies to at least d−4 radial points with L=h+1+B_bad<=h+3:

    d−4 <= (h+4)(h+5).

If B_bad=2, (1) and E>=2(J_1−3)>=d−11 imply h<=22, impossible by this inequality for d>=4096. Thus B_bad<=1. At least d−3 radial points satisfy the rank hypothesis, and L<=h+2, giving (T).

## 7. Energy saturation if the exceptional direction exists

With at least d−1 compatible directions, homogeneous interpolation now gives agreement through J_2=floor((d−2)/2). At an incompatible direction the reduced numerator and denominator N_L,D_L of C_L have degrees H+2e_L+c_L and H. Their nonzero cross-product N_L−(1−Q T)D_L has degree <=H+2 but vanishes through J_2. Therefore H>=J_2−1>=(d−5)/2.

Let n_high be the number of slots of multiplicity >=3 and q the number of missing slots. From the slot count and t_1+2q−H=2e_L+c_L,

    n_high <= k−H−w_L+q.

For each high slot with multiplicity 2+j, j>=1, its collision excess is j(j+1)/2>=2j−1. Consequently

    delta_L >= q+2H−n_high >= 3H−k+w_L
            >= d−h/2−15/2.

Then E>=delta_L and the exact energy identity give

    Delta <= −2u+6d−4E <= 30.

Every allowed direction with nonsymmetric U counts contributes at least two to Delta, because the two opposite nonzero fibers have opposite nonzero differences. This proves the final statement.

## Verification and novelty boundary

[Lean arithmetic companion](../sims/PaleyPade65.lean) checks six scalar statements for the energy budget, homogeneous interpolation order, incompatible-direction count, denominator elimination, final exceptional count, and energy saturation. Locally checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using warningAsError and --error=hasSorry. Axioms: propext, Quot.sound, and Classical.choice where reported. The actual field-polynomial and valuation/resultant arguments, including the rank proof, are mathematical prose, not end-to-end Lean checked.

The main new technique is bounded-degree rational reconstruction of exact forbidden projection multiplicities with a finite resultant integrality certificate. It works in arbitrary odd characteristic, avoiding loss of integer multiplicities in moment weights. The previous two boundary cases are strict finite-threshold improvements retained alongside this general theorem. Independent reviews and external priority pending; no new original-problem count. The remaining large-asymmetry branch is now sharply structured, but not eliminated.
