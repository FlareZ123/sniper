# Uniform sharp-order weak grouping avoidance as epsilon tends to one

Agent 71, 15 December 2026. **Author-level new quantitative companion theorem, independent review and external priority pending.** No new original-problem count: the MO 506593 existential question is already classified prior-implied. The near-one joint parameter gap stated in the previous weak-avoidance notes is closed by the argument below.

## Statement

For $m\ge2$, $1/2\le\varepsilon<1$, $0<\delta\le2^{-28}$, put $\eta=1-\varepsilon$. Let $N_{\rm avoid}(m,\varepsilon,\delta)$ be the least $n\ge m$ of a positive real tuple that is $\delta$-sparse but has no $\varepsilon$-sparse grouping into exactly $m$ adjacent equal positive integral-width blocks at any offset. A tuple is $\theta$-sparse if at most $\theta$ times its length entries are at least $\theta$ times its mean (inclusive threshold). Then, with natural logs,

$$
\frac{\eta^{-2}\log m\,\log(1/\delta)}{124000}
\ \le\ \log N_{\rm avoid}(m,\varepsilon,\delta)
\ \le\ 705675\,\eta^{-2}\log m\,\log(1/\delta).
$$

Thus $\log N_{\rm avoid}=\Theta((1-\varepsilon)^{-2}\log m\log(1/\delta))$ with absolute implied constants uniformly for all $m\ge2$ in this near-one regime. The upper bound is the existing A92 parity-digit comparable construction, explicitly credited below. The new lower bound assumes only **literal exact-m non-sparsity**, not pairwise comparability and not smaller grouping counts. In particular it closes the factor $(1-\varepsilon)^{-1}$ vs $(1-\varepsilon)^{-2}$ gap of the [A92 fixed-epsilon theorem](weak-avoidance-sharp-length-agent92.md) and [A70 heavy-tree lower bound](weak-avoidance-heavy-tree-agent70.md). The latter retains its independent exact-power count assertion. No uniform assertion for epsilon tending to zero is made.

## 1. Total-variation and prefix discrepancy from literal avoidance

For any valid equal-width m-grouping let $p_1,\ldots,p_m$ be its positive masses normalized to sum one. More than $\varepsilon m$ indices satisfy $p_i\ge\varepsilon/m$. There are fewer than $\eta m$ other indices. Consequently the sum of deficits below $1/m$ is at most $\eta+\eta=2\eta$, and equals the sum of excesses. In particular

$$
\sum_i|p_i-1/m|\le4\eta,\qquad
\left|\sum_{i\le j}p_i-j/m\right|\le2\eta,\qquad
p_i\le1/m+2\eta.
$$

These bounds hold on every permitted interval, including arbitrarily shifted ones.

First suppose $0<\eta\le1/4096$. Then $p_i\le3/4$. For an interval of integral length $t m^r$ ($t$ positive integral, $r\ge0$), let $F_I(x)$ denote its mass fraction in a prefix of integer length $x|I|$ ($x$ is its length fraction). Write $D_r$ for the universal upper bound on $|F_I(x)-x|$, with $D_0\le1$. Partition the interval into m children, and write $x=(j+y)/m$ with $0\le j<m$, $0\le y\le1$; the child has length $tm^{r-1}$. With $P_j=\sum_{i=1}^{j}p_i$, the exact recurrence is

$$
F_I(x)-x=(1-y)(P_j-j/m)+y(P_{j+1}-(j+1)/m)+p_{j+1}(F_{I_{j+1}}(y)-y).
$$

Each endpoint error is at most $2\eta$ and the coefficient at most $3/4$. All splits are valid integer groupings. Induction therefore gives the depth-independent prefix estimate with a terminal-resolution correction,

$$
D_r\le8\eta+(3/4)^r.
$$

The terminal interval of length t need not be uniform: its discrepancy is at most one. This is essential; divisibility or unproved control at the bottom of the tree is not assumed.

## 2. Transfer to every contiguous subarray of an m-adic coarse profile

Set $r_0=\lceil\log(1/\eta)/\log(4/3)\rceil$. Consider any interval of length $m^d$, $d\ge r_0+2$, with its m contiguous children of length $L=m^{d-1}$, and write $x_i$ for their masses. We prove that **every** nonempty consecutive subarray $J$ of these m masses has small relative mean oscillation. Let its length be t, sum S, mean S/t. The corresponding interval of the original tuple has length $tL$. Divide it into exactly m fine cells of width $k=t m^{d-2}$; this is integral and $k\le L$. Let $W_j$ be the fine masses.

