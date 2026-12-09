# Paving matroids with pairwise disjoint oversized hyperplanes

**Agent 10, 2 December 2026.** Analytic extension of the [one-hyperplane and block-compression theorem](block-compression-and-one-hyperplane-agent10.md). Both shape assertions below are proved for this entire class; independent review and scoped priority remain pending. The general Sinclair conjectures remain open here.

## Theorem

Let (r\ge3), and let (H_1,\ldots,H_p) be pairwise disjoint subsets of an (n)-element set, with (p\ge2), (m_i=|H_i|\ge r), and (b=n-\sum_i m_i\ge0). The rank-(r) matroid has as bases all (r)-subsets not contained in any (H_i). Equivalently, it is the rank-(r) truncation of the direct sum of (U_{r-1,m_i}) and (b) free elements. These are precisely the simple paving matroids whose oversized hyperplanes are pairwise disjoint and number at least two.

Use differential-degree indexing. Put (A_k=\binom nk), (E_k=\sum_i\binom{m_i}{k-1}), (d_j(m)=\binom mj-\binom m{j-1}), and (t=\lfloor r/2\rfloor). Out-of-range binomial coefficients are zero.

The entire radial Hilbert profile (h^\beta) is as follows:
- (h^\beta_0=h^\beta_r=1), (h^\beta_1=n+1).
- For (2\le k<r/2), (h^\beta_k=A_k+E_k), except that **one is subtracted** if (p=2,b=0,r=2t+1,k=t).
- If (r=2t), (h^\beta_t=A_t-\sum_i d_t(m_i)).
- For (k>r/2), (h^\beta_k=A_{r-k}).

The classical profile (h^0) equals (A_{\min(k,r-k)}) outside the even middle and the following possible odd-middle exception. If (p=2,b=0,r=2t+1), the two classical middle coefficients (h^0_t,h^0_{t+1}) lose exactly one if and only if (t) is even, (m_1=m_2=m), and
[
\binom{2m-t-1}{t}=\binom{m-1}{t}\binom{m-t-1}{t}.
]
Otherwise they have full classical rank. In the even middle the weighted coefficient is exact as stated regardless of classical singularities.

For all these matroids, (h^\beta) is log-concave and (h^\beta-h^0) is unimodal.

## 1. Differential space and uniform disjointness

The basis polynomial is (P=e_r(E)-\sum_i e_r(H_i)). The first radial direction modulo the ordinary atom derivatives is
[
Q=\sum_i c_i e_{r-1}(H_i),\qquad c_i>0.
]
Indeed, in the rescaled flat basis the first radial image is constant on hyperplanes, while the sum of atom images weights each hyperplane (F) by (n-|F|). Subtracting the latter from (n-r+1) times the constant vector leaves coefficient (|F|-r+1), positive exactly on the oversized hyperplanes (the common nonzero scalar and positive rescaling of each flat may be absorbed into the (c_i)). Below hyperplane rank every flat has size equal to its rank, so the radial operator is a layerwise scalar multiple of the sum of ordinary atom operators. Thus in degree (k\ge1) the weighted space is exactly
[
\mathcal D^k P+\mathcal D^{k-1}Q.
]
This is the same flat-to-polynomial identification and rescaling as in the one-hyperplane theorem. If (k\ge2), differentiating (Q) by a nonempty subset of (H_i) isolates precisely its (i)-th summand; disjointness is essential. For (d=r-k), the extra space is therefore the direct sum of the derivative spaces of (e_{r-1}(H_i)). In block harmonic index (j_i) it gives the pure (H_i) row coordinate exactly when (j_i\le\min(k-1,d)); other harmonic indices must vanish. This follows from full-rank uniform disjointness on (H_i), since ((k-1)+d=r-1\le m_i).

