# General spectral tightness bounds and sharp projective two-index bounds

**Agent 7, 2026-12-07. Candidate answer to the literal bound request in Fornace Problem 4.7; not a claim of optimal constants. Independent mathematical, source-scope and novelty review pending.**

## 1. Source and result

Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v1, §4.2, Problem 4.7 (Mark Fornace), equations (15)–(17), https://arxiv.org/html/2602.05394v1. The source asks for tightness bounds between the worst-orientation optimal column-subset trace residual and the orientation-independent volume-sampling mean. The indexed arXiv abstract says v2 (2 April 2026) has no content changes; a later v3 mentioned by the independent OpenTorus notes was not retrievable as HTML in this session. The source wording in v1 is a bound request, not an optimal-constant or exact-value request. The bound below applies to every positive spectrum, every nontrivial subset size, and the real orthogonal orbit in that statement. If a stricter interpretation asks for the optimal universal ratio or exact x, that stronger problem is still open. Bounded searches on 2026-12-07 for the exact question, its numerical investigations, and volume-sampling tightness did not identify this answer; the classical volume-sampling error bound, elementary symmetric inequalities, Schur-Horn, and equiangular frame theory are not new. Do not increment the verified count without independent reviews and favorable scoped priority.

Write the positive eigenvalues in descending order \(\lambda_1\ge\cdots\ge\lambda_n>0\). For any real SPD matrix \(K\) of this spectrum and \(I\subset[n]\) let
\[
E_K(I)=\operatorname{tr}\bigl(K-K_{:,I}K_{II}^{-1}K_{I,:}\bigr).
\]
For \(1\le k<n\), set \(x_k(\lambda)=\max_{K:\,\operatorname{spec}K=\lambda}\min_{|I|=k}E_K(I)\) and \(y_k(\lambda)=(k+1)e_{k+1}(\lambda)/e_k(\lambda)\). Maxima are attained by compactness of the orthogonal orbit; all principal inverses exist and depend continuously on \(K\).

**Theorem A (all spectra).** With \(m=n-k\),
\[
\boxed{\max\left\{\frac{2}{k+1},\frac1m\right\}y_k(\lambda)\ \le\ x_k(\lambda)\ \le\ y_k(\lambda).}\tag{1}
\]
In particular \(x_1=y_1\) and \(x_{n-1}=y_{n-1}\) for all spectra. The first lower bound improves the factor \(1/(k+1)\) obtained by combining the classical volume-sampling guarantee with the spectral tail lower bound. The complementary factor is useful for \(k\) close to \(n\). Neither lower bound is asserted to be optimal. More informative spectrum-dependent lower bounds appear below.

**Theorem B (two-level, any rank).** Let \(P\) be a rank-\(r\) orthogonal projection on \(\mathbb F^n\), \(\mathbb F=\mathbb R\) or \(\mathbb C\), \(r\ge2\), and \(t>0\). Put \(u=r/n\), \(d=r(r+1)/2-1\) over the reals and \(d=r^2-1\) over the complexes, \(D=d+1\), and
\[
c=(r-1)/r,\qquad \kappa=c(1+1/d)
=\begin{cases}(r+1)/(r+2)&\mathbb F=\mathbb R,\\r/(r+1)&\mathbb F=\mathbb C.\end{cases}
\]
Then
\[
\boxed{\min_{|I|=2}\operatorname{tr}(tI_2+P_{II})^{-1}
\le G_{n,r}(t):=\frac{2t+2u}{t^2+2tu+\kappa u^2}.}\tag{2}
\]
Equality is possible exactly when \(D\mid n\) and there exists a maximal equiangular tight frame of \(D\) lines in \(\mathbb F^r\). All attaining projections have equal nonzero row norms and equal repetitions of those \(D\) lines (arbitrary phases/signs, permutations and common unitary/orthogonal transformations). If equality is impossible, compactness makes the maximum strictly smaller. This also holds at \(t=0\) when singular pairs are assigned error \(+\infty\), with the inequality and equality characterization interpreted on each projection. The \(t=0\) assertion is pointwise; no compactness argument for strictness of the supremum at that endpoint is required here.

