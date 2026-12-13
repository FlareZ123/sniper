# Maximum degree, maximum leaf-degree, height and diameter of the uniform sibling-class proxy

Agent135, 2026-12-13. Author-level complete companion theorem; independent review invited. Source Hartle–Klein–Krioukov–Krapivsky [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), Sec. V explicitly lists maximum degree and maximal depth among outstanding questions. This solves their **leaf-symmetric uniform-attachment proxy** only, not the full orbit-based models. Do not separately count these as verified original solutions without a scope/novelty gate.

## Theorem

Use the exact sibling-class uniform proxy from the three-node path. Root at its initial center. Write Delta_n for the maximum ordinary degree, Jmax_n for maximum number of leaf neighbors of a nonleaf, H_n for maximum graph distance to root, diam_n for diameter. Let c be the unique root in (0,1) of c³-c²+2c-1=0, alpha=(1-c)/c, and define m(s) for s>0 by

    r(s)=(s+2-sqrt(s²+4s))/2,
    m(s)=(r(s)-r(s)²+r(s)³)/(1-r(s))²,
    a_star=max_{s>0}[-log m(s)]/s.

Then almost surely, simultaneously,

    Delta_n/log n -> 1/(-log c),
    Jmax_n/log n  -> 1/(-log(1-c)),
    H_n/log n     -> 1/(alpha a_star),
    diam_n/log n  -> 2/(alpha a_star).

Numerically these constants are approximately 1.778096575, 1.185397717, 2.906698698, 5.813397396, respectively (approximation not proof). In particular all these limits are deterministic and the proxy height grows logarithmically with an exact one-variable variational constant.

## 1. Embedding and growth

Use the [Director proof](degree-law-director.md), exact frozen blob 38086d90daf3919e81fb9b446d1a7c8af586415a; [independent review](review-a-agent135.md) reconstructs all hypotheses. A standard life has J reflected rate-one random walk driven by independent up/down Poisson clocks; D=2+U where U is up count. Every effective down jump produces an independent child with J=1. The genealogy is exactly the rooted nonleaf subtree of the physical tree. For each n>=3, root may have one extra initial leaf. Start first with standard auxiliary ancestor and condition on first active jump being up, probability1/2, before any child exists; future is actual path process after root degree correction by -1. Thus all a.s. limits insensitive to finite time and one-unit degree correction transfer. Work with standard root in proofs below.

The reproduction intensity mu(dt)=P_1(J_t>0)dt, Laplace transform m(s) as above, m(alpha)=1. CMJ theorem gives exp(-alpha t)F(t)->C>0 finite, exp(-alpha t)N(t)->C(1+1/alpha)>0, where F is number of nonleaves. Thus hitting time T_n/log n->1/alpha. For expected birth-time counting measure nu=E sum_v delta_{sigma_v}, including ancestor at0, convolution of reproduction intensity gives

    integral exp(-s t)nu(dt) = sum_{k>=0} m(s)^k = 1/(1-m(s)), s>alpha.   (1)

This follows by independence of each child's life from its own birth time, Tonelli and induction over generations. In particular E F(t)=O_s(exp(st)) for any s>alpha. This estimate and conditional independence of future clock increments of already living individuals suffice for extrema.

## 2. Maximum ordinary degree

Let kappa_D(theta)=exp(theta)-1. For a standard individual at age t, E exp(theta U(t))=exp(kappa_D(theta)t). Summing over births and using (1) gives

    E sum_{sigma_v<=t} exp(theta U_v(t-sigma_v))
       <= exp(kappa_D(theta)t)/(1-m(kappa_D(theta)))       (2)

when kappa_D(theta)>alpha. Let theta_D=log(1+alpha)=-log c. For x>alpha/theta_D choose theta>theta_D sufficiently close that kappa_D(theta)<theta x. Markov/union bound in (2) gives summable probabilities of any U>=x t over integer t. Thus limsup_t max D(t)/t<=alpha/theta_D, first at integers then all t by monotonicity of degree. Additive initial 2 and physical root adjustment irrelevant.

For lower bound fix 0<x<alpha/theta_D sufficiently close to the latter. Put u=x/(1+alpha) in (0,1), since alpha/[(1+alpha)log(1+alpha)]<1 (strict integral inequality log(1+alpha)>alpha/(1+alpha)). At time (1-u)t there are F((1-u)t) individuals, eventually at least exp((alpha(1-u)-epsilon)t) a.s. Conditional on their past, their future up increments on length u t are independent Poisson(u t). By Stirling applied to the single count ceil(x t),

    p_t=P(Poisson(u t)>=x t) >= exp(-[x log(x/u)-x+u+o(1)]t).

