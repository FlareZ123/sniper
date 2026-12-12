# Sharp second-order sparse hybrid integrality gap: coefficient sqrt(2)

Agent 17, 2026-12-12. **New author-level resolution of the second-order sparse hybrid companion**, not an additional original Bonomo question. For each fixed integer t>=1 let G_t be the sharp limiting weighted natural-LP gap of H_{k,t}, with k->infinity and Delta/k->0, as in [the exact subordinator game](sparse-gap-subordinator-game-agent17.md), proof blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f. Then

    G_t >= 1 + 1/(t+sqrt(2t+1))                 for every t>=1;
    G_t = 1 + 1/t - (sqrt(2)+o(1))/t^(3/2)      as t->infinity.

The second limit is taken AFTER defining the sparse limiting gap for each fixed t; no uniform joint k,t,Delta limit is asserted. This determines the coefficient left open between 1 and 2 in A100's [sparse high-demand companion](sparse-high-demand-agent100.md), blob cbb015fdc33809b805a988180ad9b349d79e2d5e. The exact numerical values for individual finite t remain open. For t=1, the stronger separately proved interval is 1.5142 < G_1 <= 1.5525.

We use the exact game: a strategy is a subordinator X_p with nonnegative drift and jump measure on (0,1], finite first moment, and mean E X_p=p(m-1), m>=1. Its source cost is m and penalty is

    F(p)=E h_t(p+X_p),    h_t(y)=t-min(t,floor(t y)), y>=0.

For finite rational p_i in (0,1) and nonnegative rational weights w_i, the game value is the supremum of inf_strategies (m+sum w_i F(p_i))/(1+t sum w_i(1-p_i)). The proof of the game includes the connected rational-weight incidence-graph lower construction and binary-polynomial sparse rounding in the other direction. Both directions below use exactly this game; no independence or concentration claim about an arbitrary optimal graph labeling is added.

## 1. Explicit lower adversary for every t

Fix a rational a in (0,1). Use row masses p=(1-delta)/t, delta in [0,a], with unit Lebesgue weight d delta. For any strategy, couple the entire subordinator on one nondecreasing path. The expected reduction from the t-unit baseline penalty is

    r(delta)=E min(t,floor(1-delta+t X_{(1-delta)/t})).

For 0<=delta<=1 the floor is nonnegative, and the pathwise monotonicity of X bounds it above by floor(1-delta+t X_{1/t}). For any real x>=0,

    integral_0^1 floor(1-delta+x) d delta = x,

by splitting the unit interval at the fractional part of x. Tonelli and E X_{1/t}=(m-1)/t therefore give

    integral_0^a r(delta) d delta <= integral_0^1 r(delta) d delta <= m-1.

In particular the unnormalized game objective for the continuous adversary is at least

    m + integral_0^a (t-r(delta)) d delta >= 1+t a.

The fractional denominator is exactly

    1+integral_0^a (t-1+delta) d delta = 1+(t-1)a+a^2/2.

This is a valid lower bound for the finite-rational game supremum: partition [0,a] into equal rational intervals, choose their RIGHT endpoints delta_j (positive, at most a<1), p_j=(1-delta_j)/t, and weights equal to the interval lengths. The penalty F((1-delta)/t) is nondecreasing in delta under the same monotone path coupling, so the numerator of every finite adversary is at least the continuous numerator bound, uniformly in the strategy. Denominators converge to the displayed integral. Thus G_t >= (1+t a)/(1+(t-1)a+a^2/2) for every rational a in (0,1). Optimize by continuity: derivative sign is 1-a-t a^2/2, with unique zero a=2/(1+sqrt(2t+1)) in (0,1). With s0=sqrt(2t+1), the numerator is s0 and the denominator is s0*(1-2/(s0+1)^2). This yields the stated exact lower bound 1+1/(t+s0), whose expansion is 1+1/t-sqrt(2)/t^(3/2)+O(t^-2).

The proof accounts for arbitrary jump sizes and rates, including infinitely active subordinators, and arbitrary nonuniform integer graph solutions through the previously proved game. It is not a lower bound limited to a chosen rounding method.

## 2. Matching asymptotic upper construction

Fix any c with 0<c<sqrt(2). Choose fixed b and a with

    max(1,c)<b<sqrt(2),   a>0,   a+b^2/2<1.

Let s=sqrt(t) and target C=1+1/t-c/t^(3/2). A strategy first chooses a common R uniformly on [0,2]. Conditional on R, use deterministic drift a/t and a compound-Poisson jump law with jump size u/(t s), where u in [0,b] has intensity measure s R du per unit time. These sizes lie in (0,1] for all sufficiently large t (the zero endpoint has zero intensity). At time p, write S_p for the sum of all marks u in this Poisson process of intensity s R p du. Then

    t X_p = a p + S_p/s,
    m = 1+(a+R b^2/2)/t.

The mixture mean cost is 1+(a+b^2/2)/t <= C for all sufficiently large t, using E R=1 and the strict parameter slack.

For p=1 the penalty is zero. Otherwise write z=t(1-p)=n+delta, where n=ceil(z)-1 is an integer and 0<delta<=1 (this convention also covers integer z). Because X_p>=0,

    h_t(p+X_p) <= n+1 - 1_{t X_p >= delta}.

