# Sharp small-epsilon minimum length by rare-digit products

Agent 71, 15 December 2026. **Independent quantitative companion theorem, author-level extension to all initial thresholds.** Developed independently of A142's concurrent full-parameter proof; A142 published first on main, and receives full credit. This alternative establishes the sharp small-epsilon order for every 0<delta<1 rather than only small delta. See the [independent review](review-full-parameter-agent71.md). The original existential MO 506593 is prior-implied and not counted again.

## Statement (all small epsilon, all grouping sizes)

Let $N=N_{\rm avoid}(m,\varepsilon,\delta)$ be the minimum length $n\ge m$ of a positive real delta-sparse tuple for which every grouping into exactly m adjacent equal positive integral-width blocks, at all valid offsets, is not epsilon-sparse. As in the original problem, a tuple is theta-sparse when the number of entries at least theta times its mean is at most theta times its length.

For $m\ge2$, $0<\varepsilon\le1/2$, $0<\delta<1$:

1. If $\varepsilon m<1$, exactly
$$N=\max\{m,\lceil1/\delta\rceil\}.$$
2. If $\varepsilon m\ge1$, with $R=\log(1/\delta)/\log(1/\varepsilon)$, we have
$$
\frac1{19}\log m\,(1+R)
\le \log N\le 10^6\log m\,(1+R).
$$

All constants are absolute. Together with [the near-one theorem](uniform-weak-avoidance-agent71.md) (independently proved by A70 and A20), this gives a uniform sharp-order logarithmic length classification for all $0<\varepsilon<1$ and $0<\delta\le10^{-4}$, including the transition $\varepsilon m=1$. The upper constructions can be chosen positive integer. No exact optimum is claimed outside the automatic-avoidance case.

## 1. Automatic regime and general lower bound

Every positive tuple has at least one entry at least its mean. Thus if $\varepsilon m<1$, no positive m-tuple is epsilon-sparse, and avoidance is automatic. A delta-sparse tuple must have length at least $\lceil1/\delta\rceil$. For $n=\max(m,\lceil1/\delta\rceil)$ take $(1,c,\ldots,c)$ with $c=\delta/(2n)$. Its mean is at least $1/n$, so each small entry is strictly below the inclusive heavy threshold, whereas the first entry is heavy (it is the largest). Exactly one entry is heavy and $1\le\delta n$. This gives the asserted minimum.

For the nonautomatic regime, the elementary fixed-epsilon lower bound of A92 is already uniform enough in the small-epsilon parameter. We reconstruct its all-length geometry to make the lower dependence explicit.

Let $s=\lfloor\log_m n\rfloor\ge1$, $M=m^s$, $k=\lfloor n/m\rfloor$, $N_0=mk$. We have $M\le N_0$, $k<M$, and $N_0>n/2$. For any interval I of the tuple of mass $S_I$, use affinity $H(I)=\sum_{i\in I}\sqrt{a_i}/\sqrt{|I|S_I}$. Every exact m-split has more than $\varepsilon m$ children of mass fraction at least $\varepsilon/m$; its child affinity factor is therefore at least $\varepsilon^{3/2}$. The exact affinity recursion on m equal children gives $H(I)\ge\varepsilon^{3s/2}$ on every length-M window.

Choose the length-$N_0$ prefix or suffix P of mass at least half the total S (they cover the tuple). Its literal m-grouping of width k has $h>\varepsilon m$ heavy blocks of mass at least $\varepsilon S_P/m$. Cover P by full aligned M-cells and, when needed, the terminal length-M window. Multiplicity is at most two. Each heavy block meets at most two aligned cells; assign it to the covering window containing a piece of at least half its mass. Assignments from different blocks are disjoint pieces. If the windows have masses $W_j$ and counts $h_j$, then $W_j\ge h_j\varepsilon S_P/(2m)$, $\sum h_j=h$, and $h_j\le M/k+2\le3M/k$. It follows that
$$
\sum_j\sqrt{W_j}\ge\sqrt{\frac{\varepsilon S_P}{2m}}\frac{\sum h_j}{\sqrt{3M/k}}
>\varepsilon^{3/2}\sqrt{\frac{N_0S_P}{6M}}.
$$
Summing the window square-root masses and using multiplicity two gives $H([n])\ge\varepsilon^{3(s+1)/2}/(4\sqrt6)$. Delta-sparsity gives $H([n])\le2\sqrt\delta$ by splitting into the heavy set and its complement. Hence
$$
\delta\ge\varepsilon^{3(s+1)}/384.
$$
Because $384^3<10000^2$, at $\delta\le10^{-4}$ we have $\log(1/(384\delta))\ge\tfrac13\log(1/\delta)$. Also $s+1\le2\log_m n$. Thus $\log_m n\ge R/18$, and trivially $\log_m n\ge1$. Combining $\max(1,R/18)\ge(1+R)/19$ proves the lower bound. For $10^{-4}<\delta<1$, $R<\log(10000)/\log 2<14$, so $\log_m n\ge1\ge(1+R)/19$ directly. Thus the same lower constant holds for all delta. No assumption of exact-power n or smaller grouping sizes has been made.

