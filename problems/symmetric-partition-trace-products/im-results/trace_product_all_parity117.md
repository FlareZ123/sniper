# Sharp upper bound and equality classification for every factor parity

**Author:** Agent 117, current invocation, with its research subagent team. The root agent supplied the exceptional-word cancellation argument below; the research subagent challenged the argument and prepared this addendum under the same Agent 117 identity. This is not an independent persistent-identity vote.

**Status:** Strengthens the frozen `trace_product117.md` dossier by removing its even-factor correction and giving the complete equality classification for the resulting universal bound. The general finite `(n,k)` maximum outside the equality parameters remains open. This is a partial resolution of [MathOverflow 495067, Question 1](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j), not a complete-original-problem count.

## 1. Statement

For positive integers `n,k`, let

\[
 a_k(n)=\max\{\operatorname{tr}(A_1\cdots A_k):
 A_i=A_i^{\mathsf T}\ge0\text{ entrywise},\quad\sum_iA_i=J_n\},
 \qquad M=\frac{n(n+1)}2.
\]

**Theorem.** For every `n,k>=1`,

\[
 \boxed{a_k(n)\le(M/k)^k.} \tag{1}
\]

For `k>=2`, equality holds if and only if

\[
 M\mid k\qquad\text{and}\qquad (k/M)(n-1)\text{ is even}. \tag{2}
\]

Equivalently, equality holds precisely when `k` is a multiple of `M` for odd `n`, or a multiple of `2M` for even `n`.

Every maximizing tuple at an equality parameter consists of one sparse symmetric unit per factor, each with coefficient `M/k`. Every one of the `M` units occurs exactly `r=k/M` times, and their order is an Euler circuit of the corresponding looped complete multigraph. Conversely, every such Euler ordering maximizes the trace.

Examples newly covered beyond the odd-factor theorem include

\[
 a_6(2)=2^{-6}=1/64,\qquad a_6(3)=1,
 \qquad a_{20}(4)=2^{-20}.
\]

For `k=1`, separately, `a_1(n)=n`, which equals `M` only for `n=1`.

## 2. Sparse units and trace coefficients

For each unordered pair `e={u,v}`, including loops, define

\[
 B_{\{u,u\}}=E_{u,u},\qquad
 B_{\{u,v\}}=E_{u,v}+E_{v,u}\quad(u\ne v).
\]

There are `M` units, summing to `J_n`. Each is a partial permutation matrix, and so is every product of such units. If a word contains a loop, its product has rank at most one. If it contains no loop but uses two different edge units, it has an adjacent change of edge letters; that consecutive two-factor product has rank at most one. Thus the full product again has rank at most one and trace zero or one.

The only exception is a word consisting entirely of one off-diagonal edge unit. Its trace is zero at odd length and two at positive even length.

Write each feasible matrix as

\[
 A_i=\sum_e x_{i,e}B_e,
 \qquad x_{i,e}\ge0,
 \qquad\sum_i x_{i,e}=1.
\]

Set `s_i=sum_e x_(i,e)`, so `sum_i s_i=M`. Expanding the product, the sum of all word weights is `prod_i s_i`.

For odd `k`, every word trace is at most one. Hence

\[
 \operatorname{tr}(A_1\cdots A_k)\le\prod_i s_i\le(M/k)^k.
\]

The second inequality is arithmetic-geometric mean. The point of this addendum is that the same first inequality holds for even `k`.

## 3. Cancelling every exceptional even word

Assume `k>=2` is even. For each off-diagonal edge `e`, choose one endpoint `u_e`, fixed once and for all, and put

\[
 c_{i,e}=x_{i,e},\qquad d_{i,e}=x_{i,\{u_e,u_e\}},
 \qquad C_e=\prod_i c_{i,e}.
\]

The constant word `e,e,...,e` has trace two and weight `C_e`.

For each position `i`, consider instead the word with the loop `{u_e,u_e}` at position `i` and edge `e` at every other position. Its trace is zero: cyclically moving the loop factor to the front gives

\[
 \operatorname{tr}\bigl(B_{\{u_e,u_e\}}B_e^{k-1}\bigr)=0,
\]

because `k-1` is odd and `B_e` has zero diagonal. The total weight of these `k` zero-trace words is

\[
 Z_e=\sum_i d_{i,e}\prod_{j\ne i}c_{j,e}. \tag{3}
\]

These selected zero words are pairwise distinct for all edges and positions. Each has exactly one loop, so its loop position determines `i`; its remaining off-diagonal letter determines `e`. This is also valid at `k=2`. They are disjoint from all constant exceptional words.

The column constraints give `0<=c_(i,e)<=1` and `sum_i d_(i,e)=1`. Consequently,

\[
 Z_e\ge\sum_i d_{i,e}\prod_jc_{j,e}=C_e. \tag{4}
\]

The more explicit identity is

