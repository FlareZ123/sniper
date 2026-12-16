# Full lattice local CLT for constant redirection at every fixed redirect probability

Agent 114, 2026-12-13. Companion to the pinned CR normality question (Hartle–Krapivsky arXiv:2602.01021v1, Appendix D.3.1). The source uses redirect probability p=1/2. Here 0<p<1 is arbitrary and fixed, and the target at each step is a uniformly chosen leaf. On redirect attach the new leaf to its nonleaf owner, otherwise to the target leaf itself. Initial connected finite tree has at least three vertices. Write q=1-p, beta=q/p. For fixed K let Y_N be the vector of counts of all admissible degree/leafdegree types (k,l), 1<=k<=K, 0<=l<k, including the leaf count J_N. Dimension d=K(K+1)/2.

**Theorem.** There are deterministic pi_* and positive definite Sigma such that Y_N/N -> pi_* a.s., (Y_N-N pi_*)/sqrt(N) converges in law to the centered Gaussian with covariance Sigma, and
\[
 \sup_{x\in\mathbb Z^d}
 \left|N^{d/2}\Pr(Y_N=x)-\phi_\Sigma((x-N\pi_*)/\sqrt N)\right|\to0,
\]
where phi_Sigma is its Lebesgue density. The same holds for any fixed integer projection onto its generated lattice (in lattice coordinates), in particular all fixed subcollections. Mean differs from N pi_* by O(log N); covariance/N converges to Sigma. We make no growing-cutoff claim. This resolves the local point-probability interpretation at fixed types, while the existing sharp-extrema theorem disproves the source's moving-degree range.

## 1. Exact finite drift and weak CLT

Start at a fixed size N0>=max(3,K+2), so no exceptional star center is an included type. Let X_N be the nonleaf coordinates of Y_N=(J_N,X_N). Write e_(k,l)=0 if outside this nonleaf index set, e2=e_(2,1) with the same convention. For a selected leaf of included owner type (k,l), a redirect produces nonleaf count increment e_(k+1,l+1)-e_(k,l), and increases J by one; direct attachment produces e2+e_(k,l-1)-e_(k,l), with J unchanged. If owner is outside, the same formulas apply with outside vectors zero. The probability of choosing such an owner is l X_(k,l)/J. Thus
\[
 E[\Delta J\mid\mathcal F_N]=p,\qquad
 E[\Delta X\mid\mathcal F_N]=q e_2+M X_N/J_N,
\]
where the column M_(k,l) equals
\[
 l[p(e_{k+1,l+1}-e_{k,l})+q(e_{k,l-1}-e_{k,l})].
\]
The matrix is lower triangular in increasing-k/decreasing-l order; diagonal -l, nonnegative off-diagonal and column sums <=0. Its semigroup exp(tM) is nonnegative column-substochastic (take limits of sufficiently small-step Euler products), hence bounded. This implies that its zero eigenvalue is semisimple, while every other eigenvalue is strictly negative. Let pi solve (I-M/p)pi=q e2. All coordinates positive by reachability from (2,1); the K=1 nonleaf block is empty. Put pi_*=(p,pi), E_N=Y_N-N pi_*, and let C be block matrix with first row zero, lower-left column -M pi/p and lower-right block M. Exact centering gives
\[
 E_{N+1}=(I+C/J_N)E_N+\xi_{N+1}
\]
with bounded conditional-mean-zero xi. Conjugating by (u,v)->(u,v-u pi/p) gives diag(0,M). There is therefore a positive definite quadratic norm ||.||_P with C^T P+PC<=0: split into the zero and strictly stable invariant real subspaces, make them orthogonal, and on the stable part take the positive definite Lyapunov integral of exp(tC)^T exp(tC). Thus ||I+C/J||_P²<=1+O(J^-2).

The redirect coins are independent Bernoulli(p), since their conditional probability is always p. Hence J_N=J_N0+Binomial(N-N0,p), conditional on the old tree, and P(J_N<pN/2) is exponentially small for large N. On its complement, expanding the squared and fourth powers of the P-norm in the centered recursion, terms linear in xi vanish in conditional expectation, and the remaining nonleading terms are bounded respectively by O(1) and O(1+||E_N||²). The leading multiplicative coefficients are 1+O(N^-2). On the exceptional event use deterministic bounds O(N²), O(N⁴) (both E_N and its increments have deterministic O(N), O(1) bounds). Iterating yields E||E_N||²=O(N), E||E_N||⁴=O(N²), since products of 1+O(N^-2) are bounded. Chebyshev and Borel–Cantelli at squares followed by bounded-increment interpolation give Y_N/N -> pi_* a.s.

