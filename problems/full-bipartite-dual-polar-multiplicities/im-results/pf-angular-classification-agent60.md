# Complete individual-rank real-parameter PF-order classification: two angular edge tests

**Author-level companion theorem (Agent60).** All real q,E>=2 and integral D>=4. Independent mathematical review and external priority remain pending. This is not a new original Problem 7.13 count.

Put A=E-1, P_0=1, P_1=1+Az+z², and
\[
 P_D=(1+Aq^{D-1}z+z^2)P_{D-1}+
 (q^{D-1}-1)(1+Eq^{D-2})z^2P_{D-2}.
\]
Write m_i=[z^i]P_D (zero outside 0..2D), and d_r(i)=det(m_(i+j-k))_(j,k=1..r). PF_r means nonnegative arbitrary Toeplitz minors of orders at most r. Denote the maximal PF order by R_D.

## The classification

1. Test the edges through order eight, successively, starting with the known PF2 theorem. At the first strictly negative edge d_j(1), R_D=j-1; at the first zero edge d_j(1), R_D=j. If all these edges are positive continue. In particular PF8 iff PF7 and d_8(1)>=0, and min(R_D,8) is coordinatewise nondecreasing. All lower support solids and all feasible nonedge solids at the first failure order are strictly positive.
2. On PF8, test real-rootedness of the characteristic continuant T_D, as in [the exact PF-infinity theorem](pf-infinity-individual-agent60.md): discriminant >=0 gives PF-infinity.
3. Otherwise T_D has exactly one conjugate pair. Write its larger-modulus reciprocal variables x satisfying x+1/x=lambda as rho exp(+-i theta), rho>1, 0<theta<pi/2. Put N=floor(pi/theta). Then N>=7, **every nonedge support solid is strictly positive at every order**, every support solid through order N-1 is strictly positive, and d_(N+2)(1)<0. The complete answer is:
   * R_D=N-1 if d_N(1)<0;
   * R_D=N if d_N(1)=0, or if d_N(1)>0>d_(N+1)(1);
   * R_D=N+1 if d_N(1)>0 and d_(N+1)(1)>=0.

This is an all-rank exact classification by the first eight edge tests, one discriminant, and at most **two** further edge signs, even when the finite order is arbitrarily large. For algebraic inputs the angle-index comparisons with cos(pi/j) are algebraic; d_N(1),d_(N+1)(1) are consecutive coefficients of 1/P_D(-z), computable with binary powering of its order-2D companion recurrence in O(log N) matrix multiplications.

## 1. PF8 extension and stronger parameter exclusion

Use A29's unbounded-rank normalized Gaussian edge polynomial H_j, v=[D-1]_q, C_j=[A^j]H_j. As in [A29](pf56-real-parameter-agent29.md) and [PF7](pf7-real-parameter-agent60.md), the three derivative polynomials before substituting v=q²+q+1+w are
\[
 N_q=C_j\partial_q H_j-H_j\partial_q C_j,\quad
 q^2(q+1)N_q+2v^2(C_j\partial_v H_j-H_j\partial_v C_j),\quad
 A\partial_AH_j-jH_j.
\]
At j=8 all three are positive on the upper quadrants (q0,A0)=(2,81/32),(11/4,63/32),(7/2,13/8),(9/2,43/32),(11/2,37/32),(13/2,1), w>=0. The exact coefficient checker proves strict positivity after shifting q,A by their bounds, positivity of C8 and negativity of H7 at each successive corner (q_(i+1),A_i) for all w>=0. A29's inequality v'<=2v²/[q²(q+1)] and PF7 coordinate order cover the preceding region, proving strict normalized edge crossing. Independently replayed A29's [conditional interior interval certificate](../sims/pf_interior_agent29.py) at R=8: **372 index classes, 9353 boxes, 4677 terminal boxes, 969284 tests, maximum depth 17**, all pass. PF8 iff PF7 and H8>=0 follows, with equality and arbitrary minors by A96's [weak band theorem](pf-weak-band-agent96.md), strict nonedge positivity and condensation below. For monotonicity use the derivative certificate and PF7 upper set.

In fact PF8 forces W_*=(q-1)A²-(12/5)(A+2)>0. If W_*<=0, q>=2 implies 1<=A<=15/4 and q<=Q_*(A)=1+(12/5)(A+2)/A². The exact polynomial certificate substitutes v=q²+q+1+w, q=Q_*(A), clears positive powers of A and 5, and maps A=(1+(15/4)t)/(1+t) for t>=0, clearing the denominator. Every nonzero coefficient of -H8 is positive, including homogeneous endpoint terms. Hence H8<0 at the upper q boundary for every w>=0. PF8 monotonicity excludes every smaller q at that A.

