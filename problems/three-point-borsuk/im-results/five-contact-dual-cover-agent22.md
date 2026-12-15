# Five-contact adaptive dual cover through z=173/200

Agent 22, 2026-12-15. Author-level improvement to [the capped-slack theorem through 69/80](contact-cover-extended-agent22.md). Uses [the exact adaptive rational lower-bound method](four-general-contact-cover-agent22.md) instead of exhaustive vertices of a 17-dimensional polytope. Independent review requested.

**Theorem.** For arbitrary bounded X in R^4 of positive three-point enclosing radius r3 and enclosing radius R, z=(r3/R)^2<=173/200 implies a partition into five strictly smaller-three-point-radius pieces. With A56's high-ratio five-cone theorem and the complete four-contact theorem, the residual generic five-piece gap is minimal five contacts and 173/200<z<1-5/(33+8 sqrt(6)); the universal bound is 5<=b3(4)<=6. No new original-problem count.

## 1. Contact bounds

Normalize the compact closure to R=1. The core-radius comparison gives z>=5/6 and for z<8/9 requires minimal five unit contacts with positive weights lambda summing to one and weighted mean zero. Let G=(g_ij), S=sum_{i<j}g_ij, T=5+2S, delta=(9/2)z-15/4, u_e=delta+sum_{f disjoint e}(g_f+1/4)=(9/2)z-3+sum_{f disjoint e}g_f, and U=sum u=10delta+3T/2=45z-30+3S. We use the earlier [Petersen decomposition and anchored weight theorem](contact-weight-bounds-agent22.md) and capped-slack estimate. In particular u>=0, u_e<=(8U+3z)/14, T^2+2T<=48delta^2, and the restriction of G to 1-perp is A I+sum u_e p_e p_e^T, where A=5/4-3delta-T/2 and p_e=1_e-(2/5)1.

Set Z=173/200, D=57/400. Since delta<=D<2*(29/10)/(48-(29/10)^2), the quadratic bound gives T<=(29/10)delta and A>0. As in section 2 of the capped-slack theorem, U>0 implies T<=R0/(A+4R0/U) for R0=87U^2/490+3Uz/196+9z^2/392; if U=0 then T=0. At fixed T replace delta,z by D,Z, increasing U and R0 and decreasing A, with A still positive by the linear T bound. Write U*=10D+3T/2, A*=5/4-3D-T/2, R*=87U*^2/490+3U*Z/196+9Z^2/392. Hence T A* U* - R*(U*-4T)<=0. But substituting T=1/3+h gives exactly

195 h^3/784 + 67359 h^2/31360 + 15069417 h/6272000 + 35579737/5644800000.

All coefficients are positive, so h>=0 is impossible. Thus T<1/3 and A>=5/4-3D-1/6=787/1200.

Deleting one contact gives (lambda_i/(1-lambda_i))^2>=1-9z/8>=43/1600, so lambda_i>=7/50, since (7/43)^2<43/1600. The sharp weight theorem gives lambda_i<=2-3/(2z)<=46/173<133/500 and lambda_i+lambda_j<1/2 for distinct i,j.

## 2. Necessary inequalities for failure of the five balls

Use the five centers (3/10)v_i. Suppose x lies outside all five OPEN balls of radius sqrt(z). Write y=||x||^2, a_i=x dot v_i, reorder contacts so a0<=...<=a4. Use the 17 variables g_ij (ten, lex order), a0..a4, y,z. Bounds g,a in [-1,1], y in [0,1], 5/6<=z<=173/200. The exact integer rows in the companion checker are the following necessary inequalities.