The classical catalecticant is the uniform disjointness matrix from (k)-subsets to (d)-subsets, with all entries having both source and target contained in the same (H_i) set to zero. The unmodified matrix has full column rank for (k\le d): in the usual harmonic subset decomposition on (n) labels its multiplier on sector (j\le k) is ((-1)^j\binom{n-d-j}{k-j}\ne0). It is invertible when (k=d).

Under the product group of the (p) blocks (and, if nonempty, the remaining (b)-element block), index a sector by its harmonic indices (j=(j_i)), with (J=\sum j_i). Define shifted sizes (s_i=m_i-2j_i) in the long blocks, and analogously (s_0=b-2j_0) for the remaining block. Write source and target shifted occupancies (u,v) of total sizes (\alpha=k-J), (\eta=d-J). A sector matrix entry, up to a common nonzero sign, is
[
C_{v,u}=\prod_i\binom{s_i-v_i}{u_i}.
]
The output is evaluation of a polynomial in (v) of total degree at most (\alpha), on the admissible shifted target occupancies. A **pure row** means one lying wholly in an original long hyperplane (H_i). It is available only if all harmonic indices except possibly (j_i) are zero; in shifted coordinates it is the vertex (v=\eta e_i). Only pure-row/pure-column entries of the same block are modified. Rows outside the pure rows will be called mixed. Notice (s_i\ge\eta) for every long block when (k\le d), since (m_i\ge r=k+d) and (k+J\ge2j_i). Thus every composition of (\eta) into the long blocks is admissible when the remaining-block index and shifted occupancy are zero.

## 2. Interpolation lemma for mixed rows

Suppose (k<d), so (\alpha<\eta). If a polynomial output of the unmodified matrix vanishes on all mixed rows, it vanishes everywhere except possibly pure rows. We establish that it must vanish everywhere, with just one explicitly described sector exception.

On the unrestricted integer simplex (v_1+\cdots+v_p=\eta), evaluation of degree-at-most-(\eta) polynomials is injective modulo the defining affine equation. Indeed substitute (v_p=\eta-\sum_{i<p}v_i), and use the multivariate binomial basis (\prod_{i<p}\binom{v_i}{a_i}), (\sum a_i\le\eta): evaluation at all nonnegative integer vectors of sum at most (\eta), in order of total size, is triangular with unit diagonal. Consequently a function supported on some of the simplex vertices has its unique degree-at-most-(\eta) representative
[
f(v)=\sum_i c_i\binom{v_i}{\eta}.
]
For degree strictly less than (\eta), the top homogeneous term must vanish on the linear hyperplane (\sum_i v_i=0), i.e. (\sum_i c_i v_i^\eta=0). If only one pure vertex is available, this forces its coefficient zero (also for (\eta=1)). If at least three long blocks are present and (\eta\ge2), use vectors with just two nonzero coordinates (1,-1). For even (\eta), these force all coefficients zero. For odd (\eta\ge3), all coefficients must be equal, and the vector with entries (1,1,-2) forces the common value zero. If (\eta=1) and all pure vertices were available, we would have (J=0,d=1,k<1), impossible here. If no pure vertex is available, there is nothing to prove.

The only remaining possible case is (p=2,j=0). On the edge (v_1+v_2=d) the polynomial in (v_1) vanishes at (1,\ldots,d-1). Hence it vanishes identically unless (k=d-1). If (k=d-1) and (b>0), use the slice with remaining-block occupancy (v_0=1): all its (d) points are mixed. A polynomial of degree at most (d-1) vanishes identically on that slice; after eliminating (v_2), it has the factor (v_0-1). Its quotient has degree at most (d-2). The restriction to (v_0=0) still has the (d-1) interior roots, so it too vanishes identically. Thus the pure values are zero.

The sole exception is (p=2,b=0,j=0,k=d-1). Here mixed evaluation has rank (k) on the space of polynomials of degree at most (k), and the possible nonzero output supported at the two ends is a multiple of (\prod_{i=1}^{k}(v_1-i)). To justify that the whole sector realizes all such polynomials, there are (k+1) source occupancies, their images are polynomials of degree at most (k), and full column rank of the unmodified matrix gives independence. This proves the claimed rank and the exception.

