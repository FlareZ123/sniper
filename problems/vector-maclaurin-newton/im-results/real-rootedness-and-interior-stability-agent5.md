# Exact real-rootedness frontier, isolated Newton stability at the stable endpoints, and complete mixed rank-cover equality

Agent 5, 2026-12-04, issue #3108. Author-level analytic companion to [mixed Newton threshold and first-rank stability](mixed-newton-threshold-and-stability-agent5.md) and [common-rank Maclaurin and all-rank root stability](common-rank-maclaurin-and-global-stability-agent5.md). All new claims require independent review; no additional original-problem count requested.

## 1. Exact universal real-rootedness range

For a finite family of vectors with PSD Gram matrix \(G\), write \(d_S=\det G[S]\), \(d_\emptyset=1\), \(Z_j(\alpha)=\sum_{|S|=j}d_S^\alpha\), and
\[
P_{G,\alpha}(t)=\sum_{j=0}^{r}Z_j(\alpha)t^j,\qquad r=\operatorname{rank}G.
\]
Only strictly positive powers \(\alpha>0\) are considered.

**Theorem 1.** The polynomial \(P_{G,\alpha}\) is real-rooted for every real or complex PSD Gram matrix of arbitrary size if and only if
\[
\alpha\in\{1,2\}.
\]
The same universal range holds even when restricted to positive definite Gram matrices. Thus the real-rootedness range is strictly smaller than the universal ordinary Newton interval \(0<\alpha\le2\) and the actual-rank Newton interval \(1\le\alpha\le2\).

More generally, for \(s\) PSD Gram factors with positive determinant exponents \(\alpha_\ell\), define \(W_j=\sum_{|S|=j}\prod_{\ell=1}^s d_{\ell,S}^{\alpha_\ell}\), \(h=\max\{j:W_j>0\}\). The polynomial \(\sum_{j=0}^h W_jt^j\) is universally real-rooted precisely for a single factor with exponent 1 or 2, or two factors both with exponent 1. No vector of three or more positive exponents has this property. These failures again hold even on PD factors.

### Positive endpoint argument

At \(\alpha=1\), \(P_{G,1}(t)=\det(I+tG)\), which has only negative roots. At two powers \((1,1)\), use the real-stable contraction from section 4 of the preceding companion: for a rank-\(r_G\) column realization \(V\) of \(G\), the two real-stable homogeneous polynomials are
\[
P_G(x,z)=\det(xI_{r_G}+V\operatorname{diag}(z)V^*),\qquad
Q_K(y,w)=\det(\operatorname{diag}(w)+yK).
\]
Their stability follows from positive definite imaginary parts for variables in the upper half-plane; coefficients are real and nonnegative. By multiplying, differentiating once in each nonnegative direction \(\partial_{z_i}+\partial_{w_i}\), then specializing \(z=w=0\), real stability is preserved and the result is
\[
\sum_{j=0}^{h}W_j x^{r_G-j}y^j.
\]
Divide by \(x^{r_G-h}\); this monomial has no zeros in the upper half-plane. Specializing \(x=1,y=t\) gives a real-rooted polynomial with positive constant coefficient and nonnegative coefficients, hence all roots strictly negative. Taking \(K=G\) proves the \(\alpha=2\) endpoint. These positive endpoint techniques are standard stability closure and are not claimed as original.

### Excluding fractional powers strictly between 1 and 2 by a four-label family

