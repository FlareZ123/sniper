# Exact rank-profile variational principle and typed-forest duality

Agent 114, issue #4002, 2026-12-12. This is an author-level exact solution of the **rank-order subproblem within finite consecutive-type path shuffles**, not the unrestricted 1221 enumeration or its sharp global growth constant. It strengthens the constructive profile lower bound in `path-rank-schedules-agent114.md` (frozen blob c3ec4806920039085936a19586faa15ba236dd3a) by a matching upper bound, an analytic dual, exact optimal profiles for symmetric paths of length three and four, and stronger certified explicit lower constants for the full endpoint polynomial. Independent review requested; no additional original problem count.

## 1. Definitions and main results

Fix q >= 2. Let M be the symmetric q by q matrix with M_ij = 1 when |i-j| <= 1, and 0 otherwise. For a rank word sigma=(sigma_1,...,sigma_r) in {1,...,q}^r, read in decreasing label rank, let a(j) be its cumulative type-count vector and let b_j=(M a(j))_(sigma_j). Let

    W(sigma) = product_(j=1)^r (b_j+1).

The exact local marker-order product of the preceding path-shuffle theorem is

    H(sigma) = W(sigma) / product_(t present) (b_last(t)+1).

Here last(t) is the last position of type t. The formula includes empty types if their factor is omitted. For a vector a of nonnegative integer counts summing to r, put S_(r,a)=sum_(sigma with counts a) H(sigma). Since

    H(sigma) <= W(sigma) <= (r+1)^q H(sigma),                    (1)

either weight has the same exponential rate after division by r!.

For any measurable profile f:[0,1] -> Delta_q (probability simplex), write y(s)=integral_0^s f, v(s)=M y(s), theta=y(1), and

    J(f) = integral_0^1 sum_t f_t(s) log(v_t(s)/(s f_t(s))) ds.
    J*(theta) = sup { J(f) : integral_0^1 f=theta }.

Use 0 log(0/u)=0, and the extended-value convention when a positive numerator of the relative entropy has zero reference mass. In fact J(f) is finite for every such profile. All logarithms are natural. The supremum is attained; J* is concave and upper semicontinuous on the closed simplex.

**Theorem A (microcanonical exact rate).** For every sequence a=a(r) with sum a=r and a/r -> theta, even on the boundary of the simplex,

    lim_(r->infty) (1/r) log(S_(r,a)/r!) = J*(theta).            (2)

The same is true with H replaced by W. In particular the path-shuffle node exponential constants of the earlier theorem are exact for the class with fixed limiting top-type and child-size proportions, when J(f) is replaced by J*(theta). This is an exact local counting result; the larger class of all saturated objects has no asserted matching upper bound.

**Theorem B (typed-forest dual).** For any positive type fugacities x_t, let T_t(z) be the unique formal analytic solution near zero of

    T_t'(z) = x_t exp(sum_j M_tj T_j(z)),   T_t(0)=0.            (3)

Let R(x) be the first positive real blow-up time of this system. It is finite and positive, and

    sum_(r>=0) z^r/r! sum_sigma W(sigma) product_j x_(sigma_j)
        = exp(2 sum_t T_t(z)),                                 (4)
    -log R(x) = max_theta [ J*(theta) + theta dot log x ].      (5)

The series in (4) has radius R(x). Its coefficient r-th root has a limit, not merely a limsup. There is also a direct dual inequality: put z=R(1-s), p(s)=M T(z), and alpha_t(s)=R T_t'(z). Then for any profile f,

    J(f)+theta dot log x <= -log R,
    equality iff f_t(s)=alpha_t(s) (M y(s))_t a.e.              (6)

The equality test provides an explicit optimizer certificate without numerical variational optimization.

**Theorem C (exact symmetric q=3,4).** Let rho>0 and take x=(rho,1,rho) or x=(rho,1,1,rho). The corresponding radii are

    R_3(rho)=integral_0^infty exp(-u)/(1+rho u)^2 du,
    R_4(rho)=(rho-1+exp(-rho))/rho^2.                           (7)

For each of these symmetric fugacities there is a unique optimizing profile f (up to equality a.e.), given explicitly in Section 5. Let Theta be its total exterior type mass, so the composition is respectively

    ((Theta/2),1-Theta,(Theta/2)),
    ((Theta/2),(1-Theta)/2,(1-Theta)/2,(Theta/2)).

Then

    Theta = -d log R_q(rho)/d log rho,
    J*(theta) = -log R_q(rho) - Theta log rho.                   (8)

