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
B_n^3\bigl(\log(n+2)\bigr)^3=o(n).
\]
Then
\[
\frac1n\log\frac{A_{n+1}^{[B_n]}(t)}{n!}
=2\log t+1+V_{B_n}+o_t(1).
\]
Equivalently, the fixed-cap variational formula remains valid uniformly for
\[
B_n=o\!\left(\frac{n^{1/3}}{\log n}\right).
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

Put
\[
\delta=\frac{1}{(B+1)^2(\log(n+2))^2},
\qquad L=\lfloor \delta n\rfloor.
\]
The hypothesis implies \(L\to\infty\). Partition every neutral epoch into consecutive bins of at most \(L\) insertion steps. Since the total number of neutral steps is at most \(n\), and there are at most \(3B+1\) epochs, the total number of bins is
\[
O(n/L+B)=O(B^2\log^2(n+2)).
\]

For each bin record the counts of its \(O(B)\) neutral types and the transfer totals on its \(O(B)\) overlap channels. Every recorded integer lies between \(0\) and \(3n\). Hence there are at most \((3n+1)^{O(B)}\) summaries per bin, and the total logarithmic summary cost is
\[
O(B^3\log^3(n+2))=o(n).
\]
The multinomial rank-word count and the weak-composition transfer count have Stirling error \(O(B\log(n+2))\) per bin, already covered by the same bound. In particular, the transfer entropy is not discarded: for \(a\) events of a given type and \(s\) transferred units on a channel, the exact weak-composition count is \(\binom{s+a-1}{a-1}\), whose normalized logarithm is
\[
\Phi(a/n,s/n)+O(\log(n+2)/n),
\quad
\Phi(x,y)=(x+y)\log(x+y)-x\log x-y\log y.
\]
By homogeneity of \(\Phi\), this is exactly the integral of the constant-density transfer action on the bin, up to the displayed Stirling error. The type-word multinomial similarly gives the bin integral of \(H(f)=-\sum_h f_h\log f_h\).

### 3. Marker-integral error, including concentrated transfers

Fix one neutral epoch and one type \(h\). Its private degree is nondecreasing throughout the epoch and is at most \(3n\). In a bin, the type-\(h\) frequency mass is at most \(L/n\le\delta\). Any two admissible within-bin degree paths with the same boundary degrees therefore change the normalized marker integral by at most
\[
\delta\,
\operatorname{osc}_{\rm bin}\log(P_h+1).
\]
This bound allows arbitrary concentration or atoms in the transfer measure: it uses only monotonicity and the common bin endpoints. Summing over bins telescopes the logarithmic oscillations, giving at most
\[
\delta\log(3n+1)
\]
for this type in this epoch. There are \(O(B)\) types per epoch and \(O(B)\) epochs, so the total normalized marker error is
\[
O(B^2\delta\log(n+2))=O(1/\log(n+2))=o(1).
\]
Thus every discrete summary maps to a feasible piecewise-constant continuous plan on the same skeleton with action at most \(V_B+o(1)\). The subexponential summary count then proves the upper bound.

### 4. Lower realization

Choose a maximizing skeleton and continuous plan for \(V_B\). Average its type frequencies and transfer measures on the same bins. The constraints are linear, so the bin-averaged plan remains feasible. Concavity of \(H\) and \(\Phi\) means averaging does not decrease their integrated contributions. The marker term changes by at most the same \(O(B^2\delta\log n)=o(1)\), by the monotone-degree estimate above.

There are \(O(B)\) type/channel variables per bin and \(O(B^2\log^2 n)\) bins. Rounding these variables and the \(O(B^2)\) exceptional-arc degree coordinates requires at most \(O(B^3\log^2 n+B^2)\) unit corrections. Each correction changes only \(O(1)\) local factors, each bounded by \(3n+1\); the total logarithmic loss is \(O(B^3\log^3(n+2))=o(n)\). The exact reverse transition map from the fixed-deficit proof realizes the rounded exceptional arcs. This gives the lower bound \(2\log t+1+V_B-o(1)\).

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