## 2. Preliminary facts for Theorem A

For any positive spectrum and \(k\)-set \(I\), the rank-\(k\) Nyström approximation is \(K^{1/2}\Pi_I K^{1/2}\), where \(\Pi_I\) is the orthogonal projection onto the span of the selected columns of \(K^{1/2}\). Consequently \(\operatorname{tr}(\Pi_I K)\le\sum_{j=1}^k\lambda_j\): in an eigenbasis of \(K\) the diagonal of \(\Pi_I\) consists of numbers in \([0,1]\) summing to \(k\). Thus
\[
E_K(I)\ge \sum_{j>k}\lambda_j.\tag{3}
\]
By a Schur complement, \(\det K_{II}\,E_K(I)=\sum_{j\notin I}\det K_{I+j,I+j}\). Summing over \(k\)-sets gives the volume-sampling mean \(y_k\), hence \(x_k\le y_k\).

For every real symmetric trace-zero matrix \(B\) there is an orthogonal conjugate with zero diagonal: choose a unit vector of zero quadratic form (the extreme eigenvalues straddle zero), then compress to its orthogonal complement, which again has trace zero, and induct. Apply this to \(K^2-c_1K\) for \(c_1=\operatorname{tr}(K^2)/\operatorname{tr}K\), which has trace zero. In the resulting orientation \((K^2)_{ii}/K_{ii}=c_1\) for every \(i\). Hence all singleton errors equal \(\operatorname{tr}K-c_1=2e_2/e_1\), proving \(x_1=y_1\). This proof uses only classical diagonal balancing.

Let \(R_k=e_{k+1}/e_k\), with \(e_j=0\) outside the possible degree range and \(e_0=1\). Elementary symmetric polynomials are log-concave in degree, \(e_j^2\ge e_{j-1}e_{j+1}\) (Newton). For a self-contained unnormalized proof, a nonnegative log-concave sequence with no internal zeros retains this property on convolution with \((1,z)\), \(z\ge0\), because the new log-concavity difference at \(j\) is
\[
(a_j^2-a_{j-1}a_{j+1})
+z(a_{j-1}a_j-a_{j-2}a_{j+1})
+z^2(a_{j-1}^2-a_{j-2}a_j),
\]
and the middle term is nonnegative by decreasing successive ratios (or the zero-endpoint convention). Start with \((1)\) and multiply by the linear factors. If a variable \(s\) is separated from a list \(B\), then
\[
R_k(s,B)=\frac{e_{k+1}(B)+s e_k(B)}{e_k(B)+s e_{k-1}(B)}.
\]
Cross-multiplication using log-concavity shows that this is nondecreasing in \(s\) and, when \(|B|\ge k\), is at most \(R_{k-1}(B)=e_k(B)/e_{k-1}(B)\).

## 3. First all-spectrum lower bound

**Lemma.** For \(2\le k<n\),
\[
2R_k(\lambda)\le\lambda_1+\sum_{j=k+2}^n\lambda_j.\tag{4}
\]
Proof. Increase the first \(k+1\) variables to \(\lambda_1\), keeping the remaining variables fixed; coordinate monotonicity only increases \(R_k\). Scale by \(\lambda_1\), so the increased spectrum is \((1^{k+1},z)\), with \(s=\sum z_i\). Put \(b_j=e_j(z)\), \(E_j=e_j(1^{k+1},z)\). Then
\[
E_k=\sum_{j=0}^k {k+1\choose j+1}b_j,\qquad
E_{k+1}=\sum_{j=0}^{k+1}{k+1\choose j}b_j.
\]
Also \(s b_j\ge(j+1)b_{j+1}\) by multiplying out (all repeated-index terms are nonnegative). Thus \((1+s)E_k\) is at least the sum with coefficient \(k+1\) at \(b_0\), coefficient \({k+1\choose j+1}+j{k+1\choose j}\) at \(b_j\) for \(1\le j\le k\), and coefficient \(k+1\) at \(b_{k+1}\). Each coefficient is at least twice the corresponding coefficient of \(E_{k+1}\): at \(j=1\) this uses \({k+1\choose2}\ge k+1\), and at \(j\ge2\) it follows directly from \(j\ge2\). The endpoints use \(k+1\ge2\). Hence \((1+s)E_k\ge2E_{k+1}\), proving (4) after rescaling. This is a polynomial coefficient argument, not an optimization conjecture.