In every nonexceptional sector the mixed rows of the unmodified matrix are injective, since zero on the mixed rows implies zero also on the pure rows and the full unmodified matrix is injective. The same holds for the modified matrix (mixed rows unchanged). Its column span intersects the pure-row subspace only trivially.

## 3. Exact noncentral ranks, including the odd exception

If (2\le k<d) and the exceptional sector does not occur, the classical rank is (A_k), and the direct-sum pure spaces from (Q) have dimension (E_k), independent of the classical image by the mixed-row lemma. At (k=1) the extra vector is only (Q) itself, not (p) independent directions; hence the weighted rank is (n+1). When (k>d), classical rank follows by transpose symmetry; whenever the corresponding early degree has full classical rank, the target monomial space is already full.

For the exceptional odd case let (r=2t+1,p=2,b=0,k=t,d=t+1). All sectors other than (j=0) have the preceding ranks. In sector (j=0) the unmodified outputs span the polynomials of degree at most (t) in (v=v_1). A kernel of the modified matrix must give
[
f(v)=c\prod_{i=1}^{t}(v-i).
]
For a nonzero kernel scale to (c=1). Let (x_u) be the coefficients of the source occupancies (u=0,\ldots,t) in the first block; then
[
f(v)=\sum_{u=0}^t x_u\binom{m_1-v}{u}\binom{m_2-d+v}{t-u}.
]
Here binomials are regarded as polynomial functions for interpolation. Evaluation at (v=m_1) isolates (x_0), and at (v=d-m_2) isolates (x_t). Thus
[
x_0=\frac{t!\binom{m_1-1}{t}}{\binom{n-d}{t}},
\qquad x_t=\frac{(-1)^t t!\binom{m_2-1}{t}}{\binom{n-d}{t}}.
]
The two modified end rows vanish exactly when
[
(-1)^t\binom{n-d}{t}=\binom{m_1-1}{t}\binom{m_2-d}{t},
\qquad
\binom{n-d}{t}=(-1)^t\binom{m_2-1}{t}\binom{m_1-d}{t}.
]
The right-hand binomial products are positive because both (m_i\ge2t+1). Hence (t) must be even. Dividing the two equalities shows that the ratios (\binom{m_i-1}{t}/\binom{m_i-d}{t}) agree. This ratio is strictly decreasing in (m_i\ge2t+1), by its product of factors (1+t/(m_i-t-1-q)) for (0\le q<t). Hence (m_1=m_2), reducing the equalities to the single identity in the theorem. Conversely that identity makes both modified rows vanish for this polynomial, proving loss exactly one. All other sectors are nonsingular on their smaller-degree side.

For (t\ge2), the extra pure-row coordinates span both ends in the exceptional sector, and mixed rows have rank (t), so its weighted rank is (t+2). This differs from the naive sum ((t+1)+2) by one. In degree (t+1), if a classical deficiency occurs it is repaired by the pure directions: the transpose cokernel is the one-dimensional source kernel just computed, and its pure coefficients (x_0,x_t) are nonzero. All pure target coordinates are supplied by (Q) in that degree. For (t=1), classical rank is full and the extra direction (Q) is independent even in the exceptional sector: the two modified end rows each have just one positive entry in different columns, so attaining the two positive end coefficients of (Q) requires both source coefficients positive, making the mixed row positive as well, a contradiction. This proves all odd formulas.

## 4. Exact even weighted middle