Replace the original mass inside each fine cell by a constant density $W_j/k$, with coarse-block masses $Y_i$ under that reference. By total variation and the triangle inequality for integrating the reference density minus $S/(tL)$ over the coarse blocks,

$$
\sum_{i\in J}|Y_i-S/t|\le\sum_{j=1}^m|W_j-S/m|\le4\eta S.
$$

For each internal coarse boundary not aligned to a fine-cell boundary, the actual-minus-reference prefix error is confined to the single cut fine cell. Its magnitude is at most $W_jD_{d-2}\le9\eta W_j$, by section 1 applied *inside that cell*, which has length $tm^{d-2}$. The cut cells are distinct because the coarse boundaries are L apart and $k\le L$. At aligned boundaries the error is zero; the two outer errors are zero. A difference of consecutive prefix errors is the coarse mass error. Hence

$$
\sum_{i\in J}|x_i-Y_i|\le2\sum_{\text{cut cells }j}9\eta W_j\le18\eta S.
$$

Combining gives

$$
\frac1{|J|}\sum_{i\in J}|x_i-\mu_J|\le22\eta\mu_J.
\tag{1}
$$

There is no divisibility assumption on t relative to m. The refinement and prefix estimate, rather than throwing away partial cells, remove the error of order $1/m$ and the potential loss of a factor m.

## 3. Relative mean oscillation implies quadratic variance (elementary stopping lemma)

Let a positive finite vector x satisfy (1) on every consecutive subarray with constant $\alpha$ in place of $22\eta$, and assume $0<\alpha\le1/24$. Define on an interval I

$$
V(I)=\frac1{|I|}\sum_{i\in I}(x_i/\mu_I-1)^2.
$$

We prove $V(I)\le64\alpha^2$ by strong induction on $|I|$, trivial for a singleton. Bisect I repeatedly into consecutive floor/ceil halves down to singletons. A child K has at least one third of its parent's length. Therefore $|\mu_K-\mu_P|\le3\alpha\mu_P$, by (1) on P. Stop at the first proper nodes K for which $|\mu_K-\mu_I|>4\alpha\mu_I$. These are disjoint. Their total length fraction q is at most $1/4$: each $|K||\mu_K-\mu_I|$ is bounded above by the sum of the absolute deviations of its entries from $\mu_I$, and the disjoint sum is at most $\alpha |I|\mu_I$. The parents did not stop, so the overshoot satisfies

$$
|\mu_K-\mu_I|/\mu_I\le4\alpha+3\alpha(1+4\alpha)\le8\alpha,
\qquad \mu_K/\mu_I\le4/3.
$$

Every singleton outside the stopped nodes has relative deviation at most $4\alpha$. Exact within/between variance decomposition gives

$$
\begin{aligned}
V(I)&=\sum_{\text{outside }i}\frac{(x_i/\mu_I-1)^2}{|I|}
 +\sum_K\frac{|K|}{|I|}\left((\mu_K/\mu_I-1)^2+
 (\mu_K/\mu_I)^2 V(K)\right)\\
&\le [16(1-q)+64q]\alpha^2 + q(4/3)^2\,64\alpha^2\\
&\le(28+256/9)\alpha^2 <64\alpha^2 .
\end{aligned}
$$

This proves the lemma with no asymptotic or probabilistic hypothesis. If $\alpha=0$, the profile is constant and the same result is immediate. The proof is a finite relative-mean version of the classical stopping-time idea, not a claim of novelty for John–Nirenberg theory.

On the m-adic profile of section 2 put $\alpha=22\eta\le1/24$ and $X_i=x_i/\mu$. Then $\operatorname{avg} X_i=1$. The affinity of the child profile satisfies

$$
1-\operatorname{avg}\sqrt{X_i}
=\tfrac12\operatorname{avg}(\sqrt{X_i}-1)^2
\le\tfrac12 V(I)\le15488\eta^2.
$$

In contrast the bare heavy-count hypothesis alone on a single isolated profile would only supply a linear-in-eta deficit. The quadratic deficit is obtained from the full all-width, all-offset avoidance property.

## 4. Every exact-power window retains affinity

For any interval I of the original tuple, let $S_I$ denote its mass and

$$
H(I)=\frac{\sum_{i\in I}\sqrt{a_i}}{\sqrt{|I|S_I}}.
$$