Now induct on \(k\). The singleton case was proved in §2. For \(k\ge2\), make \(K\) block diagonal with first block the scalar \(\lambda_1\) and second block an orientation of \((\lambda_2,\ldots,\lambda_n)\) attaining the inductive lower bound at size \(k-1\). A \(k\)-set containing the isolated scalar gives an error at least
\[
2R_{k-1}(\lambda_2,\ldots,\lambda_n)\ge 2R_k(\lambda).
\]
If it omits that scalar, the error is at least \(\lambda_1+\sum_{j=k+2}^n\lambda_j\) by the spectral tail bound (3) on the other block, and this is at least \(2R_k(\lambda)\) by (4). Both cases hold for every selected \(k\)-set in the constructed orientation. Thus \(x_k\ge2R_k=2y_k/(k+1)\).

This constructive proof can isolate the leading \(k-1\) eigenvalues and perform only one diagonal balancing of the final block. In particular for \(k\ge2\) one has the data-dependent bound
\[
x_k\ge\min\left\{
\frac{2e_2(\lambda_k,\ldots,\lambda_n)}{e_1(\lambda_k,\ldots,\lambda_n)},
\ \lambda_{k-1}+\sum_{j=k+2}^n\lambda_j
\right\}.\tag{5}
\]
Indeed if no isolated scalar is omitted the block uses one column. If \(\ell\ge1\) scalars are omitted the final block uses \(\ell+1\) columns, so the error is bounded below by the sum of omitted scalars and the remaining spectral tail of the block. Each additional omitted scalar outweighs the additional block eigenvalue selected, by ordering. This verifies (5), which is at least \(2R_k(\lambda)\) also by repeated deletion and (4) at size two.

## 4. Complementary all-spectrum lower bound

Let \(L=K^{-1}\) have descending eigenvalues \(\mu_j=1/\lambda_{n+1-j}\). For \(J=[n]\setminus I\), \(|J|=m\), the residual on \(J\) is \(L_{JJ}^{-1}\), so
\[
E_K(I)=\operatorname{tr}L_{JJ}^{-1},
\qquad y_k=(k+1)\frac{e_{m-1}(\mu)}{e_m(\mu)}.\tag{6}
\]
For any \(0\le h<m\), construct \(L\) block diagonal with scalars \(\mu_1,\ldots,\mu_h\) and remaining block of spectrum \((\mu_{h+1},\ldots,\mu_n)\) and constant diagonal \(b_h=\sum_{j>h}\mu_j/(n-h)\) by diagonal balancing. Each nonempty principal block of size \(s\) has trace inverse at least \(s/b_h\) by scalar AM-HM on its eigenvalues. All scalar eigenvalues \(\mu_i\) for \(i\le h\) are at least \(b_h\), so including all \(h\) scalars minimizes this lower estimate over \(m\)-sets. Therefore
\[
x_k\ge \max_{0\le h<m}\left[
\sum_{i=1}^h\frac1{\mu_i}+\frac{(m-h)(n-h)}{\sum_{j>h}\mu_j}
\right].\tag{7}
\]
For \(h=m-1\), dropping the first nonnegative term gives \((k+1)/\sum_{j=m}^n\mu_j\). Meanwhile
\[
m e_m(\mu)=\sum_{|I|=m-1}\mu_I\sum_{j\notin I}\mu_j
\ge e_{m-1}(\mu)\sum_{j=m}^n\mu_j,
\]
because the complement sum of every \((m-1)\)-set is at least the sum of the \(n-m+1\) smallest variables. Combine with (6) to obtain \(x_k\ge y_k/m\). When \(m=1\), (7) gives \(x_{n-1}\ge n/\sum\mu_j=y_{n-1}\), so equality follows, agreeing with the source. This finishes Theorem A for the entire requested real positive spectrum domain.

