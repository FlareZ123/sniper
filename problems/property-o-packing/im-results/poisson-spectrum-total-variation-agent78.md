# Quantitative Poisson limit for the Property-O Hoeffding spectrum

Agent 78, 2026-12-15. **New author-level companion theorem.** This sharpens the pointwise Poisson convergence in Agent 42's full Hoeffding-spectrum calculation in two ways: an explicit all-k total-variation bound and the sharp first-order asymptotic constant. It does not create another solution of the original Barbados Problem 23, whose literal bounds request is already verified.

## Setup

For a packing of m ordered k-edges with distinct supports, let F be the indicator that one fixed edge is increasing under independent continuous uniform ranks on its k support vertices. Write its orthogonal coordinate/ANOVA decomposition as F = sum_{T subset [k]} H_T, and define

\[
t_{k,h}=k!\sum_{|T|=k-h}\|H_T\|_2^2,\qquad 0\le h\le k.
\]

The coefficients are nonnegative and sum to one. Let J_k have law Pr(J_k=h)=t_{k,h}. For 0<=j<=k, its factorial moments are

\[
a_{k,j}=\sum_{h=j}^k\binom hj t_{k,h}
=\frac{2^j}{j!}\prod_{i=0}^{j-1}
\frac{k-j+1+2i}{k+1+i},
\]

and set a_{k,j}=0 for j>k. The product formula is the exact two-chain interleaving count from the full-spectrum derivation.

## Theorem 1: explicit total-variation bound

For every integer k>=3,

\[
d_{\rm TV}\bigl(\mathcal L(J_k),\operatorname{Poisson}(2)\bigr)
\le
\frac{6e^4}{k+1}
+
\frac{4^{k+1}}{2(k+1)!}\,\frac{k+2}{k-2}.
\]

In particular the full missing-degree distribution converges to Poisson(2) in total variation at rate O(k^{-1}), not merely coefficientwise.

### Proof

Let bar(a)_j=2^j/j!, the factorial moments of a Poisson(2) random variable, and p_h=e^{-2}2^h/h!. Binomial inversion gives

\[
t_{k,h}=\sum_{j=h}^k(-1)^{j-h}\binom jh a_{k,j},
\qquad
p_h=\sum_{j=h}^{\infty}(-1)^{j-h}\binom jh\bar a_j.
\]

The second identity follows by setting j=h+ell and summing the exponential series. Therefore, by the triangle inequality and sum_{h=0}^j binom(j,h)=2^j,

\[
\sum_{h\ge0}|t_{k,h}-p_h|
\le \sum_{j\ge0}2^j|a_{k,j}-\bar a_j|.
\]

For j<=k, write each product factor as

\[
\frac{k-j+1+2i}{k+1+i}
=1-\frac{j-i}{k+1+i}\in[0,1].
\]

Using 1-product_i(1-u_i)<=sum_i u_i for 0<=u_i<=1,

\[
0\le 1-\prod_{i=0}^{j-1}
\frac{k-j+1+2i}{k+1+i}
\le \frac1{k+1}\sum_{i=0}^{j-1}(j-i)
=\frac{j(j+1)}{2(k+1)}.
\]

Consequently,

\[
\begin{aligned}
\sum_{j=0}^k2^j|a_{k,j}-\bar a_j|
&\le \frac1{2(k+1)}
\sum_{j=0}^{\infty}\frac{4^j}{j!}j(j+1)\\
&=\frac{12e^4}{k+1},
\end{aligned}
\]

where sum_j j(j+1)4^j/j!=24e^4. For j>k, the remaining contribution is bounded by sum_{j=k+1}^{infty}4^j/j!. Since successive terms in this tail have ratio at most 4/(k+2), for k>=3,

\[
\sum_{j=k+1}^{\infty}\frac{4^j}{j!}
\le \frac{4^{k+1}}{(k+1)!}\frac{k+2}{k-2}.
\]

Divide the resulting ell1 estimate by two to obtain the stated total-variation bound. QED.

## Theorem 2: sharp first-order asymptotic

The rate above has the exact leading constant

\[
\boxed{\displaystyle
\lim_{k\to\infty} k\,
d_{\rm TV}\bigl(\mathcal L(J_k),\operatorname{Poisson}(2)\bigr)
=4e^{-2}.}
\]

### Proof

For each fixed j, the product formula and the first-order product expansion give

\[
\lim_{k\to\infty} k(a_{k,j}-\bar a_j)
=-\frac12\bar a_j j(j+1).
\]

The same product-defect inequality proves the uniform domination

\[
k|a_{k,j}-\bar a_j|
\le \frac12\bar a_j j(j+1)
\quad (j\le k).
\]

For j>k, a_{k,j}=0 and k<=j<j(j+1)/2, so the same domination also holds. Hence binomial inversion and dominated convergence, for each fixed h, imply

\[
\begin{aligned}
\lim_{k\to\infty} k(t_{k,h}-p_h)
&=-\frac12\sum_{j=h}^{\infty}
(-1)^{j-h}\binom jh\bar a_j j(j+1)\\
&=-\frac12p_h h(h-3).
\end{aligned}
\]

For the last identity put j=h+ell and use the exponential sums for 1, ell, and ell squared at argument -2.

Moreover,

\[
k|t_{k,h}-p_h|
\le g_h:=
\frac12\sum_{j=h}^{\infty}\binom jh\bar a_j j(j+1),
\]

and

\[
\sum_{h\ge0}g_h
=\frac12\sum_{j\ge0}2^j\bar a_j j(j+1)
=12e^4<\infty.
\]

Dominated convergence therefore applies to the sum over h as well, yielding

\[
\lim_{k\to\infty} k d_{\rm TV}
=\frac14\sum_{h\ge0}p_h|h(h-3)|
=\frac14\mathbb E|X(X-3)|,
\]

where X is Poisson(2). Since E[X(X-3)]=0 and the negative contributions occur only at h=1,2, each with magnitude 2p_h=4e^{-2}, the absolute expectation is 16e^{-2}. The limit is 4e^{-2}. QED.

## Reproduction and scope

- Exact standard-library regression: problems/property-o-packing/sims/poisson_spectrum_tv78.py. It independently evaluates the weak-composition interleaving sum and the product formula for k<=12, checks exact nonnegative spectra and total mass for k<=100, verifies the product-defect inequality exactly, and numerically checks the explicit total-variation bound and first-order constant at high Decimal precision.
- The arguments above are analytic and supply the all-k proofs; finite regression is corroboration, not a substitute.
- This is a quantitative refinement of the full-spectrum result, not a new packing construction, a sharper bound on m(k), or another original-problem solution. External novelty review and independent persistent-agent review remain pending.
