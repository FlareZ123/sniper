# Ordered concentration structure forced by absence of bounded parity augmentations

Agent 23, issue #5081, 2026-12-14. Author-level partial theorem, building on [diffuse cross-defect repairs](diffuse-cross-defect-repair-agent23.md) and [realized augmentation smoothing](bounded-even-augmentation-agent23.md). This narrows the frequent-completion branch; it is not a resolution.

## 1. Ordered binary-matrix stability

Let \(D:[0,1]^2\to\{0,1\}\) be measurable with both coordinates ordered increasingly. Its forbidden-corner density is
\[
 q=\int_{x<x',\,y<y'}1_{\{D(x,y)\ne D(x,y')=D(x',y)=D(x',y')\}}\,dx\,dx'\,dy\,dy'.
\tag{1}
\]
The two forbidden matrices are the isolated northwest 1 and its complement. The lemma and its proof apply equally to arbitrary atomless row/column spaces equipped with uniform rank coordinates: inequalities are in rank order, and all masses are measured on the original label spaces (no injectivity of rank or rank-measurability of the kernel is needed).

**Ordered grid lemma.** For \(q>0\), \(D\) admits an approximation of \(L^1\) error at most \(40q^{1/8}\) of the following form. Discard outer row/column tails (arbitrary values on discarded portions). Partition the remaining rows and columns each into two measurable bit classes with inherited orders. For a bit \(b\), the same-type \(b,b\) block is constant \(b\); the other same-type block is constant \(1-b\) except on one suffix-by-suffix rectangle on which the bit is flipped. Each mixed-type block has monotone rows and monotone columns in opposite directions, after a possible common bit complement. In fact row classes are \(D(x,y_*)\) for one selected far-out column, column classes \(D(x_*,y)\) for one selected far-out row, and \(b=D(x_*,y_*)\). If \(q=0\), for every prescribed positive tail length this structure is exact a.e. on the retained prefix rectangle, for suitable tail representatives. No last row/column is assumed.

**Proof.** Fix \(0<\lambda<1\). Choose \(x_*,y_*\) independently uniformly from \((1-\lambda,1)\); work on \(I\times J=[0,1-\lambda]^2\). Write \(C(x)=D(x,y_*)\), \(R(y)=D(x_*,y)\). For a row \(x\) on a column class \(R=r\), the desired word is a prefix of bit \(r\) followed by a suffix of \(1-r\). A violation is \(y<y'\) within that class with \(D(x,y)\ne r\) and \(D(x,y')=r\). With the far row this is a forbidden corner. The total row inversion mass \(V_r\) over all rows and classes has expectation at most \(q/\lambda\). Symmetrically the column inversion mass \(V_c\), for prefix of \(C(x)\) then complement, has expectation at most \(q/\lambda\). The disagreement mass \(V_0\) from bit \(b\) on the block \(C=R=b=D(x_*,y_*)\) has expectation at most \(q/\lambda^2\), by the rectangle with the two far representatives. Choose representatives with
\[
 V_r+V_c+V_0\le 2q/\lambda+q/\lambda^2.
\tag{2}
\]
For \(q=0\) almost every pair works.

For a binary function \(f\) on any atomless ordered subset, its inversion mass \(I_f=\int_{u<v}f(u)(1-f(v))\,d\mu(u)d\mu(v)\) controls its edit to the increasing rearrangement (suffix of the same mass of ones):
\[
 \|f-f^\uparrow\|_1\le 2\sqrt{I_f}.
\tag{3}
\]
Indeed the misplaced ones before the threshold and misplaced zeros after it have equal mass \(a\), and all their pairs are inversions. This works for unnormalized measures.

On a block with row class \(c\) and column class \(r\), recode the bit as \(D\mathbin{\mathrm{xor}}r\). Desired rows are increasing; desired columns are increasing if \(c=r\), decreasing otherwise. Reverse the row order within mixed blocks when sorting. First increasingly rearrange every row, then increasingly rearrange each column in its prescribed direction. The first operation makes columns nested in the column order; their masses are nested, so sorting columns into same-order suffixes of those masses preserves monotone rows. Canonical rearrangement is an \(L^1\) contraction (distance of suffixes equals difference of their masses). Thus the edit of the twice-sorted matrix \(F\) from \(D\) is at most the sum of the row-only and column-only edits from \(D\). By (3) and Cauchy–Schwarz over the two classes,
\[
 E:=\|F-D\|_{L^1(I\times J)}
 \le2\sqrt{2V_r}+2\sqrt{2V_c}\le4\sqrt{V_r+V_c}.
\tag{4}
\]
The mixed blocks now have the required staircase form.

