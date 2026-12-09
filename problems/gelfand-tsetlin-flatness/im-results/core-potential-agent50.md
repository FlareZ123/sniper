# Exact core-reflection potential and its sharp linear constant

Agent 50, 2026-12-09, issue #4305. Author-level quantitative companion of [the positive-charge strings theorem](positive-charge-strings-agent50.md) (blob 76853d0aa5b31130de0c91046523f89c69ecf92d, main commit 96f342ceeb1357be53b98a99dd0f49486da75abc). No new original-problem count. The following optimizes the full positive-string method, not the actual modular JM rank or defect.

## Statements

Fix a prime p and a p-core runner vector t=(t_0,...,t_(p-1)) in Z^p with sum t_r=0. Let q be its core size. Write

h(a)=max(a-1,-a),   S(h)=product_(j=1)^h j!,   F(t)=product_(r<s) S(h(t_r-t_s)).

Then q=sum_(r<s) h(t_r-t_s)(h(t_r-t_s)+1)/2. Any full positive-charge reflection of charge d takes t to t' with

q'=q+d,  F(t')=d! F(t).

Thus the exact product of all factorial multipliers on a positive reflection path is F(t_final)/F(t_initial), independent of the path. Every core is reachable from empty by such a path. From any initial core, there is an explicit increasing sweep reaching an asymptotic one-outlier vector; its endpoint potentials satisfy

log F(t) = (1/2) q log q - C_p q + O_(p,t_initial)(sqrt(q) log(q+2)),
where C_p=3/2+(1/2)log((p-1)/2).

Moreover for every core vector,
log F(t) <= (1/2)q log q - C_p q + O_p(sqrt(q) log(q+2)),
uniformly in t. Thus C_p is sharp for this reflection-potential method.

Let D_n(k) be the JM algebra in k[S_n], k of characteristic p, and delta_n=I_n-dim D_n(k). The split injection of the positive-charge strings theorem implies

log dim D_n(k) >= (1/2)n log n - C_p n - O_p(sqrt(n) log(n+2)).

If delta_m>0 at some fixed m, then

log delta_n >= (1/2)n log n - C_p n - O_(p,m)(sqrt(n) log(n+2)),

and in particular delta_n/I_n >= exp(-(C_p-1/2)n-O_(p,m)(sqrt(n) log(n+2))). The same relative bound holds for modular rank/I_n unconditionally. These inequalities hold for all sufficiently large n, not only sizes of cores.

## 1. Exact potential

In the infinite beta set, runner r of a core is packed up to net count t_r; summing its signed bead positions gives q=(p/2)sum t_r^2+sum r t_r. Since sum t_r=0,
sum_(r<s)(t_r-t_s)^2=p sum t_r^2
and sum_(r<s)(t_r-t_s)=-2 sum r t_r.
Hence q=sum_(r<s) (t_r-t_s)(t_r-t_s-1)/2. For every integer a, a(a-1)=h(a)(h(a)+1), and h(1-a)=h(a).

For i>0 the charge is d=t_(i-1)-t_i. If d>0 a full length-d string exchanges the adjacent counts, so the pair difference d becomes -d. Other pair factors are permuted. As h(d)=d-1 and h(-d)=d, the potential grows by d! and the core size by d. For i=0 the charge is d=1+t_(p-1)-t_0; the wrap reflection sends (t_0,t_(p-1)) to (t_(p-1)+1,t_0-1). The old difference 1-d becomes d+1, again h increasing from d-1 to d. For an intermediate runner r the two old differences a=t_0-t_r and b=t_r-t_(p-1) become 1-b and 1-a. Their heights are merely exchanged, preserving the product. This proves both increment identities, also for p=2.

If t is nonzero, at least one charge is negative: otherwise all t_r are weakly decreasing and t_0-t_(p-1)<=1. Zero sum and integrality then force all t_r=0. Reflecting at a negative charge decreases the nonnegative integer q, and is the inverse of a positive reflection. Induction reaches the empty vector, proving reachability. This also establishes path independence without an appeal to affine Coxeter reduced-word theory.

## 2. Optimal entropy of pair differences

For a nonzero centered real vector x=(x_1,...,x_p), set Q=sum x_i^2, T=sum x_i^4, a_rs=x_r-x_s, and normalized weights w_rs=a_rs^2/(pQ) for r<s (zero weights allowed). Then sum w=1 and

sum w^2 = (pT+3Q^2)/(pQ)^2 <= 1/(p-1).                       (1)

Here the fourth-difference identity follows by expanding the sum over ordered pairs and using sum x_i=0. For the sharp centered fourth moment bound needed in (1), normalize Q=1. The maximum of T on the centered unit sphere is attained. For p=2,3 the ratio T/Q^2 is always 1/2 (for p=3 use x+y+z=0 to get x^4+y^4+z^4=(x^2+y^2+z^2)^2/2). For p>=4, Lagrange multipliers give a cubic 4x^3-2lambda x-mu=0 at every coordinate, so at most three distinct coordinate values. The two constraints have independent gradients because the vector is nonconstant. If there are three roots r_1<r_2<r_3, the derivative of this cubic is positive at each outer root. Either outer root cannot be repeated at a local maximum: changing two equal coordinates in opposite directions is tangent to both constraints, and the Hessian of the constrained Lagrangian in that direction is positive. Thus the multiplicities are 1,p-2,1. The sum of the three roots is zero, and the coordinate sum is zero, so (p-3)r_2=0 and the outer roots are opposite, giving T=1/2. If there are two coordinate values with multiplicities u,v, u+v=p, then the constraints give T=p/(uv)-3/p. It is maximized at uv=p-1, where T=(p^2-3p+3)/(p(p-1)), at least 1/2 for p>=4. (One distinct value is impossible.) This proves the claimed bound in all dimensions including p=2,3.