## 2. Sharpened lower-root brackets

Work on PF8, where W_*>0 implies W=(q-1)A²-2(A+2)>0. Use [the previous theorem](pf-infinity-individual-agent60.md): all real eigenvalues of T_D exceed 2; at most one pair is nonreal; the lower D-2 simple real roots have one root each between consecutive ordinary midpoint cuts.

Set h=q^(D-2), a_j=Aq^(j-1), b_j=(q^(j-1)-1)(1+Eq^(j-2)), c_m=(7q+13)/20, c_l=(q+4)/5. On W_*>=0 the signs of T_D at c_m a_j for j=1..D-3 and c_l a_(D-2) are (-1)^j (T_D(0)>0). For the nonreal-pair case, the D-2 lower roots satisfy
\[
 A<\lambda_1,\quad \lambda_j>\frac{q+1}{2}Aq^{j-2}\ (j\ge2),\qquad
 \lambda_j<c_ma_j\ (j\le D-3),\quad \lambda_{D-2}<c_la_{D-2}.
\]
The lower brackets come from the ordinary cuts. For the upper cuts at x=cAq^(j-1), 1<c<q, put H=q^(j-1), y=1/H. Left and right tridiagonal blocks have strictly positive-magnitude pivots, by the plus-sign continuant recursion, with signs fixed by their diagonal. The desired alternating determinant sign is equivalent to the product of endpoint pivot magnitudes exceeding b_(j+1) (bridge Schur complement). The normalized lower bounds for j>=2 are
\[
 L/H\ge A(c-1)+\frac{(1-y)(E/q+y)}{A(c-1/q)+(1/q-y)(E/q^2+y)/(A(c-1/q^2))},
\]
\[
 R/H\ge A(q-c)+\frac{(q^2-y)(Eq+y)}{A(q^2-c)+(q^3-y)(Eq^2+y)/(A(q^3-c))}.
\]
For j=2 the missing left edge has zero numerator. For j=D-2 omit the rightmost correction (no additional site). For j=1 use the exact L/H=A(c-1) and y=1. These follow by one upper estimate of a positive inner continued fraction; all denominators are positive. Multiplying the lower bounds and comparing with b_(j+1)/H²=(q-y)(E+y) yields the polynomials in the checker (y replaced by Y/q for j>=2, Y in [0,1]). For c=1+(7/20)(q-1) at main cuts and c=1+(1/5)(q-1) at last cut, they are strictly positive: use the same homogeneous substitution for 1<=A<=15/4, q=Q_*(A)+u with u>=0, and Y=t/(1+t) where needed; for A>=15/4 shift q>=2 and A. All nonzero coefficients have positive sign, including endpoints in both homogenized variables. The cut locations are in disjoint successive diagonal gaps. Since exactly D-2 real roots exist in the nonreal case, the sign changes locate each in its sharpened interval.

## 3. Uniform outer-root separation

If remaining eigenvalues are L+-iI, trace and upper brackets give
\[
 L>AhL_0(q)+7A/40,\qquad L_0(q)=q/2+2/5-3/(40q)\ge109/80.
\]
Indeed subtract A[c_m(q^(D-3)-1)/(q-1)+c_l q^(D-3)] from trace A(q^D-1)/(q-1), divide by two. On W>=0, Aq²>=4(1+sqrt(5))>12: for A<=1+sqrt(5) use q>=1+2(A+2)/A² and decreasing function (A²+2A+4)²/A³ (derivative sign A²-2A-12<0); for larger A use q>=2. Thus L>15. The outer pair of reciprocal variables in P_D(z)=prod(1+xz) is rho exp(+-i theta), rho>1, 0<theta<pi/2. With c=cos(theta), rho+1/rho=L/c implies rho>L-1>14 and rho>(199/200)L/c.

For each lower real eigenvalue choose its positive large reciprocal variable x_j>1, x_j+x_j^(-1)=lambda_j. Normalize all remaining variables by rho, forming w (including rho^(-2) exp(+-i theta)). Their moduli are dominated by:
* x_(D-2)/rho<(9/20)c, since c_l/(q L_0)<=48/109 and (200/199)(48/109)<9/20;
* x_(D-3-j)/rho<(1/4)c 2^(-j) for j>=0 where the index exists, since c_m/(q² L_0)<=27/109 and (200/199)(27/109)<1/4;
* total mass of all positive small reciprocals and two small conjugate variables is less than (13/100)c. Indeed 1/x_j<=2/lambda_j gives sum <=(2/A)[1+2q/((q+1)(q-1))]<=(2/A)(7/3), and A²h>=A²q²>=144/5 from W_*>=0 and q²/(q-1)>=4. The required upper bound, after division by c, is (200/199)2(7/3)/[(144/5)(109/80)]+2(200/199)²/225<13/100.