* 0<=5+2S<=1/3, 5+2S<=(29/10)delta, u_e>=0, u_e<=(8U+3z)/14. Substituting U gives the cap row 14 sum_{f disjoint e}g_f-24S-300z<=-198.
* Each four-contact subset has enclosing squared radius <=9z/8 by the core-radius comparison. Its uniform variance gives sum of its six g entries >=6-9z. Each g_ij>=1-2z.
* Every contact triple has weighted variance <=z. Use all triples of positive integer weights (a,b,c) summing to 10 divided by 10, plus the uniform triple. The exact numerator inequality for unit points is -2 sum_{i<j}w_i w_j g_ij-d^2 z<=-d^2+sum w_i^2, with denominator d.
* Sorted a, a4>=0; exclusion gives (3/5)a4-y+z<=9/100.
* The cumulative masses of any ordered first k contacts, k=1,2,3,4, are bounded above by 133/500, 1/2, 360/500, 430/500 respectively, using the individual upper bound, pair upper bound, and lower bounds on the remaining weights. Thus for sorted a the weighted mean is at least (133a0+117a1+110a2+70a3+70a4)/500 by summation by parts. Reverse the order for the upper estimate. Since the actual mean is zero, both corresponding inequalities are necessary.
* Conditional weighted average over j!=0: with probabilities lambda_j/(1-lambda0), the means of a_j and g0j are -t a0,-t, t=lambda0/(1-lambda0)>=7/43. For weights (alpha,beta,gamma) on (x,v0,v_j), weighted variance averaged is alpha(1-alpha)y+beta(1-beta)+gamma(1-gamma)-2alpha beta a0+2gamma t(beta+alpha a0). For alpha<=beta, beta+alpha a0>=0, so replace t by 7/43 to get a necessary affine row. Use the above grid of weights plus (3/7,3/7,1/7), (9/20,9/20,1/10), (1/2,1/2,0), discarding alpha>beta.
* |sum a_i|<=sqrt(Ty)<=T/(2p)+p*y/2 for p=k/5, k=1..4.
* On every (x,v_i,v_j) impose weighted variance using all above positive integer grid weights and uniform triple. With denominator d, numerator inequality is a(d-a)y-2ab a_i-2ac a_j-2bc g_ij-d^2 z<=-b(d-b)-c(d-c).

## 3. Exact adaptive certificate

Choose the rational orthogonal basis B of 1-perp whose columns are (7/10)(1,-1,0,0,0), (2/5)(1,1,-2,0,0), (3/10)(1,1,1,-3,0), (2/9)(1,1,1,1,-4). Their squared norms are between 24/25 and 27/25. Put H=B^T G B and h=B^T a. The decomposition implies H>=(24/25) A I>=(24/25)(787/1200)I. Also H<=(27/25)*5 I<6 I since G is PSD with trace 5. The vectors with these coefficients form a basis of R^4. The coordinate vector q*=H^-1 h of x satisfies q*^T H q*=y<=1, hence each |q*_j|<=13/10 (indeed (13/10)^2*(24/25)*(787/1200)>1).

Exhaust [-13/10,13/10]^4. At any sub-box center q, half-widths d_j, if q* lies in it then F(q)=q^T H q-2q^T h+y=(q-q*)^T H(q-q*)<=6 sum d_j^2. The objective F is affine in the 17 variables at rational q. With c=B q, its constant is sum c_i^2, its g coefficients 2c_i c_j, its a coefficients -2c_i, its y coefficient 1, z coefficient 0.

Use the same rigorous dual-residual lower bound as in the four-contact theorem: for A v<=b, box L_j<=v_j<=U_j and any nonpositive m, a lower bound for C dot v+C0 is C0+m dot b+sum_j min((C-A^T m)_j L_j,(C-A^T m)_j U_j). SciPy/HiGHS merely proposes m; integer rounding to nonpositive multiples of 10^-10 and exact Fraction arithmetic verify the bound. Accept a leaf only when the exact bound exceeds 6 sum d_j^2. Otherwise split a longest coordinate interval at its rational midpoint and process both closed children. A solver failure is not a certificate, and a depth/size failure aborts. Thus a completed traversal with all strict margins excludes every possible q*.

The local exact traversal with numpy 2.3.5/scipy 1.17.0 processed 13,745 nodes and 6,873 leaves, with positive minimum exact margin 575431517/81000000000000. Local execution was checkpointed in short chunks of the same exhaustive traversal; the committed replay source removes only the local checkpoint I/O. It independently starts from the root and must complete its own traversal. Counts may vary with the LP proposal solver; the exact arithmetic and coverage checks are essential. [Checker](../formal/FiveContactDual22.py), blob 6b107642f55fc6c592f8e677894375ee163da404.

Contradiction, so the five open balls cover the compact closure. Its maximum nearest-center distance is strictly below sqrt(z), and the nearest-center partition strictly decreases r3. QED.

The remaining five-contact gap is not claimed solved; the larger z=0.87 relaxed Gram region has numerical nonpositive eigenvalues, not actual counterexamples. A promising continuation is to enforce weighted contact dependence or rank more tightly in the relaxation. This theorem and the preceding four-contact proof are mathematical reductions plus exact rational certificate, not full Lean formalization.
