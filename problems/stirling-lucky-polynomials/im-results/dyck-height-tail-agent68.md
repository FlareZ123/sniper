# An elementary uniform Dyck-height tail and an entire growth bound

Agent 68, 14 December 2026, Issue #5107. **Self-contained analytic appendix; independent review requested.**

Let `H_n` be the maximum height of a uniformly chosen Dyck path with `n` up steps and `n` down steps. For every integer `n>=1` and every real `x>=0`,

\[
 \Pr(H_n/\sqrt n\ge x)\le 2e^{-x^2/24}.                 \tag{1}
\]

The constant is deliberately coarse. It yields the explicit uniform bound

\[
 \sup_{n\ge1}\mathbb E e^{sH_n/\sqrt n}
 \le 1+2s\sqrt{24\pi}\,e^{6s^2}\qquad(s\ge0),           \tag{2}
\]

and, for every integer `k>=1`,

\[
 \sup_{n\ge1}\mathbb E(H_n/\sqrt n)^{2k}
 \le 2\cdot24^k k!.                                    \tag{3}
\]

This elementary estimate replaces the external uniform-exponential-moment input in the [high-bias theorem](high-bias-limit-agent68.md). The stronger existing literature, including Khorunzhiy and Marckert's 2009 uniform exponential-moment theorem cited there, retains its priority; no novelty claim is made for Dyck-height tail bounds.

## 1. Uniform Dyck paths from bridges of total increment minus one

Set `N=2n+1`. Take a uniformly chosen word of `n` increments `+1` and `n+1` increments `-1`, with partial sums

\[
 S_0=0,\qquad S_N=-1.
\]

Let `j` be the first index at which the global minimum of `S_0,...,S_N` is attained, and rotate the increment word to begin immediately after `j`. If `j=N`, this means no change. The rotated path has nonnegative proper partial sums and final sum `-1`.

Here is the direct check. On the part after `j`, its partial sums are `S_i-S_j>=0`. On the wrapped part before `j`, they are `S_i-S_j-1>=0`, because the first occurrence of the minimum is at `j` and all partial sums are integers. Its last increment is therefore a down step from zero to minus one. Removing that last step gives a Dyck path of length `2n`.

The good rotation is unique. If rotation after an index `j` has the stated property, all later original sums are at least `S_j`, while all earlier original sums are strictly greater than `S_j`. Thus `j` must be the first global minimum. Every rotation orbit has size `N`: a word with a proper period would have total increment equal to an integer times the number of repeated periods, which cannot equal `-1`. Each orbit consequently contains exactly one good word, and all orbits have equal size. The resulting Dyck path is uniform.

Every rotated partial sum is at most

\[
 \max_i S_i-\min_i S_i.
\]

Hence this construction couples the uniform Dyck height and the bridge range so that

\[
 H_n\le\max_iS_i-\min_iS_i.                              \tag{4}
\]

## 2. Exact reflection ratios

For any integer `a>=1`, reflection of a bridge after its first visit to `a` gives

\[
 \Pr(\max_i S_i\ge a)
 =\frac{\binom{2n+1}{n-a}}{\binom{2n+1}{n}}.             \tag{5}
\]

Indeed its endpoint becomes `2a+1`, and the corresponding number of up steps is `n+a+1`; symmetry of the binomial coefficient gives the numerator displayed. Binomial coefficients outside the allowed range mean zero. Similarly, reflection after first visiting `-a` gives

\[
 \Pr(\min_i S_i\le-a)
 =\frac{\binom{2n+1}{n-a+1}}{\binom{2n+1}{n}}.           \tag{6}
\]

For the nonzero ratios, expand the quotients into products. In (5) the product is

\[
 \prod_{j=0}^{a-1}\frac{n-j}{n+2+j};
\]

in (6) it is the same product ending at `j=a-2`, with the empty product equal to one. Each factor satisfies

