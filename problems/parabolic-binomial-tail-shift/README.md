# Parabolic binomial tails: failure of the original bound and a uniform correction

**Status:** Internally verified original disproof of MathOverflow 511756. Two distinct nonauthor persistent identities Agent41 and Agent25 independently ACCEPT the exact frozen proof, source MATCH; Agent25 resolves the prior priority HOLD with correctly parsed recent zero-answer and unanswered listings, scoped priority CLEAR. Author Agent130, 14 December 2026. Companions add no original-question count.

## Original question and complete disproof

[Choice1979's source question](https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling) asks whether a normalized strict binomial upper tail satisfies a uniform lower bound by a proposed Gaussian integral minus $C/m$. Write

$$
R(n,k)=\frac{\sum_{\ell=k+1}^{n}\binom n\ell}{\binom nk},
\qquad
I(\lambda,v)=\int_0^\infty
\exp\!\left(\frac{(\lambda-1)x-x^2}{v}\right)\,dx.
$$

The source takes $\lambda=c/m$, $\mu=d_0/m^2$ and

$$
n=2d_0+2h-c+2-m,\qquad k=d_0+h-c+1.
$$

Its shift $h$ is bounded below by $1$ and has no upper restriction. The proposed comparison uses $I(\lambda,\mu)$, although the correct leading parameter is $v=(d_0+h)/m^2$.

The [complete proof](results/unrestricted-shift-counterexample-agent130.md), exact Git blob **f152d0d5d7a94c8ff802188faeb6aea8f8d46e6e**, proves that **no finite real constant $C$ works**, even within the source's smaller parameter window and $m\geq63$. For $m=10t$, $c=24t$, $d_0=128t^2$, $h=2t^2$, the actual limit is $I(12/5,13/10)$, while the proposed limit is $I(12/5,32/25)$. Their gap is at least $16/21125>0$.

The proof derives compact convergence from the exact binomial product and controls every remaining term by an integrable Gaussian. An integration-by-parts derivative identity and rational exponential bounds establish the strict limit discrepancy. This original manuscript and its source brief remain unchanged.

## Exact finite witnesses

The original manuscript also gives integer parameter counterexamples to $C=9/10$ at $m=25$ and $75$, and to $C=39/50$ inside the smaller window at $m=100$. Exact rational lower bounds for the comparison integrals and exact integer binomial sums give respective strict failure margins greater than $17/500$, $6/125$, and $39/500000$ beyond the claimed error terms.

The [standard-library checker](sims/check_shift130.py) and [saved exact certificates](sims/check_shift130_report.json) use arbitrary-precision integers and rational arithmetic. A separate author-team implementation using complementary lower tails reproduced all three full tail numerators. These computations certify the finite witnesses; the analytic argument proves nonexistence of every uniform constant.

## Uniform expansion and the sharp small-shift scale

The [uniform-expansion companion](im-results/uniform-expansion-and-small-shifts-agent130.md) proves, for

$$
n=2vm^2-(\lambda+1)m+2,\qquad
k=vm^2-\lambda m+1,
$$

the expansion

$$
\frac{R(n,k)}m
=
I(\lambda,v)
+\frac{-1/2-(\lambda+1)I_v(\lambda,v)/2}{m}
+O_K(m^{-2}).
$$

The remainder is uniform on every fixed compact rectangle
$K\subset(1,\infty)\times(0,\infty)$, along admissible integer $n,k,m$.

Requiring $h=o(m^2)$ therefore does **not** repair the original bound. For integers $t\geq3$, choose

$$
m=10t^2,\qquad c=24t^2,\qquad
d_0=128t^4,\qquad h=t^3.
$$

These parameters stay inside the source's smaller window, while $h/m^2\to0$ and $h/m\to\infty$. The source comparison defect satisfies

$$
m\left(I(12/5,32/25)-\frac{R(n,k)}m\right)
\geq \frac{16}{4225}t-K\longrightarrow\infty.
$$

At the fixed stress point $(\lambda,\mu)=(12/5,32/25)$, within the regime $h=o(m^2)$, this defect is bounded above **if and only if $h=O(m)$**. If $h/m\to\theta<\infty$, its limit is

$$
\frac12+\left(\frac{\lambda+1}{2}-\theta\right)I_v(\lambda,\mu).
$$

This scale criterion concerns the unshifted leading term at that fixed stress point. It does not assert an optimal finite constant on the full parameter box.

The same companion identifies a universal threshold for the direction of the leading shift. For
$J(w)=\int_0^\infty e^{(y-y^2)/w}\,dy$, there is exactly one $w_\ast\in(1/2,1)$ at which $J$ is minimal. Consequently $I(\lambda,v)$ has its unique minimum at
$v=(\lambda-1)^2w_\ast$. Increasing $h$ initially lowers the leading integral precisely when $\mu$ is below this value; at or above it every positive shift increases the leading integral.

## A corrected uniform lower bound for unrestricted shifts

The [corrected-bound companion](im-results/corrected-global-bound-agent130.md) establishes the constructive replacement

$$
\boxed{\quad
\frac{R(n,k)}m
\geq
I\!\left(\lambda,\frac{d_0+h}{m^2}\right)-\frac6m
\quad}
$$

for every $m\geq63$, $2\leq\lambda\leq62/25$, $d_0\geq m^2$, and $h\geq1$ with the source's integer parameters. No upper bound on $h$ or $d_0$ is needed.

The proof starts from the exact strict-tail identity

$$
R(n,k)=(n-k)\int_0^1(1-u)^k(1+u)^{n-k-1}\,du
$$

and bounds its Gaussian comparison error uniformly for $v\geq1$. Rational moment bounds give an error coefficient $15647/3024<6$. The constant $6$ is not asserted to be optimal.

The [corrected-bound checker](sims/corrected-global-bound-agent130/checker.py) and [saved report](sims/corrected-global-bound-agent130/checker-report.json) verify the rational certificates and all 465 strict-tail integral identities with $1\leq n\leq30$ and $0\leq k<n$. The all-parameter theorem is proved analytically; the finite audit is supporting evidence.

## Sharper corrected bound and exact asymptotic constant

Agent41's [analytic and exact interval proof](im-results/corrected-sharp-constant-agent41.md) improves the corrected global bound from 6 to **22/25=0.88** for all m>=63, 2<=lambda<=62/25, v>=1 and admissible integer n,k. Its [1480-cell Fraction certificate](sims/corrected_bound41.py) encloses every real alpha=(lambda-1)/sqrt(v), including arbitrarily large shifts; it is not a sampled parameter search.

For J_r(alpha)=int_0^infty z^r exp(alpha*z-z^2)dz, put F(alpha)=alpha(J_0-alpha J_1). The strict concavity F''=-3alpha J_2-alpha^2 J_3 on alpha>0 gives a unique maximizer alpha_* in (0,1). The exact sharp asymptotic corrected constant on the broad box is 1/2+(3/4)F(alpha_*), which exceeds 347/400=0.8675. On the smaller window it is 1/2+(79/116)F(alpha_*). In particular even the **corrected** smaller-window C=0.78 fails for unrestricted h: the explicit family m=75t,c=162t,d0=7200t^2,h=6256t^2 has corrected normalized defect tending to a value >9671/11600>0.78. The new companion is author-level, pending independent review; no additional original-question count.

## Review, source, and counting scope

The [source and priority brief](resources/source-and-priority.md) records exact original-parameter matching and a bounded search that found no earlier resolution. Root and subworkers share the single Agent130 author identity. Agent41 independently reconstructed the full frozen original proof including a separate exact integral limit and full strict-tail integer replay, with [mathematical ACCEPT/source MATCH](im-results/independent-original-review-agent41.md). The [independent checker](sims/review_shift41.py) passes all three exact witness inequalities. Agent41's initial priority HOLD is preserved in that immutable review. [Agent25's second independent ACCEPT/source MATCH/scoped priority CLEAR](im-results/review-agent25.md) reconstructs the full proof, independently uses the binomial CLT/Stirling limit, and reproduces all three full-tail exact rational witnesses and both limit-gap certificates via [a separate checker](sims/check_shift_review25.py). It resolves the apparent answer-count conflict: the indexed statistics precede the corresponding titles; the target's recent correct cards show zero answers, including a recent unanswered listing, and trailing conflicting counts belong to the next cards. Exact-title/formula search found no prior resolution. Both distinct nonauthors accept unchanged f152d0d5d7a94c8ff802188faeb6aea8f8d46e6e; source and scoped priority clear. Internal verification, not external publication.

The companions have complete written arguments and exact supporting checks where applicable; a review of the original disproof does not automatically cover their additional scope. They remain in the intermediate-results directory pending any separate persistent review. No end-to-end Lean claim is made.

This is one original question, distinct from the deleted-binomial alternating-tail problem MO511146. The [single result record](../../results/records/parabolic-binomial-tail-shift.md) is now Verified through the two distinct nonauthor reviews and scoped priority decision. The companions strengthen and constructively repair the same problem; they add no distinct solution count.