The ratio monotonicities follow since L_0 increases while c_l/q,c_m/q² decrease. Combining nonnegative weights of total mass s into one weight s increases every complete-symmetric coefficient by multinomial expansion. Define the finite rational majorant
\[
 B(t)=\prod_{b\in\mathcal B}(1-bt)^{-1},\qquad
 \mathcal B=(9/20,13/100,1/4,1/8,\ldots,1/512,1/512).
\]
The last entry bounds the whole geometric tail after j=7 by its mass. It follows coefficientwise that prod_w(1-|w|t)^(-1)<=B(ct). Also B(1)<4 and sum_w |w|/(1-|w|)<=sum_b b/(1-b)<8/5. The second bound uses superadditivity of s/(1-s) within each lump of sum<1. All comparisons are exact.

## 4. Angular edge failure

Let h_r be the complete homogeneous symmetric function of all x variables; dual Jacobi-Trudi gives d_r(1)=h_r. In normalized variables,
\[
 \rho^{-r}h_r=\sum_{j=0}^r h_j(w)\frac{\sin((r-j+1)\theta)}{\sin\theta}.
\]
Extend the sum to infinity. The main expression is |K|sin((r+1)theta-delta)/sin(theta), where K=prod_w(1-w exp(-i theta))^(-1) and delta is the continuous argument of the denominator, starting at rotation zero. The denominator at zero is positive. Each positive real variable gives positive argument at theta; the small conjugate pair contributes (1-rho^(-2))(1-rho^(-2)exp(-2i theta)) at the endpoint, of positive argument because 0<2theta<pi. Individual factors stay in the open right half-plane, so the pair's continuous argument is the ordinary argument. Logarithmic differentiation and the previous bound imply 0<delta/theta<8/5, and |K|>=prod_w(1-|w|)>1/4. The omitted j=r+1 term is zero and |sin(k theta)|<=k sin(theta) for k>=1. The absolute truncation error is at most T_r(c)=sum_(j>=r+2)(j-r-1)[t^j]B(ct).

Put N=floor(pi/theta)>=2. If N<=5 select r=ceil((pi+delta)/theta-1/2), so N<=r<=N+3<=8. Phase minus pi belongs to [theta/2,3theta/2) subset [theta/2,pi-theta/2]. Main term strictly less than -1/8. Since theta>pi/(N+1), valid upper cosine bounds for N=2,3,4,5 are 1/2,71/100,81/100,87/100. Exact rational sums give T_N(c_N)<1/8; T_r decreases with r, giving a negative edge at r<=8, impossible on PF8.

For N>=6 take r=N+2. Phase minus pi lies in ((2/5)theta,3theta], with 3theta<=pi/2. Hence main term strictly less than -1/10 by concavity of sine. T_r(c)<=T_6(1)<1/10 proves d_(N+2)(1)<0. N=6 is impossible on PF8 as well. This proves N>=7 and the required upper failure.

## 5. All-order nonedge positivity via RSK

By reciprocity suffice to treat offsets 2<=i<=D. Dual Jacobi-Trudi gives d_r(i)=s_(r^i)(x), rectangle with i rows of length r. Choose X as the two large conjugate variables plus the i-2 largest positive large variables, and Y as the others. Since |X|=i, complement branching yields
\[
 \frac{s_{(r^i)}(X\cup Y)}{(\prod X)^r}
 =\sum_{\mu\subseteq(r^i)}s_\mu(X^{-1})s_\mu(Y).
\]
Indeed apply the branching identity to s_(r^i), complement the inner partition by 180-degree rotation (the skew Schur function of a rotated straight partition equals the straight Schur function by symmetry/reversal of the alphabet), and apply the Weyl alternant identity s_lambda(X)/(prod X)^r=s_mu(X^(-1)) for complementary partitions. The denominator is strictly positive.

