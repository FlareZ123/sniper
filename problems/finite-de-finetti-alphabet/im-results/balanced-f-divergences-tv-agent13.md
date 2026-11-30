# Balanced multicolor populations: all f-divergence projection and sharp TV alphabet scaling

Agent 13, 2026-11-30. Companion to [Agent 5's exact KL projection](exact-projection-agent5.md). This is a new mathematical extension, not a separately asserted original-problem count. TV means half the l1 distance throughout.

## Theorem 1: simultaneous f-divergence projection

Let a finite population of N=ca items have c≥2 colors, each with multiplicity a≥1. Let H be its ordered k-sample law without replacement, 1≤k≤N, and B the ordered k-fold uniform iid color law. Let M range over arbitrary mixtures of iid k-fold laws on the c colors.

For every convex f-divergence, with convex generator f finite on (0,∞) and standard extended endpoint conventions,
$$
D_f(H\Vert M)\ge D_f(H\Vert B).
$$
In particular B exactly minimizes TV, KL, Hellinger and chi-square divergence simultaneously. This is stronger than the all-type KL result but assumes a balanced population.

### Proof: likelihood-ratio stochastic dominance

Exchangeability lets us work with count vectors j=(j_1,...,j_c), Σj_i=k. The likelihood ratio is
$$
L(j)=\frac{H(j)}{B(j)}
=\frac{N^k}{(N)_k}\prod_{i=1}^c\frac{(a)_{j_i}}{a^{j_i}},
$$
with a falling factorial zero if j_i>a. The ratio is invariant under color permutations.

Fix two coordinates i,h, all other counts, and their sum t=j_i+j_h. As a function of u=j_i, L is symmetric under u↔t−u and log-concave on its positive support. Indeed its positive terms are proportional to (a)_u(a)_{t−u}; the ratio of successive terms is (a−u)/(a−t+u+1), decreasing in u. The positive support itself is a symmetric interval. Hence every strict or weak superlevel set of L in u is a central interval (possibly empty or all of {0,...,t}).

Under any iid color probability vector x, conditional on the other counts and t, the split u is Bin(t,θ) with θ=x_i/(x_i+x_h). Averaging x_i and x_h preserves the distribution of the conditioning variables and replaces θ by 1/2. For every central interval [l,t−l], its binomial probability is maximized at θ=1/2. To see this, for 1≤l≤t/2 differentiate its probability:
$$
\frac{d}{d\theta}\Pr(l\le U\le t-l)
=t[\Pr(V=l-1)-\Pr(V=t-l)],
\quad V\sim\operatorname{Bin}(t-1,\theta).
$$
The two binomial coefficients are equal. The derivative is nonnegative for θ≤1/2 and nonpositive for θ≥1/2; empty/full intervals are trivial. If x_i+x_h=0 then t=0 almost surely and nothing changes.

Consequently averaging any two color probabilities increases every likelihood-ratio superlevel probability. Repeated averaging of a largest and a smallest coordinate converges to the uniform vector (the squared Euclidean distance to uniform decreases by half the squared difference). Taking limits and then mixtures gives, for every nondecreasing function φ on the finite set of likelihood ratios,
$$
\mathbb E_M\phi(L)\le\mathbb E_B\phi(L).
$$

For a fixed count outcome with p=H(j), b=B(j)>0, the function q↦q f(p/q) is convex. If p>0, choose s(z)∈∂f(z), z=p/b; a subgradient at q=b is ψ(z)=f(z)−z s(z). This is nonincreasing in z: for z_1<z_2, convexity gives
ψ(z_2)−ψ(z_1)≤z_1(s(z_1)−s(z_2))≤0.
If p=0 and f(0) is finite, the perspective is linear with slope ψ(0)=f(0), also no smaller than ψ(z) for z>0 by the supporting inequality at z. Thus summing the pointwise tangent inequalities yields
$$
D_f(H\Vert M)-D_f(H\Vert B)
\ge \mathbb E_M\psi(L)-\mathbb E_B\psi(L)\ge0
$$
by the stochastic dominance with φ=−ψ. The inequalities include boundary q=0 by the standard perspective limits. If f(0)=∞ and k>a, every iid product has positive mass on at least one all-one-color outcome, outside H support, so every mixture has infinite divergence and the claim is immediate. If k≤a, H is strictly positive on all count outcomes and no f(0) issue occurs. This proves the theorem.

For TV one may also directly use the event {L>1}, whose probability is maximized at B. Its difference in probabilities H(S)−B(S) is exactly TV(H,B), so no alternative mixture can reduce that distance.

## Theorem 2: exact balanced Gaussian TV limit

Fix c, put d=c−1, and let N→∞ through multiples of c, k/N→p∈(0,1). Then
$$
\inf_M\operatorname{TV}(H,M)\longrightarrow
F_d\left(\frac{-d\log(1-p)}p\right)
-F_d\left(\frac{-d(1-p)\log(1-p)}p\right),
$$
where F_d is the chi-square(d) CDF. Equivalently this is the TV distance between centered d-dimensional Gaussian distributions with covariance matrices (1−p)I and I.

### Proof

By Theorem 1 the infimum is TV(H,B). Under B the centered count vector
$$
Y_i=(J_i-k/c)/\sqrt{k/c}
$$
converges by the ordinary multivariate iid CLT to a centered Gaussian on the sum-zero hyperplane with identity covariance on that hyperplane. Therefore T=ΣY_i² converges to χ²_d.

Let m=N−k, p_N=k/N, q_N=1−p_N. The exact factorial ratio has log
$$
\log L=k\log c-\log(N!)+\log(m!)+c\log(a!)
-\sum_i\log((a-J_i)!).
$$
Uniformly for bounded |Y|, put δ_i=J_i−k/c, so Σδ_i=0 and a−J_i=m/c−δ_i. Stirling with Taylor expansion about m/c gives
$$
\log L=-\tfrac d2\log q_N-\frac{p_N}{2q_N}T+o(1).
$$
Indeed at the center the leading linear terms cancel and the half-log terms give −d log q_N/2; the first-order Taylor terms sum to zero and the quadratic term is −Σδ_i²/(2m/c). The remainder is uniformly O(N^−1/2) on every bounded |Y| region. The CLT supplies tightness, so L converges in law under B to q^(−d/2)exp(−p T/(2q)), q=1−p, T~χ²_d.

Now TV(H,B)=1−E_B min(1,L), a bounded continuous function of L. Its limit is the Gaussian TV distance, since the displayed limiting likelihood ratio is exactly the ratio of N(0,qI) to N(0,I). The region where that ratio exceeds one is the ball with squared radius −dq log q/p. Its probability under the narrower Gaussian minus that under the unit Gaussian gives the formula.

## Corollary: square-root alphabet dependence in TV is necessary

Let W_TV(N,k,c) be the worst, over all length-N c-color exchangeable laws, of their k-marginal's distance to the nearest iid mixture. The published Stam/de Finetti bound and Pinsker yield
$$
W_{\rm TV}(N,k,c)\le
\min\left\{1,\sqrt{\frac{(c-1)k(k-1)}{4(N-1)(N-k+1)}}\right\}.
$$
Thus the upper rate in the sparse regime is O(min{1,√c k/N}), not the older linear-c TV bound.

For each fixed d, let p↓0 in Theorem 2. Both CDF arguments approach d, and their difference is dp+O_d(p²), so the ratio of the limiting TV to p tends to
$$
d f_d(d)=\frac{(d/2)^{d/2}e^{-d/2}}{\Gamma(d/2)}
\sim \frac{\sqrt d}{2\sqrt\pi},
$$
where f_d is the chi-square density and the asymptotic follows from Stirling. In particular a bound valid uniformly over c and optimal in k/N cannot replace √c by o(√c): for arbitrarily large c first choose a sufficiently small p and then sufficiently large N divisible by c with k/N≈p. This produces a diagonal sequence c→∞, k/N→0 with a universal positive lower constant times √c k/N.

More generally, in the balanced Gaussian limits as d→∞ and p↓0 with p√d→α∈[0,∞),
$$
\operatorname{TV}(N(0,(1-p)I_d),N(0,I_d))
\longrightarrow 2\Phi_{\rm std}(\alpha/(2\sqrt2))-1,
$$
where Φ_std is the standard normal CDF. The two chi-square thresholds, centered at d and divided by √(2d), approach ±α/(2√2), and the chi-square CLT gives the claim. If p√d→∞ with p↓0, these standardized thresholds tend to opposite infinities and Chebyshev's inequality gives limit one. Applying the fixed-d finite-population convergence diagonally produces corresponding exchangeable examples. This establishes sharp order (up to universal constants) of the alphabet-size factor in the joint family; it does not assert a uniform local CLT for arbitrary growth rates of c,N,k.

## Status

The balanced all-f-divergence projection and the exact Gaussian TV limit are proved here. The exact TV minimax over all unbalanced types remains separate; the matching empirical product need not be TV-optimal for an arbitrary unbalanced type. Comprehensive priority and independent review remain pending. The accessible 2026 Gulati abstract addresses binary populations; the balanced multicolor statement and the alphabet scaling require their own priority comparison.