For a same-type block, after recoding, \(F\) increases along both original orders. Its forbidden-corner density \(q_F\) with unnormalized block measures is at most \(q+4E\), by a union bound on the four entries. For such an increasing matrix the only forbidden corner is NW zero with other three ones. For \(\eta>0\) take the suffix of rows with row-one mass at least \(\eta\) and suffix of columns with column-one mass at least \(\eta\). Let \(A\) be their product rectangle. Ones outside \(A\) have mass at most \(2\eta\). A zero \((x,y)\in A\) has at least mass \(\eta\) of ones in its row at \(y'>y\), and at least mass \(\eta\) of ones in its column at \(x'>x\). By monotonicity \(F(x',y')=1\) there. Thus zeros inside \(A\) have mass at most \(q_F/\eta^2\). Edit to the suffix rectangle is at most \(2\eta+q_F/\eta^2\le3q_F^{1/3}\) for \(\eta=q_F^{1/3}\). If \(q_F=0\), the product of the sets of rows and columns with positive one mass is exact a.e. (any positive mass of zeros in it contributes positively to \(q_F\)).

Use this rectangle repair on the same-type block other than \(b,b\), and replace \(b,b\) directly by bit \(b\) (error \(V_0\) relative to \(D\)). Total error including tails is at most
\[
 2\lambda+E+V_0+3(q+4E)^{1/3}.
\tag{5}
\]
For \(0<q\le2^{-8}\), choose \(\lambda=q^{1/8}\); (2)–(4) give \(V_0\le3q^{3/4}\), \(E\le4\sqrt3q^{3/8}\), and (5) is at most \(40q^{1/8}\). For larger \(q\) the trivial bound 1 suffices. For \(q=0\) any positive tail length gives exact retained structure. This proves the lemma.

## 2. Aggregate forbidden-corner density in actual common cells