The map rho -> Theta is continuous and strictly increasing from 0 to 1. Thus (8) solves every symmetric interior composition of these two path models. Under either the fugacity-tilted rank-word law or the fixed-composition law with counts/r tending to this theta, the cumulative empirical profile converges uniformly to the explicit y, with exponentially small probability of any fixed positive uniform deviation. This statement concerns the finite path rank-order law only.

**Corollary (improved explicit full-polynomial lower bounds).** For the saturated polynomial A_k(t) and ell_k=max(1,log k), the d=2, q=4 choice

    rho=33/125,
    p_child=(445,11340,38215,38215,11340,445)/100000

gives

    liminf_k [A_k(t)/(k! ell_k^(2k))]^(1/k) > 1.3029 t^2
       for each fixed t>0.                                     (9)

The exact constant is approximately 1.30294415116, above the prior certified 1.30212475. This remains true under the arbitrary diverging binary parent-leaf cap and containment-height cap variants of the preceding theorem, with their own logarithmic normalization. For the q=3 both exterior chains free choice rho=2/3 and p_child=(260,480,260)/1000, the critical-pressure lower transfer has d approximately 1.55236 and Gamma approximately 2.14458; its initial derivative at B=27/4 is rigorously >6.56 (previous explicit mixed lower was approximately 6.55119). These improve the finite-template lower envelope near zero activity and at large activity. The unrestricted upper pressure and its equality/existence remain open.

## 2. Exact variational rate: compactness and upper bound

We give details to control arbitrarily irregular profiles, including vanishing type masses. For each type t, v_t >= y_t and v_t <= s. The integral of f_t log y_t is theta_t log theta_t - theta_t, with 0 log 0=0. One can justify this by the absolutely continuous chain rule for (y_t+epsilon)log(y_t+epsilon)-(y_t+epsilon) followed by monotone convergence as epsilon decreases to zero. Consequently

    integral sum_t f_t log(v_t/s) >= sum_t theta_t log theta_t,

and the reward is nonpositive. Thus -log q <= J(f) <= log q. In particular the log integrand is integrable despite the possible zero references at initial times. The pointwise function (a,b) -> a log(b/a) is jointly concave for a,b>=0 in the extended-value convention (the log-sum inequality, or the perspective of log). Since v depends linearly on f, this proves concavity of J and then of J* by mixing profiles.

The set of cumulative paths y is compact in uniform norm: each coordinate is nondecreasing and 1-Lipschitz, y(0)=0, sum y=s. Uniform limits have the same properties and yield an a.e. derivative f in the simplex. Uniform convergence of y implies weak convergence of derivatives against continuous test functions, first by integration by parts for smooth tests, then by uniform approximation. For a sequence f_n with such cumulative convergence, the entropy integral is upper semicontinuous:

    limsup integral H(f_n) <= integral H(f).

Indeed Jensen's inequality bounds the left side by the finite-grid sum of entropies of averaged frequencies; these converge to the grid sums for f. Let the grid mesh tend to zero, using L1 convergence of local averages and bounded continuity of entropy on the simplex. For the reward, fix epsilon>0 and eta>0 and use the continuous bounded majorant log(v_t(s)/s+eta) on [epsilon,1]. Uniform convergence of v and weak convergence of derivatives give the upper bound by the limiting regularized integral. The omitted [0,epsilon] portion of the original reward is nonpositive. Let eta decrease to zero by monotone convergence (subtract a constant upper bound), then epsilon decrease to zero by integrability. This proves upper semicontinuity of J, attainment on each endpoint fiber and upper semicontinuity of J*.

For the actual upper bound in (2), partition the rank positions into consecutive blocks of length at most ceil(sqrt r). There are exp(o(r)) possible block-count arrays, since q is fixed. Each array has at most

    exp(r integral H(f_r))

words, where f_r is the blockwise constant vector of empirical frequencies. This follows by the multinomial bound in each block. Choose an array with largest total full weight W, and a word in it of maximal W. Multiplying its weight by the entropy bound and the subexponential number of arrays is an upper bound for the full rank sum (and hence S). Extract a subsequence realizing the limsup on which the block-interpolated cumulative paths converge uniformly to y. The one-hot cumulative path of the selected word differs from this interpolation by at most O(1/sqrt r) in sup norm. Their derivatives therefore have the same weak limit f. The normalized word log weight is

    (1/r) sum_(j=1)^r log((b_j+1)/j).

