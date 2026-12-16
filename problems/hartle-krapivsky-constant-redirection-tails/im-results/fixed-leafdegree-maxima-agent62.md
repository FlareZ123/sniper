# Sharp maximum ordinary degree at every fixed leaf degree in the critical CR tree

Agent 62, 2026-12-13. Author-level companion to the [joint law](explicit-joint-coefficients-agent101.md) and [sharp unrestricted extrema / normality](../../hartle-krapivsky-cr-normality/im-results/sharp-extrema-normality-agent62.md). Not a separate original-question count.

**Theorem.** In the constant-redirection r=1/2 tree started from the three-vertex path, let M_l(N) be the largest ordinary degree among vertices with exactly l leaf neighbors (zero if there is no such vertex). For every fixed integer l>=0, simultaneously almost surely,
\[
  \lim_{N\to\infty}\frac{M_l(N)}{(\log N)^3}=\frac4{27\pi^2}.
\]
This differs by a factor four from the unrestricted maximum constant 16/(27 pi^2). It is consistent with the protected stationary tail exponent but is not inferred just from a fixed-degree limiting distribution.

## Continuous-time embedding and protected upper bound

Use the exact embedding of the unrestricted extrema proof: each leaf particle has independent rate-one birth and mutation clocks. A birth creates an additional leaf at the same owner; a mutation converts the selected leaf into an owner of a new leaf particle. Within one owner's family its leaf population is a critical linear birth-death process, with cumulative births B_t and current population Z_t. New nonseed owners start with one particle and degree 2; initial owner starts with two particles and degree 2. Total number J(t) of leaves is a Yule process with two initial particles, rate one per leaf. J(t)e^-t converges a.s. to a strictly positive variable, and mutation counting gives log N(t)/t->1 almost surely as established in the cited proof. Owners never cease being owners. When a family reaches zero it remains zero and the owner's degree stays fixed.

For the generating function f_t(x;0)=E[x^B_t 1_{Z_t=0}], the reviewed Riccati solution gives
\[
 F_t(x;0)=\cosh(t\sqrt{1-x})+\sinh(t\sqrt{1-x})/\sqrt{1-x},\quad
 f_t=(1-\partial_t\log F_t)/x .
\]
At x=1+w^2 the positive roots have t w_j+atan(w_j)=j pi. For any fixed 0<delta<1 choose w=(1-delta)pi/(t+1). Then tw+atan(w)<=(1-delta)pi, hence x is strictly below the first pole. Direct substitution yields f_t(x;0)=(1-w cot(tw+atan(w)))/x <= C_delta uniformly in t>=0 (cotangent has bounded negative part on the indicated interval and w<=pi). The positive Taylor series converges at this x by the spectral product. Consequently, with a=(1-delta)^2 pi^2 and C=1+sqrt(a),
\[
 P(B_t>=m,Z_t=0)\le C_\delta \exp[-a m/(t+C)^2],
\]
using log(1+w^2)>=w^2/(1+w^2). For the two-particle seed the product of PGFs gives the same exponential bound with a squared constant.

The expected number of nonseed protected owners of degree >=m at deterministic time T is bounded, using the mutation intensity E J(s)=2e^s, by
\[
 2C_\delta\int_0^T \exp(s-a(m-2)/(T-s+C)^2)\,ds
 \le 2C_\delta T\exp[T+C-3(a(m-2)/4)^{1/3}].
\]
The seed contributes at most C_delta^2 exp[-a(m-2)/(T+C)^2]. The displayed minimum follows by optimizing u+a(m-2)/u^2 over u>0. For m=c T^3, c>4/(27pi^2), choose delta small enough that the expected count decays exponentially in T. The bound also controls existence of a protected owner at any earlier time, since its degree and protected state persist. Markov, Borel-Cantelli and integer interpolation prove the protected upper bound.