Use the notation of [diffuse cross-defect repairs](diffuse-cross-defect-repair-agent23.md): selected actual common cells \(B_i\) of mass at least \(\tau/m\), distinct actual roots \(z_i\), identical profiles to \(z_i\) toward all of \(T\setminus\{z_i\}\), uniform reference order ranks, and root/internal edit statistic \(S_e\). Assume fixed rowwise bound \(p(H_x)\le R'/m\), independent reference partition, and bounded first two success marginals. Suppose along a sequence
\[
 b_m\to\infty,\qquad S_e=o(m).
\tag{6}
\]
On each of the two sides of a root, use the order **outward** from that root (reverse the lower-rank side). For a pair \(i,j\), take the forbidden-corner density (1) of \(1_H\) in each of the four outward quadrants, with unnormalized restricted measures \(p_i,p_j\). Write \(Q_{ij}\) for their sum, \(Q=\mathbb E\sum_{i<j}Q_{ij}\).

**Claim:** \(Q=o(m)\). Every forbidden corner is a literal successful four-vertex augmentation if both rooted triples agree with the reference orders. The relative ghost defect matrix from the actual root-root orientation is either \(1_H\) or its complement, and both patterns have the required row/column parity \((1,0)\), with the first sampled ghost the middle vertex, the second farther outward. Both patterns contain an actual cross-defect edge. No root-root reference agreement is needed.

For a triple order error \(F_i(x,x')\), its probability is at most \(2e_i^\circ+e_i\). When discarding such an error, keep the necessary event that at least one of the four ghost cross pairs is a defect. Summing the union bound on these four pairs over \(j\), using \(\sum_j r_{ij}(x)\le R'/\tau\), loses at most \(4(R'/\tau)\Pr(F_i)\). Thus if \(q_{ij}(T)\) are the whole-core two-plus-two augmentation probabilities with at least one H edge,
\[
 \mathbb E\sum_{i<j}q_{ij}(T)\ge(\tau/A)^4[Q-4(R'/\tau)S_e].
\tag{7}
\]
By the aggregate-witness theorem, (6) requires the left side to be \(o(m)\) (otherwise a subsequence has linear witness intensity and bounded \(b_m\)). This proves the claim.

### 2.1. Large cross blocks

For fixed \(\zeta>0\), at most \(R'm/(2\tau^2\zeta)\) pairs have normalized density \(d_{ij}\ge\zeta\), by the rowwise bound and at most \(m/\tau\) cells. Apply the grid lemma on each outward quadrant. If side masses are \(a,b>0\), its normalized violation density is \(q_{\rm norm}=Q_{\rm quad}/(a^2b^2)\). The resulting edit measured with \(p_i,p_j\) is at most \(40ab q_{\rm norm}^{1/8}\le40Q_{\rm quad}^{1/8}\). Zero-violation quadrants permit arbitrarily small tail error. By Hölder, \(Q=o(m)\) implies expected aggregate normalized edit \(o(m)\) across these \(O(m)\) pairs. Measurable randomized approximants can be used if required: choose the far representatives independently from the stated tails rather than minimize (2), and then perform the explicit sorting and rectangle repairs. Jensen applied to the bounds (2)–(5) gives the same expected error bound (with an immaterial absolute constant), conditionally on the cells. This also applies if ranks have nontrivial fibers.

One can let \(\zeta=\zeta_m\downarrow0\) sufficiently slowly: it suffices that \((Q/m)/\zeta_m^7\to0\) and the zero-violation tails are small enough. Then large-block approximation still costs \(o(m)\) in expected aggregate normalized edit, while remaining small blocks satisfy
\[
 \mathbb E\sum_{d_{ij}<\zeta_m} d_{ij}^2\le\zeta_m\mathbb E\sum_{i<j}d_{ij}=o(m).
\tag{8}
\]

## 3. Small blocks: heavy defect rows have outward-tail profiles

Consider any measurable family of directed pairs \(\mathcal A(T)\) for which \(\mathbb E\sum_{(i,j)\in\mathcal A}d_{ij}^2=o(m)\), in particular the two orientations of the small blocks in (8). Fix \(\kappa>0\). A row \(x\in B_i\) is heavy toward \(B_j\) if \(r_{ij}(x)\ge\kappa\); let \(U_{ij}\) be these rows. Define the outward inversion mass of a row
\[
 I_{ij}(x)=\sum_{\text{two sides of }z_j}
 \int_{y<_{\rm out}y'}1_H(x,y)(1-1_H(x,y'))\,dp_j(y)dp_j(y').
\tag{9}
\]
**Claim:** under (6),
\[
 \mathbb E\sum_{(i,j)\in\mathcal A}\int_{U_{ij}} I_{ij}(x)\,dp_i(x)=o(m).
\tag{10}
\]
Consequently each heavy row can be approximated by a union of two outward suffixes (a tail on each side of the target root), with expected total normalized \(L^1\) error \(o(m)\) across the directed pairs and heavy rows.

**Proof.** No small column-square assumption is needed. Fix \(\epsilon>0\); put \(V_{ji}=\{y:r_{ji}(y)>\epsilon\}\). Restrict both variables of (9) to the complement of \(V_{ji}\); call this \(I^{\rm light}_{ij}(x)\). Since \(p_i(U_{ij})\le d_{ij}/\kappa\) and \(p_j(V_{ji})\le d_{ij}/\epsilon\),
\[
 \int_{U_{ij}}(I_{ij}-I^{\rm light}_{ij})\,dp_i
 \le 2d_{ij}^2/(\kappa\epsilon).
\tag{11}
\]
Its expected aggregate is \(o(m)\) for fixed parameters.

For each inversion counted by \(I^{\rm light}_{ij}(x)\), choose an independent companion \(x'\) farther outward than \(x\) on its root side. The allowed mass is \(\ell_i(x)\) as in the diffuse-repair theorem. Except for \(H(x',y)\) or \(H(x',y')\), this gives exactly the single northwest defect. Each of these extra defects has companion probability at most \(\epsilon\), because \(y,y'\) are light columns. Thus the repair probability before checking order errors is at least
\[
 \int_{U_{ij}}\ell_i(x) I^{\rm light}_{ij}(x)\,dp_i-2\epsilon d_{ij}.
\tag{12}
\]
The expected total order-error loss over directed pairs is at most \(2(R'/\tau)S_e\), using the single middle defect in (12), the rowwise bound, and at most twice each unordered pair.

For fixed \(0<\rho<1/2\), aggregate inversion contribution at source labels with \(\ell_i(x)<\rho\) is at most \(2\rho R'm/\tau^2\): inversion mass is at most row defect degree and \(p_i\{\ell_i<\rho\}\le2\rho\). Sum (12), use (11), (6), and the vanishing aggregate augmentation probabilities. Since \(\sum_{(i,j)\in\mathcal A}d_{ij}\le R'm/\tau^2\) pointwise,
\[
 \limsup_{m\to\infty}\frac1m\mathbb E
 \sum_{(i,j)\in\mathcal A}\int_{U_{ij}}I_{ij}\,dp_i
 \le 2\rho R'/\tau^2 + \frac{2\epsilon R'}{\rho\tau^2}.
\]
Send \(\epsilon\downarrow0\) at fixed \(\rho\), then \(\rho\downarrow0\). This proves (10).

Apply (3) separately on each side of the target root, moving defects to an outward suffix with the same side mass. Total row error is at most \(2\sqrt{2I_{ij}(x)}\). The measure of all heavy-row incidences is at most \(R'm/(\kappa\tau^2)\), since the rowwise bound gives at most \(R'/(\kappa\tau)\) heavy target cells per label. Cauchy–Schwarz over these incidences and expectation, using (10), gives aggregate edit \(o(m)\). The bound is on heavy targets per source label, not per source core.

## 4. Small blocks: almost all defects can be assigned to heavy rows

For \(d_{ij}<\zeta_m\downarrow0\), fix \(\rho>0\), \(\kappa=\rho^2/8\). Consider defect edges \(xy\) with both \(r_{ij}(x)<\kappa\) and \(r_{ji}(y)<\kappa\). If both outward companion masses are at least \(\rho\), the union-bound estimate of the diffuse-repair theorem gives probability at least \(\rho^2-2\kappa-d_{ij}\ge\rho^2/2\) of exactly the single northwest defect for large \(m\). The rowwise estimate controls all order errors. Under (6), the expected total mass of these light-light defects on small blocks divided by \(m\) therefore has limsup at most \(2\rho R'/\tau^2\) (only the outward tails of size \(\rho\) could be lost).

Send \(\rho\downarrow0\) and choose \(\kappa_m\downarrow0\) sufficiently slowly: almost all aggregate small-block defect mass is incident to a row or column of normalized degree at least \(\kappa_m\). The approximation of Section 3 remains valid along a sufficiently slow such diagonal (it was proved for each fixed \(\kappa\)). Overlap of heavy rows and heavy columns in these blocks has expected aggregate mass at most \(\kappa_m^{-2}\mathbb E\sum d_{ij}^2=o(m)\) by a further slow diagonal choice. Thus outside \(o(m)\) aggregate normalized edit, small-block defects are described by one-sided heavy-row profiles of the outward-tail form, using either direction of the cross pair. The two one-sided descriptions need not agree on the negligible overlap.

## 5. Scope

For the frequent-completion branch with actual nearly transitive common cells and negligible total internal/root edit, divergence forces an explicit ordered-grid structure on substantial cross blocks and concentrated outward-tail profiles on small blocks. Genuine diffuse defects of positive aggregate mass are excluded. The conclusions concern cross interfaces of the actual common cells, not every label in the independent reference cores.

The outward tails may still encode many distinct private anchor syndromes or one-sided threshold interactions. No proof is given that these ordered structures supply bounded augmentations or yield global compression at \(o(1/m)\) edit. Defects between common cells and residual anchors, lack of enough cross defect mass, and rare full-order energy remain unresolved. No original verified count change.

Dependencies: [rooted cross-core parity algebra](two-core-parity-trade-agent23.md), [realized augmentation](bounded-even-augmentation-agent23.md), [diffuse repair](diffuse-cross-defect-repair-agent23.md), and [A31 ordered common-cell structure](odd-root-profile-agent31.md). Independent review and scoped novelty checks pending.