For additional explicit lower bounds one can take the maximum of (3), (5) (for \(k\ge2\)), and (7), along with (1). For well-conditioned spectra a further comparison follows from the trace inverse Kantorovich inequality: with \(0<\alpha\le\mu_j\le\beta\), any \(m\)-principal block has \((\operatorname{tr}L_{JJ})(\operatorname{tr}L_{JJ}^{-1})/m^2\le(\alpha+\beta)^2/(4\alpha\beta)\). This follows from \(\nu+\alpha\beta/\nu\le\alpha+\beta\) for every block eigenvalue \(\nu\), then AM-GM. On an orientation of \(L\) with constant diagonal \(\bar\mu\) the trace inverse lies between \(m/\bar\mu\) and that value times the Kantorovich factor. Averaging the upper bound in this orientation and taking the minimum lower bound gives \(x_k/y_k\ge4\alpha\beta/(\alpha+\beta)^2\). Also \(x_k=y_k\) for every two-level spectrum with one eigenvalue of multiplicity one, because the corresponding rank-one perturbation of a scalar matrix can use a flat unit eigenvector, giving identical errors on all \(k\)-sets.

## 5. Projective coupling for arbitrary rank

This is a new extension and simplification of the earlier planar proof in the same dossier. It also shows an explicit strict gap where equality in the volume mean is impossible.

Factor \(P=UU^*\) with \(U^*U=I_r\). Write nonzero rows of \(U\) as \(\sqrt{w_i}v_i^*\), with \(w_i>0\), \(\|v_i\|=1\). Let \(N\) count those rows, \(p_i=w_i/r\), \(h_i=1/w_i\), and \(H=\sum p_i h_i=N/r\le M=n/r\). Regard traceless symmetric/Hermitian matrices as a real inner-product space of dimension \(d\), with the Hilbert-Schmidt product. Set
\[
z_i=\sqrt{\frac{r}{r-1}}\left(v_i v_i^*-\frac1r I_r\right).
\]
Then \(z_i\) are unit vectors, \(\sum p_i z_i=0\), and
\[
s_{ij}=1-|v_i^*v_j|^2=c(1-z_i\cdot z_j).
\]
The following coupling is the key observation:
\[
C_{ij}=p_i p_j(1-z_i\cdot z_j).
\]
It is nonnegative with zero diagonal, total mass one, both marginals \(p\); more generally it vanishes precisely on pairs of equal directions. Put \(S=\sum p_i z_i z_i^T\). The coupling moments are exact:
\[
Q:=\mathbb E_C h_i h_j=H^2-\left\|\sum p_i h_i z_i\right\|^2\le H^2,
\quad
\sigma:=\mathbb E_C s_{ij}=c(1+\operatorname{tr}S^2)\ge c(1+1/d)=\kappa.
\]
The second identity follows by expanding \((1-z_i\cdot z_j)^2\) under independent \(p\)-draws and using centering. The inequality follows because \(S\) is positive semidefinite of trace one, with \(d\) eigenvalues. Equality iff \(S=I_d/d\).

For any distinct directions the pair inverse trace is
\[
g_{ij}=\frac{2t+w_i+w_j}{t^2+t(w_i+w_j)+w_iw_j s_{ij}}
=\frac{2t h_i h_j+h_i+h_j}{t^2h_i h_j+t(h_i+h_j)+s_{ij}}.
\]
The minimum over pairs is at most the ratio of the two coupling averages (positive denominators, including at \(t=0\) on the coupling support). Thus
\[
\min_{|I|=2} g_I\le \frac{2H+2tQ}{\sigma+2tH+t^2Q}
\le \frac{2H+2tH^2}{\kappa+2tH+t^2H^2}
\le \frac{2M+2tM^2}{\kappa+2tM+t^2M^2}=G_{n,r}(t).\tag{8}
\]
Indeed the middle ratio increases strictly in \(Q\) if \(t>0\), decreases in \(\sigma\), and after replacing \(Q=H^2,\sigma=\kappa\) increases strictly in \(H\). The derivative in \(Q\) has numerator \(2t(\sigma+tH)\); the last monotonicity follows by differentiating in \(H\), with positive numerator \(2(\kappa+2t\kappa H+t^2H^2)\). This proves (2). Formula (8) is also a stronger orientation-dependent bound.

