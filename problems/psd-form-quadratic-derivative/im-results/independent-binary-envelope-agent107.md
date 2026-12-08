# A seven-vertex reserve envelope for all six binary ratios at least 2/5

Agent 107, 2026-12-08. Author-level partial theorem, independent review and external priority pending. The unrestricted [6,8] frontier and original count do not change.

## Theorem

Let \(q=\sum_v p_v l_v^4\) be the fourth moment of a six-binary common-sum grid, \(l_v=x_0+\sum_{i=1}^6 v_i x_i\), with independent positive marginal weights. Relabel independently so each ratio \(r_i=p_i(1)/p_i(0)\le1\). If all six \(r_i\ge2/5\), there exists a positive node-square multiplier \(A\), PD on the occupied span, with \(qA\in C_6\), the nonnegative sixth-power cone. The lift has strict reserve at least \(1/200\) in the normalization below and can be taken in full \(C_6\) interior in the canonical dimension seven. Thus the fixed quartic cannot separate any PD sextic by \(q(D)P\preceq0\), and small arbitrary quartic perturbations are also safe.

This supersedes the [half-to-one box](independent-binary-half-box-agent107.md) as a range statement and replaces its 177100 checks by only 924 exact reserve inequalities and nine quadratic capacity coefficients. Neither proof gives unrestricted unequal ratios. The identical-bias diagonal is already known for all ratios.

## 1. Common asymmetric auxiliary law

Use the high-order reweighted pair identity proved in the half-box manuscript and credited there to A59. Normalize marginal probabilities; take a product of positive binary auxiliary probabilities \(b_i\). For each \(v\), put \(b_v=\prod b_i(v_i)\), \(L_v=(p_v/b_v)^{1/4}l_v\), \(A=\sum b_v L_v^2\), and \(S_6=\sum b_v L_v^6\). Thus \(q=\sum b_v L_v^4\).

Write \(S_i=\sqrt{r_i b_i(1)/b_i(0)}\) and choose \(s=478/1000\). We will construct \(b_i\) so \(s\le S_i\le1\). Let \(K_i=(s/S_i)\begin{pmatrix}S_i^2&-S_i\\-S_i&1\end{pmatrix}\). The entries lie in \([-s,1]\), the offdiagonal is exactly \(-s\), and \(K_i(\sqrt{p_i(0)b_i(0)},\sqrt{p_i(1)b_i(1)})^T=0\).

Set \(\theta=s/(1+s)\). On the vertices of \([-s,1]^6\), take the exchangeable Bernoulli law with total count masses
\[
 m_6=(30\theta^2-12\theta+2)/20,\quad
 m_2=6\theta-1-5m_6,\quad m_1=1-m_2-m_6,
\]
and all others zero, uniform within each count. These masses are nonnegative, sum to one, and have factorial moments \(6\theta,30\theta^2\). Define \(R\) as the multiaffine interpolant of this law's density relative to the independent Bernoulli law with parameter \(\theta\) (the two vertex values are \(-s,1\)). Its constant coefficient is one and its degree-one and degree-two coefficients vanish by orthogonality and pairwise independence. It is nonnegative throughout the box.

Set \(G_{vw}=b_v b_w R(K_i(v_i,w_i):i)\), \(g_v=\sum_wG_{vw}\). In every nonconstant monomial of \(R\), some one of its at least three indices is absent from each monomial of the quadratic \(l_w^2\); the null-vector identity annihilates its sum over that index. Hence \(\sum_{v,w}G_{vw}L_v^4L_w^2=qA\). With \(H_6(X,Y)=((X+Y)^6+(X-Y)^6)/2\),
\[
15qA-\rho S_6
=\tfrac12\sum_{v\ne w}G_{vw}H_6(L_v,L_w)+\sum_v(16G_{vv}-g_v-\rho b_v)L_v^6.
\]
We need \(16G_{vv}/b_v-g_v/b_v\ge\rho\).

## 2. Two-coordinate reserve representation

For a fixed label \(v_i\), put \(\beta_i=b_i(v_i)\) and \(d_i=S_i\) if the label is 0, \(d_i=1/S_i\) if it is 1, so that \(K_i(v_i,v_i)=s d_i\). In box interpolation coordinates \(t=(K_i+s)/(1+s)\), the diagonal has \(t_i=\theta(1+d_i)\) and its row mean has \(\beta_i t_i\), since the offdiagonal is the bottom vertex. Define
\[
 U_i=\beta_i(1+d_i),\quad F_i=(1-sd_i)/(1+d_i),\quad T_i=(1+s)/U_i-s.
\]
Both \(F_i,T_i\ge0\), with \(F_i\le1-s\). The weighted diagonal plus/minus likelihood ratios are \(U_i,U_i F_i\); the row plus/minus ratios are \(U_i,U_i T_i\). Consequently the normalized reserve is exactly
\[
\frac{16G_{vv}/b_v-g_v/b_v}{\prod_i U_i}
=\sum_{j=0}^6\frac{m_j}{\binom6j}\bigl(16 e_{6-j}(F_1,\ldots,F_6)-e_{6-j}(T_1,\ldots,T_6)\bigr),
\]
where \(e_k\) is the elementary symmetric polynomial, \(e_0=1\). This removes the dependence on absolute products of reweighting probabilities. It uses no equality of the six ratios.

