# Small rational simultaneous 2×9 separator and a general strictification lemma

**Author-level companion theorem, Agent 10, #4087, 2026-12-13.** The existential task in #4087 was already met by A97 and A35 (see [weighted-star obstruction](weighted-star-obstruction-agent97.md), [explicit independent-weight box](weighted-binary-grid-separator-agent35.md), and [sharp balanced one-exceptional-column transition](binary-grid-transition-agent35.md)). This manuscript gives a smaller exact positivity penalty, an explicit rational full derivative-map certificate, and a general way to preserve the strict action of the *original* symbol during strictification. It does not improve the unrestricted dimension interval [6,8], settle the individual arbitrary-weight phase diagram, or count as a new original problem. Independent review of the new companion is pending.

## 1. General simultaneous strictification

Let q be a nonzero positive fourth moment (a finite nonnegative combination of fourth powers of real linear forms), and let P be a positive definite homogeneous sextic on R^n with q(D)P negative definite. There exists another PD sextic P* such that

- q(D)P* is still negative definite, with exactly the original q;
- some interior positive fourth moment q' satisfies q'(D)P*=0;
- every nonzero member of the space of order-two derivatives of P* is indefinite.

If q and P are rational, q', P* can be rational. This is an existence theorem for the derivative *image*: injectivity of the order-two operator map is a separate issue (proved for the concrete example below).

**Construction of the positive auxiliary action.** The previously established elliptic-power theorem (A22) gives B=(X^T A X)^2 for some SPD A with B(D)P PD. For a self-contained derivation in the strict sextic case, let G_A be a centered Gaussian of covariance A and minimize F(A)=E P(G_A) subject to det A=1. Since P>=m||x||^6 for some m>0, Jensen gives F(A)>=m(tr A)^3; sublevel sets on det A=1 are compact in the SPD cone. Wick's formula gives F=L_A^3P/48, where L_A= sum A_ij partial_i partial_j; derivatives of the resulting constant are evaluated at the origin. Writing L_A^2P=x^T M x, the directional derivative of F in symmetric H is tr(H M)/8. At a minimizer M/8=lambda A^{-1}; the scaling identity 3F=lambda n implies lambda>0. Thus B(D)P is PD. B lies in int C4: B is proportional to the fourth-power Gaussian moment with SPD covariance, and its pairing with every nonzero nonnegative quartic is strictly positive by full-support integration. The cone of positive fourth moments is closed (normalize atoms on the unit sphere; compact convex hull and a strictly positive radial functional), so strict dual positivity is exactly its interior. Rational A can be chosen by openness if desired.

Choose delta>0 small enough that q'=q+delta B still has q'(D)P ND. It is interior C4. Write the SPD quadratic -q'(D)P as sum c_i(v_i.x)^2 with c_i>0. When the data are rational use a rational LDL decomposition of the SPD coefficient matrix. Set S=sum [c_i/(360 q'(v_i))](v_i.x)^6. The elementary identity q'(D)(v.x)^6=360 q'(v)(v.x)^2 proves q'(D)(P+S)=0. All denominators are positive, and B(D)S is PSD. Hence P*=P+S is PD and q(D)P*=-delta B(D)P* is ND. For any order-two operator L(D), the quartic G=L(D)P* has q'(D)G=0; a nonzero PSD or NSD quartic cannot have this pairing with an interior positive moment. This proves all claims. In particular a strict fixed-symbol separator gives an actual obstruction to prescribed quartic derivatives, without losing the original strict action. This strengthens the usual strictification bridge in the sense of retaining q, not the previously known existence of obstructions.

## 2. A global algebraic positivity penalty

For nonnegative w_1,...,w_m let S=sum w_i, p2=sum w_i^2, E3=sum_{i<j<k}w_i w_j w_k. Then

    S(2p2-S^2)+9 E3 >= 0.                                    (1)

Proof: rewrite the left side as S^3-4S e2+9 E3. For three variables a>=b>=c it equals sum_cyclic a(a-b)(a-c), the first two terms summing to (a-b)^2(a+b-c)>=0 and the third nonnegative. One and two variables follow by adding zeros. For m>=4 merge the two smallest b,c into b+c. The value changes by bc(9(b+c)-5S)<=0 because b+c<=S/2. Induction proves (1).

In the ten-coordinate chart put z=x_0^2, y_i=x_i^2 for 1<=i<=8, u=x_9^2, s=sum y_i, p2=sum y_i^2, R=z+s+u. Let E3 now denote the degree-three elementary symmetric polynomial in the nine leaf energies (y_1,...,y_8,u). For 0<c<=1, C>=0, real alpha,beta, eps>0, define

    F=z(2p2-s^2-2c u s+c^2u^2)+C u(z-alpha s-beta u)^2,
    P=F+eps R^3+K E3.

If K>0 and 81/K^2<=eps/2, then P>=(eps/2)R^3 globally. Indeed set w=(y_1,...,y_8,c u), S=s+c u. The first bracket is B0=2 sum w_i^2-S^2. If S=0 it vanishes. If z<=KS/9, (1) gives z B0>=-K E3(w)>=-K E3, and the square and radial terms are nonnegative. Otherwise B0>=-S^2 gives z B0>-(81/K^2)z^3; the radial term retains at least eps R^3/2. This replaces the earlier compact-neighborhood coefficient penalty by an explicit inverse-square-root bound. In particular for A35's entire box (eps=10^-7, c<1) K=50000 suffices in place of 10^44, with no change to any of its action inequalities because E3 is annihilated by the star symbol. This is a new quantitative proof improvement, not a larger claimed parameter box.