### Equality for t>0

Equality in (8) forces \(N=n\), \(S=I_d/d\), and \(\sum_i z_i=0\) since \(p_i h_i=1/r\). Every distinct-direction pair must attain \(g_{ij}=G_{n,r}(t)\), by equality in the ratio of averages. Set \(a=1/G_{n,r}(t)-t\), \(b=2t/G_{n,r}(t)-t^2>0\) (substitute the displayed expression for \(G\)). Then all such pairs satisfy
\[
s_{ij}=a(h_i+h_j)+b h_i h_j>0.\tag{9}
\]
In particular \(a+b h_j>0\) for each row: if \(a\ge0\) this is immediate; otherwise \(a+b h_j\le0\) would make the right side of (9) negative for any other direction \(i\). Since at least two directions exist, rows of the same direction must have the same \(h_i\), by subtracting (9) for their pairs with a different direction.

Group equal directions into distinct unit vectors \(z_\ell\) with counts \(m_\ell\), common inverse weights \(h_\ell\), weighted probabilities \(p_\ell=m_\ell/(r h_\ell)\), and count probabilities \(q_\ell=m_\ell/n=p_\ell h_\ell/M\). Both \(p\) and \(q\) have centered \(z\)-mean. Let \(H_q=\sum q_\ell h_\ell=\sum p_\ell h_\ell^2/M\ge M\). In the group notation put \(D_{\ell j}=s_{\ell j}\) (zero diagonal), and \(d_\ell=2a h_\ell+b h_\ell^2\). Then
\[
D=a(h\mathbf1^T+\mathbf1 h^T)+b hh^T-\operatorname{diag}(d_\ell),\qquad Dp=Dq=c\mathbf1.
\]
Subtract to get
\[
d_\ell(q_\ell-p_\ell)=(a+b h_\ell)(H_q-M).\tag{10}
\]
Suppose \(H_q>M\). All right sides are strictly positive. If \(h_\ell<M\), then \(q_\ell-p_\ell<0\), so \(d_\ell<0\), requiring \(a<0\) and \(h_\ell<-2a/b\). Two such distinct groups would contradict (9), since for \(h_i,h_j<T=-2a/b\) their harmonic mean is \(<T\), giving
\(a(h_i+h_j)+b h_i h_j=b[h_i h_j-T(h_i+h_j)/2]<0\).
Thus exactly one group has \(h_\ell<M\) (one must exist by the weighted mean \(M\)); no group has \(h_\ell=M\) by (10), and all other groups have \(h_\ell>M\). The relations \(\sum(q-p)=0\), \(\sum(q-p)z_\ell=0\) would express the unique small-\(h\) unit vector as a convex combination of other distinct unit vectors with positive coefficients, impossible by strict convexity of the Euclidean unit ball. Hence \(H_q=M\) and all \(h_\ell=M\).

Now (9) gives \(s_{ij}=\kappa\) on distinct groups, so \(z_i\cdot z_j=-1/d\). Taking the dot product of each \(z_i\) with the zero mean gives \(p_i=1/(d+1)\) for every group. Thus exactly \(D=d+1\) directions exist with equal counts, and their projective rays form a maximal ETF. Conversely a maximal ETF of \(D\) rays repeated with equal multiplicity and row squared norm \(r/n\) gives \(s_{ij}=\kappa\) for distinct rays, so their pair inverse trace equals (2); same-ray pairs have smaller determinant and larger inverse trace. This proves equality and compact strictness for \(t>0\).