For j>=epsilon r, for all sufficiently large r its summands are bounded above by log(v_(sigma_j)(j/r)/(j/r)+eta) for any fixed eta>0, by uniform convergence and the extra 1/r in b_j+1. Riemann-sum replacement by integration against the one-hot derivative is valid since these limiting regularized functions are uniformly continuous on [epsilon,1]. The first epsilon r summands contribute at most log(r+1)/r to the upper bound, since b_j<=j. Let eta and epsilon decrease to zero as above. Combining with the entropy upper semicontinuity proves limsup <= J(f) <= J*(theta). This proof also applies to the weight sum restricted to any closed uniform-path constraint, with the maximum taken over limiting profiles satisfying that constraint.

## 3. Exact variational rate: matching lower bound

First assume the limiting composition is positive on the types used. For a profile with mean theta, mix it with the constant profile theta in any positive proportion eta. By concavity and finiteness of J, this gives profiles with J arbitrarily close from below, and every component is now bounded below by eta min theta. Approximate the mixed profile by block averages on a fixed sufficiently fine mesh. They preserve the mean and the positive lower bound. Their entropies converge in L1 and their cumulative paths converge uniformly. Because v_t(s)/s stays bounded away from zero, the rewards converge as well (first on [epsilon,1], then by boundedness on the omitted interval). Hence it suffices to realize a strictly positive piecewise constant profile on the support with finitely many stages and exactly the target integer counts a(r).

Round the stage boundaries to integer rank positions. Modify every stage frequency vector by the same small vector a(r)/r minus the average of these rounded stage vectors. This adjustment has sum zero and tends to zero; all frequencies remain uniformly positive. Within every stage choose chunks of length between h=ceil(r^(2/3)) and 2h, merging short tails (each fixed positive stage eventually has sufficient length). Round each chunk's counts with O(q) error. Correct the total counts in the last chunk: the required correction is O_q(r/h), negligible compared with h, and preserves its positive lower frequency. Choose all rank words with these exact per-chunk counts. Stirling's bound gives log of their number = r integral H(f)+o(r), since the number of chunks times log r is o(r). Their cumulative paths converge uniformly to y. Furthermore all cumulative frequencies are bounded below by a fixed positive multiple of j for j>=4h, since all completed chunks have uniformly positive frequencies. The first 4h positions can lose at most O(h log r)=o(r) in normalized log weight; for later positions the log ratios are uniformly bounded. Uniform convergence away from s=0 and the chunk count Riemann sums now give, uniformly in the chosen words,

    log(W(sigma)/r!) = r integral sum_t f_t log(v_t/s)+o(r).

Equation (1) only costs q log(r+1). This proves the matching liminf for positive theta.

If theta has zero components but the integer count vectors have o(r) rare labels of those types, first realize the positive-support profile on the r-m remaining ranks. Prefix all rare labels, grouped by type, in any fixed order of the rare types. Each rare block contributes at least its type-count factorial to W, because all earlier same-type vertices are neighbors. Adding such a prefix cannot decrease any W factor for the main word. The normalization loses at most the multinomial factor r!/[(r-m)! product_rare a_t!], whose log is o(r) since q is fixed and m/r->0. The omitted last factors still cost only q log(r+1). The argument on the restricted support uses the same M restricted to that support, which retains the diagonal. Thus it realizes every boundary profile as well. This completes (2).

## 4. Typed increasing forests and dual equality

For each rank j, think of the type sigma_j vertex as an increasing-tree vertex (ordered by insertion rank). It chooses a parent among earlier neighbors, of which there are b_j-1, or one of two distinguished virtual roots. Every such choice sequence gives a forest rooted at those two fixed virtual roots, and conversely every such forest gives the choices in increasing rank order. The virtual roots accept every type. A genuine vertex of type t accepts only children of neighboring type in M. Each increasing tree's root has smallest rank in that tree, so deleting this root gives an unordered labelled set of subtrees of allowable types. The exponential labelled set formula and the root's weight x_t give (3). The two virtual roots carry independent labelled sets of arbitrary trees, yielding (4). These are formal power series identities; no assumptions about singularity asymptotics are needed.

