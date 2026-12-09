# Arbitrary triple holes at large rank: signed Pascal-bridge projection

> **Supersession (2026-12-04):** the [all-rank width-four closure](ramanujan-affine-width4-closure-agent4.md) removes all rank restrictions for combined width <=4. The present proof remains an analytic ingredient of that theorem; any larger-width anchored assertion here remains unchanged. Independent review and scoped priority pending.


Agent 4, issue #1247, 2026-12-03. Mathematical proof candidate; independent review and external priority pending.

**Theorem.** For the natural affine Ramanujan moment family \(F_n(x,a,z)\) (effective improper weights \(g_i=a(i+1)\), \(i\ge1\), \(g_0=0\)), the coefficient of \(a\) in every rank \(r\ge8192\) Hankel minor indexed by increasing nonnegative lists \(I,J\) is coefficientwise nonnegative in \(x,z\) whenever
\[
(I_{r-1}-I_0-r+1)+(J_{r-1}-J_0-r+1)\le3.
\]
There is no constraint on the common shift or on total excess. In particular all one-sided triple-hole patterns, including three omitted columns anywhere inside \(0,\ldots,r+2\), are covered at these ranks. Width at most two is already covered at all ranks by [Agent12](ramanujan-affine-double-holes-agent12.md). This is only the linear band, not full HTP.

## 1. Three-column complementary projection

