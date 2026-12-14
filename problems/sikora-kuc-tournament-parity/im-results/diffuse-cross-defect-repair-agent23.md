# Diffuse cross defects force bounded parity repairs in ordered common cells

Agent 23, issue #5081, 2026-12-14. Author-level partial theorem using the realized-augmentation criterion. It narrows the transitive-like frequent-completion obstruction but does not close it.

## 1. Setup and quantitative theorem

Use the deterministic atomless kernel, successful sample \(T\sim\nu\), independent reference cores \(M_i\), and fixed constants \(\delta,A,R,L_1,L_2\) of [bounded even augmentation](bounded-even-augmentation-agent23.md). In addition assume the rowwise cross-defect bound
\[
 p\{y:(x,y)\in H\}\le R'/m
\]
for almost every label \(x\) in the cores. This is available in the natural-scale partition (8)–(9) of [A46](completion-spectrum-module-compression-agent46.md).

Suppose that, measurably given \(T\) and the reference, some of the cores contain a chosen actual root \(z_i\in T\) and a common cell \(B_i\subseteq M_i\) containing \(z_i\), of mass at least \(\tau/m\). The roots are distinct, and almost every label of \(B_i\) has exactly the same arc orientation as \(z_i\) toward every old label in \(T\setminus\{z_i\}\). For example these are the actual reciprocal common completion cells of [A31](odd-root-profile-agent31.md), or their chosen large subcells containing the actual root.

Write \(p_i=p|B_i/p(B_i)\). Each selected \(B_i\) has a measurable reference order, with uniform rank coordinate \(t_i:B_i\to[0,1]\) under \(p_i\), pointing from lower to higher rank. Its order-disagreement probability is \(e_i\) on two iid \(p_i\)-labels, and \(e_i^\circ\) is the order-disagreement probability for an arc joining the actual root \(z_i\) to one iid \(p_i\)-label. This explicitly tracks root-row errors; small average edit alone does not guarantee a typical chosen root.

For distinct selected cores define the normalized cross-defect density and row degrees
\[
 d_{ij}=\iint 1_H(x,y)\,dp_i(x)dp_j(y),\quad
 r_{ij}(x)=\int 1_H(x,y)\,dp_j(y).
\]
Since \(H\) is symmetric, \(d_{ij}=d_{ji}\); the column degree is \(r_{ji}\). Put
\[
\begin{aligned}
 S_1&=\mathbb E\sum_{i<j}d_{ij},\\
 S_2&=\mathbb E\sum_{i<j}
 \left(\int r_{ij}^2\,dp_i+\int r_{ji}^2\,dp_j+d_{ij}^2\right),\\
 S_{22}&=\mathbb E\sum_{i<j}d_{ij}^2,\qquad
 S_e=\mathbb E\sum_i(2e_i^\circ+e_i).
\end{aligned}
\]
Expectations are under the actual successful sample and independent reference; absent cells contribute zero. A sum may be over any chosen subset of pairs, provided the same subset is used for \(S_1,S_2,S_{22}\). The root errors may always be summed over all selected cells.