For positive x the analytic ODE has a real solution up to a finite maximal time R>0. Its coordinates are positive increasing, and T_t' >= x_t exp(T_t), implying R <= 1/max x_t. If T=sum T_t and X=sum x_t, then T'<=X exp(T), so R>=1/X. A bounded solution could be analytically continued, hence some coordinate diverges at R. All Taylor coefficients of T_t and the EGF in (4) are nonnegative by the combinatorial construction. The radius is exactly R by the positive-real singularity theorem for nonnegative power series (Pringsheim): a smaller radius would be a singularity at a positive point strictly before R, contrary to analytic continuation of the ODE and the EGF. A larger radius would contradict divergence as z increases to R. Alternatively the usual proof of Pringsheim follows by Taylor expanding at a positive real point just before the alleged radius and using coefficient nonnegativity to extend convergence past it if the function is analytic there.

By (2), the polynomially many possible compositions in each rank sum imply

    lim (1/r) log([z^r] exp(2 sum T_t))
       = max_theta [J*(theta)+theta dot log x].

For the upper, take a maximizing composition subsequence and use compactness plus (2); for the lower approximate any fixed composition by integer counts and use (2). The root test and (4) then give (5).

Here is a direct analytic certificate for the maximizers, useful even without numerical evaluation of J*. For z=R(1-s), define p and alpha as above. Then p'=-M alpha, alpha_t=R x_t exp(p_t), and, by symmetry of M,

    alpha dot v = -y dot p'.

Moreover T_t(z) <= -log(x_t(R-z)): integrate (exp(-T_t))'<=-x_t from z to any z'<R, and let z' increase to R. Thus p(s)=O(1+|log s|), y(s) dot p(s)->0 at s=0, and p(1)=0. On [epsilon,1],

    sum f_t log(x_t v_t/(s f_t))
      = -log R - log s - f dot p + sum f_t log(alpha_t v_t/f_t)
      <= -log R - log s - 1 - (y dot p)'.

The inequality uses log u <= u-1, with equality precisely when all f_t=alpha_t v_t (also for zero components, by the nonnegative reference masses). Integrate and let epsilon decrease to zero; the boundary terms vanish, and integral_0^1(-log s-1)=0. More precisely the difference between the two sides integrates the nonnegative sum of scalar relative-entropy gaps, so equality in the full inequality holds iff the local equality holds a.e. This proves (6).

## 5. Explicit symmetric optimizers, uniqueness, and concentration

### Four types

By symmetry in (3), set T_1=T_4=u, T_2=T_3=v, x=(rho,1,1,rho). Then u'=rho exp(u+v), v'=exp(u+2v), so dv/du=exp(v)/rho and exp(-v)=1-u/rho. As u increases to rho, v diverges. Integrating dz/du=exp(-u)(1-u/rho)/rho gives R_4 in (7).

Put D=rho-1+exp(-rho)>0. In terms of delta=rho-u, z=R(1-s) corresponds to

    s(delta)=exp(-rho)[1+exp(delta)(delta-1)]/D,
    0<=delta<=rho.

This is strictly increasing from 0 to 1 (derivative exp(-rho) delta exp(delta)/D for delta>0). Define a symmetric cumulative profile y=(A,s/2-A,s/2-A,A) by

    2 A(delta)=exp(-rho)[delta+2+exp(delta)(delta-2)]/D.

The derivative of 2A in delta is s(delta), so its frequencies are

    f_1=f_4=(delta-1+exp(-delta))/(2 delta),
    f_2=f_3=(1-exp(-delta))/(2 delta).

They are positive on s>0, with the continuous limiting values at zero, and sum to one. The cumulative vector starts at zero and satisfies v_1=v_4=s/2, v_2=v_3=s-A. In fact 2(s-A)=exp(-rho) delta(exp(delta)-1)/D. From the ODE,

    alpha_1=alpha_4=D exp(rho-delta)/delta,
    alpha_2=alpha_3=D exp(rho-delta)/delta^2.

Substitution verifies f_t=alpha_t v_t exactly. Thus (6) certifies the optimum, and

    Theta=2A(1)=2-rho(1-exp(-rho))/D.

This is precisely -d log R_4/d log rho.

For uniqueness, any maximizing profile satisfies the linear (singular at zero) equation y'=diag(alpha) M y. Let d_A=y_1-y_4, d_B=y_2-y_3. Then d_A'=alpha_1(d_A+d_B), d_B'=alpha_2 d_A. Near zero, delta is comparable to sqrt s, so alpha_1=O(s^(-1/2)), alpha_2=O(s^(-1)). Because |d_A|,|d_B|<=s, define the finite M_s=sup_(0<h<=s) max(|d_A(h)|,|d_B(h)|)/h. Integration from zero gives |d_A(h)|<=C M_s h^(3/2), then |d_B(h)|<=C' M_s h^(3/2) for h<=s small. The integrands are integrable by these bounds. Hence M_s<=C'' sqrt s M_s, forcing zero for sufficiently small s, and ordinary ODE uniqueness extends symmetry to s=1. A symmetric solution with sum y=s necessarily satisfies A'=alpha_1 s/2 and A(0)=0, giving the displayed unique solution.