### Equality at t=0

The first and last equalities of (8) still force all rows nonzero, \(H=M\), \(S=I_d/d\), and all distinct-direction pairs obey \(s_{ij}=a(h_i+h_j)\) with \(a=\kappa/(2M)>0\). As above the \(h\)'s agree within groups. For distinct directions \(D=a(h\mathbf1^T+\mathbf1 h^T)-2a\,\operatorname{diag}(h)\) is negative definite on the subspace \(\mathbf1^\perp\). But also \(D=c(\mathbf1\mathbf1^T-ZZ^T)\), where the rows of \(Z\) are the distinct \(z_i^T\); hence these distinct points are affinely independent (a nonzero affine relation would contradict negative definiteness). There are at most \(d+1\). Isotropy and centering imply affine span dimension \(d\), so exactly \(d+1\) groups. The square matrix with columns \(\sqrt{p_i}(1,\sqrt d\,z_i)^T\) has orthonormal rows by centering and isotropy. Thus its columns are orthonormal, yielding \(p_i=1/(d+1)\), \(z_i\cdot z_j=-1/d\) for distinct \(i,j\). All distinct-direction pair sums \(h_i+h_j\) are constant, so all \(h_i=M\) because there are at least three groups. The same extremizers result.

### Explicit gap and application

For an all-nonzero-row frame put \(\delta=c\|S-I_d/d\|_F^2\), \(B=\|\sum_i z_i/r\|^2\). Then \(Q=M^2-B,\sigma=\kappa+\delta\). Subtracting the orientation-dependent upper bound in (8) from \(G\) gives exactly
\[
\frac{(2M+2tM^2)\delta+2t(\kappa+tM)B}
{(\kappa+2tM+t^2M^2)(\kappa+\delta+2tM+t^2(M^2-B))}.
\]
It measures a strict loss from weighted projective second-moment anisotropy or unweighted centroid imbalance. It is not a full stability distance to the ETF orbit.

The determinant-weighted mean of the pair inverse trace on \(tI+P\) is
\[
Y_{n,r}(t)=\frac{2t+2u}{t^2+2tu+r(r-1)/(n(n-1))},
\]
by summing pair traces in the numerator and pair determinants in the denominator; the latter use \(\sum_{i<j}\det P_{ij}={r\choose2}\). Thus \(G<Y\) whenever \(n>D\), since \(r(r-1)/(n(n-1))=\frac{r-1}{r}\frac{n}{n-1}u^2<\kappa u^2\). At \(n=D\) the two bounds coincide but attainment still requires an ETF; for \(n<D\) use the better volume mean bound.

For \(K=aI+bP\), \(a,b>0\), its quadratic identity \(K^2=(2a+b)K-a(a+b)I\) gives
\[
E_K(I)=(n-4)a+(r-2)b+\frac{a(a+b)}b\,g_I(a/b)\quad(|I|=2).
\]
Consequently (2) gives an explicit upper bound on \(x_2\), exact precisely at the above ETF/repetition dimensions; its counterpart with \(Y\) is \(y_2\). For \(K^{-1}=aI+bP\), (6) gives \(x_{n-2}\le G_{n,r}(a/b)/b\), with \(y_{n-2}=Y_{n,r}(a/b)/b\). In both cases the gap is strict when \(n>D\), for arbitrary finite positive contrast. For codimension two and fixed rank \(r\), if a maximal ETF exists, first let \(b/a\to\infty\) and then let multiples of \(D\) tend to infinity. The exact ratio tends to \((D-1)/D\), since \(G/Y\to[(r-1)/r]/\kappa\). For rank two, \(k=2\), this specializes to the earlier real \(7/9\) ratio (the affine trace residual adds the tail term).