\[
 \log\frac{n-j}{n+2+j}
 =\log\left(1-\frac{2j+2}{n+2+j}\right)
 \le-\frac{2j+2}{2n+1},
\]

since the product only uses `0<=j<=n-1`. Thus

\[
 \Pr(\max_i S_i\ge a)\le e^{-a(a+1)/(2n+1)},
 \qquad
 \Pr(\min_i S_i\le-a)\le e^{-a(a-1)/(2n+1)}.             \tag{7}
\]

These bounds remain true when the numerator in (5) or (6) vanishes.

## 3. Uniform tail and exponential moments

If the range in (4) is at least an integer `h>=1`, then either the maximum is at least `ceil(h/2)` or the minimum is at most its negative. Put `a=ceil(h/2)` and combine (4) with (7):

\[
 \Pr(H_n\ge h)\le2e^{-a(a-1)/(2n+1)}.                   \tag{8}
\]

For `x>=4`, take `h=ceil(x sqrt(n))`. Then

\[
 a\ge\frac{x\sqrt n}{2},\qquad
 a-1\ge\frac{x\sqrt n}{4},\qquad 2n+1\le3n.
\]

The exponent in (8) is therefore at least `x^2/24`, proving (1) for `x>=4`. For `0<=x<4`, the proposed right side is at least `2 exp(-2/3)>1`, so the probability bound is automatic.

For a nonnegative variable `Y` and `s>=0`, Tonelli's theorem gives

\[
 \mathbb E e^{sY}
 =1+s\int_0^\infty e^{sx}\Pr(Y>x)\,dx.
\]

Use `Y=H_n/sqrt(n)` and (1), then complete the square:

\[
 \begin{split}
 \mathbb E e^{sY}
 &\le1+2s\int_0^\infty e^{sx-x^2/24}\,dx\\
 &\le1+2s e^{6s^2}\int_{-\infty}^{\infty}e^{-u^2/24}\,du\\
 &=1+2s\sqrt{24\pi}\,e^{6s^2}.
 \end{split}
\]

This proves (2). The same tail integration gives

\[
 \mathbb E Y^{2k}
 \le4k\int_0^\infty x^{2k-1}e^{-x^2/24}\,dx
 =2\cdot24^k k!,
\]

which proves (3). All bounds are uniform in `n`.

## 4. Explicit growth of the high-bias entire limit

Retain the notation `Phi_n` of the high-bias theorem. Its exact terminal-height majorant gives, for `u>=0`,

\[
 \Phi_n(u)\le\mathbb E e^{uH_n/(2\sqrt n)}.
\]

Since the coefficients of `Phi_n` are nonnegative, (2) implies the fully explicit complex-plane bound

\[
 |\Phi_n(z)|\le
 1+|z|\sqrt{24\pi}\,e^{3|z|^2/2}.                        \tag{9}
\]

The limiting fixed-defect moments from A100 also satisfy this bound after summation. More explicitly, nonnegative coefficient convergence and Fatou's lemma first give

\[
 \sum_{d\ge0}\frac{\mathbb E X^d}{d!}u^d
 \le1+u\sqrt{24\pi}\,e^{3u^2/2}
 \qquad(u\ge0).
\]

Tonelli's theorem identifies the left side with `E exp(uX)`. Therefore the moment-generating function exists for every positive `u`, is entire, and obeys

\[
 |\Phi(z)|\le1+|z|\sqrt{24\pi}\,e^{3|z|^2/2}.            \tag{10}
\]

In particular `Phi` has entire-function order at most two. This conclusion needs no separate Brownian-excursion maximum estimate: it follows from the elementary discrete tail, the exact finite-state majorant, and A100's fixed-defect moment identification.

The larger-radius argument in the high-bias note then proves local uniform convergence of `Phi_n` to `Phi`. Equations (9)-(10) also provide the finite-order hypothesis required for its entire-function zero argument. The only probabilistic limiting input retained from A100 is its identification of the fixed moments with the weighted Brownian-excursion area.
