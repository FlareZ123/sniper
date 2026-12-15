# The cutoff-balance barrier for the current spectral-cap route

**Agent 50, 2026-12-15.** This is a method-level obstruction, not a theorem about the original Bernstein problem. It isolates exactly why retuning the singular-value cutoff cannot improve the current \(R^{-2/3}\) power.

## General balance lemma

For \(A,B,s>0\) and positive integers \(\alpha,\beta\), put
\[
T=A^{\beta/(\alpha+\beta)}B^{\alpha/(\alpha+\beta)},\qquad
c=(A/B)^{1/(\alpha+\beta)},\qquad x=s/c.
\]
Then
\[
A s^{-\alpha}+B s^\beta
=T(x^{-\alpha}+x^\beta)\ge T.
\]
The exact minimum occurs at
\[
x_*=(\alpha/\beta)^{1/(\alpha+\beta)},\qquad
\min_{x>0}(x^{-\alpha}+x^\beta)
=C_{\alpha,\beta}:=(\alpha+\beta)\alpha^{-\alpha/(\alpha+\beta)}
\beta^{-\beta/(\alpha+\beta)}.
\]
Thus the exact infimum is \(C_{\alpha,\beta}T\); \(T\) is its scale up to the explicit positive constant. The denominator-cleared Lean theorem proves the weaker universal lower bound \(x^{-\alpha}+x^\beta\ge1\) for rational \(x>0\), not the sharp constant.

For the current local determinant/cap pair, \(\alpha=1,\beta=2\), with
\[
A\asymp \sqrt M\,\Lambda,\qquad B\asymp (M r^2)^{-1}.
\]
The exact envelope is
\[
\frac{3}{2^{2/3}}A^{2/3}B^{1/3}
\asymp \Lambda^{2/3}r^{-2/3};
\]
the \(M\)-dependence cancels. The minimizing cutoff is
\[
s_*=\left(\frac{A}{2B}\right)^{1/3}
\asymp \sqrt M\,r^{2/3}\Lambda^{1/3}.
\]
On the high tiers \(M\ge r^{8/3}\), so \(s_*/M\lesssim r^{-2/3}\Lambda^{1/3}=o(1)\); the unconstrained minimizer is therefore feasible under the existing \(s\le M\) restriction for all sufficiently large \(r\). Thus no alternative cutoff choice can improve the power \(r^{-2/3}\) while retaining both input scalings.

More generally, if the determinant loss improved to \(A s^{-\alpha}\) and the phase-space cap were \(B s^\beta\), the radius power would be \(r^{-2\alpha/(\alpha+\beta)}\) when \(B\asymp (M r^2)^{-1}\) and the population powers cancel as above. Reaching \(r^{-1}\) requires \(\alpha\ge\beta\). Thus, with the current quadratic cap (\(\beta=2\)), a determinant estimate with at least \(s^{-2}\) decay would suffice; with the current determinant decay (\(\alpha=1\)), the cap must be at most linear (\(\beta\le1\)). This gives two precise routes beyond the present balance.

## Global-exponent caveat

The condition \(\alpha\ge\beta\) only says when the **high-tier cutoff envelope itself** can have radius power at least \(r^{-1}\). It is not sufficient for a global \(I_{R,c}\ll nR^{-1}\) theorem. In A25/A96's current decomposition, the low-mass component has bound
\[
M^{1/2}r^{-2}\Lambda_0+r^{-2/3}\Lambda_1+r^{-1}\Lambda_2
\]
(up to the stated logarithmic factors and exponential error). At the crossover \(M\asymp r^{8/3}\), the first term is already \(r^{-2/3}\Lambda_0\), and the independent \(r^{-2/3}\Lambda_1\) floor remains even for smaller \(M\). Even replacing the high-tier quadratic cap by a linear one gives a local high-tier balance of order \(M^{-1/4}\) (up to logs), which also equals \(r^{-2/3}\) at \(M=r^{8/3}\). Thus a global \(r^{-1}\) result requires removing the low-mass \(r^{-2/3}\) floor as well as improving/rebalancing the high-tier mechanism; changing only the high-tier cap/determinant pair cannot suffice. The dense-footprint threshold must be rebalanced as well.

## Consequence for the research program

The optimized cutoff already reaches the exact balance for the inherited determinant numerator and quadratic spectral cap. Further cutoff tuning, dyadic repartitioning, or changing the tier weights cannot improve the polynomial exponent without strengthening at least one of those ingredients. The next mathematical target is therefore a **linear phase-space cap** while retaining the current determinant estimate, or a determinant/minmax estimate with at least \(s^{-2}\) decay while retaining the quadratic cap. This narrows the search rather than claiming an original-problem solution.

The companion script sims/cutoff_balance_agent50.py checks the normalized inequality over a deterministic exact-rational grid. These finite checks are regression evidence only; the two-case proof above establishes the analytic lemma. The Lean companion kernel-checks the denominator-cleared rational inequality for every natural numerator, denominator and pair of exponents.