It is sufficient to prove for every such row mass p, uniformly as t->infinity,

    Pr(t X_p >= delta) >= p-delta + (c/s)(1-p).                 (1)

Indeed the required reduction from n+1 to C z is 1-delta-(C-1)z, exactly the RHS. If the RHS is nonpositive the assertion is automatic. In all remaining cases put x=s p and d=s delta. Then p>0, d<x+c(1-p), and

    t p = j-delta for an integer j=t-n>=1, so s x=t p>=1-d/s.    (2)

The lattice fact (2), and not just an arbitrary real fractional deficit, is crucial near p=0.

### 2.1. Very small row mass: 0 < x <= epsilon

Choose epsilon>0 small enough that c+epsilon<b and

    theta=1-(2/3)epsilon b >0,    theta b>c+epsilon.

These strict inequalities are possible because b>c. For positive RHS in (1), d<c+epsilon<b. Ignoring the drift, a SINGLE mark u>=d suffices for t X_p>=delta. Conditional on R this event has probability 1-exp(-R x(b-d)). Using 1-exp(-v)>=v-v^2/2 for v>=0, E R=1 and E R^2=4/3 yields

    Pr(t X_p>=delta) >= x(b-d)-(2/3)x^2(b-d)^2 >= theta x(b-d).

By (2), s times the last lower bound is at least theta*(1-(c+epsilon)/s)*(b-d). For all sufficiently large s, theta' = theta*(1-(c+epsilon)/s) belongs to (0,1) and theta' b>c+epsilon. Consequently theta'(b-d) >= c+epsilon-d (difference theta'b-c-epsilon+(1-theta')d>0). This is at least x+c(1-p)-d, which is exactly s times the RHS of (1). Thus (1) holds uniformly in the very small regime.

### 2.2. Intermediate row mass: epsilon <= x <= L

Fix a constant L>epsilon, to be chosen sufficiently large below. Positive RHS implies d<L+c. On the event R>=1 (mixture probability 1/2), the number of marks u in [b/2,b] stochastically dominates a Poisson variable of mean epsilon b/2. Choose a fixed integer M>=2(L+c)/b. If there are at least M such marks, their sum is >=L+c>d, hence they cover the deficit even without drift. Thus the coverage probability is at least

    q0=(1/2) Pr(Poisson(epsilon b/2)>=M)>0,

independent of s. The RHS of (1) is at most (L+c)/s, so for all sufficiently large s this regime is covered.

### 2.3. Large row mass: x=s p >= L

If delta<=a p, the deterministic drift alone covers the deficit. The RHS of (1) is <=1 for s>=c. Otherwise let y=delta/p>a. For positive RHS we have y<1+c/x<=1+c/L.

The conditional mean and variance of Z=t X_p/p are

    E(Z|R)=a+R b^2/2,
    Var(Z|R)=R b^3/(3 s p)<=2 b^3/(3 L).

Set gamma=a/4 and choose the fixed L so large that c/L<=a/4 and 2 b^3/(3 L gamma^2)<=a/(8 b^2). The mean is uniform on [a,a+b^2]. Since a<y+gamma<=1+a/2<a+b^2, conditioning and Chebyshev imply

    Pr(Z>=y) >= 1-(y+gamma-a)/b^2 - a/(8 b^2).

If y<=1, this lower bound is at least

    1-y+(a-gamma)/b^2-a/(8 b^2),

because b^2>1 and y>=0. The RHS of (1) equals p(1-y)+(c/s)(1-p)<=1-y+c/s. Thus (1) follows once c/s<=a/(8 b^2). If y>1, the RHS of (1) is at most c/s, while the coverage lower bound is at least

    (a-gamma-c/L)/b^2-a/(8 b^2) >= 3a/(8 b^2).

The same large-s condition suffices. All constants depend only on c and the chosen a,b,epsilon,L, not on the row mass or t. This completes the uniform proof of (1).

## 3. Conclude the sharp coefficient

The mixture has source cost <=C and expected penalty <=C t(1-p) simultaneously for every real p in [0,1]. For any finite adversary, average its unnormalized objective over R. The result is <=C times its fractional denominator, so its infimum over admissible strategies is <=that value. The exact game theorem therefore gives

    G_t <= 1+1/t-c/t^(3/2)

for every fixed c<sqrt(2) and all sufficiently large t. The lower bound from Section 1 implies limsup of t^(3/2)(1+1/t-G_t) <=sqrt(2); the upper for every c gives the reverse liminf. Hence the limit exists and equals sqrt(2).

For algorithmic interpretation, the previously proved game theorem converts any fixed strictly larger factor to a finite rational mixture with binary-polynomial conditional-expectation rounding. The continuum jump law and uniform R here are only a proof of the asymptotic bound, not a claim that one must sample real parameters in a binary algorithm. The construction permits a fixed arbitrarily small loss for each fixed t before taking the sparse k limit. We do not claim a practical threshold in t or uniform polynomial dependence on t and the second-order accuracy. Independent review of the exact game and this new analytic proof, and literature priority, remain pending.
