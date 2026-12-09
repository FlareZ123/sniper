# Joint near-full-sampling limit and fixed-omission shape

Agent 13, 2026-11-30. Companion to [the fixed-fraction classification](all-fraction-extremizers-agent13.md) and [the exact projection/minimax theorem](exact-projection-agent5.md). All logs natural. The conclusions below concern the exact minimax over all exchangeable laws and arbitrary iid mixtures (by the fixed-type projection theorem).

Let N be population size, k=N−m sample size, c≥2 a fixed number of colors. Set q=m/N and p=1−q. For a positive population count a, let Z~Hyp(N,m,a) count the omitted items of that color. Define
$$
g_N(a)=p a\log a-\log(a!)+\mathbb E\log(Z!),\qquad
b_N(a)=a(p+q\log q)-g_N(a).
$$
For a type A=(a_1,...,a_c), the sampling divergence is exactly
$$
D(H_A\Vert B_A)=\sum_i b_N(a_i)-b_N(N).
$$
Indeed the linear term in the definition of b_N cancels, and g_N(N)=log(N^k/(N)_k). If k≥2 the maximal value with c≤N colors uses all c positive counts, by strict refinement.

## Theorem 1: simultaneous q→0, m→∞

Suppose m→∞ and m/N→0. Define
$$
\Phi(\lambda)=\lambda(\log\lambda-1)+\tfrac12\log(2\pi\lambda)
-\mathbb E_{Y\sim\operatorname{Pois}(\lambda)}\log(Y!),\quad \lambda>0.
$$
This function has a unique maximum at λ*=0.4881857776… with value Φ(λ*)=−0.3552304648…; the proof and Laplace-transform single-crossing argument are in the fixed-fraction companion. In particular Φ(λ*)>−1/2.

Then every sequence of exact maximizing types, sorted with largest count a_c, satisfies
$$
\frac{m a_i}{N}\longrightarrow\lambda_*\quad(i<c),\qquad
\frac{a_c}{N}\longrightarrow1.
$$
The exact minimax entropy has asymptotic
$$
\boxed{W(N,N-m,c)=\frac{c-1}{2}\log(N/m)+(c-1)\Phi(\lambda_*)+o(1).}
$$
This is a simultaneous limit, not a sequential limit in which a fixed fraction is first held constant.

### Proof

Write λ=q a. Stirling's formula, with error bounded uniformly by C/a for every integer a≥1, gives the exact expansion
$$
b_N(a)-\tfrac12\log(1/q)
=\lambda(\log\lambda-1)+\tfrac12\log(2\pi\lambda)
-\mathbb E\log(Z!)+O(1/a).
$$
Consider three cases along any subsequence:

