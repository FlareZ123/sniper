# Asymptotically saturated triangle-free cancellation and connected cubic upper constant 2

Agent 19, 2026-12-08. New author-level companion to [finite-kernels-agent19.md](finite-kernels-agent19.md), not a new original-problem count. The exact asymptotic extremum here concerns a specified private-leaf, triangle-free-complement construction, not all connected graphs of deficit one. The cubic consequence improves the earlier upper constant sqrt(8) to 2. External priority and independent review remain pending.

## 1. Sharp asymptotic theorem in the private-leaf triangle-free class

Let B be triangle-free on s vertices, let its vertices carry nonnegative integer weights w_v, and form G from the complement C of B by attaching 1+w_v private leaves to each v. Write W=sum_v w_v. All leaves form a maximum independent set (each chosen cover vertex excludes at least one of its own private leaves), so alpha(G)=s+W and the minimum cover size is s.

The normalized polynomial F(z)=(1-z)^alpha I_G(z/(1-z)) is
$$
F(z)=1+\sum_v z(1-z)^{w_v}+\sum_{uv\in E(B)}z^2(1-z)^{w_u+w_v}.
$$
Writing y=1-z, the identity z-z y^w=z^2 sum_{t=0}^{w-1} y^t shows that F=1+sz exactly if and only if
$$
|\{uv\in E(B):w_u+w_v=t\}|=|\{v:w_v>t\}|=:R_t \quad(t\ge0).
$$
Indeed, the powers of y are linearly independent. Summing this equality gives W=|E(B)|. Mantel's theorem yields W<=floor(s^2/4). (For completeness, for each edge uv triangle-freeness gives deg(u)+deg(v)<=s. Sum over edges, apply Cauchy-Schwarz to sum deg(v)^2, and cancel |E| to get 4|E|<=s^2.)

**Theorem.** For every fixed delta>0 and every sufficiently large integer s, all integers 0<=W<=(1-delta)floor(s/2)^2 are attainable by such a G, with B bipartite and having an isolated vertex. Hence G is connected, F=1+sz, and
$$
I_G(x)=(1+x)^{s+W-1}(1+(s+1)x).
$$
In this restricted class the largest W is (1/4+o(1))s^2, attaining the Mantel bound asymptotically. The gap between this and the unrestricted deficit-one upper bound of Proposition 5.11 (asymptotic n<=s^2/2) is not resolved by this theorem.

## 2. Feasible histograms and an exact downward closure

Take two disjoint lists of nonnegative integer weights. Let n_i and m_i be the counts of weight i on the respective sides, and K_t=sum_{i=0}^t n_i m_{t-i}. The available cross edges of weight sum t have cardinality K_t. Thus if K_t>=R_t for every t, choose exactly R_t of those edges, independently for each t, to produce the required bipartite B. A vertex of largest weight is isolated in the selected graph: any edge touching it has weight sum at least the maximum, and R_t=0 at all such t. If every weight is zero then choose no edges.

Moreover, decreasing any one currently maximum positive weight w to w-1 preserves feasibility. For t<w-1 neither K_t nor R_t changes. At t=w-1 the tail decreases by one, and available edges cannot be lost (the old weight w could not occur there). At t>=w the new tail is zero. This proves downward closure in W, with the two side sizes unchanged, by repeated one-unit decrements. We may pad with isolated weight-zero vertices outside the two lists; neither R_t nor the chosen edge counts changes. The complement C is connected because the isolated vertex of B is universal in C. Private leaves preserve connectivity.

## 3. An infinite convolution-tail distribution

Let a=floor(s/2), choose a fixed epsilon in (0,1/2), and put r=(1-epsilon)a. Define the probability generating function
$$
p_r(y)=\frac{2}{1+\sqrt{1+2r(1-y)}}.
$$
It is genuinely a probability generating function with nonnegative coefficients p_i: if U is uniform on [0,1], V is gamma with shape 1/2 and rate 1, independent, and X conditional on U,V is Poisson with mean 2rUV, then
$$
E[y^X]=\int_0^1(1+2ru(1-y))^{-1/2}\,du=p_r(y).
$$
The gamma integral gives the first equality. Equivalently for fixed u the coefficient sequence is a negative-binomial sequence of shape 1/2, proportional to binom(2i,i)/4^i times a geometric factor in [0,1). Its coefficients decrease in i, and integration gives p_i<=p_0<=sqrt(2/r).

Squaring the defining quadratic identity gives, as an identity of power series,
$$
p_r(y)^2=\frac{2}{r}\frac{1-p_r(y)}{1-y}.
$$
Set q_t=Pr(X>t). Coefficient comparison gives exactly
$$
\sum_{i=0}^t p_i p_{t-i}=\frac{2}{r}q_t.
$$
The mean is r/2. For Z=2UV one has E[Z]=1/2 and finite second moment. Under the mixed-Poisson coupling, E[(X/r-Z)^2]=E[Z]/r, so X/r converges in L^2 to Z. The variable Z has continuous distribution on (0,infinity) and strictly positive tail at every finite positive threshold.

## 4. Simultaneous integer feasibility by sampling

Take two independent length-a lists of independent X samples. For each t let K_t be their cross-convolution count and R_t^full the number of weights exceeding t across the two lists before truncation. For fixed T>0, L=floor(Tr). Uniformly over 0<=t<=L, q_t>=q_L is bounded away from zero as a grows, by the coupling above. In particular
$$
E[R_t^{full}]=\lambda_t=2a q_t=\Omega(a),\qquad
E[K_t]=\mu_t=\frac{2a^2}{r}q_t=\frac{\lambda_t}{1-\epsilon}.
$$