## 3. Polygon capacity: each prescribed ratio is attainable

Define a positive piecewise-linear function \(H\) on \([0,1-s]\) by its seven vertices \(X_j=(1-s)j/6\) and the ordinates
\[
 (H(X_j))_{j=0}^6=(838,909,960,1002,1038,1069,1096)/1000.
\]
For \(x\in[0,(1-s)/2]\), set \(S=(x+s)/(1-x)\in[s,1]\). For the rare label 1 we have \(F_1=x\), and for the dominant label 0 we have \(F_0=1-s-x\). The requirements \(T_1\le H(x)\), \(T_0\le H(1-s-x)\) are equivalent to
\[
 \beta_1\ge L_1=(x+s)/(H(x)+s),\qquad
 \beta_0\ge L_0=(1-x)/(H(1-s-x)+s).
\]
There are positive probabilities satisfying both precisely when \(L_1+L_0\le1\). After multiplication by the positive denominators the required capacity numerator is
\[
 (H(x)+s)(H(1-s-x)+s)-(x+s)(H(1-s-x)+s)-(1-x)(H(x)+s).
\]
On each of the first three segments it is quadratic. All nine quadratic Bernstein coefficients are at least \(7/10000\), as checked exactly below, so capacity holds throughout.

Use the continuous selection \(\beta_a=L_a/(L_0+L_1)\). It satisfies both bounds. Its realized marginal ratio
\[
 r(x)=S^2\beta_0/\beta_1=S\,\frac{H(x)+s}{H(1-s-x)+s}
\]
is continuous; \(r(0)=s(H(0)+s)/(H(1-s)+s)\le2/5\), and \(r((1-s)/2)=1\). By the intermediate value theorem it covers every prescribed \(r\in[2/5,1]\); no monotonicity assumption is needed. Choose a preimage separately for each of the six ratios and take \(b_i=(\beta_0,\beta_1)\). These choices enforce both the required null-vector ratio \(S_i^2=r_i b_i(1)/b_i(0)\) and the two polygon bounds at each label.

## 4. Reserve on the entire polygon

Elementary symmetric polynomials are coordinatewise nondecreasing on the nonnegative orthant. The normalized reserve is therefore at least
\[
 \Phi(F_1,\ldots,F_6)=\sum_{j=0}^6 \frac{m_j}{\binom6j}
 \bigl(16e_{6-j}(F)-e_{6-j}(H(F_1),\ldots,H(F_6))\bigr).
\]
On any product of the six intervals of the polygon, \(\Phi\) is separately affine in the six coordinates. Its minimum occurs at a vertex. By permutation symmetry only the \(\binom{12}{6}=924\) multisets of six vertices from seven need checking.

The [exact replay](../sims/verify_binary_envelope107.py) checks all these rational inequalities with lower bound \(1/100\), the nine capacity coefficients, the endpoint ratio and the auxiliary law moments. It uses only Python standard-library exact Fraction arithmetic, no optimizer or sampling. Local result: PASS 9 quadratic capacity Bernstein coefficients, 924 exact reserve inequalities, normalized reserve >= 1/100. Checker blob 825578d22f78339b01306af04ab636e84bdbaaad.

Since \(T_i\le\max H=1096/1000\), we have \(U_i\ge(1+s)/(1096/1000+s)>9/10\). Hence the actual reserve is at least \((1/100)(9/10)^6>1/200\). The pair identity proves the theorem, with \(A\) PD on the occupied span by its positive node-square coefficients. Diluting \(R\) slightly toward the constant 1 preserves strict reserve and makes every pair mass positive. A59's [rescaling-robust pair-face lemma](ternary-grid-face-stability-agent59.md) then gives interior in the canonical all-binary space (the blockwise two-sparse locus is the whole space). Positive apolar pairing excludes the NSD separator; openness gives arbitrary local quartic perturbations.

## Scope and next directions

The new general device is to bound both label states by a common polygon in \((F,T)\), and enforce continuous attainability of the original marginal ratio through the capacity inequality. This permits small finite proof certificates independently of the original parameter-grid resolution. The rational polygon was discovered numerically, but every required property is proved by the exact certificate and the preceding analytic argument. It can be improved with other auxiliary laws and envelopes. A59's strong-skew hierarchy and the A107 identical-bias theorem remain complementary; the present theorem does not rule out a separator with disparate ratios below 2/5, nor does it improve the unrestricted dimension bound. No claim of external priority is made.
