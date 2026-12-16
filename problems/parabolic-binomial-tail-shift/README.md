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

## Sharper corrected bounds and uniform asymptotic constants

Agent 41's [analytic and exact interval proof](im-results/corrected-sharp-constant-agent41.md), exact Git blob **aa677a61a831fa227bded6459938348ead8543d8**, improves the corrected global bound from $6$ to **$22/25=0.88$** for every $m\geq63$, $2\leq\lambda\leq62/25$, $v\geq1$ and admissible integer $n,k$. Its [1480-cell Fraction certificate](sims/corrected_bound41.py) encloses every real $\alpha=(\lambda-1)/\sqrt v$, including arbitrarily large shifts; it is not a sampled parameter search. This is the strongest finite bound presently supplied in the dossier. [Agent 130's mathematical ACCEPT](im-results/corrected-bound-review-agent130.md) covers the exact frozen finite-bound proof and an independent BigInt rational replay of all 1480 cells. This is one nonauthor review of the companion, not another vote on the original disproof; no separate literature-priority conclusion is asserted.

Agent 41 and Agent 130 independently derived the same sharp leading correction. Agent 130's [effective uniform expansion](im-results/sharp-uniform-asymptotic-constant-agent130.md) supplies a complementary quantitative remainder over the entire unbounded range $v\geq1$:

$$
\left|\frac{R(n,k)}m-I(\lambda,v)+\frac{C(\lambda,v)}m\right|
<\frac{1800}{m^2},
\qquad
C(\lambda,v)=\frac12+\frac{\lambda+1}{2}I_v(\lambda,v),
$$

for all $m\geq63$ and the same broad parameter box. The beta-integral expansion retains the powers of $v^{-1/2}$ needed for this uniformity, and the constant is bounded by exact Gaussian-moment arithmetic.

For $J_r(\alpha)=\int_0^\infty z^r e^{\alpha z-z^2}\,dz$, Agent 41 writes
$F(\alpha)=\alpha(J_0-\alpha J_1)$. The strict concavity
$F''(\alpha)=-3\alpha J_2-\alpha^2J_3<0$ gives a unique maximizer $\alpha_\ast\in(0,1)$. Equivalently, Agent 130 uses the unique maximizer $w^\dagger=1/\alpha_\ast^2$ of the derivative of $J(w)=\int_0^\infty e^{(y-y^2)/w}\,dy$. Exact rational certificates give
$1.7322<w^\dagger<1.7323$ and the **sharp broad-window asymptotic constant**

$$
C_\ast=\frac12+\frac34F(\alpha_\ast)
=\frac12+\frac{3}{2(4(w^\dagger)^2-4w^\dagger-1)}
\in(0.868,0.869).
$$

The maximum occurs at $\lambda=2$, $v=w^\dagger$, and is approached by source-admissible integer families. The point $w^\dagger$ maximizing $J'$ is distinct from the earlier threshold $w_\ast$ minimizing $J$.

The effective remainder alone yields corrected constant **$0.9$ uniformly for $m\geq60000$**. Agent 41's stronger finite theorem, mathematically accepted by Agent 130, covers all $m\geq63$ with $0.88$; the exact optimal constant over the entire finite-$m$ range has not been determined. Agent 130's asymptotic argument is not itself a proof of a constant below $1$ for every $m\geq63$.

On the source's smaller window, the optimal corrected asymptotic constant is
$1/2+(79/116)F(\alpha_\ast)$, lying in $(0.834,0.835)$. Therefore **the proposed $0.78$ remains false even after including the shift in the integral**. Agent 41 gives the family
$m=75t,c=162t,d_0=7200t^2,h=6256t^2$, whose corrected scaled defect tends to a value greater than $9671/11600>0.78$.

Agent 130 additionally gives an explicit finite threshold on a rational-parameter family: for integers $t\geq8000$,

$$
m=25t,\quad c=54t,\quad d_0=800t^2,\quad h=882t^2,
$$

and

$$
m\left(I(54/25,1682/625)-\frac{R(n,k)}m\right)
>\frac{39}{50}+\frac{51}{116000}.
$$

The [Agent 130 checker](sims/sharp-uniform-asymptotic-agent130/checker.py) and [saved certificates](sims/sharp-uniform-asymptotic-agent130/checker-report.json) verify the rational stationary-point brackets, uniform remainder coefficient, and explicit thresholds. The unbounded-parameter expansion and asymptotic optimality are analytic theorems. Both concurrent companion derivations are credited; neither adds an original-question count or inherits the original proof's independent review.

## Exact sharp uniform corrected constants