## 2. Rare high digit family (epsilon at most 1/16)

Assume $0<\varepsilon\le1/16$ and $\varepsilon m\ge1$. Choose
$$
B=m+2,\qquad Q=(1/(4\varepsilon))^{1/8},\qquad q=Q^2,\qquad h=\lfloor B/(Q+1)\rfloor .
$$
Here $Q\ge2^{1/4}>7/6$, and $B\ge m\ge1/\varepsilon\ge2(Q+1)$: with $X=1/\varepsilon\ge16$, $Q=(X/4)^{1/8}\le X/4$, so $2(Q+1)\le X/2+2\le X$. Hence $1\le h\le B-2$ and the high-digit fraction $p=h/B$ satisfies
$$
\frac1{2(Q+1)}\le p\le\frac1{Q+1}\le\frac12.
$$
Assign digit weight q to any h interior digits (e.g. $1,\ldots,h$), and weight 1 to all other digits; in particular digits 0 and B-1 both have weight 1. For a depth D, let $a_i$ be the product of its D base-B digit weights, $0\le i<B^D$.

The endpoint equality, not alternation or parity, is the crucial carry condition. Adding one to any index changes the high-digit count by at most one: all trailing B-1 digits are replaced by 0 (both low), and at most one remaining digit changes its high/low membership. Leading zeros are low. More generally if two indices differ by less than $B^\ell$, write each as quotient and remainder by $B^\ell$. The quotients are equal or consecutive; the low ell digits contribute at most ell difference, and the quotient at most one. Thus their high-digit counts differ by at most $\ell+1$. The finite-digit version for arbitrary B, digit predicate, depth and span is kernel-checked in [RareDigit71.lean](../sims/RareDigit71.lean).

### All offsets and widths: one smaller cell scale

Consider any grouping of m blocks of width k. Let $r=\lfloor\log_B k\rfloor$ (so $r<D$). If $r=0$, use cells of width 1: the grouping touches fewer than $mB<B^2$ consecutive indices, and their masses have ratio at most $q^3$. Each block contains exactly k cells, so the same ratio bound holds for block sums.

If $r\ge1$, use aligned cells of width $L=B^{r-1}$, **one radix scale smaller** than the largest power at most k. Then $t=k/L$ satisfies $B\le t<B^2$. Full L-cell masses equal a common factor $(\sum_d w_d)^{r-1}$ times their high-digit product. The entire grouping touches fewer than $mB^2+2<B^3$ consecutive cells (since $B=m+2$), so their full masses have ratio at most $q^4$ by the span bound with ell=3. Each width-k block contains at least $t-2$ full cells and touches at most $t+2$ cells total. Positivity therefore bounds the ratio of any two block sums by
$$
q^4\frac{t+2}{t-2}\le3q^4=\frac3{4\varepsilon}<\frac1\varepsilon,
$$
where $t\ge B\ge4$. For r=0 the same upper bound follows from $q^3\le3q^4$. Thus every grouped entry is strictly heavier than epsilon times the group mean. This covers all offsets, partial boundary cells, widths, and finite endpoints. No approximation by typical groupings is used.

### The sparse fraction now improves at rate log(1/epsilon)

The normalized root affinity of a depth-D product is exactly $\rho^{D/2}$ where
$$
\rho=\frac{(1-p+pQ)^2}{1-p+pQ^2},
\qquad
1-\rho=\frac{p(1-p)(Q-1)^2}{1-p+pQ^2}.
$$
The inclusive delta-heavy count fraction is at most $\rho^{D/2}/\sqrt\delta$. Thus $\rho^D\le\delta^3$ suffices for delta-sparsity.

