# Exact noncentral Gaussian-square critical point on precision forests

**Status:** analytical candidate theorem, independent review and external priority assessment pending. This settles a restricted but arbitrary-dimensional class of the question of Marcus–Rosen and Kogan; it does not claim their unrestricted question is settled.

## 1. Statement

Let \(J\) be a real symmetric positive definite matrix whose nonzero off-diagonal graph is a forest. By conjugating with a diagonal sign matrix we may assume \(J=D-B\), where \(D=\operatorname{diag}(d_i)\), \(B_{ii}=0\), and \(B_{ij}=c_{ij}>0\) on the edges. Transform the mean/source by the same sign matrix. For \(\beta>0\), \(h\in\mathbb R^n\), and \(s_i\ge0\), consider the normalized determinant-resolvent expression
\[
 L(s)=\left(\frac{\det J}{\det(J+D_s)}\right)^\beta
 \exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\}.
\]
It is the Laplace transform of an infinitely divisible law on the nonnegative orthant if and only if both conditions hold:
1. No two nonadjacent vertices in a common connected component have \(h_i h_j<0\).
2. On every edge with \(h_i h_j<0\),
\[
 2|h_i h_j|\le \beta c_{ij}.
\]
All inequalities are inclusive, and disconnected components can be tested independently.

In particular, for \(G\sim N(0,J^{-1})\) and a fixed real direction \(v\), consider the vector \(((G_i+\alpha v_i)^2/2)_i\). Take \(\beta=1/2\), \(h=\alpha Jv/\sqrt2\) after the gauge. Write \(p=Jv\). The exact critical value is
\[
 \alpha_0=\begin{cases}
 0 & \exists\text{ nonadjacent }i,j\text{ in one component with }p_i p_j<0,\\
 \infty & \text{there is no opposite-sign pair within a component},\\
 \displaystyle\min_{\substack{ij\text{ edge}\\p_i p_j<0}}
 \sqrt{c_{ij}/(2|p_i p_j|)} & \text{otherwise}.
 \end{cases}
\]
Infinite divisibility holds exactly for \(|\alpha|\le\alpha_0\). This includes every nonsingular bivariate real Gaussian, with arbitrary mean direction. Scaling the squares by 2 does not change infinite divisibility.