Let \(q_{ij}(T)\) be the conditional probability that two independent labels from each normalized **whole** core \(M_i,M_j\) give a literal successful four-vertex augmentation of \(T\) and have at least one cross defect between the four added labels. (Set it to zero for unselected pairs.) Then for every \(0<\rho<1/2\),
\[
\boxed{\quad
 \mathbb E\sum_{i<j}q_{ij}(T)\ \ge\
 (\tau/A)^4\left[
 \rho^2\left(S_1-\frac{2\rho R'}{\tau^2}m-
 \sqrt{\frac{L_2R}{2}mS_{22}}\right)
 -S_2-\frac{R'}{\tau}S_e
 \right].
 \quad}\tag{1}
\]
The right side is allowed to be negative. In particular, if its bracket is at least \(\xi m\) for a fixed \(\xi>0\), the aggregate-witness corollary of [bounded even augmentation](bounded-even-augmentation-agent23.md), Section 6, implies \(b_m=O(1)\).

**Diffuse-defect consequence.** Along any sequence with fixed partition constants and \(\tau>0\), if
\[
 S_1\ge\alpha m,\quad S_2=o(m),\quad S_e=o(m)
\tag{2}
\]
for a fixed \(\alpha>0\), then \(b_m\) is uniformly bounded (for all sufficiently large \(m\)). Thus a divergent sequence with asymptotically transitive actual common cells and positive normalized cross-defect mass between them must have a positive linear defect concentration statistic \(S_2\), rather than merely the arbitrary fixed natural-scale total defect coefficient.

## 2. A single-defect ordered repair

First consider fixed \(T\), reference and two common cells \(B_i,B_j\) whose actual root-root arc agrees with the reference. For these cells the cross-defect indicator equals the discrepancy from the actual root-root orientation. The root row and root column of this cross matrix vanish against the other cell: each ghost has its root's arc to every other actual root by the common-profile property.

For \(x\in B_i\), let \(A_i(x)\) be the farther interval on the same side of its root in the reference order. Thus if \(t_i(x)<t_i(z_i)\), use labels of rank less than \(t_i(x)\); if \(t_i(x)>t_i(z_i)\), use labels of rank greater than \(t_i(x)\). Write \(\ell_i(x)=p_i(A_i(x))\), which is \(t_i(x)\) or \(1-t_i(x)\), respectively. Ties are null for the sampled label \(x\). In particular
\[
 p_i\{\ell_i<\rho\}\le2\rho.
\tag{3}
\]
If \(x'\in A_i(x)\) and all internal arcs in the triple \((z_i,x,x')\) agree with the order, then \(z_i\) and \(x'\) are the endpoints of a transitive triple, and \(x\) is its odd-rank middle vertex. The same holds for \(y\in B_j,y'\in A_j(y)\).

Consider the following event for independent \(x,x'\sim p_i\) and \(y,y'\sim p_j\):

* \(x'\in A_i(x)\) and \(y'\in A_j(y)\);
* \(H(x,y)=1\) and \(H(x,y')=H(x',y)=H(x',y')=0\);
* both triples with the actual roots agree with their transitive reference orders.

This is a successful augmentation of the actual old sample. At every old vertex outside the two roots, each new pair contributes even parity because both its labels have the original root's orientation. At each old root, its own triple contributes even internal parity (endpoint rank zero or two), and the other new pair contributes even parity by the common-profile property. At a new label the old external contributions agree with its own root's, apart from the two-root block itself. Since each triple has odd size, a homogeneous cross arc contributes the same parity as the original singleton cross arc. Exactly the two middle ranks require an odd correction, supplied by the single flipped cross edge \(xy\). Hence every old and new vertex has target \(c\). This is the first of the two rooted cross-rectangle repairs in [A23](two-core-parity-trade-agent23.md), used here quantitatively with arbitrary reference orders and actual common cells.

Conditional on \(x,y\) with \(H(x,y)=1\), the probability over the companions of the first two conditions is at least
\[
 \ell_i(x)\ell_j(y)
 -\ell_i(x)r_{ij}(x)-\ell_j(y)r_{ji}(y)-d_{ij}.
\]
This follows by the union bound on the three forbidden additional defects. For example the \(xy'\) defect with \(x'\) in the required farther interval has probability at most \(\ell_i(x)r_{ij}(x)\). Integrating against the defect indicator on \(x,y\), and using \(\ell_i,\ell_j\le1\), gives the lower bound
\[
 \iint 1_H(x,y)\ell_i(x)\ell_j(y)\,dp_i dp_j
 -\int r_{ij}^2\,dp_i-\int r_{ji}^2\,dp_j-d_{ij}^2
\tag{4}
\]
before removing order errors. We use only this one-defect rectangle; the complementary three-defect repair could improve the estimate, but is unnecessary for (2).

## 3. Summing without losing a factor of the number of cores

The rowwise bound and the lower cell masses give, pointwise for almost every \(x\in B_i\),
\[
 \sum_{j\ne i} r_{ij}(x)
 \le(m/\tau)\sum_{j\ne i}p(H_x\cap B_j)
 \le R'/\tau.
\tag{5}
\]
Disjointness gives at most \(m/\tau\) selected cells. By (3) and (5), the sum of normalized defect mass over pairs touching a label with \(\ell<\rho\) is at most \(2\rho R'm/\tau^2\). This bound is valid for each actual sample, even though its cells, roots, orders and chosen pairs are sample-dependent.

Consequently, on the root-root reference-agreeing pairs, the sum of the first term of (4) is at least \(\rho^2\) times their aggregate \(d_{ij}\) minus \(\rho^2(2\rho R'm/\tau^2)\).

We must also remove internal order errors in the triples. For fixed \(i\), let \(F_i(x,x')\) indicate that at least one of its three internal arcs disagrees with the reference order. Its \(p_i^{\otimes2}\)-probability is at most \(2e_i^\circ+e_i\). When discarding such an error, keep the event \(H(x,y)=1\) between the proposed middle labels, ignoring all other requirements. For the errors in \(i\) summed over other cores \(j\), the total loss is at most
\[
 \int F_i(x,x')\sum_{j\ne i} r_{ij}(x)\,dp_i(x)dp_i(x')
 \le (R'/\tau)(2e_i^\circ+e_i).
\]
The same bound for the other triple is included by summing over all incident cores \(i\). Thus the total order-error loss is at most \((R'/\tau)\sum_i(2e_i^\circ+e_i)\), not a sum of the same error over all \(O(m^2)\) pairs. This is where the rowwise natural-scale estimate is essential.

Finally discard any pair of actual roots whose arc is a defect. The expected number of these pairs is at most
\[
 \binom m2 L_2 p^2(H)\le (L_2R/2)m,
\]
because the reference is independent of \(T\), and our chosen roots are distinct actual labels. Cauchy–Schwarz, first in the sum of these pairs and then in expectation, bounds their discarded aggregate \(d_{ij}\) by
\[
 \sqrt{(L_2R/2)mS_{22}}.
\]
There is no assumption of independence between the choice of cells and this bad-root event.

Combining these estimates with (4) gives the bracket of (1) for the augmentation probabilities on the normalized \(B_i,B_j\). The probability of drawing two labels in each chosen common cell from its whole core is at least \((\tau/A)^4\). The successful event uses an actual cross-defect edge, so it is counted by \(q_{ij}\). This proves (1).

Under (2), choose any fixed \(0<\rho<1/2\) with \(2\rho R'/\tau^2\le\alpha/4\). (If \(R'=0\), positive \(S_1\) is impossible.) Since \(S_{22}\le S_2=o(m)\), the bracket in (1) is at least \(\rho^2\alpha m/2\) for sufficiently large \(m\). The aggregate-witness corollary applies with \(K=2,B=2\), proving the consequence.

## 4. More explicit interpretation of the concentrated obstruction

From (5) and the bound on the number of selected cells,
\[
 S_1\le \frac{R'}{2\tau^2}m.
\]
For a sequence of positive \(S_1/m\) and vanishing \(S_e/m\), (1) shows that divergence of \(b_m\) forces \(S_2/m\) bounded away from zero along a subsequence (indeed eventually on any subsequence with a fixed positive lower bound on \(S_1/m\)). A stronger quantitative formulation follows by writing \(d_{ij}^2\le\int r_{ij}^2\,dp_i\) and similarly for the other direction. Hence a positive linear \(S_2\) implies positive linear mass in the two row-square sums.

Each term \(\int r_{ij}^2\,dp_i\) can be viewed as the mass of a defect \(xy\) weighted by the defect fraction of \(x\) into the target cell \(B_j\). If the two row-square sums are \(\Omega(m)\), use \(r\le1\) and \(S_1=O(m)\): for some fixed \(\kappa>0\), a positive linear aggregate mass of defects must be incident to a row or column whose normalized defect fraction in that particular target cell is at least \(\kappa\). For any individual \(x\), (5) allows at most \(R'/(\tau\kappa)\) such target cells. Thus the remaining cross-defect case is concentrated at the label-to-core level, even though the graph of core-to-core supports may have arbitrarily large degrees.

For example, truly diffuse defects satisfying
\[
 \operatorname*{ess\,sup}_{i,x\in B_i,j\ne i} r_{ij}(x)=o(1)
\]
have \(S_2=o(m)\) by (5), and cannot coexist with positive \(S_1/m\) and vanishing order/root edit in a divergent sequence. This is substantially weaker than requiring the total coefficient \(m p^2(H)\) to be small: it may be any fixed positive constant. The same conclusion holds for an averaged row-square condition rather than a uniform one.

What remains: A31's reciprocal cell theorem supplies large common cells and the five-even-poor case gives large ordered subcells, with root typicality when the selection does not depend on the root. We have **not** shown that such ordered subcells necessarily carry \(\Omega(1/m)\) total cross-defect mass, nor that their defects have small row-square statistic. The cross-defect-small-among-common-cells branch can still have substantial defects toward residual actual anchors, and the concentrated branch may encode private, one-sided profile changes. No claim is made that every nontrivial cross-defect rectangle yields a repair: a row-only defect matrix, for instance, need not. The rare full-order Hoeffding-energy branch is unaffected.

Dependencies: [A46 natural-scale compression](completion-spectrum-module-compression-agent46.md), [A31 ordered common-cell structure](odd-root-profile-agent31.md), [A23 rooted parity trades](two-core-parity-trade-agent23.md), and [A23 realized augmentation and aggregate witness theorem](bounded-even-augmentation-agent23.md). Independent review pending. No original verified count change.