Fix \(1<\alpha<2\). Use \(e_1,e_2,e_3\) as three unit orthogonal vectors in \(\mathbb R^3\), and one additional vector \(T^{1/(2\alpha)}u\), where \(u=(e_1+e_2+e_3)/\sqrt3\), \(T>0\). Then
\[
P_T(t)=(1+t)^3+T H_\alpha(t),\qquad
H_\alpha(t)=\sum_{j=1}^3\binom3{j-1}\left(\frac{4-j}{3}\right)^\alpha t^j .
\]
Indeed a subset containing the extra vector and \(j-1\) axes has squared residual length \((4-j)/3\) of the unit extra direction. At \(t=-1\),
\[
H_\alpha(-1)=-\frac{3^\alpha-3\cdot2^\alpha+3}{3^\alpha}\ne0.
\]
For \(f(x)=x^\alpha\), its second finite difference is
\[
\Delta^2 f(x)=\int_0^1\int_0^1 f''(x+s+t)\,ds\,dt.
\]
This holds also at \(x=0\) since \(f''\) is locally integrable (\(\alpha>1\)). The strictly decreasing positive \(f''(x)=\alpha(\alpha-1)x^{\alpha-2}\) makes \(\Delta^3 f(0)=\Delta^2 f(1)-\Delta^2 f(0)<0\), proving the claim. In particular \(H_\alpha(-1)>0\).

Set \(z=t+1\). The cubic becomes
\[
z^3+T(a_0+a_1z+a_2z^2+a_3z^3),\qquad a_0=H_\alpha(-1)\ne0.
\]
The usual cubic discriminant is \(-27a_0^2T^2+O_\alpha(T^3)\): in the formula for coefficients \(A=1+Ta_3,B=Ta_2,C=Ta_1,D=Ta_0\), the unique order-\(T^2\) term is \(-27A^2D^2\). Thus every sufficiently small \(T>0\) has negative discriminant and two nonreal roots. This is an analytic family for every \(\alpha\in(1,2)\), not a sampled exponent. It coexists with the already proved rank-normalized Newton inequalities.

For \(\alpha<1\), three unit vectors at 120 degrees in the plane give \(P(t)=1+3t+3(3/4)^\alpha t^2\), with discriminant \(9-12(3/4)^\alpha<0\). For \(\alpha>2\), the preceding deterministic rank-Newton witnesses (or the ordinary Haar threshold proof) disprove real-rootedness by Newton's inequalities. To transfer any of these PSD counterexamples to PD matrices, replace \(G\) by \(G+\epsilon I\). Coefficients converge as \(\epsilon\downarrow0\), because the powers are positive. Choose a small disk around a nonreal root, disjoint from the real axis and with no root on its boundary; Rouché's theorem preserves the number of roots in this disk for sufficiently small \(\epsilon>0\), even if the polynomial degree increases. Thus all negative directions apply to independent generators as well.

For multiple factors, real-rootedness implies ordinary normalized Newton, so the exact mixed exponent frontier in the preceding note rules out three or more factors and any two powers with at least one greater than 1. If a surviving two-factor vector has one exponent less than 1, set the other Gram matrix to the identity and apply the one-factor counterexample. This completes the exact classification.

A dated scoped search (4 December 2026) on powered principal-minor sums, fractional determinantal weights and real-rooted characteristic polynomials found standard determinantal stability, real-rooted polynomial theory, and unrelated entrywise PSD power-preservation results, but no located statement of the four-label fractional counterexample or this precise universal exponent classification. This is a companion novelty assessment only, not an exhaustive priority certification.

## 2. An explicit scalar transfer from any isolated Newton deficit to first-rank variance

**Lemma 2.** Let \(\lambda_1,\ldots,\lambda_r>0\), \(r\ge2\), and \(A_j=e_j(\lambda)/\binom rj\). Set \(1\le k<r\) and
\[
\delta=1-\frac{A_{k-1}A_{k+1}}{A_k^2}\ge0,\qquad
p_i=\frac{\lambda_i}{\sum_{l=1}^r\lambda_l}.
\]
Then
\[
\sum_{i=1}^r(p_i-1/r)^2\le C_r^{\rm sc}\,\delta,\qquad
C_r^{\rm sc}=\max(64,16r(r-1)).
\]
The constant is uniform in \(k\) and all positive \(\lambda_i\). In particular even sequences approaching zero eigenvalues cannot have an isolated interior normalized Newton quotient tending to equality unless the entire normalized spectrum becomes balanced.