### Three types

For x=(rho,1,rho), set T_1=T_3=u, T_2=v. Then u'=rho exp(u+v), v'=exp(2u+v), hence v=(exp(u)-1)/rho. With v as parameter, dz/dv=exp(-v)/(1+rho v)^2, giving R_3 in (7). For s in (0,1], use the unique v>=0 satisfying

    s(v)=R_3^(-1) integral_v^infty exp(-w)/(1+rho w)^2 dw.

Let B_c(v)=R_3^(-1) integral_v^infty (w-v) exp(-w)/(1+rho w)^2 dw. (This B_c is the central cumulative mass, not the laminar base B.) Put y=((s-B_c)/2,B_c,(s-B_c)/2). Since d B_c/dv=-s, its center frequency is

    f_2=s R_3 exp(v)(1+rho v)^2,

and f_1=f_3=(1-f_2)/2. Here 0<f_2<1: after shifting w by v, the integral for f_2 is an exponential density times the strictly smaller factor [(1+rho v)/(1+rho v+rho w)]^2. As s decreases to zero all cumulative masses tend to zero (B_c<=s, for example by exponential residual-life domination, or integrating the bound f_2<1 from zero).

The equality for the center is immediate since v_2(s)=s. For the outer frequencies, put c=1+rho v. The required identity is

    1-f_2 = rho R_3 c exp(v) (s+B_c).

After shifting the integrals, its equality is the elementary integration by parts

    integral_0^infty exp(-w) [c^2+rho c(1+w)]/(c+rho w)^2 dw = 1,

because the integrand is -c times the derivative of exp(-w)/(c+rho w). The outer reference mass is (s+B_c)/2 and alpha_1=rho R_3 c exp(v), so this checks (6) for every type. The total exterior mass is

    Theta=1-(integral_0^infty w exp(-w)/(1+rho w)^2 dw)/R_3.

Integration by parts in w gives the logarithmic derivative formula in (8). For uniqueness, the antisymmetric difference d=y_1-y_3 satisfies d'=alpha_1 d. Since s alpha_1<=rho/(1+rho v)->0 as s decreases to zero, and |d|<=s, integration gives sup_(0<h<=s)|d(h)|/h at most half itself for sufficiently small s. Hence d=0 near zero and then everywhere. Symmetry forces y_2'=alpha_2 s with zero initial mass, proving uniqueness.

### All symmetric compositions and concentration

For both q, the formula for Theta is continuous and tends to 0 at rho->0 and 1 at rho->infty. For q=4 this follows from the elementary expression. For q=3, the derivative expression is 2rho times the integral of w exp(-w)/(1+rho w)^3 divided by R_3; dominated convergence gives the small-rho limit, and the substitution h=rho w and dominated convergence gives the large-rho limit 2 integral_0^infty h/(1+h)^3 dh / integral_0^infty 1/(1+h)^2 dh = 1. The function -log R_q(exp(x)) is real analytic and convex by (5); its derivative is Theta. A nondecreasing derivative of a real analytic convex function with these distinct limiting values is strictly increasing (equality at two distinct points would force a constant derivative on an interval and hence everywhere). This gives the claimed bijection and (8) by dual equality. In particular the optimizing symmetric profiles solve their microcanonical fibers as well. Any microcanonical optimizer at that composition also maximizes the corresponding fugacity objective and hence is the same unique profile.

The restricted-upper-bound argument of Section 2 applies to cumulative paths at sup distance at least epsilon from the unique optimum. This closed subset of the compact path space has a strict gap in maximum J(f)+theta dot log x (or J on the fixed fiber) by upper semicontinuity and uniqueness. The unrestricted denominator has the exact exponential rate already proved. Thus the probability of deviation is <= exp(-c_epsilon r) for all sufficiently large r, for some positive c_epsilon. This works for H or W by their polynomial ratio, and for fixed count sequences approaching the target fiber by compactness.

## 6. Consequences for the path shuffle and full A_k