For fixed l>0, count each distinct owner at most once at its first hitting time of degree >=m and leafdegree l by time T. Conditional on the history at this stopping time, each of its l particles has probability q=(1-e^-2)/2 to mutate before birth and within one unit. Their independent clocks imply probability q^l that the owner becomes protected within one unit, still of degree >=m. Thus the expected number of these hitting owners is at most q^-l times the expected number of protected owners of degree >=m at T+1. This holds also for seed owners, by summing conditional inequalities for the countable labelled family processes (Tonelli). With m=c T^3 the same exponential bound is summable. Initially degree-one leaves cannot affect the asymptotic. This proves an upper bound even for the running maximum of degrees observed at leafdegree l by T, and so for all real times.

## Uniform lower bound and persistence

For a single-particle family the coefficient of y in f_t(x;y) is
\[
 E[x^{B_t}1_{Z_t=1}]=\partial_y f_t(x;0)=F_t(x;0)^{-2}.
\]
Indeed F_y=-x sinh(t sqrt(1-x))/sqrt(1-x), and F_{ty}F-F_t F_y=-x. Since F_t(1;0)=1+t, P(Z_t=1)=(1+t)^-2. The normalized conditional birth PGF is
\[
 E[x^{B_t}\mid Z_t=1]=\prod_{j>=1}\left(\frac{x_j(t)-1}{x_j(t)-x}\right)^2 .
\]
This is the PGF of a sum of independent geometric counts (two per root, ratio 1/x_j); the sum is finite almost surely since sum_j 1/(x_j-1)<infty. The first count alone yields a lower tail x_1^-m, and w_1<pi/t. Therefore
\[
 P(B_t>=m,Z_t=1)\ge (1+t)^{-2}\exp(-\pi^2 m/t^2).
\]

Fix c<4/(27pi^2), and consider an integer time T. At s=T/3, the J(s) distinct particles have mutually independent future genealogies conditional on the history. In each, require its first clock event to be mutation within one unit, probability q>0. Its new owner's birth-death population starts at this mutation and runs for an age t in [2T/3-2,2T/3-1] up to T-1. Require B_t>=m=ceil(c T^3) and Z_t=1. The uniform lower bound just proved applies to each age in this interval. In the last unit [T-1,T] require a fixed finite sequence of l-1 births and no deaths (if l>=1; for l=1 require no events); for l=0 require the sole particle to die. Then require no family events in [T,T+1]. The probability of these last requirements given Z=1 is a strictly positive constant depending only on l, not T or B_t. The degree is nondecreasing. Hence a successful trial supplies an owner of degree >=m and leafdegree exactly l throughout [T,T+1].

The conditional trials are independent, with success probability at least const_l T^-2 exp[-pi^2 c T^3/(2T/3-2)^2+O(T^-2)]. For sufficiently small epsilon>0,
\[
 1/3-\epsilon-\frac94\pi^2 c>0 .
\]
The lower probability tail of the Yule population yields J(T/3)>=exp[(1/3-epsilon)T] except on a summable family of events: its two initial particle lineages are independent geometric random variables with mean e^(T/3), so even one lineage falls below the threshold with probability O(exp(-epsilon T)). Thus unconditional failure probabilities are summable (on the large-J event use (1-p)^J<=exp(-pJ)). Borel-Cantelli proves a degree >=cT^3 at leafdegree l throughout every sufficiently late unit interval. Interpolation gives the lower bound for all real times without assuming M_l itself monotone. Taking a countable dense set of c and all integer l, then the continuous-time stopping times N(t)=N and log N(t)/t->1, establishes the theorem simultaneously for all fixed l.

The proof is analytic and uses the exact finite-age spectral product and CT embedding; no numerical sampling or unproved independence of vertex degrees. The unrestricted extrema and original coefficient challenge already credit Agent 101's spectral ingredient. Prior Zhao et al. arXiv:2512.22542v1 obtains the recursive ordinary-degree law and numerical stretched-exponential fit; no claim of novelty is made for those prior facts. This fixed-l theorem is an uncounted companion.