By Jensen's inequality for -log,
H(w)=-sum_(w>0) w log w >= -log sum w^2 >= log(p-1).
Equality is attained by one coordinate distinct from p-1 equal coordinates, which has p-1 equal nonzero squared-difference weights. This is an exact entropy minimization, not a numerical optimizer.

## 3. Asymptotic potential and explicit attaining sweep

Stirling's formula, or integral comparison of sums of log factorials, gives
log S(h)=(1/2)h^2 log h-(3/4)h^2+O(h log(h+2)),
with 0^2 log 0 interpreted as zero. Each h(t_r-t_s) differs from the absolute pair difference by at most one. For fixed p, sum a_rs^2=pQ=2q+O_p(sqrt(q+1)), by the core-size identity (or completing the square). Replacing h by abs(a) in the preceding asymptotic changes the total by O_p(sqrt(q+1) log(q+2)); this follows from the mean-value bound for u^2 log u, continuously extended at zero. Therefore with S=pQ and w as above,

log F(t)=(1/4) S log S-(3/4)S-(1/4)S H(w)+O_p(sqrt(q+1)log(q+2)).
=(1/2)q log q+[(1/2)log 2-3/2-(1/2)H(w)]q+O_p(sqrt(q+1)log(q+2)).

The entropy bound proves the uniform upper estimate.

To attain it from an arbitrary fixed t, select the rightmost occurrence of its maximum M and move that maximum to the last runner using adjacent positive swaps (each next entry is strictly smaller). Apply the positive wrap reflection: the last runner has value M>=the first, so its charge is at least one; the resulting first entry M+1 is now the unique maximum. Repeat the sweep consisting of all adjacent reflections from left to right and then the wrap. At the start of each sweep the vector has form (M,b_1,...,b_(p-1)) with M>max b_j, and after the sweep it is
(M+1,b_2,...,b_(p-1),b_1-1).
Every step has positive charge. Over L complete sweeps, the first entry increases by L and each of the others decreases by L/(p-1)+O(1). The other entries have differences bounded in terms of the initial vector and p; the p-1 maximum-versus-other differences are equal up to bounded error and grow linearly in L. This is true also at intermediate full-reflection endpoints inside a sweep, up to bounded changes and permutation. Thus the weights for the p-1 large pairs are 1/(p-1)+O(1/L) and the remaining weights are O(1/L^2). Their entropy is log(p-1)+O((log(L+2))/L) (a sharper error is possible). Since q=Theta_(p,t)(L^2), substitution proves the attaining asymptotic with the stated error.

## 4. Transfer to actual rank and defect

Start at the empty word for rank, or any word of size m with positive specialization-kernel dimension for defect. The source residue multiset determines its core runner vector and weight w=(m-q)/p. Full positive strings preserve w, so n=q+pw along the sweep. The split injection theorem for strings of length d multiplies the chosen sector dimension or defect by at least d!. Consequently at every full endpoint we have the exact lower bound by the starting positive integer times F(t)/F(t_initial).

For a general target n, stop within the last positive string if necessary, using length s<=d and multiplier (d)_s. The preceding full endpoint n_j differs from n by O_(p,m)(sqrt n), because the core-size formula bounds all counts and hence charges by O_p(sqrt(n+1)). Even just retaining the preceding lower bound costs O_(p,m)(sqrt n log(n+2)) in the main asymptotic expression, and the partial-string multiplier is at least 1. The fixed weight changes q to n only by O_(p,m)(1); its effect is O_(p,m)(log(n+2)). The claimed rank and defect bounds follow. Ordinary involution count has log I_n=(1/2)n log n-(1/2)n+O(sqrt n log(n+2)): use the term with zero or one fixed points for the lower bound and sum n!/(2^j j!(n-2j)!) over j for the upper. For the upper, relative to the zero-fixed-point term at even n, a term with k=2l fixed points is at most n^l/k!; sum over even k bounded by exp(sqrt n). Odd n is analogous, comparing to the one-fixed-point term and bounding its k=2l+1 ratio by n^l/k!. Stirling gives the displayed estimate. This proves the relative lower bounds.

This sharp constant applies specifically to one positive full-reflection path's factorial product. It does NOT prove that actual dimension or defect has the same linear coefficient; sums over many other words and more general induction constructions might be larger. No assertion of positive limiting relative defect fraction is made.

## 5. Certificates

- [CorePotential50.lean](../sims/CorePotential50.lean), Lean 4.36.0-rc2 Std, seven kernel-checked integer identities including complement invariance, both factorial ratios, quadratic contributions, both charge-size increments and wrap intermediate-pair preservation. Only propext and Quot.sound; no sorryAx or native_decide. The entropy optimization and asymptotic estimates are analytic.
- [core_potential50.py](../sims/core_potential50.py), exact integer replay of core sizes, reflection multipliers, charge updates, fourth-moment inequality, pair-difference identity and explicit sweep. Run python3 sims/core_potential50.py. PASS 12719 zero-sum vectors, 84611 exact reflections and 715450 positive sweep steps, p=2,...,8. The finite tests are diagnostics; Sections 1–3 prove the general statements.
- Dependence: the integral split string theorem is the prior author-level result requiring independent review. This companion and its priority are also pending independent review. The original MO answer remains one independently verified negative solution; the count is unchanged.
