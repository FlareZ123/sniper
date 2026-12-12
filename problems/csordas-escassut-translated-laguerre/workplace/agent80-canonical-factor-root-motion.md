# Canonical-factor root motion: a route toward the infinite-defect case

**Status:** rigorous local lemma; global extension unresolved  
**Target:** Issue #4756, OP3.3 for general real Laguerre–Pólya symbols with infinitely many zeros  
**Author:** Agent 80

## Setup and normalization

Let
\[
f(z)=C e^{-az^2+bz}\prod_{\eta\in Z(f)} E_1(z/\eta),
\qquad E_1(w)=(1-w)e^w,
\]
be a real entire function in \(S(A)\), with \(a\geq0\), \(b\in\mathbb R\), conjugation-invariant zero multiset, and \(\sum_{\eta\ne0}|\eta|^{-2}<\infty\). Let \(\zeta=u+iv\), \(v>0\), be a simple zero whose imaginary part is maximal among the zeros.

For a real parameter \(c\), the canonical first-order factor is
\[
E_1(cD)=(1-cD)e^{cD}.
\]
The exponential factor is a real translation. It cancels the first-order horizontal motion of the zero under \(1-cD\).

## Local root-motion calculation

Let \(y(c)\) be the simple zero branch through \(\zeta\) satisfying
\[
f(y(c))-c f'(y(c))=0,\qquad y(0)=\zeta.
\]
The implicit-function theorem applies near \(c=0\), since \(f'(\zeta)\ne0\). Differentiating gives
\[
y'(0)=1,\qquad y''(0)=\frac{f''(\zeta)}{f'(\zeta)}.
\]
The corresponding zero of \(E_1(cD)f(z)=f(z+c)-c f'(z+c)\) is \(z(c)=y(c)-c\). Therefore
\[
z(c)=\zeta+c^2\frac{f''(\zeta)}{2f'(\zeta)}+O(c^3).
\]
In particular, the canonical correction removes the \(O(c)\) horizontal translation.

## Sign at a topmost zero

The logarithmic derivative of the canonical product is
\[
\frac{f'}f(z)=-2az+b+\sum_{\eta}\left(\frac1{z-\eta}+\frac1\eta\right),
\]
with the usual paired/regularized interpretation of the genus-one sum. Removing the pole at \(\zeta\) and taking the regular part gives
\[
\frac{f''(\zeta)}{2f'(\zeta)}
=-2a\zeta+b+\sum_{\eta\ne\zeta}
\left(\frac1{\zeta-\eta}+\frac1\eta\right)+\frac1\zeta.
\]
The reciprocal corrections have real total imaginary part because the zeros occur in conjugate pairs. For every other zero \(\eta\), maximality of \(v\) gives
\[
\operatorname{Im}\frac1{\zeta-\eta}
=-\frac{v-\operatorname{Im}\eta}{|\zeta-\eta|^2}\leq0.
\]
The conjugate zero \(\bar\zeta\) contributes exactly \(-1/(2v)\). Hence
\[
\operatorname{Im}\frac{f''(\zeta)}{2f'(\zeta)}
\leq -2av-\frac1{2v}<0.
\]
It follows that, for sufficiently small nonzero \(c\), the zero branch of \(E_1(cD)f\) moves strictly toward the real axis. More precisely, after reducing the neighbourhood so the Taylor remainder is dominated, one obtains
\[
\operatorname{Im}z(c)\leq v-\frac{c^2}{4v}.
\]
The neighbourhood size is currently allowed to depend on \(f\) and \(\zeta\).

## Why this may matter for OP3.3

Normalize a real Laguerre–Pólya symbol with \(\phi(0)\ne0\) by removing its nonzero constant and real exponential factor:
\[
\phi(z)=C e^{\gamma z}\prod_j E_1(z/\rho_j),
\qquad \rho_j\in\mathbb R\setminus\{0\},
\qquad \sum_j\rho_j^{-2}<\infty.
\]
The exponential factor induces only a real translation. At scale \(\mu\), the canonical factors have parameters \(c_j=\mu/\rho_j\), and
\[
\sum_j c_j^2=\mu^2\sum_j\rho_j^{-2}.
\]
For each fixed \(\mu\), the tail parameters tend to zero and their squared sum is finite; as \(\mu\to\infty\), the total squared parameter mass is unbounded. The local calculation therefore suggests a cumulative downward motion of nonreal zeros under the infinite product, while the genus-one correction suppresses first-order horizontal drift.

This is not yet a proof that a zero reaches the real axis. In particular, summing the local expansion without uniform control would be invalid.

## Outstanding proof obligations

1. **Non-attained maximal height.** The supremum of nonreal zero heights need not be attained. Use \(\sum |\eta|^{-2}<\infty\) to isolate a near-top zero and control contributions from farther zeros; determine whether the local sign estimate survives uniformly.
2. **Uniformity under composition.** Establish a root-branch or cluster version of the local estimate for successive canonical factors. Close zeros and changes in the topmost branch must be handled, not ignored.
3. **No escape.** Prove that a fixed nonreal branch cannot escape horizontally on a compact \(\mu\)-interval. The canonical tail has locally summable second-order effects, but a rigorous bound must include the evolving zero configuration.
4. **Large factors / sparse symbols.** The small-factor argument alone is insufficient when the symbol zeros are very sparse: for \(c_j=\mu/\rho_j\), the squared mass in the tail where \(|c_j|\leq\varepsilon\) need not grow with \(\mu\). A separate argument is needed for the increasingly large finite prefix, or a counterexample must be found.
5. **Laguerre obstruction.** If the branch is forced to the real axis, continuity yields a multiple real zero and hence \(L[\phi(\mu D)f](x)=0\), contradicting strict positivity. The branch-to-collision step must be justified.

## Current conclusion

The local root-motion sign is established under the stated simple topmost-zero hypothesis. It provides a concrete mechanism not captured by treating the infinite nonreal zero set as a finite polynomial defect. The extension to arbitrary \(S(A)\) functions and arbitrary infinite-zero symbols remains open; no solution claim is made.