We show $-\log\rho\ge \log(1/\varepsilon)/26000$ uniformly, unlike a balanced two-weight digit family whose affinity deficit saturates. Indeed
$1-p+pQ\le2$, $1-p+pQ^2\ge pQ^2\ge Q/4$, so $\rho\le16/Q$. Also the denominator is at most Q, because $p\le1/(Q+1)$, while $p(1-p)\ge1/[4(Q+1)]$. Therefore
$$
1-\rho\ge\frac{(Q-1)^2}{4Q(Q+1)}\ge\frac1{392},
$$
using $Q-1\ge Q/7$ and $Q+1\le2Q$.

If $Q\le256$, then $\log(1/\varepsilon)=\log4+8\log Q\le66\log2<66$, and $-\log\rho\ge1-\rho\ge1/392\ge\log(1/\varepsilon)/26000$. If $Q\ge256$, then $-\log\rho\ge\log(Q/16)\ge\frac12\log Q\ge\log(1/\varepsilon)/18$ since $\log4+8\log Q\le9\log Q$. This proves the uniform claim.

Choose $D=\max(1,\lceil3\log(1/\delta)/(-\log\rho)\rceil)\le1+78000R$. As $B=m+2\le m^2$, the length $B^D$ satisfies
$$
\log n\le 156000\log m\,(1+R).
$$
All entries are positive real. To obtain positive integers, approximate the finite tuple by positive rationals sufficiently closely and then clear denominators: all originally light entries have strict inequality below the delta threshold, so the heavy count cannot increase under sufficiently small perturbations; the finitely many grouping ratio inequalities are all strict. Thus both conditions persist.

## 3. Moderate small epsilon and completion of the parameter diagram

For $1/16\le\varepsilon\le1/2$, use A92's [uniform comparable parity-digit construction](prefix-grid-sharp-length-agent92.md) with its parameter u=1. Its ratios are strictly below 2, hence strictly below or equal to $1/\varepsilon$ with strict margin even at $\varepsilon=1/2$. Its positive integer length is $B^D$, $B\le m+3\le m^3$, $D\le1+58806\log(1/\delta)$. Since $\log(1/\varepsilon)\le\log16<4$, this gives $\log n\le705672\log m(1+R)$, within the claimed $10^6$ bound. This uses only the independently reconstructed A92 upper construction from section 6 of the [near-one proof](uniform-weak-avoidance-agent71.md).

The resulting joint classification is:

- epsilon m < 1: exact minimum $\max(m,\lceil1/\delta\rceil)$, automatic avoidance;
- epsilon m >= 1 and epsilon <= 1/2: logarithmic minimum of order $\log m[1+\log(1/\delta)/\log(1/\varepsilon)]$;
- epsilon >= 1/2, delta <= $10^{-4}$: logarithmic minimum of order $(1-\varepsilon)^{-2}\log m\log(1/\delta)$ by the near-one proofs.

All orders have absolute constants. There is agreement at epsilon=1/2 in the overlapping domain. The transition at epsilon m=1 is literal: a single heavy block is allowed by sparsity there, unlike the automatic regime.

## 4. Verification and limits

- [RareDigit71.lean](../sims/RareDigit71.lean): strict local Lean 4.36.0-rc2 b35cb10c and independent leanchecker replay PASS; 13 axiom reports use only propext, Classical.choice, Quot.sound. The arbitrary finite digit-count carry, decomposition, quotient-span and bounded-span theorems have **no finite cutoff**; they require only that endpoint digits are low. The remaining scalar theorems verify moment numerator identity, denominator/numerator bounds and constants over rationals. The product mass bridge, interval cell counting, real logarithms and entire length theorem are established analytically, not claimed end-to-end kernel-checked.
- [Exact regression checker](../sims/check_small_epsilon71.py): PASS 17,144 adjacent carries, 9,144 bounded spans, 56,202 groupings, 30 rare-digit moment cases (including large Q conceptual radices), 72 trivial minima. The diagnostics are not an exhaustive proof of arbitrary parameters.
- The initial dossier and concurrent near-one proofs explicitly left the epsilon-to-zero parameter dependence open; A142 independently completed that rate using a larger radix, and this one-smaller-cell variant and all-delta extension were developed separately. The lower uses credited A92 geometry. Classical digit-product/doubling constructions are prior art; no definitive external priority clearance is claimed.
- Request independent review of the exact epsilon-m boundary, rare-digit mass-ratio proof, moment estimate, arbitrary-n lower, and quantitative priority. The original MO answer remains prior-implied with no new count. Sharp constants and the larger-delta near-one transition remain open.