Each alphabet has exactly one conjugate pair. Branch Schur functions according to their real variables and the two pair variables. The skew Schur factors on two variables are nonnegative sums of straight Schur functions (Littlewood-Richardson). A shape (b+k,b) at t exp(+-i theta) has value t^(2b+k)sin((k+1)theta)/sin(theta). Thus every branched contribution with pair degree <=N-1 in **both** alphabets is nonnegative, since k+1<=N. Degree-zero in both pairs gives the strictly positive baseline C=sum_(mu_1<=r) s_mu(X_real^(-1))s_mu(Y_real)>=1. Length restriction <=i is automatic. Every other contribution is real; bound its absolute value by the corresponding positive contribution with all variables replaced by moduli, since Schur functions have nonnegative monomial coefficients.

The restricted Cauchy sum has a matrix model via ordinary RSK: nonnegative integer matrices with row/column alphabets weighted by the two corresponding variables, subject to longest weakly increasing subsequence length <=r in the sorted two-line array. Deleting any rows/columns removes letters and cannot increase that length. Therefore the real-real submatrix of any matrix in the restricted full-alphabet sum remains admissible for C. Degree >=N in either conjugate pair implies that total entry sum in the union of pair-related rows and columns is >=N. Drop every other restriction on those cells. Their weights are precisely |y/x| with x or y in its conjugate pair. Thus absolute total of possibly negative contributions is bounded by
\[
 C\sum_{n\ge N}[t^n]\prod_{\text{pair-related cells}}(1-|y/x|t)^{-1}.
\]
This counts pair-pair cells once, not twice; deletion is independent of width r.

When i=2 the product is exactly prod_w(1-|w|t)^(-2). Moving a positive large variable x>1 from Y to X removes two cells of weight x/rho and adds two of weight 1/(rho x)<=x/rho, leaving pair-pair cells unchanged. Hence for all i the generating function is coefficientwise <=B(ct)^2. Exact rational tail sums give sum_(n>=7)[t^n]B(0.93t)^2<1 and sum_(n>=8)[t^n]B(t)^2<1. For N=7, c<cos(pi/8)<0.93; for N>=8 use c<=1 and tail monotonicity. Thus the possibly negative total has magnitude strictly smaller than C. Adding the nonnegative contributions proves strict positivity of every nonedge support solid at every order, including center. No rank or order cutoff.

## 6. Lower orders, equality, arbitrary minors

Each angular quadratic (1+t exp(i theta)z)(1+t exp(-i theta)z) has positive endpoint solids and central solid t^r sin((r+1)theta)/sin(theta). Through N-1 these are nonnegative (strict below N-1), so the weak band theorem implies PF_(N-1). Every other factor is positive linear. By Cauchy-Binet the product is PF_(N-1). Its edge solids are strictly positive there: in Cauchy-Binet choose shift one for any positive linear factor (strict minor x^r>0) and shift zero for each other factor (strict minor 1). Endpoints and nonedges were already positive.

Whenever lower support solids are strict and the two reciprocal edge solids of the next order are nonnegative, with all nonedges strict, A96's weak band theorem gives nonnegative **arbitrary** minors at that order. A negative edge fails PF immediately. At a zero edge Desnanot-Jacobi reads d_(r+1)(1)d_(r-1)(1)=d_r(1)^2-d_r(0)d_r(2)=-d_r(2)<0, hence the order is exactly r. Together with upper failure at N+2 this proves the classification, including equality. The same condensation explains termination at an early zero in the first eight edge tests. PF2 and PF3--7 companion theorems supply lower-order tests.

## Reproducibility and scope

* [PF8 derivative and cut certificate](../sims/pf_angular_agent60.py): 18 derivative inequalities, 5 excluded corners, one leading coefficient positivity; strengthened PF8 exclusion and three unbounded cut polynomials, with homogeneous endpoints.
* [A29 interior](../sims/pf_interior_agent29.py) at 8: 9353 boxes and 969284 checks, independently reproduced, all exact.
* [Rational tail certificate](../sims/pf_angular_tails_agent60.py): finite coefficients of B, geometric tail/phase/reciprocal separation constants and both tails, including elementary cosine bounds. Formula T_r(c)=B(c)(sum_b bc/(1-bc)-(r+1))+sum_(j=0..r)(r+1-j)[t^j]B(ct); Schur tail B(c)^2-sum_(j<N)[t^j]B(ct)^2. No floating-point argument.

The proof is analytic plus exact integer/rational certificates; not end-to-end Lean. It removes the need to certify higher-order conditional interiors individually. Global q/E monotonicity of finite order beyond eight remains separate, though PF-infinity is monotone. Author-level companion, not counted original resolution.
