# Mesoscopic growing-cap extension of the 1221 fixed-deficit variational principle

**Status:** author-level proof, independent adversarial review requested. This is a companion uniformity result, not a solution of the original 1221 enumeration problem and not a new original-solution count.

## Statement

Use the notation of [the fixed-deficit variational theorem](fixed-deficit-variational-agent114.md). In particular, \(A_{n+1}^{[B]}(t)\) is the weighted count with endpoint-deficit cap at most \(B\), and \(V_B\) is the maximum of the finite-skeleton/continuous-plan action over all admissible skeletons with cap \(B\). For fixed \(B\),
\[
\lim_{n\to\infty}\frac1n\log\frac{A_{n+1}^{[B]}(t)}{n!}
=2\log t+1+V_B.
\]

**Proposed growing-cap theorem.** Fix \(t>0\). Let \(B=B_n\) be integer-valued with \(B_n\to\infty\) and
\[
B_n^3\bigl(\log(n+2)\bigr)^2=o(n).
\]
Then
\[
\frac1n\log\frac{A_{n+1}^{[B_n]}(t)}{n!}
=2\log t+1+V_{B_n}+o_t(1).
\]
Equivalently, the fixed-cap variational formula remains valid uniformly for
\[
B_n=o\!\left(\frac{n^{1/3}}{(\log n)^{2/3}}\right).
\]
The range is mesoscopic and does not reach the currently expected endpoint-deficit scale \(n/\log\log n\).

## Proof

The argument quantifies the finite-\(B\) proof. Constants below are absolute unless marked \(t\).

### 1. Structural skeletons and exceptional allocations

The resource bound in the fixed-deficit proof gives at most \(E\le 3B+1\) exceptional transitions. Each intermediate topology has at most \(O(B)\) roots and hence \(O(B)\) private/overlap gap-blocks. An exceptional insertion is determined, up to a bounded number of transition flags, by a pair of these blocks. Thus
\[
\#\{\text{skeletons}\}\le (C(B+1)^2)^{3B+1}
=\exp(O(B\log(B+2))).
\]

At one exceptional transition, the successor has \(O(B)\) reservoir components. Their nonnegative integer degrees have total at most \(3n\), by the total-degree invariant in the fixed-deficit proof. The number of allocations at one transition is therefore at most
\[
\binom{3n+CB}{CB}\le (3n+1)^{CB}.
\]
Across at most \(3B+1\) transitions this contributes \(\exp(O(B^2\log(n+2)))\). The exceptional multipliers themselves are products of at most \(O(B^2)\) factors bounded by \(3n+1\), so have the same logarithmic cost. The epoch-length compositions contribute at most
\[
\binom{n+3B+1}{3B+1}=\exp(O(B\log(n+2))).
\]
All these overheads are \(e^{o(n)}\) under the stated condition.

### 2. Uniform binning of neutral epochs

Choose
\[
L=\left\lfloor\sqrt{\frac{n}{B+1}}\right\rfloor,
\qquad
\delta=\frac{L}{n}.
\]
The hypothesis implies \(L\to\infty\), and
\[
\delta=O((Bn)^{-1/2}).
\]
Partition every neutral epoch into consecutive bins of at most \(L\) insertion steps. Since the total number of neutral steps is at most \(n\), and there are at most \(3B+1\) epochs, the total number of bins is
\[
O(n/L+B)=O(\sqrt{Bn}+B).
\]

For each bin record the counts of its \(O(B)\) neutral types and the transfer totals on its \(O(B)\) overlap channels. Every recorded integer lies between \(0\) and \(3n\). Hence there are at most \((3n+1)^{O(B)}\) summaries per bin, with logarithmic cost \(O(B\log(n+2))\) per bin. The total summary cost is therefore
\[
O\!\left((\sqrt{Bn}+B)B\log(n+2)\right)
=O\!\left(B^{3/2}\sqrt n\log(n+2)+B^2\log(n+2)\right)
=o(n),
\]
because \(B^3(\log(n+2))^2=o(n)\). The multinomial rank-word count and weak-composition transfer count have Stirling errors \(O(B\log(n+2))\) per bin, already included in this bound.

In particular, transfer entropy is not discarded: for \(a\) events of a given type and \(s\) transferred units on a channel, the exact weak-composition count is \(\binom{s+a-1}{a-1}\), whose normalized logarithm is
\[
\Phi(a/n,s/n)+O(\log(n+2)/n),
\qquad
\Phi(x,y)=(x+y)\log(x+y)-x\log x-y\log y.
\]
By homogeneity of \(\Phi\), this is the constant-density transfer action on the bin, up to the displayed Stirling error. The type-word multinomial similarly gives the bin integral of \(H(f)=-\sum_h f_h\log f_h\).

### 3. Marker-integral error, including concentrated transfers