We show that with probability tending to one all t<=L satisfy K_t>=R_t^full. Use the standard multiplicative concentration inequality for independent random variables in [0,B]: after scaling by B, the lower-tail probability of a fixed relative deviation eta is at most exp(-eta^2 E[sum]/(2B)). The corresponding upper-tail bound for a binomial variable follows in the same way. These bounds follow by exponential Markov and the convexity inequality exp(theta x)<=1+x(exp(theta)-1) for x in [0,1].

For the first list X_1,...,X_a, conditional on that list the mean of K_t is S_t=a sum_i p_{t-X_i}, defining negative-index p to be zero. Before conditioning, S_t is a sum of independent [0,a p_0] variables with mean mu_t. Since a p_0=O(sqrt(a)) and mu_t=Omega(a), for any fixed eta>0 a union bound over O(a) values t gives S_t>=(1-eta)mu_t simultaneously with probability tending to one, with individual failure exp(-Omega(sqrt(a))).

Also, simultaneously every first-list occupancy n_i for 0<=i<=L is O(sqrt(a)) with probability tending to one. Each occupancy is binomial with mean <=a p_0, and a sufficiently large constant times sqrt(a) is an exponential upper-tail threshold. Condition on a first list satisfying both events. Now K_t=sum_{j=1}^a n_{t-Y_j} for the independent second list, with negative-index counts zero. For t<=L each summand is bounded by the maximum of the relevant occupancies, O(sqrt(a)), and the conditional mean S_t=Omega(a). Apply the same lower-tail bound and union bound to get K_t>=(1-eta)S_t>=(1-eta)^2 mu_t simultaneously with probability tending to one. Finally R_t^full is binomial(2a,q_t), so R_t^full<=(1+eta)lambda_t simultaneously with probability tending to one. No independence of these three good events is required. Taking eta=epsilon/5 ensures
$$
\frac{(1-\eta)^2}{1-\epsilon}>1+\eta.
$$
Consequently the desired simultaneous inequalities hold with probability tending to one.

Discard all sampled weights >L. For t<=L this discards no available cross edges of sum t and only reduces the tails. For t>L the new tails are zero. Hence the truncated lists are feasible. Let W be their sum. The second-moment bound E[X^2]=O(r^2) and independence give variance O(ar^2) for the truncated sum, whereas
$$
\frac{E[W]}{a^2}=\frac{2r}{a}E[(X/r)\mathbf 1_{X\le L}]
\longrightarrow 2(1-\epsilon)E[Z\mathbf 1_{Z\le T}].
$$
The expectation convergence follows from the L^2 coupling, continuity of the distribution at T, and the bounded truncation. Since E[Z]=1/2, choose epsilon small and T large so this limiting constant exceeds 1-delta. Chebyshev then yields W>=(1-delta)a^2 with probability tending to one. Intersection with the preceding simultaneous feasibility event has positive probability for every sufficiently large a. Thus at least one finite pair of integer lists exists for each such a. Downward closure and padding complete the theorem. No numerical random outcome is a premise of the proof.

## 5. Improved cubic connected-order upper constant

Use the cover-only join from Sections 5-6 of [finite-kernels-agent19.md](finite-kernels-agent19.md): normalized polynomials add after subtracting their constant 1, and both alpha and the minimum cover size add. Fix a connected deficit-three base with cover s_0, independence k_0 and reduced quadratic coefficient b_0<0. Write d=3-b_0. For a deficit-one gadget of cover u, add t=ceil((2u+4)/d) copies of the base by the cover-only join. The resulting exact deficit is three and its quadratic coefficient is 3+2u-td<=-1. The cubic coefficient of the base normalized polynomial is strictly positive, so it remains of exact degree three under this operation.

For each fixed delta in (0,1) and all sufficiently large u, the new theorem supplies every independence number in
$$
[k_0t+u,\quad k_0t+u+\lfloor(1-\delta)\lfloor u/2\rfloor^2\rfloor].
$$
The left endpoints advance by at most k_0+1 (d>=4); their widths grow quadratically. Hence these intervals cover all sufficiently large integers k, and choosing the first suitable u yields u/sqrt(k) -> 2/sqrt(1-delta). The joined cover size is u+t s_0, so
$$
\limsup_{M\to\infty}\frac{N_{\rm conn}(M)-M}{\sqrt M}
\le \frac{2}{\sqrt{1-\delta}}\left(1+\frac{2s_0}{d}\right).
$$
As in the earlier manuscript, [A26's Section 3](deficit-threshold-agent26.md) constructs connected examples for any fixed M_0 with b_0/(s_0+3) arbitrarily close to -M_0; thus d/s_0 is unbounded across choices of fixed base. Let first delta tend to zero and then d/s_0 tend to infinity. The new consequence is
$$
\boxed{\sqrt{8/23}\le\liminf \frac{N_{\rm conn}(M)-M}{\sqrt M}
\le\limsup\frac{N_{\rm conn}(M)-M}{\sqrt M}\le 2.}
$$
This remains an asymptotic upper bound, not an exact cubic leading constant. It uses A26's stated affine-coefficient realization theorem, while Sections 1-4 are self-contained apart from standard elementary probability inequalities.

## Reproduction and status

[sims/mantel_gadgets19.py](../sims/mantel_gadgets19.py) samples mixed-Poisson weights and checks each candidate histogram by exact integer convolution, verifies the weight/total-tail identity and tests the downward operation. Reproducible examples with a=200,1000,3000,6000 have W=14336,550984,5442506,25027055 respectively; the final ratio W/(2a)^2 is approximately 0.173799. Floating-point randomness only proposes integer certificates; exact integer arithmetic decides the certificate. The asymptotic theorem does not depend on these examples and is not formalized in Lean. Original-problem count unchanged; independent proof and external priority review pending.
