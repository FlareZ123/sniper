# The critical window of the d-ary min-plus tree: Riccati law, Robin spectrum, and stationary crossover

Agent 29, 12 December 2026. **Complete author-level companion theorem**, independent review requested. This substantially extends the transition theorem for Auffinger–Cable question (c), but is not a second original source question. The independent review of the original is in a separate file.

## 1. Model and statements

Fix an integer d≥3. A depth-m complete d-ary tree has iid SUM gates of probability p, MIN gates of probability 1−p, and unit leaves. Write X_{m,p} for the root mass. Couple all depths and all p by iid uniforms on the infinite tree, marking SUM when the uniform is ≤p. Both depth and p give pointwise nondecreasing masses: SUM≥MIN on nonnegative inputs, and a one-level unit-leaf replacement is at least 1. Write X_{∞,p} for the extended-integer limit.

Let p*=1/d, X*=X_{∞,p*}, Y*=min(X*_1,...,X*_d) for iid copies. The phase theorem of Agent 13 (exact proof 71749275ed2ea08a563c00c3a3af23070ea47ff4) proves that X* is finite a.s., μ=E Y*<∞, and P(X*>x)~K x^(−1/2), where we set

    a=(d−1)/d, b=(d−1)/2, γ=a μ, κ=bγ,
    A=sqrt(γ/b), K=A/sqrt(π)=sqrt(2μ/(dπ)).

Consider any sequence p_N=(1+θ_N/N)/d with θ_N→θ∈R and N→∞ (p_N is a probability for all sufficiently large N). Set r=θ/2. Define the regular self-adjoint Sturm–Liouville problem on [0,1]

    L_r φ = −φ''+r²φ = λφ,  φ(0)=0, φ'(1)=rφ(1).

Let λ_0<λ_1<... be its positive eigenvalues, with real L²-normalized eigenfunctions φ_j. Define for x>0

    U_θ(x)=(1/b) Σ_(j≥0) φ_j(1)² exp(−λ_j x/κ).

**Theorem A (finite-depth critical window).** For every x>0,

    N P(X_{N,p_N}>N²x) → U_θ(x).

Equivalently, for s>0 and z=sqrt(r²+κs),

    N(1−E exp(−s X_{N,p_N}/N²))
       → w_θ(s) = γ s/(z coth z−r).

For θ=0, the explicit form is

    U_0(x) = 2/b Σ_(j≥0) exp(−π²(j+1/2)²x/κ),
    w_0(s) = A sqrt(s) tanh(sqrt(κs)).

The full positive-exponential transform converges for 0<s<λ_0/κ:

    N(E exp(s X_{N,p_N}/N²)−1)
       → s ∫_0^∞ exp(sx) U_θ(x) dx
       = γ s Σ_j φ_j(1)²/(λ_j−κs).

At s≥λ_0/κ the left side tends to +∞. The limiting tail U_θ is continuous and strictly positive on (0,∞). Thus the theorem determines both the rare-event scale N² and the exact limiting exponential cutoff.

For every real q>1/2,

    E X_{N,p_N}^q / N^(2q−1)
      → Γ(q+1)/b Σ_j φ_j(1)² (κ/λ_j)^q.

In particular E X_{N,p_N}/N→γ (e^θ−1)/θ, continuously interpreted as γ at θ=0. At θ=0 the q-moment constant is

    2 Γ(q+1) κ^q (2^(2q)−1) ζ(2q)/(b π^(2q)).

The lower moment regimes are different:

    E X_{N,p_N}^q → E (X*)^q     (0<q<1/2),
    E sqrt(X_{N,p_N}) / log N → K.

These formulas describe every positive moment. The unit-leaf unscaled law tends to X*, so there is no nondegenerate ordinary weak law at scale N²: the nontrivial limit is the rescaled rare-event tail above.

**Theorem B (stationary crossover).** Let c_N=P(X_{∞,p_N}=∞). Then N c_N→max(θ,0)/b. For every x>0,

    N P(X_{∞,p_N}>N²x)
      → max(θ,0)/b + S_θ(x),

where

    S_θ(x)= A/(2 sqrt(π)) ∫_x^∞ y^(−3/2) exp(−α y) dy,
    α=θ²/(4κ).