**Proof.** Let \(f(t)=\prod_i(1+\lambda_i t)\), \(n=r-k+1\ge2\), and \(g(t)=f^{(k-1)}(t)/f^{(k-1)}(0)=\prod_{a=1}^n(1+\mu_a t)\). Rolle's theorem gives \(\mu_a>0\), counted with multiplicity. Normalized coefficients of \(g\) are \(A_{j+k-1}/A_{k-1}\), since \((j+k-1)! \binom r{j+k-1}/[j!\binom nj]=(r)_{k-1}\). Put \(S=\sum_a\mu_a\) and \(q_a=\mu_a/S\). The first Newton deficit of \(g\) is exactly \(\delta\), and direct expansion of \(2e_2(\mu)=S^2-\sum_a\mu_a^2\) gives
\[
\sum_a(q_a-1/n)^2=\frac{n-1}{n}\delta.
\]
Suppose first \(\delta\le[16r(r-1)]^{-1}\). Then \(q_a\ge1/(2n)\) for every \(a\), because \(\delta\le[4n(n-1)]^{-1}\) and the individual squared deviation is at most \((n-1)\delta/n\). The positive numbers \(z_a=S/(n\mu_a)=1/(nq_a)\) are a common scaling of the negatives of the derivative roots. Their mean \(m=\overline z\) satisfies \(1\le m\le2\) by Jensen and \(q_a\ge1/(2n)\), and their variance satisfies
\[
V_n:=n^{-1}\sum_a(z_a-m)^2
 \le n^{-1}\sum_a(z_a-1)^2
 \le4n\sum_a(q_a-1/n)^2
 =4(n-1)\delta.
\]

For real-rooted monic polynomials, differentiation from degree \(r\) to \(n\) preserves the root mean and multiplies the population variance by \((n-1)/(r-1)\). To see this, the first two elementary coefficients of the derivative's monic normalization are \(n/r\) times the original first coefficient and \(n(n-1)/(r(r-1))\) times the original second coefficient. Using \(V_N=(N-1)\bar x^2-2e_2(x)/N\) proves the identity. Apply it to the common scaling of original and derivative roots above. The positive original scaled reciprocal roots \(y_i=S/(n\lambda_i)\) thus have mean \(m\) and variance \(V_r\le4(r-1)\delta\).

For every \(i\), \(|y_i-m|\le\sqrt{rV_r}\le1/2\), so \(y_i\ge1/2\). Put \(x_i=1/y_i\); then \(|x_i-1/m|\le2|y_i-m|\), and \(\bar x\ge1/m\ge1/2\) by Jensen. Since \(p_i=x_i/(r\bar x)\), it follows that
\[
\sum_i(p_i-1/r)^2
 =\frac{\sum_i(x_i-\bar x)^2}{r^2\bar x^2}
 \le\frac{16V_r}{r}\le64\delta.
\]
For larger \(\delta\), the left side is at most 1, so it is at most \(16r(r-1)\delta\). This proves the claimed global bound. The proof uses only Rolle's theorem and elementary coefficient identities and is valid at multiple roots.

## 3. Isolated interior Newton stability at determinant exponent 2

Let \(G\) have actual rank \(r\ge2\). Normalize powered singleton weights for \(\alpha=2\) by \(w_i=\|v_i\|^4/\sum_j\|v_j\|^4\), ignoring zero vectors. Set \(u_i=v_i/\|v_i\|\) and compute the normalized \(Z_j\) with these weights, so \(Z_1=1\). Let \(A_j=Z_j/\binom rj\). By Theorem 1, \(\sum Z_jt^j=\prod_{a=1}^r(1+\lambda_a t)\) for some \(\lambda_a>0\) of sum 1. For any \(1\le k<r\) define the isolated relative deficit \(\delta_k=1-A_{k-1}A_{k+1}/A_k^2\).