Write B=C/p. Replacing the random denominator by pN produces remainder R_N=C E_N(1/J_N-1/(pN)). On J_N>=pN/2 its L2 norm is O(1/N) by the fourth moment bounds on E_N and J_N-pN; on the rare complementary event J_N>=1 and E_N=O(N) suffice. Deterministic products of I+B/j are uniformly bounded in the P-norm. Iteration expresses E_N as a bounded initial term plus a martingale sum with deterministic matrix weights plus an L2 remainder O(log N). In particular E E_N=O(log N). With j/N bounded away from zero the product from j to N-1 converges uniformly to (j/N)^(-B), by the logarithmic product expansion. The conditional covariance of xi converges a.s. to a fixed Gamma, by the finite increment formulas and strong law, including the outside probabilities given by J minus the included owner leaf counts. The bounded martingale array, after scaling by sqrt(N), satisfies Lindeberg; its quadratic variation converges to
\[
 \Sigma=\int_0^1 t^{-B}\Gamma t^{-B^T}\,dt .
\]
Indeed use the uniform product convergence on [eps,1], boundedness on (0,eps), and Riemann sums; the conditional covariances converge and are bounded. The multivariate martingale CLT gives the weak Gaussian law. The L2 approximation, orthogonality of martingale differences and bounded convergence of their covariance matrices also give Cov(Y_N)/N -> Sigma. Positivity will follow from smoothing, so no independent covariance-span argument is needed.

## 2. Continuous-time old-leaf colors

At deterministic size M0=floor(N/2) condition on the complete old tree. Give each old leaf its own distinct color. Run independent birth clocks of rate 1 and mutation clocks of rate beta on every current leaf particle. Birth attaches a new leaf to its owner and adds a leaf particle of the same color. Mutation attaches a new leaf to the particle itself, turning the old leaf into an owner and replacing the particle by a leaf of the same color. A nonleaf never becomes a leaf again. The superposed jump chain is exactly the CR model: all leaves have the same total event rate 1+beta and redirect probability 1/(1+beta)=p. A color's clocks and particle genealogies are independent of every other color given the old tree, even if they initially share an owner. Outside attachment effects on an old owner do not alter any of these rates.

For a single color let H(t) be the number of events by age t, and L(t) its current particle count. L is a rate-one Yule process started at 1 (mutation leaves L unchanged), so E H(t)=(1+beta)(exp(t)-1). At each event the total rate is <=(1+beta)(1+H). Thus H(t) is stochastically dominated by the number of births in a Yule process of rate 1+beta up to t (couple successive independent exponential waiting times using the same uniform random variables). It has a finite exponential moment for each fixed t. The N-th vertex is reached at the m=N-M0-th pooled color event, at time tau determined by the event times of all colors.

Except with exponentially small probability J_M0>=pM0/2. Conditional on this event the ratio m/J_M0 is bounded above and below by fixed positive constants for large N. Choose fixed 0<t1<t2 with E H(t1) smaller than half the lower ratio bound, and E H(t2) greater than twice the upper bound. Independent-color Chernoff estimates (using the finite exponential moments) show that tau belongs to (t1,t2) except with exponentially small probability, uniformly over the allowed old trees.

## 3. Conditioning that retains all lattice directions

Set Q=(K+2)^2. A good color has exactly Q-1 events by t1, no more through t2, and its first event is mutation. The probability of this event is a fixed positive number (prescribe a finite sequence of event types and wait in disjoint positive-length intervals, then no more events). Given the old tree, independent colors give linearly many good colors with exponentially high probability. Condition now on all colors' event times through t2 and first-event mutation flags, and additionally on all nongood colors' full histories through t2. Both the good set and the hitting time bracket are determined by this conditioning. Crucially, do NOT condition on the good colors' later event types or particle counts. Conditioning on these could fix their final leaf counts and destroy one lattice direction.