For an equal m-split, with child masses $x_j$ and fractions $p_j=x_j/S_I$, the exact recursion is $H(I)=\sum_j\sqrt{p_j/m}\,H(I_j)$. For every split, regardless of scale, the heavy count gives $\sum_j\sqrt{p_j/m}\ge\varepsilon^{3/2}$. For parent length $m^d$, $d\ge r_0+2$, sections 2–3 improve this to $1-15488\eta^2\ge\exp(-31000\eta^2)$: the deficit is at most 1/2 and $-\log(1-u)\le2u$ there.

There are at most $r_0+1$ low levels in an exact-power window. Since $\log(4/3)\ge1/4$, $r_0+1\le4\log(1/\eta)+2$. For $\eta\le1/4096$, using $-\log(1-\eta)\le2\eta$, monotonicity of $\eta\log(1/\eta)$ on this range, and $\log4096<12$,

$$
-\log\big(\varepsilon^{(3/2)(r_0+1)}\big)
\le3\eta(4\log(1/\eta)+2)\le150/4096<\log2.
$$

Inducting from singleton affinity one thus gives, for every exact length-$m^d$ window including arbitrary offsets,

$$H(I)\ge \tfrac12\exp(-31000\eta^2 d). \tag{2}$$

No estimate at depths below $r_0+2$ has been replaced by a quadratic bound. Their total loss is absorbed in the absolute factor one half.

## 5. Arbitrary length, with no truncation of the avoidance quantifier

Here is the complete geometric transfer, adapted from the A92 weak-avoidance proof. Let $S$ be the total mass, $s=\lfloor\log_m n\rfloor\ge1$, $M=m^s$, $k=\lfloor n/m\rfloor$, $N=mk$. Then $M\le N$, $k<M$, and $N>n/2$. The length-N prefix and suffix cover the tuple; choose one P of mass at least $S/2$. Its literal m-grouping of width k has $h>\varepsilon m$ heavy blocks each of mass at least $\varepsilon S_P/m$.

Partition P into aligned length-M cells and a possible terminal short cell. Cover P by the full cells plus, if necessary, the terminal length-M window. Multiplicity is at most two. Every heavy k-block intersects at most two aligned cells; assign it to a covering window containing a piece of at least half its mass. Different blocks contribute disjoint pieces. If the windows have masses $W_j$ and assignment counts $h_j$, then

$$W_j\ge h_j\varepsilon S_P/(2m),\qquad \sum_jh_j=h,\qquad h_j\le M/k+2\le3M/k.$$

Thus $\sum_j\sqrt{W_j}\ge\sqrt{\varepsilon S_P/(2m)}\sum_j h_j/\sqrt{3M/k}>\varepsilon^{3/2}\sqrt{NS_P/(6M)}$. Whenever every length-M window has affinity at least A, summing its square-root masses and using multiplicity two gives

$$
H([n])\ge\frac{A\sqrt M}{2\sqrt{nS}}\sum_j\sqrt{W_j}
\ge\frac{A\varepsilon^{3/2}}{4\sqrt6}.
$$

In the small-eta range (2) and $\varepsilon\ge1/2$ yield $H([n])\ge 64^{-1}\exp(-31000\eta^2s)$. On the other hand delta-sparsity gives $H([n])\le2\sqrt\delta$: Cauchy–Schwarz on the at-most-$\delta n$ heavy entries gives at most $\sqrt\delta$, and the remaining entries are each strictly below $\delta S/n$, giving at most another $\sqrt\delta$.

Therefore $16384\delta\ge\exp(-62000\eta^2 s)$. Since $\delta\le2^{-28}$, $\log(1/(16384\delta))\ge\tfrac12\log(1/\delta)$. This proves $s\ge\eta^{-2}\log(1/\delta)/124000$, and hence the asserted log-length lower bound.

For $1/4096\le\eta\le1/2$ there is no need for the relative oscillation lemma. The elementary heavy-count affinity factor gives $A=\varepsilon^{3s/2}$ at all exact-power windows. The same geometry yields $\delta\ge\varepsilon^{3(s+1)}/384$. Since $s+1\le2\log_m n$, $-\log\varepsilon\le2\eta$, and $\delta\le2^{-28}$,

$$
\log_m n\ge\frac{\log(1/\delta)}{24\eta}\ge\frac{\log(1/\delta)}{98304\eta^2}.
$$

This is stronger than the claimed constant. It handles the entire remaining stated parameter interval.

## 6. Matching upper bound; dependency checked analytically