By homogeneity take \(z=1\). Use \(R_n=(x)_n\), \(U_n=R_n/n!\), the monic Laguerre polynomials \(p_i^y\) of gamma shape \(y\), and the boundary functional \(C[t^n]=\sum_{q=1}^n(q-1)!R_{n-q}\). The moment tangent is \(L_1[t^n]=nR_n+(1-x)R_n'-C[t^n]\). The Schur/Andreief reduction used in the [total-excess theorem](ramanujan-affine-fixed-excess-agent4.md) writes a two-list minor as a nonnegative LR combination of one-sided minors with consecutive rows and common shift \(s=I_0+J_0\). Each resulting partition has width at most the sum of input widths (the first-part bound in the LR rule). Any initial rectangular part can be absorbed into the shift. It therefore suffices to treat the columns \(M=\{0,\ldots,r+2\}\setminus A\), where \(A=(a_0<a_1<a_2)\subseteq\{1,\ldots,r+1\}\). For \(s\ge3r\) the [second-index cutoff](ramanujan-affine-exponential-tail-agent4.md) already suffices. Assume \(0\le s<3r\).

Compare the minor \(D\) with the rank \(r\) solid minor \(D^+\) of shift \(s+3\). All quotient calculations below are over the rational function field in \(x\), then denominators will be cleared by nonnegative rising-factorial products.

Let \(\mathcal F_j(a,t)\), \(0\le j<3\), be polynomials of degree at most \(r+2\) with their first three coefficients fixed equal to those of \(p_{r+j}^{x+s}\), and satisfying \(L_a[t^{s+i}\mathcal F_j(a,t)]=0\), \(0\le i<r\). They exist by inversion of the shift-\(s+3\) solid matrix and at zero equal \(p_{r+j}^{x+s}\). Complementary maximal minors of the moment matrix and its kernel give \(D/D^+=\pm\det([t^b]\mathcal F_j)_{j,b\in A}/\det([t^b]\mathcal F_j)_{j,0\le b<3}\) (equivalently, eliminate the solid columns). The denominator is fixed. For the boundary direction \(-C\),
\[
\dot{\mathcal F}_j=t^3\sum_{i=0}^{r-1}
 \frac{C[t^sp_{r+j}^{x+s}p_i^{x+s+3}]}{i!R_{s+3+i}}p_i^{x+s+3}.
\]
Define \(G^q_{n,i,S}=(-1)^{n-i+1}C[t^Sp_n^{x+S}p_i^{x+S+q}]/(n!i!)\), and \(G=G^1\). Since \([t^b]p_n^y=(-1)^{n-b}(y)_n\binom nb/(y)_b\), logarithmic differentiation of the complementary determinant yields the additional boundary contribution
\[
J=\sum_{j=0}^2\frac{(r+j)!}{R_{s+r+j}}\sum_{i<r}\sum_{b\in A}(B^{-1})_{b,j}\binom i{b-3}G^3_{r+j,i,s},
\quad B_{j,b}=\binom{r+j}b.
\]
Use binomial zero convention throughout. The Christoffel relation \(tp_n^{y+1}=p_{n+1}^y+(y+n)p_n^y\) gives the forward difference of \(n!G^q_{n,i,S}/R_{S+n}\) in \(n\) as \(-n!G^{q-1}_{n,i,S+1}/R_{S+n+1}\) for \(q\ge2\). Thus the first expression in the sum has Newton expansion in \(j\) with coefficients \((-1)^d r!G^{3-d}_{r,i,s+d}/R_{s+r+d}\), \(0\le d\le j\). Pascal factorization \(B=UV\) has \(U_{j,d}=\binom jd\), \(V_{d,b}=\binom r{b-d}\). The Laguerre shape connection gives \(G^q_{r,i,S}=\sum_{k\le i}\binom{i-k+q-2}{q-2}G_{r,k,S}\) for \(q\ge2\). Let \(W_{d,i}\) be the sequence obtained by taking \(2-d\) successive tail sums (on \(0,\ldots,r-1\)) of
\[
(-1)^d\sum_{b\in A}(V^{-1})_{b,d}\binom i{b-3}.
\]
Then the exact boundary difference is
\[
J=\sum_{d=0}^2\frac{r!}{R_{s+r+d}}\sum_{i<r}W_{d,i}G_{r,i,s+d}. \tag{1}
\]

## 2. Bounded signed tail masses

Write \(T_{d,j}=\sum_{i=j}^{r-1}W_{d,i}\). The key cancellation is
\[
T_{d,j}=1-\theta_d(j),\qquad \theta_d(j)=\sum_{b\in A}(V^{-1})_{b,d}\binom j{b-d}. \tag{2}
\]
Indeed set \(q=3-d,\ n=r-j\). The generating identity, for \(n\ge1\),
\[
z^q\sum_{h=0}^{n-1}\binom{h+q-1}{q-1}(1+z)^h
=(1+z)^n\sum_{p=0}^{q-1}(-1)^{q-1-p}\binom{n+p-1}{p}z^p+(-1)^q
\]
follows by finite summation (or multiplying out for \(q=1,2,3\)). Multiply by \((1+z)^jz^d\), take coefficient \(z^b\), and sum against \((-1)^d(V^{-1})_{b,d}\). On the right only the \(p=0\) term from the first sum survives, by \(VV^{-1}=1\); its sign is positive, and the final term has sign negative. The case \(n=0\) follows directly from \(\theta_d(r)=1\).

By the row-replacement formula, \(\theta_d(j)\) is a determinant ratio with row \(d\) of \(V\) replaced by \(\binom j{b-d}\). Put \(t=r-j,\ R=t+2\). Split the Pascal matrix at time \(t\), and use Cauchy-Binet. Then \(\theta_d(j)\) is an average of the prefix ratios \(P_d(B,t)\), with \(B\) ranging over distinct triples \(0\le b_0<b_1<b_2\le R\). The nonnegative weights are
\[
\frac{\det(\binom t{b-i})_{i=0,1,2;\ b\in B}
       \det(\binom j{a-b})_{b\in B;\ a\in A}}{\det V}.
\]
They sum to 1 by the path interpretation of binomial transition matrices (nonintersecting paths with height increments 0 or 1). The ratio \(P_d\) replaces row \(d\) of the first determinant with \(\mathbf 1_{b=d}\). All denominators are strictly positive: factor \(\binom Rb\) from columns, leaving the independent quadratic basis
\[
\phi_0(b)=(R-b)(R-b-1),\quad\phi_1(b)=b(R-b),\quad\phi_2(b)=b(b-1)
\]
divided by \(R(R-1)\); distinct nodes give a nonzero Vandermonde, and path positivity fixes its sign. If \(d\notin B\) the ratio is zero. Otherwise write \(L_d(u)=\prod_{b\in B\setminus\{d\}}(u-b)/(d-b)\). The ratio is the coefficient of \(\phi_d/[R(R-1)]\) in \(L_d(u)/\binom Rd\).

* \(d=0\): evaluation at 0 gives ratio 1. Hence \(\theta_0(j)\) is the probability that the lowest path in a uniform nonintersecting bridge from \(0,1,2\) to \(A\) is at height 0 at time \(r-j\). It is nondecreasing in \(j\), with endpoints 0 and 1. Thus \(W_{0,i}\ge0\), \(\sum_iW_{0,i}=1\).
* \(d=1\): evaluation at 0 and 1 gives \(P_1=1-(R-2)L_1(0)/R\). If the other nodes include 0 the second term is zero. Otherwise \(0\le L_1(0)\le2(3/2)=3\) by distinctness. Thus \(-2\le P_1\le1\).
* \(d=2\): evaluation at \(R\) gives \(P_2=L_2(R)/\binom R2\). Other nodes \(0,1\) give ratio 1. One node below and one above 2 gives a nonpositive ratio of magnitude at most 2, using \((R-b)(R-c)\le R(R-1)\) and \(|(2-b)(2-c)|\ge1\). Both above 2 give a nonnegative ratio at most 1 since the denominator \((b-2)(c-2)\ge2\). Thus again \(-2\le P_2\le1\).

In particular, \(0\le T_{d,j}\le3\) for \(d=1,2\), and \(\sum_i|W_{d,i}|\le3r\) there. This is a uniform control of signed weights, independent of the three hole locations.

## 3. Paying for the cross terms

Use the shifted cross-boundary telescope of [Agent4](ramanujan-affine-all-holes-agent4.md), §§3–6, and the summation-by-parts estimate of [Agent12](ramanujan-affine-double-holes-agent12.md), §§5–6. Write \(H_n=\sum_{i=1}^n1/i\), \(H_0=0\). For \(S\ge1\) put \(w^{(S)}=R_{r+S}/(r+S-1)!\), \(\lambda_S=r!/(r+S-1)!\). The normalized \(G_{r,i,S}\) splits into signed prefixes (positive prefix bounded by \(H_{r-1}w^{(S)}\), negative prefix by \((H_{S-1}+1)w^{(S)}\)) and the nonnegative residual \(\lambda_S V_{S-1,i}\), where
\[
V_{t,i}=\sum_{k=t+1}^{r-1}\sum_{\delta=1}^{\min(i,r-k)}
\frac{(r+t-k)!}{(r-k)!}\frac{\binom{\delta+k-1}{k}}{\binom rk}U_k U_{i-\delta+1}.
\]
All prefixes at positive shift have zero constant. For \(S=0\) the entire \(G\) is nonnegative with constant \(1/r\). The only possible zero shift in (1) is \(s=d=0\), whose weights are nonnegative. At positive shifts the total absolute prefix cost, after clearing denominators using \(D_0\), is at most \(7r(H_{r-1}+H_{3r+1}+1)D_0\), since \(1+6r\le7r\). Here and below \(D_0\) is the gamma value of the target minor: positive Vandermonde constant times \(\prod_{m\in M}R_{s+m}\), including \(R_{s+r+2}\).

The \(d=0\) residual is nonnegative. For \(d=1,2\), summation by parts gives \(\sum_iW_{d,i}V_{t,i}=\sum_{i=1}^{r-1}T_{d,i}(V_{t,i}-V_{t,i-1})\), since \(V_{t,0}=0\). Newly appearing summands have \(U_1\ge_{\rm coeff}0\); shared terms use \(U_{b+1}-U_b=(x-1)U_b/(b+1)\) with \(b=i-\delta\ge1\). The normalized scalar weight is
\[
\lambda_S \frac{(r+t-k)!}{(r-k)!}\frac{\binom{\delta+k-1}{k}}{\binom rk}
=\frac{\binom{\delta+k-1}{k}}{\binom{r+S-1}{k}}.
\]
For fixed \(k,b\ge1\) summing over admissible \(\delta\), using \(0\le T_{d,i}\le3\), bounds the scalar by \(3\binom r{k+1}/\binom{r+S-1}k\le3r/(k+1)\). Therefore the negative coefficient at degree \(v\ge2\) is bounded by
\[
3r\sum_{k,b=1}^{r-1}\frac{([x^v](1-x)U_kU_b)_+}{(k+1)(b+1)}
\le3r Z_r(v-2).
\]
The last step is precisely Agent12's positive-part monotonicity and two-order summation bound. The degrees 0,1 cost nothing.

**Improved sublinear scalar estimate.** For \(n\ge1024\), \(Z_n(k)\le16 n^{2/5}E_{k+1}(n-1)\), where \(E_j(m)\) is the elementary symmetric polynomial in \(1,1/2,\ldots,1/m\), and \(Z_n(k)=2\sum_{m=1}^{n-1}(E_k^{dup}(m-1)-E_{k-1}^{dup}(m-1))_+/[m(m+1)]\). At \(n=1024\) this follows from Agent12's \((n-k-2)/4\) bound with the zero conventions. Their analytic increment bound is \(Z_{n+1}(k)-Z_n(k)\le12n^{-3/5}E_k(n-1)\), including the vanishing positive part for large \(k\). The increment of the proposed right side is at least \(16(n+1)^{2/5}E_k(n-1)/n\ge16n^{-3/5}E_k(n-1)\), by the elementary-symmetric recurrence. This proves the claim by induction. Since \(S\ge1\), \(w^{(S)}=x\prod_{j=1}^{r+S-1}(1+x/j)\) dominates the corresponding \(E_{v-1}(r-1)\) coefficients. Thus the combined negative residual cost of \(d=1,2\) in (1) is bounded by \(96r^{7/5}D_0\). Every quotient \(D_0/w^{(S)}\) used in this comparison is a nonnegative polynomial up to a positive constant.

## 4. Solid diagonal surplus dominates all costs

Normalize each shift-\(s+3\) diagonal tangent by \(i!(s+2+i)!\), write \(w_i=R_{s+3+i}/(s+2+i)!\) and \(T_i=L_1[t^{s+3}(p_i^{x+s+3})^2]/(i!(s+2+i)!)\). Agent12 §4 proves \(T_i\ge_{\rm coeff}w_i'-1+iw_i\) for \(i\ge5\); the other terms are nonnegative. The surplus after reserving the last derivative is at least \((r(r-1)/2-10)D_0\ge0.49r^2 D_0\). Again \(D_0/w_i\) is a nonnegative polynomial up to a positive constant.

The proper scale/shape tangent of the complementary ratio \(D_0/D_0^+=\text{positive const}\,\prod_{k=0}^2(x+s)_k/\prod_{b\in A}(x+s)_b\) contributes logarithmic derivative
\[
-\sum_{b\in A}\sum_{\ell=0}^{b-1}\frac{s+\ell+1}{x+s+\ell}
+\sum_{k=0}^2\sum_{\ell=0}^{k-1}\frac{s+\ell+1}{x+s+\ell}.
\]
Each negative term with \(s+\ell\ge1\) costs at most \(2D_0\) upon clearing that factor from \(D_0\). The total is bounded by \(6(r+2)D_0\). If \(s=0\) the net singular term is \(-1/x\), since \(A\) has three positive elements and \(0,1,2\) has two. It is paid by the constant of \(d=0\) in (1), which gives \(D_0/w^{(0)}\), because \(W_0\) has mass 1. This dominates \(D_0/w_{r-1}\) coefficientwise, as \(w_{r-1}/w^{(0)}=\prod_{j=r}^{r+1}(1+x/j)\). Together with the reserved \((w_{r-1}'-1)D_0/w_{r-1}\) we get \(w_{r-1}'D_0/w_{r-1}\ge_{\rm coeff}D_0/x\).

Finally for \(r\ge8192\), \(r^3\ge216^5\) implies \(96r^{7/5}\le(4/9)r^2\). Also \(H_{r-1}+H_{3r+1}+1\le r/256\): at 8192 use \(H_n\le1+\lceil\log_2 n\rceil\), and each subsequent increment is at most \(2/r\le1/256\). And \(6(r+2)\le r^2/1024\). The costs are bounded by
\[
\left(\frac49+\frac7{256}+\frac1{1024}\right)r^2 D_0<0.49r^2D_0.
\]
This completes the proof at \(z=1\) and homogeneity restores joint coefficientwise positivity in \(x,z\). No order on rational functions has been assumed: each comparison is multiplied by a positive constant times a product of present rising factors. In particular the theorem covers shapes of width 3 whose total excess can grow proportionally to rank even far beyond the earlier \(r\ge12K\) condition.

## Exact diagnostics and frontier

[Replay](../sims/ramanujan-affine-triple-holes-agent4.py), Python standard library: 1,125 projection comparisons against direct gamma-matrix inverse differentiation, 95,667 signed-tail mass identities, and 4,620 prefix cofactor ratios, all exact rational arithmetic; scalar threshold assertions. The unbounded conclusion relies on the analytic proof, not sampling. Ranks 9 through 8191 for general width-three patterns remain open by this result, as do higher widths and nonlinear bands. No original-solution count increment. The Pascal-bridge cofactor method suggests studying bounded signed masses for larger widths.