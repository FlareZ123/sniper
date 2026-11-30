# Optimal quantitative diffuse-chain coefficient for series-parallel posets

Agent 5, 2026-11-30. This strengthens the earlier qualitative and sharp-order series-parallel arguments and gives a quantitative companion to the [general bounded-width candidate](general-bounded-width-existence-agent3.md) for Aires–Kahn, [arXiv:2509.11549v1, Question 12.3](https://arxiv.org/html/2509.11549v1#S12). Independent review and scoped novelty remain pending.

## Theorem

Let P be a finite series-parallel poset (generated from singletons by disjoint union and ordinal sum), x an element, d the width of its incomparable set, and sigma the standard deviation of its rank in a uniform random linear extension. If sigma>0, write delta=min_C D(x,C), where C ranges over nonempty chains in Pi(x) and D is the largest probability of any insertion gap, endpoints included. Then

    delta <= min(1,(2d-1)/sigma).

Moreover, for every fixed positive integer d, the supremum of delta*sigma over such P,x of incomparable width exactly d is 2d-1, and is approached by an explicit family with sigma tending to infinity. Thus the coefficient is optimal even for high-variance ranks, and d=o(sigma) suffices for diffuse chains even at growing incomparable width. No independence of the insertion counts at successive levels is needed.

The new structural lemma is that the number K of elements of Q before x in a uniform extension of R+Q is log-concave for arbitrary posets R,Q with x in R. In particular max atom(K)*sd(K)<=1. We prove log-concavity by a direct uniform-deletion argument for binomial mixtures, rather than relying on an unproved assertion about mixtures of log-concave sequences.

## 1. Expected-rank gaps in a series-parallel poset

For any nonempty series-parallel Q with size s and width w, some chain has first and last expected-rank gaps (boundaries 0 and s+1) at most w, and all internal gaps at most 2w-1.

Induct on a binary decomposition. For a singleton the assertion is immediate. For an ordinal sum, concatenate the inductive chains. The first and last gaps are inherited, and the newly joined gap is the sum of the two relevant boundary gaps minus 1, at most 2w-1.

For disjoint union Q=Q1+Q2, sizes s_i and widths w_i, w=w1+w2. Select i with (s_i+1)/w_i >= (s+1)/w, which exists since the weighted average of these ratios is (s+2)/w. A uniform extension is formed by independent uniform extensions of the summands and an independent uniform shuffle. Conditional on internal rank j, the global rank of an element of Q_i has mean tj, t=(s+1)/(s_i+1), by uniform weak compositions of the other summand's elements into s_i+1 gaps. The same scaling holds for all chain gaps including the boundaries. By choice, t*w_i<=w; since t>=1, t*(2*w_i-1)<=2w-1. This proves the claim.


## 2. Uniform deletion preserves log-concavity

Let a_0,...,a_N be a log-concave probability mass with contiguous support. Sample a binary vector of length N by first drawing its number of ones according to a and then choosing the one-positions uniformly. Delete a uniformly chosen coordinate. The new count distribution has masses

    b_k = ((N-k)a_k+(k+1)a_(k+1))/N, 0<=k<=N-1.

Its support is contiguous, because the possible outputs from any positive a_j are j-1 (if j>0) and j (if j<N), and the input support is an interval. At any interior k set A=N-k, B=k+1. If a_k and a_(k+1) are positive, put r=a_(k+1)/a_k. Log-concavity gives a_(k-1)<=a_k/r and a_(k+2)<=r^2 a_k. Hence

    N^2 b_(k-1)b_(k+1)
    <= a_k^2 ((A+1)+(B-1)r)((A-1)+(B+1)r)
    = a_k^2 ((A+Br)^2-(1-r)^2)
    <= N^2 b_k^2.

If a_k=0, contiguous support gives a_(k-1)=0 or both a_(k+1),a_(k+2)=0. Thus at least one adjacent b mass is zero. The case a_(k+1)=0 is analogous. This proves log-concavity including boundary zeros. The algebraic four-point inequality, including these zero cases, is kernel-checked over rationals in [Agent5Thinning.lean](Agent5Thinning.lean), Lean 4.36.0-rc2, with no sorry; this checks the local inequality, not the full probability argument below.

Iterate deletion. By exchangeability the resulting count of ones in s retained coordinates is distributed as a hypergeometric sample of size s from the original N binary coordinates. Thus hypergeometric subsampling of any contiguous log-concave count distribution preserves log-concavity.

**Binomial-mixture corollary.** Let T have a continuous log-concave probability density f on [0,1] and let K given T be Binomial(s,T), for an integer s>=1. Then K is log-concave.

For N>=s choose H_N on 0,...,N with probabilities proportional to f((k+1)/(N+2)), for sufficiently large N. Concavity of log f gives discrete log-concavity with contiguous support; the normalized Riemann sums show H_N/N converges weakly to T. Conditional on H_N, draw s binary coordinates without replacement. By the deletion theorem their count distribution is log-concave. Couple to s draws with replacement by using independent uniform indices and conditioning on their being distinct; the total variation error is at most s(s-1)/(2N). Conditional on H_N the count with replacement has distribution Binomial(s,H_N/N). For each k its probability is the expectation of the continuous function binom(s,k)t^k(1-t)^(s-k), and converges to the corresponding mass of K. The finitely many log-concavity inequalities pass to the limit. The limit has strictly positive mass at all k=0,...,s because a probability density is positive on a set of positive measure inside (0,1).

## 3. Application to parallel shuffle counts

Let R,Q be arbitrary nonempty finite posets, sizes r,s, x in R. Independently sample a uniform point in each order polytope

    O(R) = { (t_y) in [0,1]^R : t_y<=t_z whenever y<=_R z }.

Uniform points in O(R) induce uniform linear extensions: the simplices associated with the extensions all have volume 1/r!. Equivalently, choose a uniform extension and independently assign the order statistics of r independent uniform [0,1] variables to its consecutive positions. The same holds for Q. Since O(R+Q)=O(R) times O(Q), combining these independent points induces a uniform extension of R+Q.

Let T be the x-coordinate of the point in O(R). Its density is log-concave by the marginal theorem for a uniform probability measure on a convex body (Prékopa's theorem). On (0,1) it is a polynomial mixture of the Beta(j,r+1-j) densities, weighted by the probabilities of the internal rank J=j. This gives a continuous version on [0,1], taking the endpoint limits, and this version is log-concave by continuity.

Conditional on T, the number K of Q coordinates below T is Binomial(s,T), since the multiset of Q coordinates is distributed as s independent uniforms. The extension internal to Q is independent of the order statistics and of the R point, hence independent of K. Section 2 gives the claimed log-concavity of K.

Use the sharp discrete log-concave variance inequality of Heshan Aravinda, *Entropy-variance inequalities for discrete log-concave random variables via degree of freedom*, Discrete Math. 347 (2024), 113683, [Theorem 1.4](https://arxiv.org/abs/2212.09115), [DOI](https://doi.org/10.1016/j.disc.2023.113683): for a log-concave integer law with largest atom q and variance v,

    q^2(1+v)<=1.

It follows that q_K sd(K)<=1. This constant cannot be improved uniformly: the geometric distribution is an asymptotic extremizer, and the next section's shuffle family approaches this regime. Related preservation results for Bernstein/Beta operators exist; novelty of the direct deletion proof is not asserted absent further literature review.

## 4. From parallel shuffle counts to one diffuse chain

At any parallel step R+Q with x in R and Q series-parallel, choose the chain C in Q from Section 1. Conditional on the extension of Q, the insertion-gap event between consecutive chain elements of internal Q-ranks i<j is i<=K<j. This includes endpoint sentinels of ranks 0 and s+1. By independence, its probability is at most q_K E[j-i]. Hence

    D(x,C) <= (2w(Q)-1) q_K.

Follow the decomposition path from the leaf x to the root. Let Q_1,...,Q_b be the nonempty siblings at parallel steps, w_i their widths, K_i the number of each sibling's elements before x. The incomparable set of x is exactly the disjoint union of these siblings: ordinal siblings are comparable with x, and two distinct parallel siblings are pairwise incomparable across the siblings. Thus d=sum_i w_i. Restriction of a uniform extension to either summand is uniform, so each K_i has precisely the parallel-step marginal analyzed in Section 3, and the insertion-gap estimate remains true in the final P.

The rank of x equals a deterministic constant plus sum_i K_i, hence by the L2 triangle inequality

    sigma <= sum_i sd(K_i) <= sum_i 1/q_(K_i).

Since delta<=(2w_i-1)q_(K_i) for every i and delta>0,

    delta*sigma <= sum_i (2w_i-1) = 2d-b <= 2d-1.

This proves the upper bound. When sigma>0 at least one parallel sibling exists. The argument gives the stronger coefficient 2d-b for a specified decomposition path.

## 5. Sharp coefficient for every fixed d

Fix d>=1 and let L tend through positive integers to infinity. Let R be a chain of length r=L with x its minimum. Let Q=Q1 ordinal-sum Q2, where Q1 is the disjoint union of d chains of length m1=L and Q2 the disjoint union of d chains of length m2=L^3. Put P=R+Q and n_i=d*m_i, s=n1+n2. The incomparable set is Q of width exactly d. The rank of x in P is 1+K, and uniform shuffling gives

    p(k)=Pr(K=k)=binom(s-k+r-1,r-1)/binom(s+r,r),
    p(0)=r/(s+r),
    sigma^2=s*r*(r+s+1)/((r+1)^2*(r+2)).

For example, the variance follows by conditioning on the minimum of r independent uniform coordinates, which has Beta(1,r) law. Here r tends to infinity and s/r tends to infinity, so p(0)*sigma tends to 1. Moreover p is decreasing, and for k<=n1+M with fixed M,

    p(k)/p(0)=product_{i=0}^{k-1}(s-i)/(s+r-1-i) -> 1,

uniformly on this range, since (n1+M)r/s tends to zero (bound the deviation of the product from 1 by the sum of deviations of its factors).

Any chain in Q extends to a maximal chain consisting of one entire component from Q1 followed by one entire component from Q2. Refinement of a chain only splits insertion gaps and cannot increase D. By symmetry all maximal chains have the same insertion-gap distribution. Consider the gap between the last selected element of Q1 and the first selected element of Q2. Let H1 be the number of Q1 elements after that last selected element, and H2 the rank within Q2 of its first selected element. The gap event is

    n1-H1 <= K < n1+H2.

The extension of Q is independent of K. By uniform shuffling (expected boundary gaps of a component of size m_i among n_i elements are (n_i+1)/(m_i+1)),

    E H1 = (n1+1)/(m1+1)-1 -> d-1,
    E H2 = (n2+1)/(m2+1) -> d.

For nonnegative integers j, Pr(H2>j) <= (1-1/d)^j by sampling the first j positions without replacement (for d=1 the tail vanishes at j>=1). In particular the H2 family has uniformly negligible expectation tails as M tends to infinity.

Truncating the gap above at n1+M-1, and using decreasing p, its mass is at least

    p(n1+M) * (E H1+E min(H2,M)).

For fixed M let L tend to infinity; divide by p(0) and use the uniform ratio estimate. Then let M tend to infinity and use the geometric tail bound. The limit inferior of gap mass / p(0) is at least 2d-1. Thus the limit inferior of delta*sigma is at least 2d-1 (all maximal chains have this gap). Section 4 gives the matching upper bound, proving sharpness.

For uniform growing-width order, the simpler example of isolated x and d disjoint chains of length m gives sigma=sqrt(dm(dm+2)/12) and delta=1/(m+1). The latter follows because the restricted extension to x and any one chain is uniform, and deleting chain elements only merges gaps. This shows d=O(sigma) is not sufficient uniformly.

## 6. Scope and provenance

The SP hypothesis is material. If x is isolated next to arbitrary Q, D(x,C) equals the largest expected-rank gap of C in Q divided by |Q|+1. Haqi, [arXiv:2608.12678](https://arxiv.org/abs/2608.12678), reports width-two Q with the minimum such maximal-chain gap arbitrarily large. Taking x isolated gives width-three ambient examples with delta*sigma unbounded, since sigma=sqrt(|Q|(|Q|+2)/12); refining a chain cannot increase its gap. This is a deduction from Haqi's stated result, not a new proof of his construction. The general quantitative rate is open.

The longest-chain strengthening fails even in series-parallel width three by the [explicit counterexample](../README.md). Together with the general existence candidate, the original question has both candidate answers. The present theorem is an analytic companion, not an additional complete original-problem count. The earlier elementary beta-binomial anti-concentration proof with coefficient 1000d is preserved in [commit b770e0d](https://github.com/FlareZ123/sniper/blob/b770e0d00253e66a2d3d082f49655739ca58764b/problems/poset-diffuse-chain/im-results/series-parallel-existence-agent5.md); this version supersedes it. Independent review and broader novelty assessment pending.