Source context: M. B. Marcus and J. Rosen, *Infinite divisibility of Gaussian squares with non-zero means*, Electron. J. Probab. 14 (2009), 1417–1455, [DOI](https://doi.org/10.1214/EJP.v14-669), [arXiv:0806.3188](https://arxiv.org/abs/0806.3188), prove a critical-point existence theorem in dimension two. H. Kogan, *On Critical Points for Gaussian Vectors with Infinitely Divisible Squares*, [arXiv:1303.5450](https://arxiv.org/abs/1303.5450), introduction and Theorem 1.4, gives a necessary upper bound for common shifts in terms of row sums of the inverse covariance and asks about positive finite critical points in higher dimensions. For a common shift, \(p=J\mathbf 1\) (before sign changes); our edge formula attains the stated bound in the forest case after the appropriate gauge. The nonadjacent obstruction also follows from the path proof below. We have not found a published exact forest criterion in the scoped searches, but independent literature review remains required.

## 2. Signed Lévy measure via walks

Put \(A=D^{-1/2}BD^{-1/2}\). Positivity of \(I-A\) and entrywise nonnegativity of \(A\) imply \(\rho(A)<1\): for real \(u\), \(|u^TAu|\le |u|^TA|u|\le\lambda_{\max}(A)\|u\|^2\). For \(s\ge0\), expand
\[
 -\log\det(J+D_s)=-\sum_i\log(d_i+s_i)+
 \sum_{k\ge2}\frac1k\operatorname{tr}(((D+D_s)^{-1}B)^k)
\]
and
\[
 (J+D_s)^{-1}=\sum_{k\ge0}((D+D_s)^{-1}B)^k(D+D_s)^{-1}.
\]
Subtract the values at \(s=0\). Each walk monomial with vertex occupation counts \(n_i\ge1\) on its support corresponds to the product density
\[
 \prod_{i\text{ visited}}\frac{x_i^{n_i-1}e^{-d_i x_i}}{(n_i-1)!}
\]
on the corresponding open coordinate face (other coordinates zero). For the central determinant logarithm the non-singleton terms have finite total mass, bounded by \(\sum_{k\ge2}\operatorname{tr}(A^k)/k\), and the singleton logarithm gives the usual gamma Lévy density \(\beta e^{-d_i x_i}/x_i\). For the noncentral part absolute summability follows from the same expansion with \(h_i h_j\) replaced by \(|h_i h_j|\): its total mass is \(|h|^TJ^{-1}|h|<\infty\). Consequently
\[
 \log L(s)=\int(e^{-s\cdot x}-1)\,\nu(dx)
\]
for a signed measure with finite negative part and with positive part satisfying the subordinator Lévy integrability condition. It is an ID Laplace transform precisely when \(\nu\) is nonnegative. For sufficiency use the positive Lévy–Khintchine representation. For necessity, if an ID law with this transform exists, convolve it with the compound Poisson law for the negative part of \(\nu\); the Laplace transform equals that of the positive-part subordinator. Uniqueness of both Laplace transforms and Lévy triplets then gives \(\nu\ge0\). No assumption that the signed expression was a probability law is needed for sufficiency.

## 3. Exact factorization on every connected face

Use modified Bessel functions with the argument convention
\[
 I_k(2z)=\sum_{m\ge0}\frac{z^{2m+k}}{m!(m+k)!}.
\]
For a connected support \(S\) in the forest, write \(z_e=c_{ij}\sqrt{x_i x_j}\) on \(e=ij\). The central mixed Lévy density for unit determinant exponent is
\[
 \ell_S(x)=e^{-\sum_{i\in S}d_i x_i}
 \prod_{i\in S}x_i^{-1}\prod_{e\in E(S)}z_e I_1(2z_e).
\]
The inverse-resolvent density for entry \(ij\), restricted to walks visiting exactly \(S\), is zero unless \(i,j\in S\); otherwise it is
\[
 R_{ij,S}(x)=\ell_S(x)\sqrt{x_i x_j}
 \prod_{e\in P(i,j)}\frac{I_0(2z_e)}{I_1(2z_e)},
\]
where \(P(i,j)\) is the unique edge path; \(P(i,i)\) is empty. The singleton formula is valid: \(\ell_{\{i\}}=e^{-d_i x_i}/x_i\), \(R_{ii,\{i\}}=e^{-d_i x_i}\). A disconnected support cannot be visited by a walk. Thus the exact signed density on a connected face is
\[
 \nu_S=\ell_S\left[\beta+\sum_{i,j\in S}h_i h_j\sqrt{x_i x_j}
 \prod_{e\in P(i,j)}I_0(2z_e)/I_1(2z_e)\right]. \tag{1}
\]

Here is a direct combinatorial proof, including multiplicities. For a closed walk using exactly \(S\), each edge \(e\) is traversed \(m_e\ge1\) times in each direction. Let \(n_i=\sum_{e\ni i}m_e\), \(k=\sum_i n_i\). Distinguish all directed arc copies. In an Euler tour starting at vertex \(r\), the last outgoing arc at each non-root vertex forms a directed tree towards \(r\): following a last exit to a non-root vertex strictly increases its last departure time, so no cycle occurs. Conversely choose these last exits, then order all other departures arbitrarily at each vertex, including all departures at \(r\). Reading the next departure at each visit consumes every arc: balance forces any premature halt to occur at \(r\), and an unused departure at any non-root vertex entails its last exit remains unused; following the last-exit tree forces an unused departure at \(r\), contradiction. On a tree the number of choices of last exits is \(\prod_e m_e\). Hence the number of labelled tours from \(r\) is \((\prod_e m_e)n_r\prod_i(n_i-1)!\). Divide by \(\prod_e(m_e!)^2\) to forget arc labels, sum over roots, and divide by \(k\) as required by the logarithm. The inverse Laplace factors cancel \(\prod_i(n_i-1)!\); the remaining edge sums are \(\sum_{m\ge1}m z^{2m}/(m!)^2=z I_1(2z)\).

For an open walk from \(i\) to \(j\), the edges of \(P(i,j)\) are traversed \(m_e+1\) times forward (towards \(j\)) and \(m_e\) backward, \(m_e\ge0\); off-path edges have \(m_e\ge1\) in each direction. Occupation counts are \(n_v=\sum_{e\ni v}m_e+\mathbf1_{v\in P_{\rm vertices}(i,j)}\). The same last-exit construction works with root \(j\): departures at \(j\) are ordered freely, while every other vertex's last exit points towards \(j\). There are \(\prod_{e\in P}(m_e+1)\prod_{e\notin P}m_e\) choices. The ordered departures contribute \(\prod_v(n_v-1)!\). Dividing by arc label factorials gives the off-path factors \(m_e/(m_e!)^2\), and on-path factors \(1/(m_e!)^2\). The inverse Laplace density cancels all vertex factorials. Relative to the closed expression an on-path edge sum \(I_0(2z)\) replaces \(z I_1(2z)\), with an extra \(c_e\) per path edge and \(x_v\) per path vertex. These extra factors cancel the \(z_e\) denominators except for \(\sqrt{x_i x_j}\). When \(i=j\), the path consists of the root vertex alone and the same count proves the factor \(x_i\). This establishes (1), with sums justified by nonnegative absolute majorants in §2.

## 4. Necessity

For an opposite-sign edge \(ij\), take \(S=\{i,j\}\), \(x_i=x_j=t\downarrow0\). Since \(I_0(2z)=1+O(z^2)\), \(I_1(2z)=z+O(z^3)\), the bracket in (1) tends to \(\beta+2h_i h_j/c_{ij}\). If this is negative, continuity gives a negative density on an open subset of the face.

For an opposite-sign nonadjacent pair in a component, take \(S\) to be the vertex set of their unique path of length \(l\ge2\), and all \(x_v=t\downarrow0\). The two ordered endpoint terms in the bracket have leading term
\[
 \frac{2h_i h_j}{\prod_{e\in P}c_e}t^{1-l}.
\]
Every other pair has strictly shorter distance, hence lower divergence order. The bracket is negative for small \(t\), and continuity again implies failure. In fact this argument holds for a general inverse M-matrix, not just a forest: a shortest path between the opposite-sign pair is an induced path, and the density on that face is exactly the same because only walks visiting the face contribute.

## 5. Sufficiency

If all nonzero sources in \(S\) have a common sign, each term of (1) is nonnegative. Otherwise by condition 1 every positive-source vertex is adjacent to every negative-source vertex, and a forest contains no \(K_{2,2}\); one of the two sign classes therefore consists of a single vertex, the center of a star whose other nonzero sources are neighbors. All other vertices carry zero source. Write
\[
 a=|h_{\rm center}|\sqrt{x_{\rm center}},\quad
 b_j=|h_j|\sqrt{x_j},\quad K_j=|h_{\rm center}h_j|/c_j,\quad
 K=\max_jK_j.
\]
Put \(z_j=a b_j/K_j\), \(v_j=b_j I_0(2z_j)/I_1(2z_j)\), \(V=\sum_j v_j\). The same-sign pairs of leaves have path via the center. The source quadratic in (1) is exactly
\[
 Q=a^2+\sum_j b_j^2-2aV+2\sum_{j<k}v_jv_k
 =(a-V)^2-\sum_j(v_j^2-b_j^2).
\]
For \(z>0\) one has \(1/z<I_0(2z)/I_1(2z)<1+1/z\). Indeed the series give \(I_0-I_1/z=I_2>0\); the integral formula
\(I_k(2z)=\pi^{-1}\int_0^\pi e^{2z\cos\theta}\cos(k\theta)d\theta\)
follows by expanding \(e^{z(e^{i\theta}+e^{-i\theta})}\). Integration by parts gives
\[
 I_1-I_2=(2z/\pi)\int_0^\pi e^{2z\cos\theta}\sin^2\theta(1-\cos\theta)\,d\theta>0.
\]
Consequently \(K_j/a\le v_j\le b_j+K_j/a\). In particular
\(v_j^2-b_j^2\le2K_jv_j/a-K_j^2/a^2\).
Summing and using \(K_j\le K\) yields
\[
 Q\ge (a-V)^2-2KV/a+\sum_jK_j^2/a^2
 =(V-a-K/a)^2-2K+(\sum_jK_j^2-K^2)/a^2\ge-2K.
\]
By condition 2 the bracket in (1) is therefore nonnegative. All supports satisfy the requirement, completing the proof.

## 6. Consequences and limits

- The bound is sharp, achieved as an infimum on the mixed two-coordinate face near the origin. It gives a positive finite critical point precisely when opposite-sign sources exist within a component but all are adjacent. In a tree this is a star of nonzero sources; zero-source vertices elsewhere are unrestricted.
- A connected precision path of arbitrary length can have a positive finite critical point, e.g. select a source supported on two adjacent vertices with opposite signs, and set the mean direction to \(J^{-1}p\). For common shifts one can also arrange this by selecting diagonal entries so the row sums have opposite signs only across a single edge.
- For a bivariate complex Hermitian precision with off-diagonal gauge \(c>0\) in \(B\), the same walk argument (using \(h^*\) instead of \(h^T\)) gives the exact criterion \(\beta c+2\operatorname{Re}(\overline h_1h_2)\ge0\). Sufficiency follows from \(|h_1|^2x_1+|h_2|^2x_2\ge2|\operatorname{Re}(\overline h_1h_2)|\sqrt{x_1x_2}\) and the upper Bessel bound above when the cross term is negative. The zero-edge case is independent. This concerns the normalized determinant-resolvent transform, without assuming a complex noncentral Gaussian representation for arbitrary \(\beta\).
- The exact factorization uses acyclicity. The induced-path and two-coordinate necessities apply to all inverse M-matrices, but the sufficiency claim for graphs with cycles is not made here.

Reproducibility: the accompanying standard-library script enumerates walks directly and compares them to the closed/open combinatorial coefficients on 25 seeded trees through degree 12 (2,755 exact closed and 34,520 exact open coefficients). This is a check of the counting formulas, not the proof of all-degree sufficiency.