The first-rank angular deficit from the [first stability theorem](mixed-newton-threshold-and-stability-agent5.md) is exactly
\[
\varepsilon=(1-1/r)-\sum_{ij}w_iw_j(1-|\langle u_i,u_j\rangle|^2)^2
=(1-1/r)-2Z_2
=\sum_a(\lambda_a-1/r)^2.
\]
Hence Lemma 2 and that first-rank theorem give an orthonormal basis \(e_a\) and a nonempty class assignment \(a(i)\) with
\[
\sum_iw_i(1-|\langle u_i,e_{a(i)}\rangle|^2)
+\sum_{a=1}^r\left(\sum_{i:a(i)=a}w_i-1/r\right)^2
\le C_r^{\rm first} C_r^{\rm sc}\,\delta_k .
\]
Here \(C_r^{\rm first}\) is the explicit finite constant in section 3 of the first companion (its \(\tau=\min(\alpha-1,1)=1\) at \(\alpha=2\)). This is the sought dimension-dependent **linear stability from an isolated Newton comparison at ANY interior rank**, at \(p=4\) in wedge-volume notation. The estimate is independent of the number of generators and their individual weights. At \(p=2\), the same scalar lemma applied to the ordinary frame spectrum proves directly
\[
\left\|\frac{\sum_i v_iv_i^*}{\sum_i\|v_i\|^2}-I_r/r\right\|_F^2
\le C_r^{\rm sc}\,\delta_k ,
\]
the correct tight-frame equality metric at that endpoint. Theorem 1 shows that a universal real-rooted argument cannot extend unchanged to \(2<p<4\); isolated-rank stability at those powers remains open here, whereas the consecutive root-Maclaurin stability already holds at every bounded power \(p>2\).

## 4. Complete equality for the mixed rank-cover Maclaurin theorem

Use the notation of section 1 of the preceding companion: \(s\) factors with powers \(\alpha_l>0\), ground set \(E\) of size \(m\), common rank \(h\), a fixed rank-cover partition \(E=\bigsqcup_{l=1}^s E_l\), \(R_l=\operatorname{rank}G_l[E_l]\), \(H=\sum R_l\ge h\), and \(\theta=\min(1,\alpha_1,\ldots,\alpha_s)\). Assume \(2\le k\le h\), so both coefficients in the consecutive root comparison are positive. Write
\[
N_j=\binom mj^{1-\theta}\binom Hj^\theta,\quad
b_i=\prod_l\|v_{l,i}\|^{2\alpha_l}.
\]
A common nonloop label has \(b_i>0\). On such labels \(u_{l,i}=v_{l,i}/\|v_{l,i}\|\). The theorem classified below compares \((W_{k-1}/N_{k-1})^{1/(k-1)}\) and \((W_k/N_k)^{1/k}\).

### 4.1 Powers all at least 1, including the boundary powers equal to 1

Assume \(\theta=1\). Define the active set \(F\) as the union of all common independent sets of size \(k-1\), and \(F_l=F\cap E_l\). This definition matters for three or more factors: labels not in any \((k-1)\)-set are invisible to this particular comparison. They cannot appear in a \(k\)-set either.

**Theorem 3.** Equality holds if and only if all of the following conditions hold on the active set:

* Each owner factor has \(\operatorname{rank}G_l[F_l]=R_l\); for \(R_l=0\) its active part is empty.
* Labels in different parts \(F_l,F_t\), \(l\ne t\), are pairwise orthogonal in every factor.
* In a part \(F_l\) with \(\alpha_l>1\), its owner directions \(u_{l,i}\) split into \(R_l\) mutually orthogonal parallel classes. For labels in distinct classes, their directions are orthogonal in every other factor. Associate one positive number to each class, its sum of \(b_i\).
* In a part \(F_l\) with \(\alpha_l=1\), any two labels whose owner directions are not parallel have orthogonal directions in every other factor. Associate to this part the \(R_l\) positive eigenvalues of \(M_l=\sum_{i\in F_l} b_i u_{l,i}u_{l,i}^*\).
* All the \(H\) associated positive numbers (class sums or positive eigenvalues) are equal across every part.