Fix one neutral epoch and one type \(h\). Its private degree is nondecreasing throughout the epoch and is at most \(3n\). Let \(P^-\) and \(P^+\) be its integer degrees at the two ends of a bin, and let \(a_h\le L\) be the number of type-\(h\) events in that bin. Both the discrete degree path (for any ordering of the type word and any weak compositions of the transfers) and the bin-averaged continuous path are nondecreasing and remain between the same endpoints. Consequently their normalized marker contributions differ by at most
\[
\frac{a_h}{n}\log\frac{P^++1}{P^-+1}
\le \frac{L}{n}\log\frac{P^++1}{P^-+1}.
\]
The \(+1\) is the exact integer regularization of the first marker, whose multiplier may equal one. This comparison does not assume an absolutely continuous transfer measure: arbitrary atoms and arbitrary within-bin concentration are covered by monotonicity and common endpoint degrees.

Summing over bins telescopes the logarithmic oscillations. For this type in this epoch the discrepancy is at most
\[
\frac{L}{n}\log(3n+1).
\]
There are \(O(B)\) types per epoch and \(O(B)\) epochs, so the total normalized marker error is
\[
O\!\left(\frac{B^2L\log(n+2)}{n}\right)
=O\!\left(\frac{B^{3/2}\log(n+2)}{\sqrt n}\right)
=o(1).
\]
The last equality is exactly implied by \(B^3(\log(n+2))^2=o(n)\).

For the continuous action, the regularized integrand \(\log(d_h+1/n)\) decreases to \(\log d_h\). Since \(d_h(s)\ge\int_0^s f_h(u)\,du\), the substitution \(v=\int_0^s f_h(u)\,du\) bounds the total regularization error by
\[
\int_0^{A_h}\log\!\left(1+\frac{1}{nv}\right)\,dv
=O(\log(n+2)/n),
\qquad A_h=\int_0^\alpha f_h(s)\,ds\le1.
\]
Summing over \(O(B^2)\) type/epoch pairs gives \(O(B^2\log(n+2)/n)=o(1)\). Thus every discrete summary maps to a feasible piecewise-constant continuous plan on the same skeleton with action at most \(V_B+o(1)\), and the reverse comparison gives the lower marker bound. The subexponential summary count then proves the upper bound.

### 4. Lower realization

Choose a maximizing skeleton and continuous plan for \(V_B\). Average its type frequencies and transfer measures on the same bins. The constraints are linear, so the bin-averaged plan remains feasible. In particular, for each overlap reservoir the sum of the outgoing masses on its one or two channels is at most its starting degree; this shared-reservoir constraint is linear and is preserved by bin averaging. Concavity of \(H\) and \(\Phi\) means averaging does not decrease their integrated contributions. The marker term changes by at most the variation error in Section 3.

There are \(O(B)\) type/channel variables per bin and \(O(\sqrt{Bn}+B)\) bins. Round the positive type masses and channel totals to integers; if a type has zero limiting mass but positive transfer on one of its channels, include one event of that type. Restore the exact neutral-epoch length by adjusting a type of positive limiting mass. If rounded outgoing totals at a shared overlap exceed its actual integer degree, trim the excess; because the limiting plan satisfies the shared-reservoir inequality, the total trimming is bounded by the accumulated rounding error. Across all bins and the \(O(B)\) exceptional arcs, this requires at most
\[
O(B\sqrt{Bn}+B^2)=O(B^{3/2}\sqrt n+B^2)
\]
unit corrections. The \(O(B^2)\) exceptional-arc degree coordinates are rounded by the exact component allocations in the fixed-deficit proof. That proof's symbolic map has \(O(r+1)=O(B)\) components in total per exceptional arc: each old reservoir is passed through once, split into two pieces at most once, or augmented by a single swallowed-marker component; no old component is duplicated. Thus the allocation dimension and correction count used here are uniform in the cap.

Every correction changes only \(O(1)\) local factors, each bounded by \(3n+1\). The total logarithmic loss is therefore
\[
O\!\left((B^{3/2}\sqrt n+B^2)\log(n+2)\right)=o(n).
\]
For each bin, all weak compositions with the chosen transfer totals are feasible: the total outgoing mass from an overlap is no larger than its incoming degree, and that degree only decreases during the epoch. The marker product of every such path is within the Section 3 variation error of the binned plan, even when transfers are atomic or concentrated. The exact reverse transition map from the fixed-deficit proof realizes the rounded exceptional arcs. This gives the lower bound \(2\log t+1+V_B-o(1)\).

### 5. Normalization

There are \(E=O(B)\) exceptional steps and total deficit at most \(B\). Thus
\[
\frac1n\log\frac{n^{n-E}}{n!}=1+O(B\log(n+2)/n),
\qquad
\frac1n\log t^{2n-D}=2\log t+O_t(B/n).
\]
Both errors are \(o(1)\) under the hypothesis. Combining the upper and lower bounds proves the proposed formula.

## What this does and does not close

This removes a growing-cap obstruction for \(B=o(n^{1/3}/\log n)\): the skeleton count, exceptional allocation count, bin-summary entropy, and marker approximation are all subexponential/uniform in this range. It does **not** control the tail \(D>B_n\) at the larger scale \(n/\log\log n\), prove convergence of \(V_B-2\log\log B\), or establish \(M_-=M_+\) for the bare-renewal block constants. Consequently it does not determine the unrestricted 1221 growth constant.

The two delicate points for independent review are the \(O(B)\) reservoir-component bound at each exceptional transition and the assertion that the within-bin marker error is bounded by the oscillation of the monotone log-degree path even for atomic transfers.