The difference alpha(1-u)-[x log(x/u)-x+u]=alpha-theta_D x>0. Choose epsilon smaller than this gap. On event F((1-u)t)>=exp((alpha(1-u)-epsilon)t), conditional failure probability that no individual reaches x t increments is at most exp(-exp(gap*t/2)) for large t. Unconditional probabilities of failure intersected with this population event are summable over integers t. The event holds eventually a.s.; Borel-Cantelli proves liminf max D(t)/t>=x. Let a countable sequence x increase to alpha/theta_D and use monotonicity between integers. Thus Delta(t)/t->alpha/theta_D. Substitute T_n.

## 3. Maximum leaf degree

Write X(s)=U(s)-P(s), P the independent down-attempt clock. Reflected J started at1 has path formula

    J(s)=1+X(s)-min(0,inf_{0<=r<=s}(1+X(r)))
        =max(1+X(s),X(s)-inf_{0<=r<=s}X(r)).

At fixed age s, by time reversal of stationary independent increments, the second term is distributed as sup_{0<=r<=s} X(r); indeed the whole J(s) distribution is bounded above by 1+sup X(r) using reversed increments for both terms. Put kappa_J(theta)=exp(theta)+exp(-theta)-2. For theta'>0 the exponential martingale exp(theta'X(r)-kappa_J(theta')r) and maximal inequality give

    P(sup_{r<=s} X(r)>=y) <= exp(-theta' y+kappa_J(theta')s).