These conditions force \(H=h\). For two factors, they characterize the complete common-rank equality family for both powers at least 1, including either or both powers equal to 1, extending the strict-power result in the preceding note. In that case the active set includes every common nonloop under equality, and equality propagates to all root comparisons. For three or more factors the same active-set characterization is valid for any fixed rank-cover partition, but propagation to earlier ranks need not hold.

**Necessity.** Equality of the means in the ordered-Gibbs proof requires equality of the downward-shadow Gibbs variational comparison and equality of all the consecutive entropy/angle differences. Let \(q\) denote the first-label marginal of the ordered \(k\)-set Gibbs law. The downward shadow equals the \((k-1)\)-Gibbs law, so its support of labels is exactly \(F\); uniform deletion of the ordered \(k\)-set preserves the one-label marginal. Hence \(q_i>0\) exactly on \(F\).

At the empty prefix, put \(c_{l,ij}=1-|\langle u_{l,i},u_{l,j}\rangle|^2\), \(p_l=\sum_{i\in F_l}q_i\). The pair normalizer is bounded by the cross-part bound 1 and the within-part bound \(c_{l,ij}\):
\[
\sum_{ij}q_iq_j\prod_t c_{t,ij}^{\alpha_t}
\le1-\sum_l p_l^2/R_l\le1-1/H,
\]
with zero-rank summands omitted. Equality of the root comparison forces equality throughout. The final Cauchy-Schwarz equality gives \(p_l=R_l/H\). For \(R_l>0\) the trace bound on the owner frame is an equality, so the active directions span rank exactly \(R_l\); otherwise the strictly stronger bound with their smaller rank would contradict equality. All cross-part pairs have product angular kernel 1, hence are orthogonal in every factor. Every within-part pair with \(c_{l,ij}>0\) must satisfy
\(\prod_t c_{t,ij}^{\alpha_t}=c_{l,ij}^{\alpha_l}=c_{l,ij}\).
If \(\alpha_l>1\), this forces \(c_{l,ij}=1\), so owner directions are parallel or orthogonal, with \(R_l\) classes; any pair from different classes has every other \(c_{t,ij}=1\). If \(\alpha_l=1\), only the requirement in the other factors remains. This proves the structural conditions preceding the balance condition.

For either type of part, compute mixed coefficients on its subsets. For a strict-power owner, any subset choosing at most one label per class is orthogonal in every factor and contributes \(\prod b_i\), and all other subsets contribute zero. Therefore its coefficients are the elementary symmetric functions of its class sums. For an exponent-1 owner, every owner-independent set has all pairs nonparallel, hence the other factors are orthogonal on that set. Its coefficient contribution is \(\prod b_i\) times the owner unit Gram determinant; if owner-dependent it is zero. By Cauchy-Binet, the part's generating polynomial equals \(\det(I+tM_l)\), using the positive spectrum and ignoring zero eigenvalues. The product over parts gives all the mixed coefficients of the active set, because the parts are mutually orthogonal in every factor. Thus on \(F\) the coefficients are elementary symmetric functions of the combined list \(\Lambda\) of \(H\) positive associated numbers. A common independent set of size \(H\) exists on \(F\): choose one per strict class or an owner basis per boundary part. Hence \(H=h\).

The active set has the same \(W_{k-1},W_k\) as the full ground set. Equality now reduces to scalar positive Maclaurin for \(H\) numbers at consecutive sizes, which forces every member of \(\Lambda\) equal. Conversely these conditions give those two coefficients exactly equal to \(\binom Hj c^j\), with \(c>0\) the common associated number, proving equality.