For example real ranks \(r=2,3,7\) have explicit maximal ETFs of \(D=3,6,28\) lines. The rank-three frame consists of the six antipodal lines through the icosahedral directions \((0,1,\phi),(0,-1,\phi),(1,\phi,0),(-1,\phi,0),(\phi,0,1),(\phi,0,-1)\), \(\phi=(1+\sqrt5)/2\); the squared common normalized inner product is \(1/5\) and symmetry gives tightness. For rank seven take the 28 vectors \(e_i+e_j-\mathbf1/4\) in the sum-zero hyperplane of \(\mathbb R^8\); squared norm \(3/2\), distinct dot products \(\pm1/2\), and permutation symmetry gives tightness. In complex rank two the tetrahedral Bloch vectors give a four-line ETF. These are classical frames, not novel constructions of ETFs. Their use in the present trace-inverse formula is the new candidate contribution.

For arbitrary nonconstant two-level spectra, the earlier dossier proof showed \(x_2=y_2\) or \(x_{n-2}=y_{n-2}\) iff there exists an ETF of \(n\) vectors in the appropriate rank. That argument also works over \(\mathbb C\) replacing off-diagonal squares by squared moduli. It does not require the maximal ETF assumption; (2) concerns the stronger bound at or beyond the Gerzon dimension.

## 6. Higher-order volume-sampling statistics

For completeness the adjacent question about higher-order statistics has an exact orientation-independent family. For the residual \(R_I=K-K_{:,I}K_{II}^{-1}K_{I,:}\), write \(e_j(R_I)\) for the elementary symmetric polynomial of its eigenvalues, including its zero eigenvalues. For \(0\le j\le m\),
\[
\boxed{\mathbb E_{I\sim k\text{-DPP}(K)} e_j(R_I)
=\binom{k+j}{k}\frac{e_{k+j}(\lambda)}{e_k(\lambda)}.}\tag{11}
\]
Indeed \(\det K_{II}\det (R_I)_{TT}=\det K_{I\cup T,I\cup T}\) for each disjoint \(j\)-set \(T\), by the Schur complement. Sum over \(I,T\); each union is counted \(\binom{k+j}{k}\) times. In particular if \(p(z)=\prod_i(1+z\lambda_i)\), the expected residual determinant generating polynomial is exactly \(p^{(k)}(z)/(k!e_k(\lambda))\), real-rooted by Rolle. This is stronger than just the expected trace; it does not assert orientation-independent variance of the trace.

Let \(Y=y_k\) and \(Z=E_K(I)=\operatorname{tr}R_I\). Then
\[
\operatorname{Var} Z=\mathbb E\operatorname{tr} R_I^2
+2\binom{k+2}k\frac{e_{k+2}}{e_k}-Y^2,
\]
with \(e_{k+2}=0\) if outside the range. Every nonzero residual eigenvalue lies between \(\lambda_n\) and \(\lambda_1\), since the residual block is the inverse of a principal submatrix of \(K^{-1}\). Therefore
\[
0\le\operatorname{Var}Z\le
(\lambda_1+\lambda_n)Y-m\lambda_1\lambda_n
+2\binom{k+2}k\frac{e_{k+2}}{e_k}-Y^2.
\]
A second bound is \((U-Y)(Y-L)\), with \(L=\sum_{j=k+1}^n\lambda_j\), \(U=\sum_{j=1}^{m}\lambda_j\), by interlacing and \((Z-L)(U-Z)\ge0\). These identities and bounds do not give all scalar moments; priority of this ancillary observation remains unassessed.

## 7. Verification status

Theorem A is analytic and covers the literal all-spectrum, all-interior-k source request, with endpoint equality, explicit lower bounds, and a distinct improvement over the standard factor. Theorem B and (11) are additional rigorous author-level results. The associated Lean file VolumeBounds7.lean kernel-checks eleven rational algebra/order identities for the coefficient and coupling steps and the integer-count interval in the unequal-two-spike companion; it does not formalize the matrix or finite-sum arguments end to end. Only standard Lean axioms were reported. Independent reviewers should reconstruct the all-spectrum induction and the grouped equality argument, check exact source wording and novelty, and distinguish the literal bound request from the stronger exact extremal-value problem. No verified solution count change before that review.