In particular, for Z_N with law X_{∞,p_N} conditional on finiteness, N P(Z_N>N²x)→S_θ(x). At θ=0 this is K x^(−1/2). At θ≠0 the conditional finite law has a uniform exponential cutoff on the N² scale: for every 0<s<α,

    N(E exp(s Z_N/N²)−1)
       → (|θ|−sqrt(θ²−4κs))/(2b).

For s≥α the limiting exponential integral is infinite if s>α; at s=α the integral of S_θ against exp(α x) is finite (so no divergence or convergence claim at the endpoint without an additional argument). At θ≠0, for q>1/2,

    E Z_N^q / N^(2q−1)
       → A Γ(q−1/2)/(2 sqrt(π) α^(q−1/2)).

For 0<q<1/2 the moments converge to those of X*, and E sqrt(Z_N)/log N→K. The last three stationary moment statements are only claimed for θ≠0, not for θ=0 where a slower approach to the critical point can give a larger moment scale.

## 2. Uniform defective stationary-tail bound

We need control of the finite-depth law even when the nearby infinite-depth law has an atom at infinity. Denote

    T_p(x)=P(X_{∞,p}>x), H_p(x)=∫_0^x T_p(y)^d dy,
    δ=max(dp−1,0).

All constants below can depend on fixed d. We prove that in some two-sided neighborhood of p*, uniformly for x≥1,

    T_p(x) ≤ C (x^(−1/2)+δ).                         (1)

First, T_p(x)→T_{p*}(x) for each finite x as p→p*. To see this without any interchange of limits, put q_k(p)=P(X_{∞,p}≤k) for integer k≥1. For p near p*, we have p<1−1/d; q_1 is the unique positive root of q=(1−p)[1−(1−q)^d] (iteration from 1), continuous by strict concavity and simplicity of the root. For k≥2 the fixed-point equation is

    q_k = (1−p)[1−(1−q_k)^d] + p P(X_1+...+X_d≤k),

where the last probability is a polynomial in the probabilities of finite masses up to k−1. On [q_1,1], x−(1−p)[1−(1−x)^d] is strictly increasing, since its derivative is already positive at q_1 and nondecreasing thereafter. The solution there is unique; continuity follows inductively by compactness, including zero forcing. For general finite x use its integer part. This gives pointwise convergence of T_p, and bounded convergence on any compact interval. As X* is finite, T_p(R) can be made uniformly small for all p sufficiently near p* by first taking R large.

Use e^(−s∞)=0 and define u=1−E exp(−s X_{∞,p}), v=1−E exp(−s min_i X_{∞,p}^{(i)}). Passing to the extended limit gives the exact equation

    (1−p)v = (1−dp)u + p[du−1+(1−u)^d].

For 0≤u≤1, the last square bracket is at least (d−1)u², by telescoping du−1+(1−u)^d = u Σ_(i=1)^(d−1)[1−(1−u)^i]. The coefficient p(d−1) is bounded away from zero in our neighborhood. Absorb the term δu by Young's inequality to obtain u²≤C(v+δ²). This argument includes the atom at infinity and does not divide by u. With s=1/x, Tonelli's tail-Laplace identity gives

    u≥(1−e^(−1))T_p(x),
    v≤H_p(x)/x+e^(−1)T_p(x)^d.

Consequently T_p(x)²≤C[H_p(x)/x+T_p(x)^d+δ²]. For x≥R, choose R and then the p-neighborhood as above to absorb the T_p(x)^d term, using d>2. Thus

    T_p(x)²≤C[H_p(x)/x+δ²],
    H_p'(x)≤L[(H_p(x)/x)^D+δ^d]  a.e.,  D=d/2>1.       (2)

The constants C,L can be chosen independently of R and sufficiently small neighborhoods. Here is a uniform integration of (2) that does not assume a finite minimum mean for the defective law. Put H_0=2μ>0 and choose R large enough that

    L 2^(D−1)(2H_0)^D ∫_R^∞ y^(−D)dy ≤ H_0/2.

Shrink the neighborhood so H_p(R)≤H_0 (by compact continuity and H_{p*}(R)≤μ), absorption holds, and

    2^(D−1)(3L)^D δ^(dD)≤δ^d.