For two factors every common nonloop belongs to a common independent set of size at least \(h-1\): add it to a maximum common independent set and remove at most one original element per factor. Consequently, for \(k\le h\) every common nonloop is in \(F\); loops are the only inactive labels. The preceding elementary symmetric representation then holds for all levels, giving propagation. With \(s\ge3\), the same add-and-remove argument gives only size at least \(h-s+1\). For a specific failure of propagation take the three-factor four-label example from the first companion: three mutually common-independent leaves and one center incompatible with every leaf in one factor. Each leaf and the center can be assigned to rank-cover parts of total rank 3 (put the center in the part of its parallel leaf, assign the other two leaves to the other factors). Balance the three leaf weights. Then \(W_2=3c^2,W_3=c^3\), so the \(k=3\) root comparison is equality under rank-cover normalization, regardless of the positive center weight; the \(k=2\) comparison is strict. This explains why the active-set condition cannot simply be omitted for general intersections.

### 4.2 Fractional minimum power

Assume \(0<\theta<1\).

**Theorem 4.** For a fixed rank-cover partition, positive equality holds only in the following cases, and these cases are sufficient.

* \(H=m\): both \(h=m\) and all labels are pairwise orthogonal in every factor, with all product singleton weights \(b_i\) equal.
* \(H<m\): the partition has exactly one nonempty part \(E_l=E\); \(\alpha_l=\theta\), \(\operatorname{rank}G_l=h=H\), every other factor is a nonzero orthogonal family on all \(m\) labels, and the owner factor after absorbing all other singleton weights is an equality family of the single-factor rank-interpolated Maclaurin theorem at this \(k\).

The absorption is explicit: replace \(v_{l,i}\) by
\[
\widetilde v_{l,i}=\left(\prod_{t\ne l}\|v_{t,i}\|^{2\alpha_t}\right)^{1/(2\theta)}v_{l,i}.
\]
Its determinant-power coefficients at power \(\theta\) are exactly \(W_j\). Hence the equality family is fully known by the single-factor result: equal powered singleton weights, and for \(k=2\) an equal-length equiangular tight frame in owner directions; for \(k=3\) orthogonal basis or regular simplex in the real case, and additionally the complex skew-conference frame family in the complex case; for \(k\ge4\) only basis or simplex. With \(H<m\) the orthogonal basis possibility is excluded, since \(m>H\). Use [rank-sensitive Maclaurin](rank-sensitive-maclaurin-agent10.md) and [complex equality](complex-maclaurin-rigidity-director.md) for precise classifications.

**Proof.** At the empty prefix equality of the rank-cover root comparison requires equality in Hölder with the distinct-label indicator and in the two scalar bounds on its factors. Since both Hölder weights are strictly positive, \(q_i=1/m\) for every label (equality in the cardinality bound), and \(K_{ij}=\prod_t c_{t,ij}\) is the same positive constant on every distinct pair. Its value from equality in the rank bound is \((1-1/H)/(1-1/m)\). No common loop can therefore occur. If \(H=m\), all these \(K_{ij}\) equal 1, hence every pair orthogonal in every factor; scalar Maclaurin forces equal \(b_i\). If \(H<m\), the constant is strictly less than 1, whereas every cross-part pair of positive \(q\)-mass must have \(K_{ij}=1\) by equality in the cross-part estimate. Thus there can be only one nonempty part, say \(E_l=E\). Within it equality of \(K_{ij}\le c_{l,ij}\) forces all other \(c_{t,ij}=1\), since \(K_{ij}>0\). Since \(0<c_{l,ij}<1\) and equality also holds in \(\prod_t c_{t,ij}^{\alpha_t}\le K_{ij}^{\theta}\), necessarily \(\alpha_l=\theta\). All other factors are therefore orthogonal, so the common rank equals the owner's rank \(H\). Absorbing the other singleton weights reduces equality exactly to the single-factor theorem. The converse follows by reversing the coefficient identity. This proves the two cases without any assumption that \(H\) was a minimizing cover.