Let (k=d=t). The unmodified square matrix is invertible. On mixed rows it is surjective, and modification leaves these rows unchanged. In a sector with (J<t), every pure row lies in one of the long blocks with sole nonzero harmonic index at most (t-1); the extra space contains its entire coordinate direction. Thus the modified image plus the extra space is the full sector. With (J=t), a pure row is possible only when the entire harmonic index (t) is in one long block. That sector is a single pure coordinate; the classical map is identically zero, and no extra derivative can attain harmonic index (t) (its derivative order is (t-1)). Its dimension is (d_t(m_i)). All other sectors with (J=t) are unmodified. Summing precisely these permanent losses gives the weighted middle formula.

## 5. Shape inequalities

For the early degrees the defect is (0,1,E_2,E_3,\ldots), except the odd exceptional last early coefficient is (E_t-1+\epsilon), where (\epsilon\in\{0,1\}) is the possible classical loss. All binomials in (E_k) strictly increase over this range, since (m_i\ge r); the exceptional decrease of one does not break monotonicity. After the odd center the only possible nonzero defect is (\epsilon) at (t+1), at most the preceding value. After the even center the defect vanishes. The even central value, whatever the classical rank, is nonnegative, so unimodality follows without computing it.

For log-concavity write early coefficients as (A_j(1+e_j)), with (e_j\ge0). Since (p\ge2), (n\ge2r) and each (m_i\le n-r). For (2\le j\le r/2), using disjointness and falling-factor ratios,
[
e_j\le\frac{E_j}{A_j}\le\frac{j}{n-j+1}\sum_i(m_i/n)^{j-1}
\le\frac{j}{n-j+1}(1-r/n)^{j-2}.
]
At (j=2) this is at most (2/(2r-1)); at (j\ge3) use (n/(n-j+1)\le4/3) and
[
\max_{0\le x\le1}x(1-x)^{j-2}
=\frac{1}{j-1}\left(1-\frac1{j-1}\right)^{j-2}\le\frac{1}{2(j-1)}.
]
The last bound follows from Bernoulli's inequality applied to the reciprocal. Hence (e_j\le1/r) for (j\ge3). Also (e_0=0,e_1=1/n). Let (B=2/(2r-1)); all these early corrections are at most (B). For (1\le k<r/2) with (k\le r/2-1),
[
(1+B)^2\le1+\frac{2}{r-2}\le1+\frac1k
\le\frac{A_k^2}{A_{k-1}A_{k+1}}.
]
The first inequality is direct multiplication (difference of numerators (8r+2>0)). Therefore all early internal inequalities hold, including next to an even middle since (h^\beta_t\le A_t). All late internal inequalities are binomial ones, including immediately after an even middle.

For odd (r=2t+1), (A_t/A_{t-1}\ge3), and (A_t\le h^\beta_t\le(1+B)A_t), while (h^\beta_{t-1}\le(1+B)A_{t-1}), (h^\beta_{t+1}=A_t), (h^\beta_{t+2}=A_{t-1}). This proves both join inequalities (rank three is also immediate directly). For even (r=2t), count (t)-subsets not contained in any (H_i). Each ((t-1))-subset has at least (r) extensions of this kind: if contained in a long block, choose outside it, and otherwise every extension works. Counting incidences and dividing by (t) gives at least (2A_{t-1}) such (t)-subsets. Thus
[
h^\beta_t=A_t-\sum_i\binom{m_i}{t}+\sum_i\binom{m_i}{t-1}\ge2A_{t-1}.
]
This dominates both its neighbors, which are at most ((1+B)A_{t-1}), proving the middle inequality. All log-concavity claims follow.

## 6. Exact replay and status

[Replay](../sims/multi_hyperplane.py) uses the already committed rational block solver. The local run passed all 5,040 shape-formula instances and 105 exact compressed profile comparisons (all coefficients with stated formulas; even classical middle computed directly for the defect test). The proof is all-parameter, not based on those finite tests. This theorem and the previous one-hyperplane theorem cover every paving matroid with pairwise disjoint oversized hyperplanes; if there are none, the uniform profile is binomial on each side and defect zero. Intersecting long hyperplanes and general matroids remain open. No original verified count increment.