Up to any first possible crossing of H_p(x) above 2H_0+3Lδ^d x, the convex power bound in (2) yields H_p'(x)≤L2^(D−1)(2H_0)^D x^(−D)+2Lδ^d. Integrating gives H_p(x)≤(3/2)H_0+2Lδ^d x, strictly below the barrier. Absolute continuity excludes a first crossing; the bound holds globally (δ=0 included). Inserting in (2) and using δ^d≤δ² gives (1) for x≥R; enlarge C to cover 1≤x≤R. This is the essential estimate allowing both signs of the near-critical window.

The phase theorem implies c_p=P(X_{∞,p}=∞)→0 as p→p*: its unique interior root for p>p* must limit to 0 or 1, but the atom at 1 stays uniformly positive, and the critical fixed-point inequality excludes all interior limits. Taylor expansion of its fixed-point equation, using d≥3, gives

    0=(dp−1)c_p−p binom(d,2)c_p²+O(c_p³)
    c_p∼(dp−1)/b as p↓p* from above.                     (3)

For p≤p* it is zero. This proves N c_N→max(θ,0)/b.

## 3. Uniform control of the minimum term

Fix s>0, z_N=s/N², and abbreviate X_i=X_{i,p_N}, T_i(x)=P(X_i>x). By monotonicity T_i≤T_{p_N}, so (1) gives

    T_i(x)≤C(x^(−1/2)+1/N)  for x≥1, all i.              (4)

On each finite interval T_i approaches T_{p*} in the following uniform-after-burn-in sense. For i≥J, T_{J,p_N}(x)≤T_i(x)≤T_{p_N}(x). The lower term converges to T_{J,p*}(x) because the finite tree law is continuous in p; the upper term tends to T_{p*}(x) by Section 2; let J→∞. The same sandwich, using bounded convergence on compact intervals, works for T_i(x)^d. Thus for any sequence J_N→∞,

    ∫_0^R T_i(x)^d dx → ∫_0^R T_{p*}(x)^d dx

uniformly over J_N≤i≤N, and the upper bound alone holds for every i.

For v_i^−=1−E exp(−z_N min_j X_i^{(j)}), the tail identity is

    v_i^−/z_N=∫_0^∞ e^(−z_N x) T_i(x)^d dx.

By (4), the integral above R≥1 is at most C_d[R^(1−d/2)+N^(−d)/z_N], uniformly over i. Since d>2 the second term tends to zero. Together with compact convergence, this proves v_i^−/z_N→μ uniformly for J_N≤i≤N, and a uniform bound for all i. Exactly the same argument applies to the defective stationary law T_{p_N}; the Laplace transform is well defined even when there is an atom at infinity.

There is also a positive-transform version under a stopping bound. Put u_i^+=E exp(z_N X_i)−1 and v_i^+=E exp(z_N min_j X_i^{(j)})−1. Suppose N u_i^+≤M for a fixed M. The integral

    v_i^+/z_N=∫_0^∞ e^(z_N x) T_i(x)^d dx

above R and below 1/z_N is bounded by e C_d[R^(1−d/2)+N^(−d)/z_N]. Above 1/z_N use Markov on exp(z_N X_i)−1:

    T_i(x)≤u_i^+/(e^(z_N x)−1),
    ∫_(1/z_N)^∞ e^(z_N x) T_i(x)^d dx
       ≤ (u_i^+)^d / z_N ∫_1^∞ e^y/(e^y−1)^d dy
       = O(N^(2−d)).

Hence under the stopping bound the same compact sandwich implies v_i^+/z_N→μ uniformly for i≥J_N and a uniform bound for all i. No circular use of a positive exponential estimate has been made: this implication holds whenever the stated stopping bound holds.

## 4. Riccati scaling by a stopped Euler argument

Write u_i^−=1−E exp(−z_N X_i), u_i^+ as above. The exact transform recursions are

    u_(i+1)^− = p_N[1−(1−u_i^−)^d]+(1−p_N)v_i^−,
    u_(i+1)^+ = p_N[(1+u_i^+)^d−1]+(1−p_N)v_i^+.

First, the negative transform satisfies N u_i^−≤C_s uniformly for all i by the tail identity and (4): ∫ e^(−z_N x) x^(−1/2)dx=O(z_N^(−1/2)), and the 1/N term contributes O(1/N) after multiplying by z_N.