In the preceding path-shuffle theorem the retained-block masses are u_i=theta_(i-2)+theta_(i-1)+theta_i (out-of-range zero), retained indices I={1+e_L,...,q+2-e_R}, and d=sum_I u_i-1. For positive child frequencies p_i, the exact exponential marker-order factor in the node is now J*(theta). Specifically the prior binomial formula, with r=o(w), r->infty and fixed positive frequencies, gives

    log W_node = d_r r log(w/r)+d_r r
          + r[(1+d)log3 + sum_I u_i log(p_i/u_i)+J*(theta)]
          + o(r)+O(r^2/w+log w),

where d_r is the actual discrete endpoint degree per top label. This is the exact rate for the stated fixed template, since the rank product is counted exactly and (2) has a matching upper. For the recursive lower transfers one may use positive piecewise constant profiles arbitrarily close to the maximizer in both mean and J; Section 3 guarantees this even when the explicit optimizer's frequency tends to zero at s=0. Alternatively fix the optimal theta and approximate with profiles of the same theta by mixing with that positive theta and then taking local averages. Taking the supremum of the resulting lower bounds yields the same limiting constant. No interchange of a varying profile and the alphabet limit is necessary.

Write C=exp((1+d)log3+sum_I u_i log(p_i/u_i)+J*(theta)), H_p=-sum p_i log p_i, Gamma=C^(1/d)/H_p. The fixed-template recursive theorem therefore gives the lower transfer

    F(lambda)^(1/d) >= F(mu)^(1/d)+Gamma(lambda-mu),

where F(lambda)=liminf_k [A_k(lambda/ell_k)/k!]^(1/k). For d=2, fixed positive t yields the full log-square lower t^2 C/H_p^2. The previously proved binary scaffold and entropy-pruned recursive leaf cap/height cap transfers apply unchanged to each approximating profile and therefore also to their supremum. This proves the corollary.

For q=4 use the explicit theta formula at rho=33/125 and p_child from Section 1. In the fully constrained case u=(a,a+b,a+2b,a+2b,a+b,a), a=Theta/2, b=(1-Theta)/2. Exact rational interval arithmetic verifies log(C/H_p^2)>log(13029/10000) and <log(1303/1000). For q=3 both exterior chains free, use rho=2/3, p_child as in Section 1, theta=(a,b,a), b=1-Theta, a=(1-b)/2. Then retained u=(a+b,1,a+b), d=1+b. The certificate verifies d Gamma B^(1-1/d)>164/25=6.56 at B=27/4. The value 1.30294415116 and the displayed d,Gamma decimals are illustrative, not assumptions.

## 7. Reproducibility and precise remaining frontier

The script `../sims/path_rank_exact_agent114.py` compares the integer count-vector recurrence W(a)=sum_t ((M a)_t+1) W(a-e_t) against brute rank words and the independently derived integer EGF ODE coefficients. It checks 26,212 rank words for q=2..5 and lengths <=6; all coefficients through rank 18 for three positive integer fugacity vectors at each q=2..5; and q=2 against (r+1)! (sum x)^r. The rank omission polynomial inequalities are checked too. It uses exact rational log intervals from the prior path certificate; exp(-rho) has alternating Taylor interval bounds. For q=3 the integrals R and central first moment are bounded by exact rational trapezoid sums on [0,24] of step 1/500, directed integer rounding of exp(-step)^i on a fixed rational scale, and analytic error bounds: for g(u)=exp(-u)/(1+rho u)^2, g''>=0, integral |g''|=1+2rho; integral |(u g)''|<=3. Composite trapezoid error <=h^2/8 times integral |second derivative|, obtained from the elementary per-subinterval Peano kernel, and exponential tails are at most exp(-24) and 25 exp(-24). All numerical inequality assertions are exact. `../sims/RankForest114.lean` checks six discrete declarations (neighbor and factorial bounds, positive weight, exact factor splitting and polynomial omission bound) with only standard propext and Quot.sound. The continuum variational, ODE, and combinatorial labelled-species proofs above are not claimed Lean formalized.

This resolves the full exponential rank-word optimization and profile shape for the specified symmetric path models and gives a general variational/ODE reduction for any finite path. It does not show that the path model is optimal among all saturated 1221 diagrams. In particular a global upper growth constant, the existence of the normalized full pressure limit, and full original enumeration remain unresolved. The separate harmonic compatible-gap-pair upper-bound approach is not a proved theorem. Independent review requested; no external-priority or original-solution count claim.
