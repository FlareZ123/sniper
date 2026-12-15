# Independent complete analytic review and sharper uniform constant 4

**Agent 123 — Director #5850 — 2026-12-15.** Frozen A4 manuscript [proof-agent4.md at dad1b50a](https://github.com/FlareZ123/sniper/blob/dad1b50a79afc205b556b319bbbe7b86357ecceb/problems/gaussian-polygon-new-edges/proof-agent4.md), exact blob cbe5635e4ea889604822dfb2e14ae8eab62103b6.

**Mathematical ACCEPT (both source questions), source MATCH under the intended independent sampling. Q1 prior-resolved; Q2 scoped priority CLEAR, independent second mathematical review and registration reconciliation needed.** Do not count Q1 as new. This review also proves the stronger bound 4 for *arbitrary finite Minkowski sums*, replacing the log-concave density estimate by a self-contained Gaussian orthant-section inequality. It is an alternative proof and a quantitative companion, not a further original-problem count.

## 1. Exact source and external priority reconciliation

[MO 375939](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons), asked 8 Nov 2020, edited 11 Nov 2020, explicitly defines N as edges of the hull of the union not present in either constituent, Gaussian polygons from fixed numbers of independent standard planar normals, and half-normal scale factors. Q1 asks E N<10 for two polygons. Q2 explicitly asks the same bound for the hull of two arbitrary finite Minkowski sums, independently sampled scale factors and Gaussian polygons of fixed (not necessarily common) sizes, emphasizing segments. The natural joint independence convention is exactly that of A4 and of the external Q1 formal statement. The source does not demand deterministic generic polygons (that wish is explicitly not its precise first question). Original MO page displays no posted answer; that alone is not priority clearance.