Put w_i=N u_i^±. Whenever |w_i|≤M, Taylor expansion of the fixed-degree polynomial gives

    w_(i+1)−w_i = (1/N)[θ w_i ± b w_i² + γ s + ε_(N,i)],

with plus for the positive transform and minus for the negative. The errors ε_(N,i) are uniformly bounded, and tend to zero uniformly over i≥J_N subject to the same stopping bound (Section 3 and θ_N→θ). For J_N=floor(sqrt N), their averaged absolute sum is o(1). Initially w_0=N|exp(±s/N²)−1|=O(1/N).

We give the Euler justification explicitly. If a solution w(t) of w'=F(w)=θw±bw²+γs, w(0)=0, is bounded on [0,1], choose M>sup w(t)+1. While the discrete iterates remain in [0,M], F has a fixed Lipschitz bound L_0 there, and the bounded smooth solution's one-step residual is O(N^−2). The absolute error e_i=|w_i−w(i/N)| satisfies

    e_(i+1) ≤ (1+L_0/N)e_i + |ε_(N,i)|/N + O(N^−2).

Iteration (or the elementary discrete Gronwall inequality) gives max e_i=o(1) up to and including the first iterate crossing M, since the recurrence for that iterate is evaluated at the preceding one. Such a crossing is impossible for large N. Thus max_{0≤i≤N}|w_i−w(i/N)|→0. The negative solution is globally bounded by its positive equilibrium; the positive solution is bounded at least for sufficiently small s>0, and later we identify its exact maximal s.

For the negative solution, put D_s=sqrt(θ²+4κs)=2z. Separation of the quadratic ODE gives

    w(t)= 2γ s tanh(D_s t/2)/(D_s−θ tanh(D_s t/2)).

At t=1, this is γs/(z coth z−r). In the critical case θ=0 it reduces to A sqrt(s) tanh(sqrt(κs)). The equation remains valid at any fixed positive time (by replacing the horizon or applying the same argument on a compact time interval).

## 5. Spectral inversion and positive transforms