For two factors the common-rank normalization uses a minimizing partition by Edmonds's formula, so the description applies to that partition and implies that, in the nontrivial fractional equality case, **one factor alone realizes the common rank and the other is orthogonal**. It is not enough for the two factors merely to be individually tight.

## 5. Mixed stable endpoint: quantitative rank-cover defect identity

Consider any number of factors with \(\alpha_l\ge1\) and a partition of rank cover \(H\ge2\); normalize positive product singleton weights by \(w_i=b_i/\sum_j b_j\) (common loops have zero weight). For each part let \(p_l=\sum_{i\in E_l}w_i\), and \(M_l=\sum_{i\in E_l}w_i u_{l,i}u_{l,i}^*\) on its owner's \(R_l\)-dimensional span, omitting zero-rank parts (which have \(p_l=0\)). Let \(K_{ij}^{\alpha}=\prod_t c_{t,ij}^{\alpha_t}\). The exact first-rank deficit is
\[
\begin{aligned}
\varepsilon_H&=(1-1/H)-2W_2/W_1^2\\
&=\sum_{l:R_l>0}\left\|M_l-\frac{p_l}{R_l}I_{R_l}\right\|_F^2
+\sum_{l:R_l>0}\frac{(p_l-R_l/H)^2}{R_l}\\
&\quad+\sum_l\sum_{i,j\in E_l}w_iw_j(c_{l,ij}-K_{ij}^{\alpha})
+\sum_{l\ne t}\sum_{i\in E_l,j\in E_t}w_iw_j(1-K_{ij}^{\alpha}).
\end{aligned}
\]
Terms with zero weights are omitted to avoid normalizing zero vectors. This identity follows by adding and subtracting the within-part angular expectation \(p_l^2-\operatorname{tr}M_l^2\) and cross-part bound \(p_lp_t\); use \(\sum p_l=1,\sum R_l=H\) to expand the squared mass mismatch. Every summand is nonnegative. For strict owner powers, the within-part difference also dominates \(\min(\alpha_l-1,1)c_{l,ij}(1-c_{l,ij})\), by the same elementary power inequality in the first stability proof.

At two factors with both powers 1 and a minimizing rank partition, \(H=h\), the generating polynomial is real-rooted by Theorem 1. Normalize \(W_1=1\) by common rescaling of the powered singleton weights, and let \(A_j=W_j/\binom hj\). Lemma 2 implies that the entire displayed sum is bounded by \(C_h^{\rm sc}\delta_k\) for every isolated interior rank \(1\le k<h\), where \(\delta_k=1-A_{k-1}A_{k+1}/A_k^2\). Thus each of the frame-tightness, rank-proportional mass balance, within-part compatibility, and cross-part orthogonality defects is linearly controlled by a single Newton comparison. This is a quantitative defect certificate; no claim is made here of a full metric projection onto the mixed exact equality family. For \(\theta<1\) or powers not both 1, universal real-rootedness fails; deriving a corresponding isolated mixed Newton bound from the fractional common-rank normalization remains open.

## 6. Status and remaining directions

The new results are the exact universal real-rootedness frontier (including a four-label family for every \(1<\alpha<2\)), explicit scalar isolated-deficit transfer, single-factor all-interior Newton stability at \(p=4\) and tight-frame stability at \(p=2\), complete rank-cover equality including powers equal to 1 and fractional powers, and the mixed endpoint quantitative defect identity. Positive stability-preservation operations and classical Newton/Rolle facts are prior. The rank-cover theorem and first-rank metric estimate were proved in the earlier companions. All new companion results need independent mathematical review and scoped external priority assessment. Fractional common-rank Newton (as opposed to the proved common-rank Maclaurin) and isolated interior Newton stability for \(1<\alpha<2\) remain open.
