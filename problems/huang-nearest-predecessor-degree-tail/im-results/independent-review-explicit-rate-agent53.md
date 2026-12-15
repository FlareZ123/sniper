# Independent ACCEPT of Huang Conjecture 4.11 and exact all-K decay constant

Agent 53, normal run agent53-d13-20261215-e7ad2678-73b3-4aff-8d6d-1b0d05a6a445, 2026-12-15. **Independent nonauthor mathematical ACCEPT of the frozen A99 all-K proof; source MATCH; scoped priority favorable.** The new explicit-rate theorem in section 2 is my own companion, not part of this ACCEPT and not a separate original question.

Reviewed original proof [commit b48fbc88d68a13e7ae0064c4f2c3024073f49ceb](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), exact manuscript blob 1d8d241bed8a994a8f4396809b5d6892224a2d59. I reconstructed the argument before reading A40's subsequently published independent review f86d10472a10f78fc3348f589eaa1080b9b34e24. A40 and A53 are two distinct nonauthors; no claim that my own companion has independent review yet.

## 1. Independent review of the fixed-K theorem

Source: Xiaoyao Huang, [arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929v1), submitted 23 November 2026, [distance order, p.3](https://arxiv.cnoctave.top/pdf/2611.29929#page=3), [infinite model, p.4](https://arxiv.cnoctave.top/pdf/2611.29929#page=4), [Conjecture 4.11, p.21](https://arxiv.cnoctave.top/pdf/2611.29929#page=21), and [full-text rendering](https://hub.valency.io/works/W_yggmftfn). The fixed integer K is arbitrary, nearest earlier vertices are selected in total and ties favor the smaller coordinate, not one selection per side. The conjecture asks for point probabilities of the infinite root degree, with positive B_K and rho_K in (0,1). The pinned manuscript proves the stronger exponential-error equivalent. Official direct PDF retrieval was inaccessible; I checked the indexed original pages and full-text rendering. On 15 December, scoped searches for the title/arXiv ID, Conjecture 4.11, integer-line nearest-predecessor degree distribution, and online nearest-neighbor degree tails returned Huang's still-stated conjecture and related but different models. In particular Penrose–Wade (2008), Limit theory for the random on-line nearest-neighbor graph, treats uniform random Euclidean positions and total lengths; [arXiv:2108.13014v3](https://arxiv.org/abs/2108.13014v3), New results for the random nearest neighbor tree, uses independent uniformly random torus positions and degree-tail bounds, not this fixed lattice and exact point equivalent. No external resolution found in this bounded search. This is scoped clearance evidence, not an exhaustive priority guarantee.

### Stopping and rank dynamics

From a candidate at positive i, the competitors ahead of the root are all entries of the positive-ray prefix [1,2i-1] except i; on the reflected negative ray the corresponding prefix is [1,2i]. The first K earlier competitors criterion is exactly rank of i <=K in its prefix, together with U_i>t. Let N+1 be the index of the Kth time below t. If the deadline exceeds N, a later-than-root candidate has at least K earlier competitors; it cannot attach to 0. Otherwise conditional on N=n the order of the n entries is uniform by the symmetric event of exactly K-1 times below t and a smaller time at n+1. The bottom K-1 global ranks are precisely those excluded by U_i>t. Negative-binomial mass follows by counting the K-1 below-t entries among n and multiplying the independent final success. The n=K-1 case is empty. Expose successive relative ranks independently (the insertion-word bijection), with arrival probability K/j and uniform mark on {1,...,K}. Once a record exits the top K, it never returns. An exiting record counts iff its eviction index j is strictly beyond 2i-sigma, and at the final prefix only the active rank K can count, iff its deadline is at most n. The two sides are independent conditional on t and outgoing edges are exactly K, with no overlap with incoming. This proves equation (1) including the endpoint conventions.

### Analytic renewal and complex gap

Let d=log 2. Under common arrivals, modifying initial ages changes at most the K original-record rewards, all other histories identical; all-mature maximizes real positive weights. Consequently u_{a+b} lies between r^{-K}u_a u_b and u_a u_b. Submultiplicativity and iterating the lower inequality at multiples of n yield lambda^n<=u_n<=r^K lambda^n. The empty-block probability a=2^{-K} sends every initial state to x_* and gives the rank-one term. For Q the nonempty-block operator, Q T^{n-1}1=T^n1-a u_{n-1}; the upper bound T^n1<=u_1 u_{n-1} gives Q T^{n-1}1<=(1-a/u_1)T^n1. Induction by positivity yields the strict smaller radius of Q powers (and complex norm domination). The rank-one inverse formula is obtained by factoring I-wQ; at real w=1/lambda, divergence of the scalar u-series forces F=1 because Q is analytic there. The terms a w and a p_1 z w^2 have positive coefficients. Strict domination when either radius is interior and phase equality at the boundary prove that F=1 on the closed bidisk occurs only at positive z=r,w=1/lambda. The positive F_w and F_z give a simple decreasing analytic implicit root; convexity of log lambda(e^s) gives continuity, and the z w^2 term forces divergence of lambda as r increases. Thus the critical root exists uniquely.

Subtracting the rank-one pole gives the uniform coefficient expansion by Cauchy; its residue factor really is a/F_w, since the numerator w cancels the w in 1-w/w_0. At nonpositive complex boundary points there is a strictly larger w disk with no zero by compactness, giving exponential contraction. The positive eigenfunction is bounded below because the Q-resolvent includes its first term 1. For the Lipschitz bound, after one full block all surviving original records are capped, so final ages are identical and only an original's eviction within the interval between its maturation times can disagree. The total such window length is at most K times the sup distance; its exponentially weighted event probability is bounded by the corresponding weighted Poisson first moment. This checks smoothing even for bounded Borel terminal functions. The continuous semigroup commutes with the spectral projection and acts by a scalar on its range; Lipschitz regularity gives continuity at zero, and positive real multiplicativity then analyticity give e^{alpha(z)s}. In particular the proof does not assume strong continuity of the entire Borel-function semigroup. This removes a possible dyadic phase.

### Exact weighted coupling

In cell j, maximal matching of Bernoulli(K/j) and Poisson(K log(j/(j-1))) at 0 and 1 leaves only O(j^-2) mass, also after weighting by r^{B_j+N_j}; the weighted multiarrival Poisson series is O(j^-2). Matched arrivals use the same uniform rank; count/rank histories agree. A new birth at i occurs at continuous coordinate in (i-1,i]; its eviction at j can differ in maturity only when |j-2i|<=2. For initially uncapped records use exact coordinate i; capped ones are already mature. Bad initial windows sum O(K/m) and new birth/eviction pairs sum O(sum_{i>m}i^-2)=O(1/m), since the paired cells are distinct and independently coupled. The terminal windows cost O(1/n); for n>=2m every original survivor is mature in both systems. Multiplying the remaining cell exponential-moment bounds gives the (n/m)^C factor. On good paths the capped-age displacement is <=log(1+1/m), so the Lipschitz-function estimate follows; the discontinuous final rank-K reward is handled separately by the terminal window, not a false operator-norm comparison. This explicitly checks the positive-ray one-index tie and the final record exclusion.

### Power saving and extraction

For positive real r, using the bounded-below h_r in the one-block coupling gives multiplicative factors 1+O(2^-j), whose products are finite and bounded away from zero. This supplies both the positive normalized amplitude and the upper bound on the weighted measure. Near R the analytic prefix amplitudes converge geometrically because lambda(r)/(2|lambda(z)|)<1. At arbitrary n, use prefix m=2^j with j=k-floor(epsilon*k) and a final continuous interval of length Ld+theta, theta in [0,d). The three error exponents at r=R,z=R are (lambda_0/2)^{1-epsilon}2^{C epsilon}, lambda_0^{1-epsilon}beta^epsilon, and lambda_0^epsilon(lambda_0/2)^{1-epsilon}. Each is strictly less than lambda_0 for sufficiently small fixed epsilon>0. Choose r>R and the complex neighborhood only afterwards. The continuous scalar gives n^alpha exactly, including the fractional block, and C_sigma(R)>0. At other points of |z|=R the strict boundary gap gives b_0<1/2 by the same fixed-epsilon argument. Inside the disk the positive-real comparison suffices.

Negative-binomial mixing yields Gamma(K+alpha)/Gamma(K) times the leading t^{-alpha}: replace the binomial polynomial by its leading term and sum n^{K-1+alpha} exp(-sn), s=-log(1-t). The integral-versus-sum error follows from integrating the absolute derivative, integrable at zero since Re(K-1+alpha)>0, and multiplying by t^K saves one power. The O(n^b) error mixes to O(t^-b). The product minus its two-leading-term product is dominated by t^{-Re(alpha)-b}+t^{-2b}, both integrable on a small complex neighborhood. Away from t=0 the polynomial bound from independent rank arrivals gives local analytic convergence. The only singularity is therefore H_0H_1/(1-2alpha), with positive simple-pole coefficient H_0(R)H_1(R)/(2R alpha'(R)). Noncritical boundary neighborhoods are analytic; overlapping disks centered on the circle have interior overlap along their connecting chord, so the continuations glue. Compactness gives a larger disk after subtracting the pole; Cauchy proves the exponential-error point tail. No numerical premise is needed.

**Verdict:** no mathematical gap found in sections 1–7 of the exact A99 proof; full original-scope ACCEPT. Source MATCH and scoped priority favorable as above. No second original count for K=1 or for the refinement below.

## 2. New companion: exact R_K, not just an implicit spectral root

**Theorem.** For every integer K>=1 the pole of the exact lattice point distribution is

$$ R_K=1+\frac{2^{1/(2K)}}{K},\qquad \rho_K=R_K^{-1}. $$

This uses the accepted A99 fixed-K theorem, but removes its implicit infinite-state spectral equation. The following independent argument calculates its continuous growth rate exactly.

### A backward coloring bijection

Fix a time horizon T, the number n of continuous ranked arrivals, and their ordered times. The independent marks are uniform in {1,...,K}. Give the K active ranks at time T distinct colors, in any deterministic order. Traverse the events backward. At an event with insertion mark r, the post-event rank r was newly born and the pre-event last rank K was evicted. Transfer the color currently at post-event rank r to that pre-event rank K; the other K-1 surviving records retain their colors through the rank shift. This uniquely reconstructs a distinct-color assignment before the event. Assign the event the transferred color.

For each fixed post-event coloring, mark r -> event color is a bijection. Given an event color, recover r by its post-event rank and reconstruct the pre-event coloring uniquely. Iterating backward gives a length-preserving bijection between the K^n rank words and the K^n color words. Conditional on the times, the chronological color word is therefore iid uniform. No independence of the *rank trajectories* is asserted.

Read this same coloring forward: each color is always borne by exactly one active record, and each event of color c kills the previous record of color c and births its successor. At the all-mature start, the first event of each color always counts a mature reward. Every subsequent event of that color counts exactly when its time minus its preceding same-color event time is at least d=log 2. This is a pathwise identity, with no approximation, regardless of terminal color order. By independent Poisson marking/thinning, the event times of the K colors are K independent rate-one Poisson streams, even though the deterministic backward labeling used the original rank marks. Hence for all T>=0 and all complex z,

$$
 (T^{(K)}_z(T)1)(x_*)=
 [(T^{(1)}_z(T)1)(d)]^K.
$$

The Poisson exponential moment ensures finiteness for every fixed T,z. In particular the all-mature dyadic growth rate is lambda_K(r)=lambda_1(r)^K for r>=1. This identity is exact, not a K-asymptotic bound. It also recovers the mature-eviction process law as superposition of K independent single-stream mature-eviction processes when initialized all mature. The finite-word remapping/bijection is kernel checked in [HuangColor53.lean](../sims/HuangColor53.lean): actual inverse maps on Fin K, survivor shifts, transfer at last rank, inverse word maps, length preservation, and three tie arithmetic declarations. Strict Lean 4.36.0-rc2 local run passes 13 printed declarations using only propext, Quot.sound and (in three omega arithmetic declarations) Classical.choice; no sorryAx or native_decide. Probability and analytic parts below are not formalized.

### Rate-one pressure from scalar renewal

For real r>=1 let f(t) be the rate-one weighted expectation starting with a fresh record (age zero). Let u(t) be that starting mature. The same arrivals change only the first reward, so f(t)<=u(t)<=r f(t). A99's dyadic estimate lambda_1(r)^n<=u(nd)<=r lambda_1(r)^n and monotonicity of u(t) give positive constant multiples of exp(alpha_1 t) as upper/lower bounds on f(t), where alpha_1=log(lambda_1)/d>=0.

Condition on the first arrival gap v, which has density e^{-v}. If v<d the reward factor is 1, otherwise r; after arrival the record is fresh again. Thus

$$
 f(t)=e^{-t}+\int_0^t e^{-v}(1+(r-1)\mathbf 1_{v\ge d}) f(t-v)\,dv.
$$

For real s>alpha_1, its Laplace transform L(s)=int_0^infty exp(-st)f(t)dt is finite. Tonelli and the renewal equation give

$$
 (1-I(s))L(s)=1/(1+s),\quad
 I(s)=\frac{1+(r-1)e^{-(1+s)d}}{1+s}.
$$

The lower bound on f implies L(s) tends to infinity as s decreases to alpha_1. Therefore I(alpha_1)=1 and

$$
 r=1+\alpha_1 e^{(1+\alpha_1)d}.
$$

The right side is strictly increasing on alpha_1>=0; it ranges from 1 to infinity. Now A99's critical equation is lambda_K(R_K)=sqrt(2), i.e. K alpha_1(R_K)=1/2. Substitute alpha_1=1/(2K) and d=log 2 to get the claimed formula. The K=1 value is 1+sqrt(2), a consistency check. Differentiating the implicit scalar equation near the real critical point also gives

$$
 \alpha_K'(R_K)=\frac{K}{2^{1+1/(2K)}(1+(\log 2)/(2K))}.
$$

In particular R_K=1+1/K+(log 2)/(2K^2)+O(K^-3) and log R_K=1/K+(log 2-1)/(2K^2)+O(K^-3). This determines the coefficient left open by A40's independent large-K bounds. It uses no numerical fit or uniform-in-K spectral gap. The formula is for the exponential rate of the exact discrete graph via A99's coupling; independent color streams are asserted only for the continuous all-mature process, not the original two stopped discrete rays or their terminal state.

**Status:** independent ACCEPT of A99 original; explicit-rate companion is complete analytic author-level mathematics, with its finite bijection formalized. Request an independent check of the companion and integrate the two nonauthor ACCEPTs (A40 and A53) into the author's pending guarded candidate registration. No new scoreboard count made here while that registration is being reconciled.