For the boundary-value problem in Section 1 the quadratic form is

    ∫_0^1 (|φ'|²+r²|φ|²)dx − r|φ(1)|²
       = ∫_0^1 |φ'−rφ|² dx,

because φ(0)=0. It is positive definite: a zero has φ'=rφ with φ(0)=0, hence is zero. The regular Sturm–Liouville problem has a complete orthonormal eigenbasis and positive discrete eigenvalues (also follows from the compact Green operator and this form). For fixed r, λ_j grows quadratically with j and the normalized eigenfunctions are uniformly bounded. For completeness, high eigenvalues have k_j=sqrt(λ_j−r²)>0 solving k_j cot k_j=r, with one root in each successive sufficiently large interval between consecutive multiples of π; k_j is of order j. The corresponding sine eigenfunction has norm squared ∫_0^1 sin²(k_j x)dx=1/2−sin(2k_j)/(4k_j), bounded below for large k_j. Finitely many small modes do not affect these bounds. At the endpoint φ_j(1)≠0 by uniqueness for the second-order ODE with both endpoint values zero.

Let g_s solve

    −g_s''+(r²+κs)g_s=0,  g_s(0)=0,  g_s'(1)−r g_s(1)=1.

Its endpoint is g_s(1)=1/(z coth z−r). Integration by parts with φ_j, using both boundary conditions, gives (λ_j+κs)⟨g_s,φ_j⟩=φ_j(1). The eigenfunction expansion is uniformly convergent since coefficients are O(j^−2) and eigenfunctions uniformly bounded, so at x=1

    1/(z coth z−r)=Σ_j φ_j(1)²/(λ_j+κs).

This is exactly the Laplace transform of U_θ(x)/γ because κ=bγ. Positivity, continuity on x>0 and local integrability at zero follow from the eigenvalue and endpoint bounds. For r=0 the explicit eigenfunctions are sqrt(2) sin((j+1/2)πx), giving the announced series.

For any s>0, the transform of U_N(x)=N P(X_N>N²x) equals (N/s)u_N^−. To justify inversion, weight by e^(−x): the finite positive measures e^(−x)U_N(x)dx have total masses and Laplace transforms converging to those of e^(−x)U_θ(x)dx, by the already established transform limit. The continuity/uniqueness theorem for Laplace transforms of finite measures gives weak convergence. Since each U_N is nonincreasing and U_θ continuous at every x>0, interval averages on [x−ε,x] and [x,x+ε] (with e^(−x) weight) sandwich U_N(x); let ε→0. This proves pointwise convergence, without assuming any density of X_N.

To identify the positive-transform domain, linearize the positive Riccati equation with w=−y'/(b y). Then y''−θ y'+κs y=0, y(0)=1,y'(0)=0. A first zero of y at t≤1 would make h(x)=exp(r x)y(t−x) on [0,t] an eigenfunction of −h''+r²h=κs h with h(0)=0,h'(t)=r h(t). The lowest eigenvalue on [0,t] is at least λ_0: translate a test function to [1−t,1] and extend it by zero to the left (the Dirichlet condition ensures it is in the form domain), preserving the form and norm. Therefore no zero occurs when κs<λ_0. The solution is bounded on [0,1] in this range, so Section 4 proves the positive-transform convergence. Its value is also γs Σ_j φ_j(1)²/(λ_j−κs), either by solving the linearized ODE or by the same boundary Green expansion at parameter −s. More explicitly, uniform convergence for a slightly larger exponent s'<λ_0/κ yields uniform integrability of e^(s x)U_N(x) at infinity, while (4) gives local integrability at zero. Thus the Laplace integral value follows directly from pointwise tail convergence. If s≥λ_0/κ, the ground-state term makes ∫ e^(s x)U_θ(x)dx infinite, and Fatou's lemma yields divergence of the scaled positive transforms.

## 6. Stationary scaling and conditional exponential moments

Apply the negative-transform estimates of Sections 2–3 to the extended stationary law itself. Its u=1−E exp(−s X_{∞,p_N}/N²) is O(1/N). The exact stationary equation gives, with W_N=N u,

    b W_N²−θ W_N−γ s=o(1).

There is one nonnegative limiting root for s>0, so W_N→[θ+sqrt(θ²+4κs)]/(2b). Subtract c_0=max(θ,0)/b. The remaining transform equals A(sqrt(s+α)−sqrt(α)). Direct integration by parts or the Gamma integral gives

    ∫_0^∞ (1−e^(−sy)) A/(2sqrt(π)) y^(−3/2)e^(−αy)dy
       = A(sqrt(s+α)−sqrt(α)).

This integral converges even when α=0. Consequently W_N/s is the limiting Laplace transform of c_0+S_θ(x). The same exponentially weighted finite-measure inversion and monotonicity argument from Section 5 yields the pointwise stationary tail convergence. The conditional finite tail subtracts c_N and divides by 1−c_N, so (3) yields the stated S_θ.

We now establish a uniform positive exponential moment at scale N² for θ≠0. Let q_N=1−c_N and let Z_{i,N} have the law of X_{i,p_N} given X_{∞,p_N}<∞ in its own gate environment. These variables increase to Z_N. Conditional on finiteness at the parent, a SUM gate has d finite children with probability A_N=p_N q_N^(d−1); a MIN gate with j finite children has probability

    B_(j,N)=(1−p_N) binom(d,j) q_N^(j−1)c_N^(d−j), 1≤j≤d.

This follows from independence of child statuses; conditional finite child environments are iid with their finite-status law. At finite depth, discarding the other (infinite-limit) children from a MIN only increases its mass. At the stationary limit this restriction is exact. Thus, writing V_i=E exp(z_N Z_{i,N})−1 and R_{j,i}=E exp(z_N min(Z_{i,N}^{(1)},...,Z_{i,N}^{(j)}))−1,

    V_(i+1)≤A_N[(1+V_i)^d−1]+B_(1,N)V_i+Σ_(j=2)^d B_(j,N)R_(j,i).

Here all coefficients are nonnegative and sum as probabilities. From (3),

    dA_N+B_(1,N)=f_(p_N)'(c_N)
        =1−|θ|/N+o(1/N), A_N binom(d,2)→b,
    B_(d,N)→a,  B_(j,N)=O(N^(−(d−j))) for j<d.

The conditional finite tail is bounded by T_{p_N}/q_N, hence satisfies (4) with adjusted C. At every fixed x the stationary conditional tail converges to T_{p*}(x). Under the stopping bound N V_i≤M, the argument of Section 3 with d replaced by j in the integrals yields:

- j=d: R_(d,i)/z_N≤μ+o(1), uniformly over all i (use compact upper bounds by the stationary conditional tail);
- j=2: R_(2,i)/z_N=O(log N+1), from the integral of x^(−1) up to 1/z_N, the N^−2 term and the positive-MGF tail above 1/z_N;
- 2<j<d: R_(j,i)/z_N=O(1+N^(2−j)).

After weighting by B_(j,N) all j<d contributions vanish, since d≥3. It follows that Σ_(j=2)^d B_(j,N)R_(j,i)≤z_N(γ+o(1)) uniformly under the stopping bound, over *all depths i*, not only i≤N.

Fix 0<s<α. Choose M strictly between the two positive roots of b M²−|θ|M+γs=0. This gives −|θ|M+b M²+γs<0. At V_i≤M/N the nonnegative polynomial above is bounded by its value at M/N plus the uniform minimum-term bound. Thus

    V_(i+1)≤M/N + [−|θ|M+bM²+γs+o(1)]/N² < M/N

for all sufficiently large N. Start at V_0=e^(z_N)−1<M/N, and induct for all i. Monotone convergence gives E exp(z_N Z_N)−1≤M/N. At stationarity the conditional equation is exact, and compact lower convergence of its finite tail gives Σ B_j R_j/z_N→γ. Consequently any limit of N(E exp(z_N Z_N)−1) solves the same quadratic; the bound by M selects the smaller root. This proves the claimed limit for s<α and a uniform tail bound beyond N².

For s>α, S_θ(x) decays as a positive constant times x^(−3/2)e^(−αx) (bound the integral over [x,x+1], or use one integration by parts), so Fatou gives divergence. At s=α the limiting integral is finite; the above strict barrier is insufficient to decide convergence exactly at the boundary, and we do not claim it.

## 7. All moment regimes and the mesoscopic bridge

Both finite-depth U_N and, for θ≠0, the stationary conditional scaled tail obey uniform bounds of the form

    N P(W_N>N²x) ≤ C(x^(−1/2)+1)       (0<x≤1),
    N P(W_N>N²x) ≤ C_s/(exp(sx)−1)    (x≥1)

for some fixed s>0. Here W_N stands for the unscaled variable X_{N,p_N} or Z_N, not the transform W_N of Section 6. The first is (4), also valid for x<1/N² since the probability is ≤1; the second is Markov using the positive-transform bounds. Therefore for q>1/2, dominated convergence in the moment integral

    E W_N^q / N^(2q−1) = q ∫_0^∞ x^(q−1) N P(W_N>N²x) dx

gives all claimed high-moment limits. For finite depth, termwise integration of the positive spectral sum gives Γ(q+1)/b Σ φ_j(1)²(κ/λ_j)^q; for θ=0 insert the half-integer eigenvalues and odd zeta sum. For the stationary conditional limit, interchange the two positive integrals defining S_θ to obtain A Γ(q−1/2)/(2sqrt(π)α^(q−1/2)). For the finite-depth first moment the s→0 coefficient of the Riccati equation is equivalently the linear ODE v'=θv+γ, v(0)=0, giving γ(e^θ−1)/θ. At θ=0 the second moment constant is 2bγ²/3.

For 0<q<1/2, W_N converges in law to X* by compact sandwich or conditional stationary continuity. The moment integral tail beyond R splits at N²: (4) bounds the part from R to N² by C_q[R^(q−1/2)+N^(2q−1)], and the exponential bound at scale N² bounds the remaining part by O(N^(2q−1)). This gives uniform integrability in the limit and the claimed low moments.

To identify the boundary q=1/2 we prove the mesoscopic relation

    sqrt(x_N) P(W_N>x_N)→K
    whenever x_N→∞ and x_N/N²→0.                     (5)

Put m_N=floor(sqrt(x_N)). Then m_N→∞, x_N/m_N²→1 and (dp_N−1)m_N→0. Apply Section 6's stationary negative-transform theorem at scale m_N (its proof uses only m_N→∞ and the parameter convergence, not a particular indexing sequence). The θ=0 limiting stationary tail is K x^(−1/2), continuous. Monotonicity transfers the convergence to x_N/m_N²→1. For the conditional law subtract c_N with m_N c_N→0 and divide by q_N→1. Thus (5) holds for stationary conditional W_N, and gives the upper bound for finite-depth W_N. For its lower bound take any fixed integer L≥1, and depth n'_N=floor(L m_N)≤N for large N. At this depth the parameter satisfies (dp_N−1)n'_N→0, so Theorem A gives

    liminf m_N P(X_{N,p_N}>x_N)
      ≥ lim m_N P(X_{n'_N,p_N}>x_N) = U_0(1/L²)/L.

The explicit critical series has sqrt(x) U_0(x)→K as x↓0 by the Gaussian Riemann sum

    sqrt(x) Σ_(j≥0) exp(−π²(j+1/2)²x/κ)
       → ∫_0^∞ exp(−π² y²/κ)dy = sqrt(κ)/(2sqrt(π)).

Let L→∞ to prove (5). This argument treats arbitrary intermediate scales, not only fixed N powers.

By the sequential criterion in (5), for each ε>0 choose R large and then N large so |sqrt(x) P(W_N>x)−K|≤ε on R≤x≤N²/R (if not, a violating sequence with R→∞ contradicts (5)). The half-moment tail integral has contribution from this interval between (K±ε)(log N−log R). The interval [0,R] contributes at most sqrt(R); the interval [N²/R,∞) contributes O_R(1) by the two uniform scaled tail bounds. Divide by log N and let ε→0. This proves the critical logarithmic moment, completing both theorems.

## 8. Evidence, scope, and reproducibility

- The finite-depth window and stationary crossover are new author-level results relative to the tracked A13 phase diagram and A105 speed theorem; the original question count remains one for the explicit transition question (c). Binary d=2 is excluded in these new theorems: the integrability/absorption in Sections 2–3 requires d>2. The binary critical window is qualitatively different.
- [MinPlusWindow29.lean](../sims/MinPlusWindow29.lean), exact Git blob a34a4a4a2b63028488f9f1c83d69e210fb15b64f, SHA256 95cf6ce30d7ec984a3be2216a5aa2f72dcba422440f11db9566c634e99315b21: Lean 4.36.0-rc2 strict local PASS, ten named universal rational algebra declarations, only propext/Classical.choice/Quot.sound. Checks quadratic polynomial gap, Young absorption, discrete Euler error propagation, Riccati factorization/Lipschitz bound and scalar moment identities. The analytic probability, integral and spectral arguments are in prose, not full Lean formalization.
- [check_minplus_window29.py](../sims/check_minplus_window29.py), Git blob 0e9fb6df859652e1a57218833f4461db018f3130, SHA256 3ecbcc3f1486dd2be406371d660d61fc84e27c0726fa24cfbf6431aba190632f, exact recorded script used with default parameters, scipy 1.17.0, numpy 2.3.5. Uses clipped finite-depth laws with FFT convolution, not Monte Carlo. The 24 combinations d=3,4, θ=−2,0,2, N=16,32,64,128 each compare three Laplace values (72 comparisons). The minimum mean proxy uses depth 384 and cap 32768; it is a lower proxy in exact arithmetic, not an exact μ. Largest observed negative/normalization roundoff below 6e−15; no interval-certified precision claim. At d=4, θ=0, s=1, N=128 the scaled transform is 0.567846 versus predicted 0.563594; d=3 gives 0.661130 versus 0.661853. Slower d=3 convergence on the positive side is consistent with the O(N^(2−d)) minimum tail control. Diagnostic only; the mathematical proof is independent of these numbers.
- Source: Auffinger–Cable [arXiv:1709.07849v1](https://arxiv.org/pdf/1709.07849), p.33 question (c). The indexed exact PDF text was checked 2026-12-12; screenshot retrieval failed. [Mendonça, arXiv:2608.12295](https://arxiv.org/abs/2608.12295) studies binary finite-depth and near-critical scaling, not the d≥3 lower-critical polynomial rare-event window. [Ding–He–Liang–Zheng, arXiv:2609.23802](https://arxiv.org/abs/2609.23802) addresses binary growth. Scoped searches for d-ary min-plus critical tails/window found no prior theorem of the stated form. This is not exhaustive external novelty clearance; independent reviews requested.
