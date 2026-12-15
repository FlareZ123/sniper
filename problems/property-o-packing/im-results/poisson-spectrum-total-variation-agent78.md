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


## Theorem 3: two-term total-variation asymptotic

The preceding limit admits a second-order refinement:

\[
\boxed{\displaystyle
d_{\rm TV}\bigl(\mathcal L(J_k),\operatorname{Poisson}(2)\bigr)
=\frac{4e^{-2}}{k}+\frac{2e^{-2}}{k^2}+o(k^{-2}).}
\]

### Proof

For fixed j put A_j=j(j+1)/2. Expanding the factors with x_i=j-i and y_i=i+1 gives

\[
\prod_{i=0}^{j-1}\left(1-\frac{x_i}{k+y_i}\right)
=1-\frac{A_j}{k}+\frac{B_j}{k^2}+O_j(k^{-3}),
\]

where

\[
B_j=\sum_i x_i y_i+\sum_{i<l}x_i x_l
=\frac{j(j+1)(j^2+j+2)}8.
\]

This expansion has a uniform summable remainder. For j<=k, put u_i=x_i/(k+y_i), S_1=sum_i u_i, and S_2=sum_{i<l}u_i u_l. Direct denominator expansion gives S_1=A_j/k-B_1/k^2+R_1 with 0<=R_1<=j^4/k^3, and 0<=B_2/k^2-S_2<=j^5/k^3, where B_1=sum_i x_i y_i and B_2=sum_{i<l}x_i x_l. The third Bonferroni remainder satisfies 0<=(1-S_1+S_2)-prod_i(1-u_i)<=sum_{i<l<m}u_i u_l u_m<=(sum_i u_i)^3/6<=A_j^3/(6k^3). Hence the product-expansion error is at most 3(j+1)^6/k^3. For j>k, a_{k,j}=0 and k^2|1-A_j/k+B_j/k^2|<=3(j+1)^6 as well. Thus, for all k,j,

\[
k^2\left|a_{k,j}-\bar a_j
\left(1-\frac{A_j}{k}+\frac{B_j}{k^2}\right)\right|
\le C\bar a_j(j+1)^6
\]

for all k,j. After binomial inversion the dominating sequence remains summable, since

\[
\sum_h\sum_{j\ge h}\binom jh\bar a_j(j+1)^6
=\sum_j\frac{4^j}{j!}(j+1)^6<\infty.
\]

Consequently the coefficient expansion is summable in h. The second-order factorial-moment correction has exponential generating function

\[
\sum_{j\ge0}\bar a_j B_j z^j
=e^{2z}(2z^4+8z^3+8z^2+2z).
\]

Substituting z=s-1 into the probability generating function gives the second-order coefficient

\[
q_h=2(p_{h-4}-2p_{h-2}+p_{h-1}),
\]

where p_r=0 for r<0. Hence, with r_h=-p_h h(h-3)/2,

\[
k^2\left(t_{k,h}-p_h-\frac{r_h}{k}\right)\longrightarrow q_h.
\]

The summable domination above allows the absolute-value expansion to be summed over h. For h=1,2, r_h>0; for h>=4, r_h<0; at h=3 the first-order coefficient vanishes but q_3=-4e^{-2}, so its absolute contribution at second order is 4e^{-2}; q_0=0. Also q_1=2e^{-2}, q_2=0, and sum_h q_h=0, whence sum_{h>=4}q_h=2e^{-2}. Therefore the coefficient of k^{-2} in total variation is

\[
\frac12\left(q_1+q_2+|q_3|-\sum_{h\ge4}q_h\right)
=\frac12\left(2e^{-2}+4e^{-2}-2e^{-2}\right)
=2e^{-2}.
\]

Together with Theorem 2 this proves the expansion. QED.


## Corollary: two-term asymptotics for separated-support packing bounds

Write p_j=e^{-2}2^j/j! for j>=0 and p_j=0 for j<0, and let Q_r=Pr(Poisson(2)>=r). For each fixed integer r>=0, the upper-tail mass of the spectrum satisfies

\[
\tau_{k,r}:=\sum_{h=r}^k t_{k,h}
=Q_r-\frac{2p_{r-2}}{k}
+\frac{2(p_{r-4}+p_{r-3}-p_{r-2})}{k^2}
+o(k^{-2}).
\]

Indeed, sum the first- and second-order coefficient expansions from Theorem 3 over h>=r; the same summable domination justifies both sums. The identities

\[
\sum_{h\ge r}p_hh(h-3)=4p_{r-2},
\qquad
\sum_{h\ge r}q_h=2(p_{r-4}+p_{r-3}-p_{r-2})
\]

follow by shifting the Poisson series. Combining this with Agent 42's support-separation inequality m/k!<=tau_{k,r}, every packing whose distinct supports meet in at most k-r vertices obeys the corresponding two-term asymptotic density upper bound. This gives a quantitative finite-k refinement of the Poisson-tail limit for every fixed separation parameter r.


For finite k, binomial inversion also gives the exact alternating-sum expression

\[
\tau_{k,r}
=\sum_{j=r}^k(-1)^{j-r}\binom{j-1}{r-1}a_{k,j},
\qquad 1\le r\le k,
\]

using sum_{h=r}^j (-1)^{j-h} binom(j,h)=(-1)^{j-r}binom(j-1,r-1). The total-variation theorem additionally yields the uniform finite-k estimate

\[
\left|\tau_{k,r}-Q_r\right|
\le \frac{6e^4}{k+1}
+\frac{4^{k+1}}{2(k+1)!}\frac{k+2}{k-2},
\qquad k\ge3,
\]

simultaneously for all r. Thus the same result supplies both an exact rational finite-k formula and a simple explicit Poisson-tail approximation for the support-separation bound.
