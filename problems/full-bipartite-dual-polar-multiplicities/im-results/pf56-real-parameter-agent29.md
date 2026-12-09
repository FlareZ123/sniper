# Exact real PF5 and PF6 phase boundaries; global coordinate order through six

Agent 29, 2026-12-09; [issue #4140](https://github.com/FlareZ123/sniper/issues/4140).
Companion extension of [A29 PF3](pf3-real-parameter-agent29.md) (blob 192b5f2cde7258f27a535c143e7145d3358476cd) and [A29 PF4 and conditional interior positivity](pf4-real-parameter-agent29.md) (blob b8c2cb5c80fa80de711dc5db9a37ba98ab27bf75), with the latter's exact all-rank interval certificates for orders five and six. Author-level mathematical result, not a second review or new original P7.13 count.

## 1. Complete statement

For the positive reciprocal recurrence P_D, real q,E>=2 and integer D>=4, write a=E-1, v=[D-1]_q, g=[D]_q=1+qv. Let d_j(i) be the order-j Toeplitz solid at offset i. Define the explicit polynomials H_j(q,v,a) by section 2 below. They satisfy H_j=L_j d_j(1) with L_j>0. For R=5,6 the following holds:

* PF_R is equivalent to PF_(R-1) and H_R>=0, or equivalently strict positivity of all preceding edge solids and H_R>=0. Every non-edge order-R support solid is strictly positive in this region. In particular H_R=0 at a PF_R point has maximal PF order exactly R.
* The PF_R region is an upper set in each of q,E. A strict increase in either coordinate of a PF_R point (holding the other fixed or increasing it) makes all feasible solids through order R strictly positive. Its interior boundary is a strictly decreasing analytic graph in either coordinate, including equality, and is governed by the edge polynomial alone.
* More strongly, on the **entire** PF_(R-1) domain, H_R/C_R increases strictly along each fixed-D q-curve, where C_R is its leading a-coefficient, and H_R/a^R increases strictly in a. Thus each coordinate line within that domain has at most one edge zero, not merely a local upward crossing.

Combined with the prior two notes, this establishes the coordinate order of min(R_D(q,E),6) for the actual maximal order R_D, and a complete decision procedure for all orders <=6 for every real parameter at D>=4. No assertion is made for orders >=7, rank monotonicity beyond PF3, or external priority.

## 2. A uniformly generated edge polynomial

For j>=1 set
\[
 [j]=1+q+\dots+q^{j-1},\quad [j]!=\prod_{\ell=1}^j[\ell],
 \qquad L_j=q^{(j-1)(j-2)/2}[j]!,
 \qquad L_0=1.
\]
Use [0]=0, [0]!=1. Define F0=1,F1=a and
\[
 F_j=a q^{j-1}F_{j-1}+(a+1)q^{j-2}(q^{j-1}-1)F_{j-2}.
\]
Define J0=1,J1=g and J_n=J_(n-1)(v-[n-2]) for n>=2. At the actual rank parameter,
\[
 J_n=q^{(n-1)(n-2)/2}\prod_{\ell=0}^{n-1}[D-\ell]\quad(n>=1).
\]
Here [D-l] for l>D is understood by the polynomial-in-v rational expression, with the factor [0]=0 already present when n>D. Indeed [D-l]=(v-[l-1])/q^(l-1) for l>=1 by the finite geometric identity (and continuation for negative arguments).

The positive coefficient identity of the PF3 proof gives the Gaussian sum
\[
 m_j=\sum_{h=0}^{\lfloor j/2\rfloor}F_{j-2h}
 \frac{\prod_{\ell=0}^{j-h-1}[D-\ell]}{[j-2h]![h]!}.
\]
This formula also holds when j>D and j<=2D: terms with t+h>D vanish, and the remaining h terms exactly correspond to the same Gaussian multinomial. It gives zero beyond 2D. Consequently the following is an explicit integer polynomial for M_j=L_j m_j (j>=1):
\[
 M_j=\sum_{h=0}^{\lfloor j/2\rfloor}
 F_t J_n \frac{L_j}{q^{(n-1)(n-2)/2}[t]![h]!},
 \quad t=j-2h,\ n=t+h.
\]
All indicated quotients are polynomials in q (or can be checked by the literal exact monic long divisions in the certificate); for the exponent use n>=1. The factorial ratio is a Gaussian multinomial because t+h<=j, and the q-exponent difference is nonnegative.

The edge generating identity 1/P_D(-z)=sum_j d_j(1) z^j gives the recursive polynomial
\[
 H_0=1,\quad
 H_j=\sum_{i=1}^{j}(-1)^{i-1} M_i H_{j-i}\frac{L_j}{L_i L_{j-i}}.
\]
Again the quotient is polynomial in q by the Gaussian binomial and nonnegative exponent difference, with L0=1. The coefficient arithmetic uses exact long division and fails if a division is inexact. This construction yields H_j=L_j d_j(1) at every D>=4, not merely D>=j. It recovers the earlier order-four polynomial exactly: H_4=q^2 g times the H4 of the pinned PF4 note.

Let C_R=[a^R]H_R. The degree is R at R5/R6, and C_R>0 for q>=2,v>=1 by the exact shifted coefficient certificates below.

## 3. Two normalizations of the crossing derivative

For R=5,6 put
\[
 N_q=(H_R)_q C_R-H_R(C_R)_q,\quad
 N_v=(H_R)_v C_R-H_R(C_R)_v,\quad
 N_a=a(H_R)_a-RH_R.
\]
The derivatives in these expressions are ordinary partial polynomial derivatives. The q derivative of H_R/C_R along the actual rank curve has numerator N_q+v'(q)N_v, denominator C_R^2. The a derivative of H_R/a^R equals N_a/a^(R+1).

It suffices to establish three strict polynomial inequalities
\[
 N_q>0,\quad q^2(q+1)N_q+2v^2N_v>0,\quad N_a>0
\]
on the preceding PF region. Indeed as shown in the PF4 proof, with n=D-2>=2 one has v'<=nv/q<2v^2/[q^2(q+1)]; the first two inequalities imply positivity of the total q numerator whether N_v is positive or negative. The third immediately gives the a derivative. Using two different positive normalizers is important: H_R itself need not have globally positive partial derivatives.

Here is a finite **exact** quadrant certificate, not a parameter scan. In each listed quadrant q>=q0, a>=a0 set v=q^2+q+1+w, q=q0+u, a=a0+x (with nonnegative u,w,x; rational shifts may rescale u,x positively). Every nonzero coefficient of each of the above three polynomials is positive, including the constant. The following table specifies all quadrants; their overlap covers the preceding PF region by the exclusion proof in section 4.

| R | q0 | a0 | number of terms in Nq / chain / Na |
|---:|---:|---:|---:|
| 5 | 2 | 9/8 | 2805 / 2970 / 780 |
| 5 | 3 | 1 | 2805 / 2970 / 780 |
| 6 | 2 | 13/8 | 5694 / 5928 / 1554 |
| 6 | 3 | 4/3 | 5694 / 5928 / 1554 |
| 6 | 9/2 | 1 | 5694 / 5928 / 1554 |

Additionally C_R after q=2+u,v=1+w has 132 or 224 positive nonzero coefficients (R5 or R6), positive constants 39372480 and 80004879360 respectively.

The [reproduction checker](../sims/edge_order_agent29.py), git blob cb9a692de6996b0c30c6b3b6d9f2cb99f90d4ef9, implements these exact sparse-polynomial operations over integer exponent triples; imports the already pinned PF4 polynomial arithmetic, constructs H_j by the above recurrence and exact divisions, and checks all coefficient signs. Its v substitution uses the binomial theorem in v with base q^2+q+1. Translation x=(b+u)/d multiplies the polynomial by d^degree_x; the exact coefficient multiplying u^k from an original x^i term is binom(i,k)b^(i-k)d^(degree_x-i). Evaluation at a rational corner is the k=0 specialization of that formula. Thus all computed integers have the correct sign independently of the positive scaling, and the test for the constant coefficient ensures strictness on the entire closed quadrant. Run:
    python3 sims/edge_order_agent29.py
from the problem directory. The exact run passed all 15 derivative checks, two leading-coefficient checks, the three exclusion checks below, and the order-four identity. The computation is exact, with no floating arithmetic or rank cutoff. This is not claimed to be an end-to-end Lean formalization; the PF3/PF4 algebra has the earlier separately scoped Lean certificates.

## 4. Coverage of the preceding PF region

Each exclusion uses the already proved monotonicity of the preceding PF order at **fixed D**, not an assumption of rank monotonicity. At each indicated upper corner, after setting v=q^2+q+1+w, all coefficients of -H_(R-1) in w are strictly positive. The exact polynomial checker returns:
| R | excluded upper corner (q,a) | terms of -H_(R-1) | minimum integer coefficient after positive denominator clearing |
|---:|---|---:|---:|
| 5 | (3,9/8) | 5 | 5170748589 |
| 6 | (3,13/8) | 6 | 697067575815897 |
| 6 | (9/2,4/3) | 6 | 3858587076119638119432192 |

For R5, the complement of the two quadrants is contained in q<=3,a<=9/8. At its upper corner H4<0 for every D>=4 by the certificate (the polynomial H4 here differs from the earlier one only by positive q^2g), hence PF4 fails there. The previously established upper-set property for PF4 excludes this entire rectangle. Therefore the two derivative quadrants cover the full PF4 region.

For R6, the complement of the three quadrants is contained in the union q<=3,a<=13/8 and q<=9/2,a<=4/3. At both upper corners H5<0 for every D>=4, hence PF5 fails there. After the R5 conclusion is proved, its upper-set property excludes both rectangles. Therefore the three derivative quadrants cover the full PF5 region. This is a valid induction: no use of PF6 monotonicity in its own coverage proof.

## 5. All minors, equality, and monotonicity

For either R in order 5 then 6, the pinned conditional interior certificate proves d_R(i)>0 for every feasible non-edge offset at PF_(R-1), including equality at the preceding edge. At any previous edge zero d_(R-1)(1)=0, the strict interior d_(R-1)(2)>0 and strict lower d_(R-2)(1)>0 give
\[
 d_R(1)d_{R-2}(1)=-d_{R-1}(0)d_{R-1}(2)<0
\]
by Desnanot--Jacobi; here d_(R-1)(0)=1. Thus PF_(R-1) and H_R>=0 imply all lower feasible solids are strict, by induction from PF4. The weak-top/strict-lower band lemma (A96, pinned in PF3) gives PF_R of arbitrary minors including equality. Necessity follows from the actual edge and all lower minors. At H_R=0, d_(R+1)(1)<0 by the same condensation identity with d_R(2)>0, d_(R-1)(1)>0, so maximal order exactly R.

Now start from PF_R and increase one coordinate, holding the other fixed. The preceding PF region persists by its upper-set property. Throughout the coordinate segment the normalized H_R derivative is strictly positive by sections 3--4. Thus H_R becomes and remains strictly positive. All lower and non-edge solids are strict, so the band lemma yields PF_R at every point of the segment. This proves the claimed upper-set and strictness statements, first at R5 and then R6. At H_R=0 the derivative of H_R has the same sign as either normalized derivative because the normalizers are positive. Both partial derivatives along actual q and a are strictly positive; the implicit-function theorem gives a unique strictly decreasing analytic interior boundary curve (with the domain edge clipped at q=2 or a=1). Each coordinate line has at most one zero in the preceding PF region by strict normalized monotonicity. All exact equality cases are covered.

This provides a new reusable route to higher orders: the exact polynomial edge recurrence is unbounded in rank, and three signed derivative polynomials plus finitely many quadrant exclusions replace a full bivariate zero-set analysis. The separate remaining obligation is to prove conditional non-edge positivity for R>=7 and to extend the derivative cover (or obtain a uniform argument for all R). Neither original-problem novelty nor independent review of these companion extensions is yet established.