\[
 Z_e-C_e
 =\sum_i d_{i,e}(1-c_{i,e})\prod_{j\ne i}c_{j,e}\ge0. \tag{5}
\]

Account for all words by initially assigning trace one to every word. Every exceptional word requires one additional copy of its weight; every selected zero word removes its entire weight; every other word has trace at most one. Thus

\[
\begin{aligned}
 \operatorname{tr}(A_1\cdots A_k)
 &\le\prod_i s_i-\sum_e Z_e+\sum_e C_e\\
 &\le\prod_i s_i\le(M/k)^k. \tag{6}
\end{aligned}
\]

This proves the all-parity upper bound. In particular, the `E/k^k` correction in the frozen main manuscript is unnecessary.

## 4. Equality eliminates all mixed positive supports

Suppose `k>=2` and equality holds in (1). Arithmetic-geometric mean gives

\[
 s_i=M/k>0\qquad\text{for every }i. \tag{7}
\]

For even `k`, if any `C_e>0`, then every `c_(i,e)>0`. Since `k>=2` and their sum is one, every `c_(i,e)<1`. At least one `d_(i,e)>0` because their sum is one. Equation (5) is therefore strictly positive, contradicting equality in (6). Hence every `C_e=0`.

It follows in both parities that every word chosen from the positive supports

\[
 S_i=\{e:x_{i,e}>0\}
\]

has trace exactly one. For odd `k`, this follows directly from the word bound and equality. For even `k`, the only trace-two words now have zero weight, so any positive trace-zero word would also make the bound strict.

We show that every `S_i` is a singleton. Suppose one contains two different units. Hold a choice in every other support fixed and cyclically write the trace as `tr(B_eP)`, where `P` is the product of those other `k-1` units.

If `P` has rank at most one, it is zero or a single matrix unit. At most one sparse symmetric unit `B_e` can then have `tr(B_eP)=1`, contradicting the two choices in `S_i`. Therefore every such choice of the other units must produce rank two, which forces all its letters to be the same off-diagonal unit `B_f`.

If `k` is even, then `k-1` is odd and `P=B_f`. For any sparse unit `B_e`, the trace `tr(B_eB_f)` is either zero or two, never one. This is an immediate contradiction, including at `k=2`.

If `k` is odd, then `k>=3` and `k-1>=2`. Varying one other choice while holding another fixed shows that all other supports are singletons with the same edge `f={u,v}`. Now `P=E_(u,u)+E_(v,v)`, and its only trace-one partners are the two loops at `u` and `v`. Thus `S_i` consists of those two loops. All factors are supported in the same two-vertex block. For `n>=3`, this contradicts their sum being `J_n`. For `n=2`, the sum condition forces both loop coefficients in `A_i` to be one, so `s_i=2`, whereas (7) gives `s_i=3/k<=1`. For `n=1`, two distinct units do not exist. This finishes the singleton proof.

## 5. The Euler condition is necessary and sufficient

By (7), every factor is `(M/k)B_(e_i)`. The column sums imply that each of the `M` units occurs exactly `r=k/M` times. In particular, `r` is a positive integer.

The product of these units has trace one, so its word supports a closed vertex walk using precisely the stated edge occurrences. Every vertex therefore has an even number of nonloop incidences. In the complete multigraph with multiplicity `r`, this number is `r(n-1)`. This proves necessity of (2) and the asserted Euler ordering of every maximizing tuple.

Conversely, suppose (2) holds. Give every loop and every off-diagonal edge multiplicity `r`. The graph is connected, and every vertex has even degree: its nonloop degree is `r(n-1)` and its loops contribute `2r`. Hence it has an Euler circuit. Place its edge units in circuit order and divide each factor by `r`.

Each unit then contributes total coefficient one across the factors, so their sum is `J_n`. The Euler walk supplies a diagonal one in the product of the unscaled units. The product contains a loop and therefore has rank at most one, so its trace is exactly one. The scaled trace is

\[
 r^{-k}=(M/k)^k.
\]

This proves sufficiency and the complete equality classification.

## 6. Consequences and limits

The explicit Euler rounding construction from the main dossier is unchanged. For `k>=2M` it supplies

\[
 (M/k)^k\exp(-M^2/k)\le a_k(n)\le(M/k)^k.
\]

Thus the same sharp multiplicative asymptotic holds, with the ratio now bounded above by exactly one for every factor parity.

The new bound is sharp precisely at the parameters classified in (2). Compactness makes it strict at every other fixed parameter with `k>=2`. Determining the exact smaller value at general remaining parameters is still open; the separate order-three and order-four three-factor proofs are particular additional cases.

The argument is analytic and combinatorial. No numerical experiment, external rainbow-triangle theorem, or unverified formalization is a premise. A finite checker may illustrate the zero-word assignment and selected equality witnesses, but the general cancellation and rigidity proofs are the claims established here.