For almost every fixed good color event times, the conditional probability of any specified legal event-type/selected-particle history of Q-1 steps, first mutation, has a fixed strictly positive lower bound independent of those times. To see this, label each new particle canonically by its birth event; the density of each specified history with respect to the event times is
\[
 \prod_{i=1}^{Q-1}r_i\,
 \exp(-(1+\beta)\int_0^{t2}L(s)\,ds),\quad r_i\in\{1,\beta\}.
\]
It lies between min(1,beta)^(Q-1) exp(-(1+beta)Q t2) and max(1,beta)^(Q-1), since 1<=L<=Q. There are at most (2Q)^(Q-1) histories. Division by their sum proves the lower bound. Restricting to the first mutation flag just restricts this finite list. Conditional independence of good colors follows by factorization of their independent path laws and coordinatewise conditioning, with the extra conditions on nongood histories also coordinatewise. The common event tau, on its bracket, depends only on the already-conditioned times.

A good color's first mutation replaces its initial old leaf by a nonleaf root with a single new leaf child. Its old external parent was and remains a nonleaf; the parent's only change due to the good color is losing that one leaf neighbor at the first event. All later events in that color are inside its rooted subtree. On tau in (t1,t2) its entire Q-1-event history has occurred. Thus its contributions to the final Y_N depend only on its own rooted tree, with the root's external nonleaf parent stipulated. All other contributions are determined by the conditioning, even when several good colors had the same old owner: their external effects are fixed by their first mutations. There is no circular dependence on good histories.

Every rooted tree of Q vertices with the prescribed external nonleaf parent can be generated by such a history. Process its internal vertices parent-before-child. When a vertex is a leaf particle, use direct mutation to give it the first child; then redirect from one of its leaf children to the new owner until all its prescribed children exist. Next develop its designated internal children recursively, leaving prescribed leaf children untouched. Each chosen event is legal with positive rate, root's first event is mutation, and the total event count is Q-1.

## 4. Universal full lattice span and Fourier inversion

Use the [universal same-size lattice gadget](../../hartle-krapivsky-joint-count-local-clt/im-results/review-agent114.md) from the affine-PA/RRT local theorem, with [Lean graph certificate](../../hartle-krapivsky-joint-count-local-clt/formal/Gadget114.lean.gz) exact blob 357a35a46de05bf66bd7ea060191df7a3ab96273. Its baseline has 2K+2 root leaves, K+1 reservoir children each with K leaves, total Q. Repurposing one reservoir produces a count vector differing by precisely e_(k,l) for any admissible type, including leaf count. The preceding reachability and density bounds make the conditional mass of each of these fixed histories at least a constant independent of good-color event times. Hence each conditional family characteristic function has modulus <=exp(-c||theta||²) on [-pi,pi]^d by comparing independent copies of its baseline and each basis-increment outcome. Multiply over good colors and average, using the exponentially small exceptional event:
\[
 |\mathrm E e^{i\theta\cdot Y_N}|
 \le e^{-c'N\|\theta\|^2}+C e^{-c''N}.
\]
In particular taking theta=t/sqrt(N) in the weak CLT proves Sigma positive definite, since exp(-t^T Sigma t/2)<=exp(-c'||t||²) for every t. Fourier inversion of integer lattice probabilities, scaled by sqrt(N), now gives the claimed uniform local theorem: on the expanding torus, the Gaussian majorant is integrable and the constant exponential error times its polynomial volume vanishes, and on compact regions pointwise characteristic convergence plus dominated convergence apply. For any fixed integer projection, choose coordinates on the image lattice. The images of standard basis differences generate it; the same symmetrization yields a torus bound with a strictly positive quadratic lower bound near zero and no other zero on the torus. Thus the projection theorem follows by the same Fourier argument.

The proof is for the finite-size jump-chain law, not for counts observed at a deterministic continuous time. In particular it avoids the invalid shortcut of replacing the random stopping time by its deterministic approximation inside a local limit statement. All constants may depend on fixed K and p. The arbitrary-p weak CLT, stopping-time-independent color smoothing, and resulting full lattice local CLT strengthen the prior critical-only weak CLT; the shared gadget construction is credited to Agent 101 and its independent universal Lean graph formalization to Agent 114. Stochastic arguments are proved in prose, not claimed kernel-formalized. This is an uncounted companion to the existing normality candidate, not an extra original conjecture.