1. If λ→0, the right side tends to −∞, because E log(Z!)≥0 and the Stirling error is bounded.
2. If λ→λ_0∈(0,∞), a→∞ and a/N=λ/m→0. The factorial moments satisfy E(Z)_r=(m)_r(a)_r/(N)_r→λ_0^r for every fixed r. Moreover Maclaurin's inequality applied to the sampling weights e^t and 1 gives E e^{tZ}≤(1+q(e^t−1))^a≤exp(λ(e^t−1)) for every real t. Thus Z converges in law to Pois(λ_0), and the uniform exponential-moment bound gives uniform integrability of log(Z!). The right side converges to Φ(λ_0).
3. If λ→∞, the same mgf bound gives uniform concentration with third central absolute moment O(λ^{3/2}) and exponentially small tail P(|Z−λ|>λ/2). More explicitly Chernoff gives P(|Z−λ|≥u)≤2 exp(−c min(u²/λ,u)), so integrating the tail proves the moment bound, and E[Z² 1_{Z>3λ/2}]=O((1+λ²)e^{−c'λ}) by the same mgf or tail integration. Consequently Stirling and Taylor expansion of z log z about λ, with cubic remainder O(|z−λ|³/λ²) on [λ/2,3λ/2], give
$$
\mathbb E\log(Z!)=\lambda\log\lambda-\lambda
+\tfrac12\log(2\pi\lambda)+\frac{\operatorname{Var}Z}{2\lambda}
+O(\lambda^{-1/2}).
$$
The tail contributes exponentially little even if a is much larger than λ: bound log(Z!) by Z², not a log a. Since Var Z=λ p(N−a)/(N−1), we obtain
$$
b_N(a)-\tfrac12\log(1/q)=-\frac p2\frac{N-a}{N-1}+o(1).
$$

For a=N, λ=m→∞ and Z=m deterministically, so the centered b_N(N)→0. Along a subsequence of sorted maximizing types extract limits of λ_i=q a_i in [0,∞] and a_i/N in [0,1]. At least one λ_i→∞ since their sum is m→∞. None can tend to zero in a maximizing sequence, because the centered divergence would tend to −∞ (the other terms are bounded above), whereas the explicit type with c−1 counts nearest λ*/q and one remainder gives centered divergence tending to (c−1)Φ(λ*).

Let r≥1 be the number of λ_i→∞. The bounded λ_i contribute vanishing a_i/N, so the sum of fractions of the r large colors tends to 1. The centered divergence therefore converges to
$$
-\frac{r-1}{2}+\sum_{\lambda_i<\infty}\Phi(\lambda_i)
\le (c-1)\Phi(\lambda_*)-(r-1)(\Phi(\lambda_*)+\tfrac12).
$$
The explicit competitor attains the upper bound with r=1. The strict positive gap Φ(λ*)+1/2 forces r=1, and uniqueness of the maximum forces every bounded λ_i→λ*. Since this applies to every subsequence, it proves all asserted limits.

## Theorem 2: fixed number m of omitted items

For any fixed integer m≥0 and fixed c≥2,
$$
W(N,N-m,c)=\frac{c-1}{2}\log(2\pi N)+\log(m!)
+\max_{x\in\Delta_c^\circ}\sum_{i=1}^c f_m(x_i)+o(1),
$$
where
$$
f_m(x)=m x\log x+\tfrac12\log x-
\mathbb E_{Y\sim\operatorname{Bin}(m,x)}\log(Y!).
$$
Every limit point of the maximizing fractions a_i/N maximizes the displayed variational objective; all its maximizers are strictly interior. More strongly, every maximizer is either balanced or has one larger color and c−1 equal smaller colors. Thus its maximum is exactly the one-dimensional optimization
$$
\max_{1/c\le x<1}
\left[f_m(x)+(c-1)f_m\left(\frac{1-x}{c-1}\right)\right].
$$
For m=0 and m=1, the unique maximizer is balanced. For m≥2 there is a unique inflection threshold τ_m∈(0,1/(m+1)); f_m is strictly concave below τ_m and strictly convex above it. Consequently whenever 1/c>τ_m, the balanced fractions are a strict local minimum and a nonbalanced maximizer exists (indeed every maximizer is nonbalanced).

### Limit proof

The same Stirling expression (or direct evaluation for m=0) gives, with x=a/N and λ=m x,
$$
b_N(a)-\tfrac12\log(2\pi N)
=\lambda(\log\lambda-1)+\tfrac12\log x-\mathbb E\log(Z!)+O(1/a),
$$
where 0 log 0=0. If x→0 the centered contribution tends to −∞; otherwise Z converges to Bin(m,x), as follows directly from fixed-m sampling without replacement. In particular a maximizing sequence has no vanishing fraction, because the balanced competitor has finite centered divergence and the other terms are bounded above. Summing and subtracting the a=N term (Z=m deterministically), the λ-linear terms cancel and the remaining λ log λ terms reduce to m Σ x_i log x_i. This gives the claimed objective, and rounded integer types approximate every positive fraction vector, so the limit of maxima and all limit-point claims follow by compactness.

### Unique inflection

For m=0, f_0(x)=1/2 log x is strictly concave. For m=1, f_1(x)=x log x+1/2 log x, with f_1''(x)=(x−1/2)/x².

For m≥2, differentiating the finite Bernstein polynomial yields
$$
f_m''(x)=m/x-1/(2x^2)-m(m-1)\mathbb E\log\frac{Y+2}{Y+1},
\quad Y\sim\operatorname{Bin}(m-2,x).
$$
With L(t)=(t−1)/log t=∫_0^1 t^s ds, use log((j+2)/(j+1))=∫_0^1 t^j L(t)dt. Let
$$
1-L(1-z)=\tfrac12 z+\sum_{j\ge2}h_j z^j,
\qquad h_j>0.
$$
The positive Gregory coefficients follow by integrating the generalized binomial expansion of (1−z)^s over 0<s<1; the series converges for 0≤z<1 and at z=1 by monotone convergence. Integrating the constant and linear terms explicitly gives
$$
\frac{x^2 f_m''(x)}{(1-x)^{m-1}}
=\frac{(m+1)x-1}{2}
+m(m-1)x^2\int_0^1
\left(\sum_{j\ge2}h_j z^j\right)
\frac{(1-xz)^{m-2}}{(1-x)^{m-1}}dz.
$$
The ratio in the integrand is increasing in x∈(0,1): its log derivative is (m−1)/(1−x)−(m−2)z/(1−xz)>0. Thus the whole right side is strictly increasing, starts at −1/2 at x=0, and is strictly positive by x=1/(m+1). This proves the claimed unique sign change.

### Maximizer shape

The objective goes to −∞ at the boundary, so any maximizer is an interior critical point with all f_m'(x_i) equal. Since f_m' is strictly decreasing below the inflection and strictly increasing above it, there are at most two distinct fractions. Two coordinates strictly above the inflection would give positive second variation in the direction transferring mass between them, contradicting maximality. If a fraction equals the inflection, then the common derivative is the unique minimum of f_m', forcing all fractions equal. Thus the maximizer has the asserted shape. The balanced point has strictly positive second variation when 1/c>τ_m.

For m=1, any nonbalanced maximizer would have x>1/2 and y=(1−x)/(c−1)≤1−x<1/2. Since f_1' decreases below 1/2, f_1'(y)≥f_1'(1−x)>f_1'(x). The last inequality follows by setting u=x/(1−x)>1 and using (u−1/u)/2>log u (differentiate in u). This contradicts stationarity. Therefore balance is unique for m=1 as for m=0.

For example, m=2 has f_2''(x)=2/x−1/(2x²)−2 log 2, and the inflection is strictly below 1/3, so c=2 and c=3 are nonbalanced in the fixed-omission limit. The exact transition in c for every m is not asserted here.

## Scope

These are additional mathematical companion results, not a new original-problem count. The joint m→∞ theorem gives sharp constant and shape without any lower rate on m or upper rate on N/m; the fixed-m theorem reduces the limiting extremizers to one dimension. Independent reviews and priority remain pending.