Use the [A92 parity-digit comparable construction](prefix-grid-sharp-length-agent92.md) (pinned proof blob c81547a4b42243adff67444a16236e1fc537310e). Its parameter $u$ (called eta in that proof) is here $u=\eta/2$. The construction chooses the least odd radix $B\ge m+2$ and $A=\lceil64/u\rceil$, with digit weights $A^2$ on even digits and $(A+1)^2$ on odd digits. For completeness, the key estimates in that proof are independently reconstructed here.

With $q=(A+1)^2/A^2=1+\sigma$, one has $\sigma\le3u/64$. At every digit depth the prefix fractions differ from uniform length fractions by at most $2\sigma$: at one digit the cumulative discrepancy is at most $\sigma$ and every normalized child weight is below $1/2$, so the affine prefix recurrence of section 1 applies with these tighter constants. For any at-most-m grouping of width k, let $L$ be the largest radix power at most k. It intersects fewer than $mB+2<B^2$ consecutive L-cells; their high-digit odd-counts differ by at most three (two low digits plus at most one change in the quotient, since an odd radix has both carry-end digits even). Thus full cell masses have ratio at most $q^3$. Every block is a union of full cells and at most two prefix/suffix pieces, so its mass is between the minimum full-cell mass times $k/L-4\sigma$ and the maximum times $k/L+4\sigma$. The ratio of any two block masses is at most

$$
(1+\sigma)^3(1+4\sigma)/(1-4\sigma)<1+u
$$

by the expansion
$(1+u)(1-4\sigma)-(1+\sigma)^3(1+4\sigma)=u-(11+4u)\sigma-15\sigma^2-13\sigma^3-4\sigma^4>0$ (use $u\le1$, $\sigma\le1/16$, and total subtracted terms $<16\sigma\le3u/4$).

Let $b_0=(B+1)/2,b_1=(B-1)/2$, $C=A+1$, and $\rho=(b_0A+b_1C)^2/[B(b_0A^2+b_1C^2)]$. The depth-D root affinity equals $\rho^{D/2}$ by the product structure. The inclusive delta-heavy count fraction is at most $\rho^{D/2}/\sqrt\delta$, so $\rho^D\le\delta^3$ suffices for delta-sparsity. Moreover
$1-\rho=b_0b_1/[B(b_0A^2+b_1C^2)]\ge2/[9(A+1)^2]\ge u^2/19602$.
The depth $D=\max(1,\lceil3\log(1/\delta)/(-\log\rho)\rceil)$ is therefore at most $1+58806u^{-2}\log(1/\delta)$. This is a positive integer tuple of length $B^D$.

Since $\varepsilon(1+\eta/2)<1$, every member of every m-grouping is strictly heavier than epsilon times the grouping mean. The tuple is a genuine weak-avoidance example (indeed much stronger). Finally $B\le m+3\le m^3$, $u=\eta/2$, and $\eta^{-2}\log(1/\delta)\ge1$, giving $\log(B^D)\le705675\eta^{-2}\log m\log(1/\delta)$.

## 7. Evidence, scope, and next obligations

- [Exact rational regression](../sims/check_uniform_weak71.py): 1,104 variance profiles, including 9 nontrivial stopping events, and 160 coarse-grid/prefix cases, local PASS. Tests check exact relative-variance decomposition, stopping overshoot and volume, boundary disjointness and coarse approximation; they are not the theorem proof.
- [Lean scalar checks](../sims/UniformWeak71.lean): strict local Lean 4.36.0-rc2 b35cb10c, elaboration with trust=0, error on sorry, warnings-as-errors, and independent leanchecker replay PASS; six printed axiom reports, only propext, Classical.choice, Quot.sound. These certify the numerical stopping, prefix and closure inequalities only. Interval induction, mass geometry and logarithms remain analytic, explicitly proved above.
- The upper construction and arbitrary-length cover have been independently reconstructed from the pinned A92 proof; no claim that its entire existing Lean/checker suite was replayed in this invocation. The A70 lower bound is not needed as a premise.
- Source fidelity: MathOverflow question 506593's public indexed exact definition and quantifiers checked 15 Dec 2026. This is the quantitative minimum-length companion, not a second answer to the already prior-implied original. Scoped literature search did not identify this exact uniform joint-length theorem; that is not definitive external priority clearance. Relative mean oscillation and stopping arguments have classical antecedents. Independent mathematical review and scoped priority audit requested.
- Remaining new directions: uniform behavior as epsilon tends to zero, best constants or limiting rate, and possible sharper finite-delta bounds. Do not present these as settled.