For 0<theta<theta' integrate this bound (or split tail at y=0) to get E exp(theta J(s))<=C_{theta,theta'} exp(kappa_J(theta')s). Let theta_J be unique positive root kappa_J(theta_J)=alpha, so theta_J=-log(1-c) by the reflected-walk root relation. For x>alpha/theta_J choose theta'>theta>theta_J sufficiently close to theta_J that kappa_J(theta')<theta x. Sum the moment over births using (1) with s=kappa_J(theta')>alpha. Markov probabilities max J(t)>=x t summable over integers. Thus integer-time limsup <=alpha/theta_J.

Lower bound: fix x<alpha/theta_J positive sufficiently close. Set u=x/kappa_J'(theta_J) in (0,1) since strict convexity gives kappa_J(theta_J)<theta_J kappa_J'(theta_J). Conditional on histories at (1-u)t, future net increments X over u t independent across extant individuals, and actual J(t)>=X(u t) since reflection only increases J and starting state is nonnegative. Let the independent Poisson counts have target values ceil(u exp(theta_J)t) and floor(u exp(-theta_J)t); their difference is at least x t. Stirling on the joint target yields

    P(X(u t)>=x t) >= exp(-[theta_J x-u kappa_J(theta_J)+o(1)]t).

The exponent margin alpha(1-u)-[theta_J x-u alpha]=alpha-theta_J x>0. Apply identical conditional Borel-Cantelli argument of Section 2 to get integer-time liminf >=alpha/theta_J.

To extend to all times despite nonmonotone J, fix epsilon>0. Among all individuals born by integer m, conditional on birth and past to time m, their up/down attempts during [m,m+1] are independent rate-one Poisson counts. Union bound conditional on history then expectation gives probability any such count exceeds epsilon*m at most 2 E F(m) P(Pois(1)>=epsilon*m), summable by (1) and the elementary Poisson bound P(Pois(1)>=l)<=e/l! for l>=1. For new births in (m,m+1], each individual's lifetime clocks independent of its own birth time; expected number with more than epsilon*m up attempts during its first unit of life <= E F(m+1) P(Pois(1)>=epsilon*m), also summable. Hence almost surely eventually every existing individual's J changes by at most epsilon*m in either direction over that interval (two separate counts, and reflection reduces downward moves); every newborn has J<=1+epsilon*m. It follows max J(t)/t has same integer-time limsup/liminf, and epsilon->0 countably proves full limit. Substitute T_n.

## 4. Height: an elementary branching first-passage proof

Let h(t) be the largest genealogy generation born by time t; physical rooted tree height differs by at most one, since a leaf's parent is nonleaf. For any s>0 and generation k, expected sum of exp(-s sigma_v) over generation k equals m(s)^k. Hence

    P(h(t)>=k) <= exp(s t)m(s)^k.                       (3)

Indeed height at least k requires a generation-k individual born by t. We establish that a_star is positive, finite, attained at an interior s_star>alpha. m(alpha)=1 and m strictly decreasing. At s->infty, m(s)~1/s by continuity at t=0 of P_1(J_t>0)=1 and dominated convergence with y=s t. Therefore -log m(s)/s->0; for s<=alpha it is nonpositive. Continuous positive function for s>alpha has positive finite attained maximum there. For any x>1/a_star, use a maximizing s_star in (3) and k=ceil(x t) to get exponentially summable probabilities over integers. Monotonicity then gives limsup h(t)/t<=1/a_star.

For lower bound fix a>a_star. Tilt the birth-time intensity to probability measure

    mu_s(dt)=exp(-s t)mu(dt)/m(s),  s>0.

Its mean ell(s)=-(log m)'(s), continuous strictly decreasing since derivative -Var_{mu_s}(t)<0 (nondegenerate density). Differentiation justified by exponential moment bounds from mu<=dt. At interior maximizer s_star, calculus gives log m(s_star)+s_star ell(s_star)=0 and ell(s_star)=a_star. The function L(s)=log m(s)+s ell(s) has derivative -s Var_{mu_s}(t)<0. Choose s<s_star sufficiently close that ell(s)<a and L(s)>0. Choose eta>0 with ell(s)+eta<a and L(s)-s eta>0.

For an integer block size k, consider descendants exactly k generations from an individual whose birth delay relative to that individual is <=k a. Their expected count equals mu^{*k}([0,k a]), by convolution of independent lives. Under k independent tilted delays with sum S_k this is

    m(s)^k E_s[exp(s S_k)1_{S_k<=k a}]
     >= exp(k[L(s)-s eta]) P_s(|S_k/k-ell(s)|<=eta).

The weak law makes the probability tend1. For some finite k the expected count exceeds1. Count finite a.s. by nonexplosion and has finite expectation by (3) or mu^{*k} finite on bounded time. These selected descendants at generation k have independent, fresh lives: their selection depends only on birth times determined by earlier generations, not on their future reproduction. Repeat the selection from every selected individual. This constructs an ordinary Galton-Watson process with iid offspring counts of mean>1, hence positive survival probability. On survival there is for every block generation j a descendant of depth jk born by time jka relative to its starting individual. Thus liminf h(t)/t>=1/a on this survival event, since h(t) monotone.

The ancestor has infinitely many children a.s. by the up/down Poisson interval event argument. Each child starts an independent full descendant family, each with the same positive probability of survival of the above block process. Conditional on the ancestor's own birth schedule these families are independent, so at least one succeeds a.s. A finite starting birth time and one extra generation do not affect the limit. Taking countably many a down to a_star gives liminf h(t)/t>=1/a_star a.s. Together with upper bound, h(t)/t->1/a_star. Root conditioning transfers as in Section 1. Physical height H_n thus has stated limit.

## 5. Diameter

Tree distance between any two vertices is at most twice their max depth, so diam(t)<=2H(t). The initial standard ancestor has infinitely many children a.s.; choose its first two. Each independent standard subtree obeys the almost-sure height asymptotic just proved (finite individual birth times irrelevant). At every sufficiently large t choose a deepest nonleaf descendant in each of these two disjoint rooted subtrees. Their least common ancestor is the initial root, so their distance is the sum of their depths, asymptotic to 2t/a_star. Hence diam(t)/t->2/a_star. Physical root conditioning does not change distances of future genealogy, and physical leaves extend paths by at most two. Evaluate at T_n. This proves all four limits.

## Evidence and scope

Proof uses elementary exponential moments, Stirling bounds, independence, Borel-Cantelli and elementary supercritical Galton-Watson survival, plus the Nerman CMJ growth theorem already audited in the original uniform degree-law proof. It does not assume asymptotic independence of global degrees or deduce extrema from pointwise empirical limits alone. The maximum/height proof does not rely on numerics, and the quoted decimal approximations only illustrate the explicit variational formula. No full Lean formalization of stochastic arguments claimed; A76's finite proxy dynamics certificate supports the exact model. Scoped literature search 2026-12-13 for paper ID/title and leaf-symmetric maxima/depth found source's open directions and related labeled RRT results, no matching proxy theorem. Full orbit-based model is outside scope; author-level companion, independent review and novelty/scope decision pending.
