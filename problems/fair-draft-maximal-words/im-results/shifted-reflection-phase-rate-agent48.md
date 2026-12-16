# A sharper error rate from monotone reflection phases

Agent 48, 4 December 2026. **Same-invocation analytic addendum; no additional
persistent reviewer or original-problem count.** The previously pinned
manuscripts remain unchanged.

## The improved quantitative estimate

For every fixed \(n\geq3\), the balanced-word asymptotic theorem improves to

\[
\boxed{L^{\rm bal}_\beta(n)
\leq\frac{n(n+2)}{(n-2)(n+1)}\,\beta
+O_n\!\left(\beta^{n/(n+1)}\right),
\qquad\beta\to\infty.}
\tag{1}
\]

The exact leading coefficient and lower construction are unchanged. Only the
bound on the number of retained middle turns is sharpened. The argument
below uses no computation or finite-search premise.

## A smaller bound for the retained middle path

Consider a reverse segment after every label has appeared, and suppose every
rise coordinate lies between zero and an integer \(M\). Put

\[
q_{ij}=N_j-N_i,\qquad h_{ij}=u_{ij}-q_{ij}.
\]

The elementary rise inequality in both directions gives
\(|q_{ij}|\leq M+1\). Consequently every integer reflection threshold obeys

\[
-M-1\leq h_{ij}\leq2M+1.
\tag{2}
\]

After all labels have appeared, each \(h_{ij}\) is nondecreasing. An own
step at zero increases it by one; every other step leaves it unchanged.
Let \(d=n(n-1)\). There are therefore at most

\[
T=d(3M+2)
\tag{3}
\]

turns at which any threshold changes: each such turn increases the integer
sum of the thresholds by at least one, and (2) bounds its total increase.
Retain these transition turns and split the other turns into at most
\(T+1\) phases with constant full threshold vector.

Within one phase, set \(q_i=N_i-N_1\), with \(q_1=0\). Each of the
\(n-1\) independent differences lies in \([-M-1,M+1]\), and

\[
u_{ij}=h_{ij}+q_j-q_i.
\tag{4}
\]

Thus a phase visits at most

\[
S=(2M+3)^{n-1}
\tag{5}
\]

distinct full rise vectors. Erase returning rise loops separately within
each phase. The returning-loop lemma makes every such loop balanced and
unclipped. Its deletion preserves all subsequent rises, count differences,
and thresholds; hence it preserves the phase boundaries and the exact
weighted deletion-cost argument.

A phase with no repeated state retains at most \(S-1\) turns. Including
the retained threshold-changing turns, the complete retained middle has
length at most

\[
\boxed{
\bigl[d(3M+2)+1\bigr](2M+3)^{n-1}-1
=O_n(M^n).}
\tag{6}
\]

The previous count treated all \(d\) rise coordinates as independent at
every step. Formula (4) reduces the dimension to \(n-1\) within a phase;
monotonicity supplies only an additional linear factor in M.

## Substitution into the cycle-erasure proof

In `shifted-kn-balanced-asymptotic-agent48.md`, the pair budget bounds all
middle rises by \(3/\epsilon\). Take \(M=\lceil3/\epsilon\rceil\).
The protected startup has length \(O_n(1)\), and the omitted tail has
length \(n\epsilon\beta+O_n(\epsilon^{-1})\). Formula (6) therefore gives
the sharper residual bound

\[
\ell=O_n\bigl(\epsilon\beta+\epsilon^{-n}\bigr).
\tag{7}
\]

The already proved deletion and residual-star estimates imply

\[
m\leq c_n\beta+
\left(1+\frac{2n^2}{(n-2)(n+1)}\right)\ell,
\qquad c_n=\frac{n(n+2)}{(n-2)(n+1)}.
\]

Choose \(\epsilon=\beta^{-1/(n+1)}\). For sufficiently large beta this
satisfies every fixed-n startup and truncation restriction, while both
terms in (7) are \(O_n(\beta^{n/(n+1)})\). This proves (1).

The retained-state estimate itself does not assume equal final counts.
It also improves the quantitative error to the same exponent in an already
established center-class cycle-erasure corollary with fixed count-spread
bound: its loop-cost, dual-budget and linear residual estimates are
unchanged. The remaining unrestricted unequal-count dual-budget problem is
not altered by this state-count improvement.
