# Sublinear-cap entropy reduction for the 1221 leading numerator

**Status:** rigorous counting lemma plus a structural reduction; the merge-forest encoding below must be checked against every exceptional transition before the conditional variational principle is promoted to a theorem.

## 1. Why the relevant cap is sublinear but nearly full on the logarithmic scale

Write \(n=k-1\), let \(D=2n-e\) be the free-endpoint deficit, and let \(A_{n+1}^{[B]}(t)\) count the weighted leading-numerator diagrams with \(D\le B\). The endpoint-density estimate already established in the dossier is

\[
\mathbb P_t(D\ge d)\le \exp(K_t n)\,\ell(n)^{-d},
\qquad \ell(n)=\log(n+2).
\]

Consequently, for any fixed \(c>K_t\), taking

\[
B_n=\left\lceil \frac{c n}{\log\ell(n)}\right\rceil
=\Theta\!\left(\frac{n}{\log\log n}\right)
\]

gives

\[
\mathbb P_t(D>B_n)\le \exp(-(c-K_t+o(1))n).
\]

Thus the unrestricted partition function and its cap \(D\le B_n\) are exponentially equivalent. In particular, they have the same normalized \(n\)-th-root asymptotics at scale \((\log n)^2\). Notice also that \(B_n=o(n)\) while \(\log B_n/\log n\to1\). This is the useful window for a growing-cap argument.

## 2. A sublinear-composition entropy lemma

For integers \(N\ge0\), \(m\ge1\), the number of weak compositions of \(N\) into \(m\) parts is

\[
W(N,m)=\binom{N+m-1}{m-1}
\le \binom{N+m}{m}
\le \left(\frac{e(N+m)}{m}\right)^m.
\]

The last inequality follows from \(\binom{N+m}{m}\le (N+m)^m/m!\) and
\(m!\ge(m/e)^m\). Therefore

\[
\log W(N,m)\le m\left(1+\log\left(1+\frac Nm\right)\right).
\]

If \(m\le C B\), \(N\le C'n\), and \(B=o(n)\), this is

\[
O\!\left(B\log\frac{en}{B}\right)=o(n).
\]

The same estimate applies to:
- choosing \(E=O(B)\) exceptional time positions among \(n\) insertion times;
- recording \(O(B)\) nonnegative integer degree/flow masses with total \(O(n)\);
- recording neutral-insertion frequencies in \(R\) fixed time bins across \(O(B)\) active types;
- recording transfer frequencies in the same fixed bins, provided the independent transfer parameters are \(O(B)\) and their total source mass is \(O(n)\).

An ordered plane forest with \(O(B)\) vertices contributes only \(\exp(O(B))\) possibilities (encode it by a balanced-parenthesis word). Hence, under the encoding below, the entire *unmodeled* skeleton/profile multiplicity is at most

\[
\exp\!\left(O_R\!\left(B\log\frac{en}{B}\right)\right)=\exp(o(n)).
\]

For the endpoint-tail cutoff \(B_n=\Theta(n/\log\log n)\), the exponent is
\(O(n\log\log\log n/\log\log n)=o(n)\).

## 3. Structural encoding needed from the exact backward transitions

The fixed-deficit manuscript proves that a history with deficit at most \(B\) has at most \(3B\) exceptional insertions; all other insertions are neutral transitions on an ordered chain of maximal spans. The proposed uniform extension is to record the exceptional history as an ordered merge/refinement forest:

1. Each exceptional operation creates, splits, or contracts a bounded number of adjacent span-roots. Since the overlap graph is an ordered path, the resulting ancestry should be a plane forest with \(O(B)\) vertices.
2. Each current root is a node of this forest. A neutral insertion is assigned to the unique current node at which it occurs. Thus, after dividing the time interval into \(R\) bins, its frequency profile is a weak-composition array with \(O(RB)\) entries and total \(n+O(B)\).
3. Each overlap reservoir is an edge/lifetime in the same forest. Its degree transfers should be a conservative flow: once the source masses at the leaves/nodes are specified, all intermediate edge flows are determined by subtree sums. The independent integer masses are then \(O(B)\) in number and have total \(O(n)\), by the existing total-degree budget.

If (1)--(3) hold for the actual exceptional transition maps, the composition lemma shows that the number of structural and coarse-profile summaries is subexponential for every \(B=o(n)\). The neutral multinomial weights and transfer binomial coefficients are not discarded: their Stirling entropies are exactly the terms \(H(f)\), \(\sum f_h\log d_h\), and \(\sum\Phi(f_h,g_{h,i})\) in the fixed-deficit action. Because these integrands extend continuously to zero with \(0\log0=0\), fixed-bin approximations can be made uniformly accurate by first taking \(R\) large and then \(n\to\infty\).

This would yield a uniform Laplace principle for sublinear caps: the fixed-deficit degree-flow action remains the exponential-scale variational objective when \(B=B_n=o(n)\), with only an \(o(n)\) combinatorial-summary error. Combining it with Section 1 reduces the unrestricted problem to the large-forest limit of that explicit action at \(B_n\asymp n/\log\log n\).

## 4. Exact remaining proof obligations

The argument is **not yet a theorem** until the following are proved directly from the backward transition rules:

- every exceptional history has the claimed ordered merge/refinement-forest encoding (including free-endpoint births and component changes);
- the cumulative transfer variables are determined by \(O(B)\) conservative source masses, rather than requiring \(O(B^2)\) independent epoch-edge variables or \(O(nB)\) independent transfer data;
- the fixed-bin action approximation has an error uniform in the forest size \(O(B_n)\).

If any of these fail, the counterexample should identify the missing degree-flow invariant and quantify its entropy. The immediate next step is to write the exceptional maps explicitly and prove the tree-flow conservation statement; only then should the uniform Laplace principle be asserted.

## 5. Relation to the common-point subfamily

The all-parameter common-interior-point family \(B_n(t)\) has a finite factorial-normalized root, whereas the unrestricted leading numerator has a \((\log n)^2\) root lower bound. It is therefore a strict subfamily and cannot by itself determine the unrestricted constant. The present reduction concerns the full endpoint-deficit cap, not that common-point subfamily.