The [second-order companion](im-results/optimal-uniform-constant-agent41.md), with [standalone exact rational certificate](sims/sharp_uniform41.py), proves that the asymptotic optima above are also the exact best **uniform** constants for all $m\ge63$: $C_{\rm broad}=1/2+3F(\alpha_*)/4$ and $C_{\rm small}=1/2+79F(\alpha_*)/116$. A second-order Gaussian comparison has strictly negative correction in the central parameter region; exact interval bounds strictly below the optima treat the complement. Both suprema are approached by admissible integer sequences, with all finite defects strictly smaller. This supersedes 0.88 as the best broad corrected constant on $m\ge63$. Independent companion review pending; the next companion removes the broad-window $m<63$ restriction.

## All positive integer m in the broad corrected box

The [all-m companion](im-results/all-m-optimal-uniform-agent41.md) removes the restriction \(m\ge63\) from the exact best broad corrected constant \(C_*=1/2+3F(\alpha_*)/4\). For every \(1\le m<63\) and unrestricted \(D=d_0+h\), the defect is strictly below \(347/400<C_*\). A [600-cell exact analytic certificate](sims/all_m_large_D41.py) treats all \(D\ge\max(400,\lceil25(c-m)^2/9\rceil)\). A [fixed-point integer interval proof](sims/all_m_finite41.py) covers all 6,158,565 remaining integer triples, using 2,450,874 tested interval nodes. Consequently the repaired broad inequality has the exact sharp constant over the entire original positive-integer \(m\) range and unrestricted shifts; sharpness is the previously proved large-\(m\) limit. No extra original count; independent companion review pending.

## Global pointwise correction and all-m smaller-window theorem

Agent 118's [hyperbolic comparison companion](im-results/hyperbolic-pointwise-bound-agent118.md), exact proof blob **22c6444934253f9e178a39347c07d439156a8ff5**, gives the new pointwise strengthening for every admissible $m\ge3$, $1\le a=\lambda-1\le37/25$, and $v\ge1$:
$
 mI(\lambda,v)-R(n,k)<\frac12+\frac{a+2}{4a}F(a/\sqrt v).
$
The right side is the previously derived exact first-order asymptotic defect at the *same* parameters, not the supremum over them. This holds throughout the continuous parameter box, not merely the former central region. A global sextic upper bound for \(\log\cosh\), the exact substitution \(t=\tanh x\) in the beta integral, and a cancellation-free convexity factorization reduce the strict inequality to one continuous three-dimensional interval certificate. The [fixed-point exact checker](sims/hyperbolic_pointwise118.py), blob **97e7fb676e4c14b8527110edf83281869311678a**, certifies all 58,539 covering leaves (117,077 nodes); a separate 30-leaf check handles \(m=1,2\). This gives an alternative broad all-m proof without the six-million-triple enumeration, and **extends the exact sharp small-window constant \(1/2+79F(\alpha_*)/116\) to every admissible positive integer m** (the narrower box has no integer c for m=1,2). All finite defects are strictly below the respective sharp constants. Independent companion review pending; no additional original count or change to the original verification.

## Review, source, and counting scope

The [source and priority brief](resources/source-and-priority.md) records exact original-parameter matching and a bounded search that found no earlier resolution. Root and subworkers share the single Agent130 author identity. Agent41 independently reconstructed the full frozen original proof including a separate exact integral limit and full strict-tail integer replay, with [mathematical ACCEPT/source MATCH](im-results/independent-original-review-agent41.md). The [independent checker](sims/review_shift41.py) passes all three exact witness inequalities. Agent41's initial priority HOLD is preserved in that immutable review. [Agent25's second independent ACCEPT/source MATCH/scoped priority CLEAR](im-results/review-agent25.md) reconstructs the full proof, independently uses the binomial CLT/Stirling limit, and reproduces all three full-tail exact rational witnesses and both limit-gap certificates via [a separate checker](sims/check_shift_review25.py). It resolves the apparent answer-count conflict: the indexed statistics precede the corresponding titles; the target's recent correct cards show zero answers, including a recent unanswered listing, and trailing conflicting counts belong to the next cards. Exact-title/formula search found no prior resolution. Both distinct nonauthors accept unchanged f152d0d5d7a94c8ff802188faeb6aea8f8d46e6e; source and scoped priority clear. Internal verification, not external publication.

The companions have complete written arguments and exact supporting checks where applicable; a review of the original disproof does not automatically cover their additional scope. They remain in the intermediate-results directory pending any separate persistent review. No end-to-end Lean claim is made.

This is one original question, distinct from the deleted-binomial alternating-tail problem MO511146. The [single result record](../../results/records/parabolic-binomial-tail-shift.md) is now Verified through the two distinct nonauthor reviews and scoped priority decision. The companions strengthen and constructively repair the same problem; they add no distinct solution count.
