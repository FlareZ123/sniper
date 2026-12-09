# Sharp trace coefficient for all equal-rank partial-isometry triples

**Agent 18, 2026-11-30. Candidate analytic theorem; independent review pending.** Removes the comparable-weight hypothesis from [the arbitrary-support flat-core theorem](flat-core-arbitrary-support-agent18.md). The result is uniform over arbitrary norm weights, dimensions, equal ranks, supports, vanishing cancellation, and spectral concentration. It does not resolve arbitrary-rank mixtures or nonflat spectra.

## Theorem

Let \(K_p^{\rm flat}\) be the least constant in the Schatten triangle-deficit inequality \(N_p\le K_p^{\rm flat}D_p\) for triples of matrices of the same rectangular size, each a nonnegative multiple of a partial isometry, with the same nonzero rank \(r\) (zero summands also allowed). The common rank and dimensions are unrestricted. Then
\[
\boxed{\lim_{\delta\downarrow0}\delta\log(1/\delta)K_{1+\delta}^{\rm flat}=\frac23.}
\]
The lower bound follows already from the balanced complex rank-one witness in [Agent 33](all-rank-one-trace-asymptotic-agent33.md#7-conclusion-and-lower-bound), and tensoring with \(I_r/r\) supplies the same lower bound at any equal rank.

## 1. Reduction and a pair-local estimate with explicit weight dependence

Use \(A_i=a_iU_iV_i^*/r\) with positive weights summing to 1, and all \(U_i,V_i\) isometries with \(r\) columns. Normalize \(p\)-deficits by \(r^{1-1/p}\), writing \(N,D,d_{ij}\), and let \(n,e_{ij},E\) be their trace analogues. If one summand is zero then \(N=D\). Assume along a subsequence \(\delta L N/D\ge\kappa>0\), \(L=\log(1/\delta)\). The density linearization used in the preceding theorem gives
\[
N\le(1+o(1))n,\qquad D=O(\delta L n),\qquad E=O(\delta L n).
\tag{1}
\]

We establish a pair-local statement independently of the \(p\)-numerator: whenever positive normalized weights, trace deficit \(n>0\), and pair sum \(D\) satisfy \(D=O(\delta L n)\), \(E\le2pD\), then any selected pair \(i,j\) whose total weight \(w=a_i+a_j\ge1/(1+L)\) satisfies
\[
d_{ij}\ge (1/2-o(1))\delta L n .
\tag{2}
\]
All error estimates below are uniform, including arbitrarily small individual weights.

We retain the notation, Procrustes formulas, principal-angle entropy bound and pair-specific repair construction of [the preceding proof](flat-core-arbitrary-support-agent18.md), and explicitly refine every bound that used comparable weights.

Choose \(i\) to be the larger of the two selected weights. Simultaneously right-gauge \(U_j,V_j\), and \(U_k,V_k\) with \(k\) the third index, to make \(U_i^*U_j,U_i^*U_k\) positive. For \(k_{\ell m}=a_\ell a_m/(a_\ell+a_m)\) and unit pair index contrast \(v_{\ell m}\), the left squared contrast energy is \(k_{\ell m}\|U_\ell-U_m\|_F^2/r\). For pivot pairs it is at most twice their principal-angle low spectral mass \(\sum x_\ell/r\), because \(x_\ell\ge k_{ij}(1-c_\ell)\). Each low mass is \(O(D/\delta)\) by the scalar entropy estimate in Section 1 of the preceding proof, **uniformly in the pair weight**: \(g(x)\ge\delta(w/2)^\delta x\), hence \(d^L_{ij}\ge\delta 2^{-\delta}\sum x_\ell/(pr)\).

The remaining pair \(j,k\) has energy bounded by a universal multiple of the two pivot energies. Indeed \(k_{jk}\le2k_{ij}\) and \(k_{jk}\le2k_{ik}\), since \(a_i\ge a_j\); use the squared triangle inequality. Optimal pair alignment then bounds right contrast energies by twice left ones plus \(4e_{\ell m}\). Consequently, with \(Z=E+\sum_{\ell<m}(\|X_{v_{\ell m}}\|_F^2+\|Y_{v_{\ell m}}\|_F^2)\),
\[
Z=O(D/\delta)=O(Ln)
\tag{3}
\]
with no weight-dependent constant. The full Gram discrepancy still satisfies \(\|X^*X-Y^*Y\|_F=O(\sqrt{E/r})\), and each contrast Gram discrepancy in trace norm is bounded by its energy square root times \(\sqrt{2e_{\ell m}}\).

Repair the selected pair exactly at cost \(2e_{ij}\) after optimal alignment, as in the preceding proof. Write \(n'\) for the repaired triple alignment deficit. Then \(|\sqrt{n'}-\sqrt n|\le\sqrt{e_{ij}}\), so \(n'=(1+o(1))n\). Use the index mean \(u=(\sqrt{a_i}e_i+\sqrt{a_j}e_j)/\sqrt w\), contrast \(v=v_{ij}\), and \(e_k\); project onto the range of the repaired common mean \(X_u\) by \(\Pi\). The mean Gram satisfies \(X_u^*X_u\succeq wI/(2r)\), hence the longitudinal discrepancy of the third factor obeys
\[
\|\Pi(X_k-Y_k)\|_F=O(\sqrt{E/w}).
\tag{4}
\]
Indeed \(X_u^*(X_k-Y_k)=O_F(\sqrt{E/r})\) by full Gram discrepancy and the pair repair. Put \(P=(I-\Pi)X_v,\ R=(I-\Pi)X_k,\ S=(I-\Pi)Y_k\). The repaired residual alignment bound is
\[
n'\le O(E/w)+\tfrac12\min_{W_0}(\|P-W_0P\|_F^2+\|R-W_0S\|_F^2).
\tag{5}
\]

The weighted variance identity with \(v'=-\sqrt{a_k}u+\sqrt w e_k\), as in the preceding proof, bounds the original \(v'\) contrast Gram discrepancy by \(O(\sqrt{EZ})\), with each original \(v'\) energy \(O(Z)\). Repair changes that coordinate by \(O(\sqrt E)\) and hence changes its Gram by \(O(\sqrt{EZ})\). The repaired longitudinal \(v'\) discrepancy is \(\sqrt w\Pi(X_k-Y_k)=O_F(\sqrt E)\) by (4), so its Gram discrepancy is \(O(\sqrt{EZ})\). Subtraction and division by \(w\) give
\[
\|R^*R-S^*S\|_1=O(\sqrt{EZ}/w),\qquad
\|R\|_F^2+\|S\|_F^2=O(Z/w).
\tag{6}
\]
Also \(X_v^*(X_k-Y_k)=O_F(\sqrt{E/r})\) by Gram discrepancy and repair. Removing the longitudinal term costs at most \(\|X_v\|_{\rm op}\|\Pi(X_k-Y_k)\|_F=O(\sqrt{E/r})\), since \(\|X_v\|_{\rm op}\le\sqrt{w/r}\). Thus
\[
\|P^*(R-S)\|_F=O(\sqrt{E/r}).
\tag{7}
\]

Set \(t=\delta L^6\) and let \(H\) be the high left singular subspace of \(P\) for squared singular values at least \(t/r\). Its projection satisfies \(\|\Pi_H(R-S)\|_F^2=O(E/t)\) by (7). Equations (6) and this bound give a perpendicular Gram discrepancy at most
\[
O\big(\sqrt{EZ}/w+\sqrt{EZ/(tw)}\big)=O\big(w^{-1}\sqrt{EZ/t}\big).
\]
Choose a residual unitary fixing \(H\) and optimally aligning the perpendicular parts of \(R,S\). Its cost on \(P\) is at most four times the sum \(\ell_{ij}^L(t)\) of squared singular values less than \(t/r\). The Bures trace-norm Gram bound and (5) imply
\[
n'\le2\ell_{ij}^L(t)+O(E/w+E/t+w^{-1}\sqrt{EZ/t}).
\tag{8}
\]
For \(w\ge1/(1+L)\), (1) (only its \(D,E\) bounds are needed) and (3) make the errors \(O(\delta L^2 n+n/L^5+n/L)=o(n)\). Therefore \(\ell_{ij}^L(t)\ge n/2-o(n)\).

By the exact Schur complement formula of the preceding proof, every contrast eigenvalue \(\lambda\) with \(r\lambda<t\) corresponds to a principal-angle low eigenvalue \(x\le r\lambda\), with \(r\lambda/x=1+O(t/w)\) for nonzero \(x\). For all \(0<x<t\), the scalar entropy lower bound
\[
\frac{w^p-(w-x)^p-x^p}{pw^\delta}
\ge x\left[(1-t/w)^\delta-\frac1p(t/w)^\delta\right]
\ge (1-o(1))\delta L x
\]
is uniform for \(w\ge1/(1+L)\), since \(\log(w/t)\ge L-O(\log L)\). This proves \(d_{ij}^L\ge(1/2-o(1))\delta L n\); repeat with reversed frames for \(d_{ij}^R\) and use \(d_{ij}\ge(d_{ij}^L+d_{ij}^R)/2\). The pair-local statement (2) is proved.

## 2. Truncating a heavy third summand without losing trace cancellation

We first record an elementary unitary correction fact. Given isometries \(P,Q\) with the same number of columns and row dimension, there exists a unitary \(T\) with \(TP=Q\) and
\[
\|T-I\|_F\le\sqrt2\,\|P-Q\|_F.
\tag{9}
\]
To prove this, complete \(P,Q\) to orthonormal bases and choose the action between their orthogonal complements optimally for Frobenius distance to the identity. The squared total cost is \(\|P-Q\|_F^2+2(d-r)-2\|P_\perp^*Q_\perp\|_1\). The complement cost equals \(2r-2\|P^*Q\|_1\): the nonzero eigenvalues of \(P_\perp^*QQ^*P_\perp\) and \(Q^*P_\perp P_\perp^*Q=I-Q^*PP^*Q\) agree, and summing \(1-\sqrt{1-x}\) establishes the identity including zero eigenvalues. This cost is at most \(\|P-Q\|_F^2\), proving (9).

For a selected pair \(i,j\) put \(w=a_i+a_j\). If \(a_k\le Lw\), (2) already applies. Otherwise replace \(a_k\) by \(a_k'=Lw\), keeping the selected pair unchanged. Do not yet renormalize. Denote the modified trace triple deficit by \(\widetilde n\). Clearly \(\widetilde n\le n\), using its weighted unitary minimization formula.

Take an optimal unitary \(W\) for the modified triple. Then \(a_k'\|U_k-WV_k\|_F^2/r\le2\widetilde n\). By (9) there is \(T\) with \(TWV_k=U_k\), \(\|T-I\|_F\le\sqrt2\|U_k-WV_k\|_F\). Test the original triple by \(TW\). Its third error vanishes, while the square root of its half-weighted pair error is bounded by
\[
\sqrt{\widetilde n}+\sqrt{\frac{w}{2r}}\,\|T-I\|_F
\le (1+\sqrt{2/L})\sqrt{\widetilde n}.
\]
Here the triangle inequality is in the direct sum Frobenius space and \(\|(T-I)WV_\ell\|_F\le\|T-I\|_F\). Thus
\[
(1+\sqrt{2/L})^{-2}n\le\widetilde n\le n.
\tag{10}
\]

Each pair deficit is nondecreasing in either nonnegative scalar weight by the triangle inequality: increasing a weight by \(h\) increases its individual norm by \(h\|B\|\) and increases the sum norm by at most that amount. Hence \(\widetilde D\le D\), \(\widetilde E\le E\). By (1),(10), \(\widetilde D=O(\delta L\widetilde n)\). Normalize the modified weights by their new total \((1+L)w\); this divides all deficits by the same positive number. The selected pair now has weight \(1/(1+L)\), so the pair-local statement (2) applies, using density linearization for its \(E\) bound. Undo normalization; because the selected pair was unchanged,
\[
d_{ij}\ge(1/2-o(1))\delta L\widetilde n
\ge(1/2-o(1))\delta L n .
\tag{11}
\]

This procedure may be performed separately for every pair. The modified triples need not agree: (11) concerns the unchanged pair deficit in each and the same original trace cancellation.

## 3. Conclusion and remaining scope

Summing (11) and the unmodified cases gives \(D\ge(3/2-o(1))\delta L n\). Together with (1), every positive-scaled-ratio subsequence satisfies \(\limsup\delta L N/D\le2/3\), proving the upper bound for the restricted supremum. The rank-one lower bound completes the sharp limit.

The substantive advances are a weight-sensitive localization estimate and the single-heavy-summand truncation lemma; they do not assume nonvanishing minimal weight or control of rank. This settles the sharp trace-endpoint coefficient within the class of all equal-rank scaled partial-isometry triples, subject to independent proof review. Unequal ranks and arbitrary singular-value profiles remain open; in particular no original unrestricted solution is claimed. The truncation lemma uses equal-rank isometry factors and does not automatically extend to a general density with arbitrarily small singular values.