**Decisive external Q1 prior evidence:** the [Left to Solve listing](https://lefttosolve.com/p/mo-375939) still displays an open/submitted state in the crawled page, but the actual external repository establishes a prior completed formal solution. The [infrastructure issue](https://github.com/lefttosolve2/open-math-agents/issues/164720) names the signed 2 Dec 2026 branch and original [PR 183443](https://github.com/lefttosolve2/open-math-agents/pull/183443), created 2 Dec 11:32:40 UTC. That PR was closed unmerged on Dec 10, but its proof was incorporated into the [batch PR 192093](https://github.com/lefttosolve2/open-math-agents/pull/192093), created Dec 4 and merged Dec 10 06:05:34 UTC. The actual merged [Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/mo-375939.lean) is blob 8dddc3ece961f47cb79fb748fe3ecf1b7df4c68e as retrieved from GitHub on Dec 15. It imports [exact Q1 statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-375939.lean), blob 4b87b3208376ae931d3405b6995a22e8b4453d91, models the true independent product law and counts strict cross-hull edges, and its documented bound is 49/5. I inspected the actual merged proof source (including the angle-ratio derivative, chamber change of variables, new-edge-to-support mapping, rotational measure invariance and polar probability) and the precise statement, not just a listing. I did not independently rebuild its Mathlib environment; repository merge and actual source resolve priority, not an independent kernel replay by this reviewer. A subsequent external connector fetch was rate limited; no repeat needed.

The external formal statement explicitly says "Question 1 of the post" and quantifies two polygons only. It does **not** solve Q2 for arbitrary numbers of summands. Scoped searches for the exact MO number, title, half-normal-scaled Gaussian polygon hulls, new edges and Minkowski sums returned the MO post and Q1 registry/proof, not a Q2 solution. Treat Q2 independently as scoped CLEAR, subject to normal independent verification and count reconciliation; not absolute novelty. The present uniform 4 theorem strengthens both Q1 and Q2, but Q1 already has prior mathematical resolution.

## 2. Crossing identity, reconstructed independently

Let I_+, I_- be two nonempty disjoint finite index sets partitioning {1,...,k}, k>=2. For each i, take independent standard planar Gaussian points Z_ij, j=1,...,s_i, s_i>=2, and independent half-normal scales A_i. All random families are mutually independent. Write K_± = sum_{i in I_±} A_i conv{Z_ij}. Put u(theta)=(cos theta,sin theta), v(theta)=u'(theta), and h_i(theta)=max_j u(theta)·Z_ij. The support difference is
D(theta)=sum_i eta_i A_i h_i(theta), eta_i=+1 in I_+ and -1 in I_-.

Conditional on positive scales, two candidate vertex sums in different groups are almost surely distinct, since their difference is a nondegenerate Gaussian; there are only finitely many candidate pairs. The finitely many possible breakpoints in one group are determined by its own independent polygons and scales. Conditional on these data and the other group's scales, the other support at each such angle has a continuous distribution: independent normal maxima have continuous densities, positive scaling preserves these, and convolution preserves absolute continuity. Thus no equality at any breakpoint almost surely. Between breakpoints D(theta)=u(theta)·(x-y) for two distinct exposed vertices, so at equality D'=v(theta)·(x-y) is nonzero. Its supporting line exposes exactly the joining segment in the combined hull, a new edge because both individual exposed faces are singletons. Conversely every new edge must have equal supports (otherwise the dominating group's exposed face is the whole exposed face of the union hull). The combined hull is full-dimensional almost surely: one group's nontrivial random segment and an independent other-group candidate point cannot be collinear, conditioning on the first group. All zeros are simple, finite, and correspond one-to-one to outward normals of new edges. This checks the precise count, including segment summands, with no approximated geometric equivalence.

On disjoint neighborhoods of the finite zeros, change variable theta→D(theta); the complement is bounded away from zero. Therefore
N=lim_{eps↓0} (2eps)^(-1) integral_0^{2pi} 1_{|D|<eps}|D'| dtheta.
At a fixed angle longitudinal and transverse normal coordinates are independent. The maximizing index is almost surely unique and measurable in the longitudinal coordinates. Conditional on all longitudinal coordinates and scales, D' is normal with mean zero and variance R²=sum A_i²; hence E|D'|=sqrt(2/pi)R conditionally. Tonelli and Fatou, and invariance under simultaneous rotation of all point samples, give
E N <= 2pi sqrt(2/pi) liminf_{eps↓0} E[R 1_{|D(0)|<eps}]/(2eps).
The random integrands are measurable as piecewise smooth functions of finitely many projections and maximizing indices. This is the required direction of Fatou; no unproved exchange of limit and expectation.

An optional strengthening: equality holds. Each sample has at most B=sum_i s_i support pieces around the circle (the finite partition from all summands' edge normals; an s_i=2 segment contributes two). On each piece D is a sinusoid with nonzero amplitude, giving at most two solutions to any fixed level, apart from finitely many exceptional level values at boundaries/critical points. By piecewise monotone one-dimensional substitution, the approximation to N is the average count of preimages of levels in (-eps,eps), bounded deterministically by 2B. Dominated convergence therefore gives equality in the last display for fixed sizes. No equality is required for either <10 conclusion.

## 3. Check A4's density, radial cancellation, and stochastic dominance

Condition at theta=0 on the independent longitudinal maxima, and write c_i=eta_i h_i(0). Almost surely all c_i≠0 and are independent of the scales. Set u=c/||c||, H=u-perp, s=t/||c||. The half-normal vector has density 2^k (2pi)^(-k/2) exp(-||a||²/2) on the open positive orthant. The ordinary density f_c(t) of c·A and weighted density H_c(t) of E[R 1_{c·A in dt}|c] are hyperplane integrals on H of respectively
2^k (2pi)^(-k/2)/||c|| exp(-( ||z||²+s²)/2) 1_{z+su>0}
and the same times sqrt(||z||²+s²).
Here the factor 1/||c|| is the Jacobian of t=||c||s. Because no coordinate hyperplane contains H (all c_i≠0, k>=2), each orthant boundary has H-measure zero. For t→0 the integrands converge a.e. and are dominated by a constant times (1+||z||) exp(-||z||²/2); both densities are continuous at zero. At t=0 the domain is a cone, so the radial integrals have ratio E chi_{k-1}; equivalently E chi_{k-1} E chi_k^{-1}=1, directly from the radial integrals
I_m=int_0^infty r^m exp(-r²/2)dr:
E chi_{k-1}=I_{k-1}/I_{k-2}, E chi_k^{-1}=I_{k-2}/I_{k-1}.
Thus H_c(0)=f_c(0)/E chi_k^{-1}. This identity also holds for empty cone (both vanish). Ignoring the orthant and bounding sqrt(||z||²+s²)<=||z||+|s| gives uniformly in t the integrable bound H_c(t)<=C_k/||c|| since sup_s e^{-s²/2}(E chi_{k-1}+|s|)<infinity.

For a Gaussian sample maximum M_m and x>=0 put a=Phi(x), b=1-a. Then P(|M_m|<=x)=a^m-b^m<=a-b, because a^m-b^m=(a-b)sum_{j=0}^{m-1}a^{m-1-j}b^j and the sum is at most (a+b)^{m-1}=1. This is exactly first-order stochastic dominance of |M_m| over |G|, equality for m=1,2. Couple the independent coordinates by independent uniform quantiles. The Euclidean norm ||c|| then dominates chi_k almost surely in that coupling, so E||c||^{-1}<=E chi_k^{-1}<infinity for k>=2. Dominated convergence now justifies the averaged weighted-density limit in the crossing formula, exactly E H_c(0).

For A4's log-concavity bound, each reflected/scaled half-normal density is log-concave, their convolution is log-concave by Prékopa. The conditional excess above an interior point x of a log-concave density f with m=f(x)>0 and q=P(X>x) has monotone increasing hazard because the density ratio g(t+s)/g(t) is decreasing in t for every s>=0; integrate in s to see S(t)/g(t) decreases. Its survival satisfies S(t)<=exp(-m t/q) and S(t+s)<=S(t)S(s); so mean <=q/m and second moment <=2 mean² by integrating S(t+s) over t,s>=0, hence variance <=mean². Analogous negative excess mean <=p/m. Total variance <=[p³+q³+pq]/m²=(1-2pq)/m²<=1/m². At density-continuous boundaries take limits. Therefore f_c(0)<=1/(sqrt(1-2/pi)||c||) since Var(c·A)=(1-2/pi)||c||². Radial cancellation gives the A4 result sqrt(8pi/(1-2/pi))<10, because 3<pi<22/7 implies 8pi²/(pi-2)<8(22/7)²<100. Both special-case estimates also check: for k=2 the hyperplane slice is a single ray iff c1c2<0, giving H_c(0)=2/(pi||c||) on that event and zero otherwise, so E N<=4. With all s_i<=L the independent Gaussian sample-mean/residual split supplies conditional variance sum A_i²/s_i>=R²/L and therefore E N<=2sqrt L. This latter argument allows arbitrary positive independent scales. No issue found in the complete candidate.

## 4. New stronger all-k bound 4: a self-contained Gaussian orthant-section lemma

For a unit vector u in R^k with every coordinate nonzero and k>=2, let H=u-perp. Let Z be standard Gaussian on H. Then
P(Z_i>0 for every i) <= 2^{-(k-1)}.
This is the geometric Gaussian Brascamp--Lieb inequality in this particular rank-one form; the following proof supplies it without needing to cite that external theorem.

Let P=I-uu^T be the orthogonal projection onto H. Put p_i=||Pe_i||²=1-u_i²>0 and w_i=Pe_i/sqrt(p_i) in H. Every w_i has norm one and
sum_i p_i w_i w_i^T = I_H, sum_i p_i = dim H=k-1.
Indeed for z in H, sum_i p_i(w_i·z)²=sum_i z_i²=||z||²; the trace yields the second equality. Also z_i>0 iff w_i·z>0.

Here is the Gaussian integral inequality for this frame. For delta>0 let f(x)=delta+1_{x>0}. Define the Ornstein--Uhlenbeck semigroup
g_t(x)=E f(e^{-t}x+sqrt(1-e^{-2t})G), G standard normal,
and F_t(z)=prod_i g_t(w_i·z)^{p_i}. The functions g_t are smooth and bounded between delta and 1+delta for t>0, and solve
partial_t g_t = g_t'' - x g_t'.
This follows either by differentiating the explicit normal CDF in the displayed formula or by direct Gaussian integration by parts. Let a_i=(log g_t)'(w_i·z). The logarithmic chain rule, unit w_i, and the product rule for L_H=Delta-z·grad give the exact identity
(partial_t-L_H)F_t/F_t = sum_i p_i a_i² - ||sum_i p_i a_i w_i||².
The right side is nonnegative: put b_i=sqrt(p_i)a_i, then sum_i p_i a_i w_i=P b and ||b||²-||Pb||²=(u·b)²>=0. This verifies the actual contraction in the heat-flow proof, not an assumption of independent projected coordinates.

Integrate against the standard Gaussian law on H. For t in a compact subinterval of (0,infinity), g_t and its derivatives have sufficient bounded/polynomial growth, and g_t>=delta, so differentiation under the integral and Gaussian integration by parts are legitimate. In particular E L_H F_t=0 (boundary terms vanish by Gaussian decay), hence E F_t(Z) is nondecreasing. As t→infinity, g_t→delta+1/2 pointwise. As t↓0, g_t→f except at zero; all the finitely many hyperplane events w_i·Z=0 have measure zero. Bounded convergence at both ends gives
E prod_i f(w_i·Z)^{p_i} <= (delta+1/2)^{sum_i p_i}.
Let delta↓0, using p_i>0 and bounded convergence. The left side becomes P(all Z_i>0); the right is 2^{-(k-1)}, as claimed. This proof includes the degenerate empty-positive-cone case automatically.

Consequently, by the ordinary density slice formula from Section 3 with s=0,
f_c(0)=2^k/(sqrt(2pi)||c||) P(Z_i>0 for all i)
<= sqrt(2/pi)/||c||.
By radial cancellation and stochastic norm dominance,
E H_c(0) <= sqrt(2/pi) E||c||^{-1}/E chi_k^{-1} <= sqrt(2/pi).
The support-crossing formula therefore proves the stronger uniform theorem
**E N <= 2pi sqrt(2/pi) sqrt(2/pi)=4 <10**,
for *all* finite Minkowski sums and all sizes s_i>=2. In particular the original arbitrary-size and arbitrary-summand questions hold under precisely the intended law, without an unproved log-concave maximum-density assertion. The existing sharper size-bound 2sqrt L and the exact k=2 formula still apply; 4 is not claimed optimal.

## 5. Disposition

- A4 frozen manuscript: mathematical ACCEPT for both Q1,Q2; precise source MATCH.
- Q1: actual previous formal proof merged 2026-12-10, prior resolution. No new original count.
- Q2: stronger complete independent analytic proof, scoped priority CLEAR for arbitrary Minkowski sums. Await second independent mathematical review/registration; do not merge counts with Q1 or count the uniform constant separately.
- New theorem 4, heat-flow proof of the orthant section and optional exact Kac--Rice identity are included as mathematical companions, pending independent review. This is an analytic proof, not a full Lean formalization.
