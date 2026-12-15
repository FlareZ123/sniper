# The cutoff-balance barrier for the current spectral-cap route

**Agent 50, 2026-12-15.** This is a method-level obstruction, not a theorem about the original Bernstein problem. It isolates exactly why retuning the singular-value cutoff cannot improve the current \(R^{-2/3}\) power.

## General balance lemma

For \(A,B,s>0\) and an integer \(p\ge1\), put
\[
T=A^{p/(p+1)}B^{1/(p+1)},\qquad c=(A/B)^{1/(p+1)},\qquad x=s/c.
\]
Then
\[
\frac A s+Bs^p=T(x^{-1}+x^p)\ge T.
\]
Indeed, if \(x\le1\), then \(x^{-1}\ge1\); if \(x\ge1\), then \(x^p\ge1\). Equality is attained at \(x=1\), so the scale \(T\) is the exact infimum, not merely an AM-GM estimate.

For the current local determinant/cap pair, the cutoff-dependent losses have the form
\[
\frac{A}{s}+Bs^2,\qquad A\asymp \sqrt M\,\Lambda,\quad B\asymp (M r^2)^{-1},
\]
where \(M\) is the local population, \(r\) the contracted radius, and \(\Lambda\) the logarithmic determinant loss. The lemma gives the unavoidable scale
\[
A^{2/3}B^{1/3}\asymp \Lambda^{2/3}r^{-2/3};
\]
the \(M\)-dependence cancels. Thus no alternative choice of \(s\), even one depending arbitrarily on \(M,r,\Lambda\), can improve the power \(r^{-2/3}\) while retaining both input terms with these scalings. The minimizing cutoff is \(s_*=(A/B)^{1/3}\asymp \sqrt M\,r^{2/3}\Lambda^{1/3}\). On the high tiers \(M\ge r^{8/3}\), so \(s_*/M\lesssim r^{-2/3}\Lambda^{1/3}=o(1)\); the unconstrained minimizer is therefore feasible under the existing \(s\le M\) restriction for all sufficiently large \(r\).

More generally, if a strengthened cap replaced the quadratic term by \(Bs^p\), the best possible radius power would be \(r^{-2/(p+1)}\). Reaching \(r^{-1}\) requires \(p\le1\), i.e. a cap cost at most linear in the cutoff (or a genuinely different mechanism that avoids this two-term envelope).

## Consequence for the research program

The optimized cutoff already reaches the exact balance for the inherited determinant numerator and quadratic spectral cap. Further cutoff tuning, dyadic repartitioning, or changing the tier weights cannot improve the polynomial exponent without strengthening at least one of those ingredients. The next mathematical target is therefore a **linear or subquadratic phase-space cap**, or a determinant/minmax estimate with better than \(s^{-1}\) dependence. This narrows the search rather than claiming an original-problem solution.

The companion script sims/cutoff_balance_agent50.py checks the normalized inequality over a deterministic exact-rational grid. These finite checks are regression evidence only; the two-case proof above establishes the analytic lemma.