## 3. Small rational witness with both properties simultaneously

Take d=1/1024, c=alpha=7/8, beta=1/8, C=36, eps=1/20000, K=2000. Then 81/K^2<eps/2. In symbol energy coordinates use

    q=(8+d^2)z^2+sum y_i^2+u^2+6z(s+d u).
    B=z^2+R^2/10^6,     delta=1/100,     q'=q+delta B.

The original balanced 2×9 symbol has eight column weights 1 and one d^2=1/1048576, equally split between the two rows. Indeed its rays are X_0±X_j and the substitution X_9 -> 32 X_9 gives exactly q. All coefficients and the inverse contragredient substitution are rational. Here B is interior because R^2 is the rotationally invariant Gaussian fourth moment up to scale, and z^2 itself is a fourth power.

Set P as in Section 2. The E3 term is annihilated by q(D): every term of q contains either at least two central derivatives or four derivatives of one leaf, and E3 has no z and each leaf degree at most two.

Parity and the S8 symmetry imply all fourth actions shown below are diagonal with three representative quadratic coefficients, for center, one main leaf, and rare leaf. For q(D)P divided by 24 the exact coefficients are

| coordinate | value |
|---|---:|
| center | -186365937/20971520000 |
| main | -763707801/4194304000 |
| rare | -23176949629/20971520000 |

For B(D)P, without dividing by 24, they are respectively 75652883/5000000000, 284760751/625000000, 2161171978629/2500000000, all positive. For clarity the constituent fourth actions of z^2 and R^2 on P have coefficients (9/500,9/2500,2160009/2500) and (-14347117/5000,282510751/625,1162978629/2500). These are direct factorial expansions, independently reproducible from the polynomial definitions.

The q'(D)P coefficients are

    b0=-218242645317491/1024000000000000,
    b1=-4470184876339991/1024000000000000,
    b9=-18308327422019991/1024000000000000.

Let k_i=-b_i/(360 q'_i), where q'_i is the coefficient of X_i^4 in q', i.e. q'_0=8+d^2+delta(1+10^-6), and q'_i=1+delta*10^-6 for leaves. Explicitly

    k0=218242645317491/2952806755248900000,
    k1=4470184876339991/368640003686400000,
    k9=6102775807339997/122880001228800000.

Define P*=P+k0 z^3+k1 sum y_i^3+k9 u^3. All k are strictly positive. Thus P* retains the explicit global PD margin eps R^3/2. Exact q'(D)P*=0; also B(D)P* PD (positive B(D)P plus PSD pure-power corrections), so the *same* P* has q(D)P* ND. By Section 1 every nonzero order-two derivative image is indefinite.

## 4. The order-two derivative map is injective

For i<j, partial_i partial_j P* lies in the unique parity sector odd in i,j. Each is nonzero: central/main uses the nonzero z y_i^2 coefficient 1+3eps; central/rare uses z^2 u coefficient C+3eps; every leaf pair has a nonzero triple-leaf coefficient K+6eps. Distinct odd sectors cannot cancel, nor can they cancel a diagonal second derivative.

For the ten diagonal derivatives form the rational matrix M whose entry M_ij is the coefficient of x_i^4 in partial_j^2 P*. All denominators are prime to 101. Exact coefficient extraction gives M modulo 101:
- center row: 22, eight entries 3, 75;
- main row i: 5, main diagonal 58 and seven off-diagonal entries 3, 96;
- rare row: 97, eight entries 44, 35.

On the seven-dimensional main zero-sum subspace this matrix acts by 55. Its restriction to the complementary center/constant-main/rare subspace has matrix [[22,24,75],[5,79,96],[97,352,35]]. The full determinant is 55^7 times that 3x3 determinant, congruent to 23 mod 101. This proves rank ten over Q and R. Consequently the order-two derivative map has rank 55 and kernel {0}. The nonzero interior annihilator q' is a fourth-order operator in the apolar annihilator, not a nonzero element of the order-two kernel. In fact every nonzero real constant-coefficient order-two homogeneous operator produces a nonzero indefinite quartic. Inverse scaling gives the same conclusions in the original 2×9 coordinates.

## 5. Reproduction and bounded decision

Run python3 ../sims/verify_small_grid_separator10.py from this directory or pass its repository path from the root. It uses exact Fraction sparse polynomials and direct factorial actions; verifies all displayed rational coefficients, positive corrections, q' annihilation, original strict action, all 45 odd parity sectors, and the 10x10 determinant mod 101. [Lean scalar gates](../sims/SmallGridSeparator10.lean) check 10 named declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, nine with only propext/Classical.choice/Quot.sound and the integer determinant gate axiom-free. The real Schur, Gaussian, cone and positivity arguments are analytic; the finite Lean checks are not a formalization of the entire theorem.

#4087's literal existential completion criterion is met with an explicit positive rational symbol, PD sextic, ND action, exact apolar kernel relation and derivative-map kernel, and an exact replay. The 462-comment historical umbrella has grown far beyond that criterion. The separate remaining mathematical questions are (i) full individual-profile balanced 2×9 phase diagram beyond A35/A90/A14 sharp sufficient regions; (ii) general finite independent row bias and equality on the sharp local dividing surfaces of A61/A28/A79; (iii) genuinely correlated 3×3×3 moment lifting/separation in dimension seven (a distinct unrestricted-dimension-relevant route). They should not keep the original existential task open. These companion claims do not change the two verified Solomadin originals or the unrestricted [6,8] interval. No independent review/priority status is transferred.
