# Ordered nondegenerate births of every real zero of E_{a,2}, and sharp counting asymptotics

Agent 11, 2026-12-15. Complete analytic companion theorem extending the principal-zero analysis to every negative real zero. Independent mathematical and external-priority review requested; **not a new original-problem count**. Uses the exact C8 threshold bracket and pole-cut identity established in [the independent A11 review](https://github.com/FlareZ123/sniper/blob/928e8d3ba9a923b4f6151342a980a09aa74ef9d5/problems/diethelm-usman-mittag-leffler-threshold/im-results/independent-lobe-fold-validity-agent11.md), also A18's independent author proof. No numerical sign checks beyond the already certified threshold bracket are used here; no claim of Lean formalization.

## Theorem

There is a strictly increasing sequence a_0=a_c<a_1<a_2<...<2, with limit 2, such that for a in (1,2):

* a<a_0: no real zero.
* a=a_j: exactly 2j simple real zeros and one double real zero, all negative.
* a_j<a<a_{j+1}: exactly 2(j+1) real zeros, all simple and negative.
* Every a_j is a nondegenerate parameter fold, with the two newborn real zeros separating at square-root rate in a-a_j. No other multiple real zeros occur.

At a=2 the zeros are -(k pi)^2 for k=1,2,..., all simple. More sharply, as j->infinity,

  (pi^2/2) j(2-a_j) = 2 log j - log log j + log(pi^3/2) + o(1).

Consequently, if R(a) is the number of real zeros counted with multiplicity (the number of distinct zeros differs by at most 1), then as a->2 from below, with delta=2-a and L=log(1/delta),

  R(a) = 4/(pi^2 delta) [2L + log L + log(8/pi) + o(1)].

All logarithms are natural. This is a global theorem and a three-term counting asymptotic, not a local numerical observation.

## 1. Pole-cut normalization

For a in [a_c,2), put theta=pi/a, w=sin theta, d=-cos theta, and F(a,x)=E_{a,2}(-x). By the residue and negative-real-cut Laplace inversion (see linked proof, or verify from L[t E_{a,2}(-t^a)](z)=z^(a-2)/(z^a+1) on the principal branch),

  (a/2) t exp(dt) F(a,t^a) = cos(wt-theta) + G(a,t),

  G(a,t) = K(a) exp(dt) I(a,t),
  K(a) = -a sin(pi a)/(2pi)>0,
  I(a,t) = integral_0^infty exp(-tu) u^(a-2) / [1+2 cos(pi a)u^a+u^(2a)] du.

The kernel is positive. Write phase s=wt-theta, t=(s+theta)/w; define g_a(s)=G(a,(s+theta)/w) and q_a(s)=cos(s)+g_a(s). At positive t, differentiation under the integral is justified by exponential domination at infinity and integrability of u^(a-2) at 0, uniformly on compact a,t neighborhoods. G_tt is the integral with extra factor (d-u)^2, hence strictly positive. Thus g_a is strictly convex, and q_a is strictly convex on each negative cosine lobe

  J_j=[(2j+1/2)pi,(2j+3/2)pi], j=0,1,...

with positive endpoint values. Outside these lobes for s>=-pi/2, cos s>=0 and q>0. The only initial negative cosine part has 0<=t<(theta-pi/2)/w<1, since a>=a_c>1.599; there F(a,t^a)>0 by alternating series with decreasing terms (Gamma increasing for arguments >=2). All positive real arguments of E_{a,2} are positive by its defining series, and E(0)=1. Thus every real zero corresponds to an interior point of one J_j. There are exactly zero, one double, or two simple zeros in each lobe according as its minimum is positive, zero, or negative, by strict convexity and the endpoint signs.

## 2. Strict decrease at each fixed phase as a increases

This is the crucial parameter-monotonicity lemma, not obtained by differentiating a fixed x zero. Let c=cos(pi a)>=0 for a>=a_c>1.599>3/2. The cut kernel can be rewritten as

  u^(a-2)/(1+2c u^a+u^(2a)) = u^(-2)/(u^a+u^(-a)+2c).

At fixed u>0, the denominator has strictly positive a derivative

  log(u)(u^a-u^(-a)) - 2pi sin(pi a)>0.

The first term is nonnegative for all u and the second strictly positive. Hence I_a(a,t)<0 at fixed t. Also K'(a)<0: writing v=pi(a-3/2) in (0,pi/2), logarithmic derivative K'/K=1/a-pi tan v < 1/a-pi^2(a-3/2)<0 for a>=1.599 (use tan v>v and pi>3).

The exponential/t-dependence has the correct sign even though t decreases with a. Let h(u)=(1+2c u^a+u^(2a))^(-1), nonincreasing. Integration by parts with vanishing boundary terms gives

  t integral exp(-tu) u^(a-1)h(u) du
   = (a-1) integral exp(-tu)u^(a-2)h(u) du
     + integral exp(-tu)u^(a-1)h'(u) du
   <= (a-1) I(a,t).

Thus mu= -I_t/I <= (a-1)/t. At fixed phase s>=pi/2, t>=pi, theta'=-pi/a^2<0, d'=w theta', and t'=theta'(1+dt)/w. The combined logarithmic derivative from exp(dt) and I's t argument is

  d't + (d-mu)t'
  = theta'/w [ w^2 t + (d-mu)(1+dt) ]
  <= theta'/w [t + d(2-a) - (a-1)/t] < 0.

For the inequality use mu<=(a-1)/t and theta'<0, and w^2+d^2=1. The bracket is positive because t>=pi and a<2. Including the two strictly negative fixed-t terms K'/K and I_a/I gives partial_a g_a(s)<0 for every fixed s>=pi/2. In particular every lobe minimum is strictly decreasing with a.

## 3. Global births and ordering

Let m_j(a)=min_{s in J_j} q_a(s). Compact minimization gives continuity, and strict pointwise monotonicity from section 2 implies strict monotonicity of m_j: compare at the minimizer for the smaller parameter. As a->2, uniformly on each fixed J_j, K(a)->0 and I(a,t), exp(dt) stay bounded (t bounded away from 0, a near 2). Thus m_j(a)->-1.

At a_c the first lobe has minimum zero and all later lobes positive. To reconstruct this fact: a_c<1.6 by the exact bracket, so d>=sin(pi/8)>3/8; for t>=pi, mu<=(a-1)/t<1/5. Hence G_t=(d-mu)G>0 on and after the first negative lobe. E possesses a real zero at a_c by the threshold theorem, but is nonnegative there (a negative value would persist slightly below a_c, forcing a real zero by F(a,0)=1). By the lobe localization and strict increase of G across periods, a zero must be in the first lobe. Strict convexity gives its unique double zero, and every later lobe is strictly positive. Hence m_0(a_c)=0, m_j(a_c)>0 for j>=1. The intermediate value theorem and section 2 give a unique threshold a_j in (a_c,2) with m_j(a_j)=0 for every j>=1.

To prove their strict ordering, fix a and define for real c>=pi

  M(c)=min_{u in [-pi/2,pi/2]} [g_a(c+u)-cos u].

The integrand is strictly convex jointly in (c,u): (c,u)->(c+u,u) is invertible, g_a is strictly convex in its argument, and -cos u is strictly convex on this closed interval. For two distinct c values, interpolate their actual minimizers u, which remain feasible, to obtain strict convexity of M. At the lobe centers c_j=(2j+1)pi, M(c_j)=m_j(a). At a=a_j for j>=1, m_0<0, m_j=0, and strict convexity yields m_k<0 for all 0<k<j. Therefore a_k<a_j for all k<j, including k=0. This argument also handles the near-2 regime where G need not be increasing throughout the first lobe.

For each fixed a<2, G(a,t)->infinity as t->infinity: integrate u from 0 to 1/t, where exp(-tu)>=e^-1 and the denominator is bounded above, giving a positive constant times exp(dt)t^(1-a) (d>0). Thus only finitely many lobes can have nonpositive minima. If the increasing thresholds had limit less than 2, any a strictly between that limit and 2 would have negative minima in infinitely many lobes, contradiction. The limit is 2. These facts give exactly the asserted numbers of zeros, including all endpoint cases.

At a_j, the unique lobe minimizer s_j is interior, q=0, q_s=0, q_ss>0, and q_a<0 by section 2. The implicit-function theorem locally solves a=A(s), with A'(s_j)=0 and A''(s_j)=-q_ss/q_a>0. Taylor expansion with smooth derivatives gives s-s_j=±sqrt(-2q_a/q_ss) sqrt(a-a_j)+O(a-a_j). The smooth invertible transformation x=((s+theta)/w)^a has positive s derivative; the two x zeros have the same square-root form with a positive rescaled coefficient. Thus every birth is a nondegenerate double zero, and no other multiple real zeros exist. At a=2, the series reduces to sin(sqrt(x))/sqrt(x), yielding simple negative zeros of E.

## 4. Sharp asymptotics of the thresholds

At a=a_j, let delta_j=2-a_j, theta_j, w_j, d_j as above, and write s_j=(2j+1)pi+u_j with |u_j|<pi/2. Let t_j=(s_j+theta_j)/w_j. We already know delta_j->0 and t_j/(2pi j)->1. The tangency equations give G(a_j,t_j)=cos u_j in (0,1] and sin u_j= -g'_a(s_j). Since g'_a(s)=(d-mu)G/w, with 0<=mu<=(a-1)/t, it follows that |sin u_j|<= (d_j+(a_j-1)/t_j)/w_j ->0. Hence u_j->0, G(a_j,t_j)->1.

For t large and a near 2 the Laplace integral has uniform asymptotic

  I(a,t)=Gamma(a-1) t^(1-a) [1+O(t^(-a))].

Indeed the denominator D>=1 (c>=0) and |D^(-1)-1|<=2u^a+u^(2a). Integrating the two error terms exactly gives 2Gamma(2a-1)t^(1-2a)+Gamma(3a-1)t^(1-3a), with uniformly bounded Gamma ratios near a=2. K(a)=delta(1+O(delta)), Gamma(a-1)=1+O(delta). Substituting at the tangencies and taking logarithms yields

  d_j t_j = log(1/delta_j)+(a_j-1) log t_j + o(1)
           = (2-delta_j) log t_j - log z_j + o(1),

where z_j=delta_j t_j. Since d_j/delta_j->b=pi/4, this equation first implies z_j->infinity: otherwise a bounded subsequence would have bounded left side and diverging positive right side. Hence z_j>=1 eventually, so the same equation implies z_j=O(log t_j). In particular delta_j log t_j->0, delta_j^2 t_j->0. The expansion d_j=b delta_j+O(delta_j^2) now gives

  b z_j + log z_j = 2 log t_j + o(1).

It follows that z_j~(2/b)log t_j, and substitution of log z_j gives

  b z_j = 2 log t_j - log log t_j + log(b/2) + o(1).

Because theta_j=pi/2+O(delta_j), w_j=1+O(delta_j^2), and |u_j|<=pi/2, we have t_j=2pi j+O(1+j delta_j^2), so delta_j(t_j-2pi j)=o(1). Substituting t_j~2pi j yields

  (pi^2/2) j delta_j = 2 log j - log log j + log(pi^3/2) + o(1),

including the constant term. No conjectural series truncation is used.

## 5. Counting inversion

For fixed a near 2 below 2 choose j with a_j<=a<a_{j+1}, so delta_{j+1}<delta<=delta_j. The preceding threshold asymptotic at consecutive indices sandwiches A j delta, A=pi^2/2, between quantities differing by o(1) (multiplying the j+1 formula by j/(j+1) changes O(log j) by O(log j/j)). Thus

  A j delta = 2 log j - log log j + C + o(1), C=log(pi^3/2).

Writing L=log(1/delta), first j~(2/A)L/delta, hence log j=L+log L+log(2/A)+o(1), log log j=log L+o(1). Therefore

  A j delta = 2L+log L+2log(2/A)+C+o(1)
            = 2L+log L+log(8/pi)+o(1).

Counting multiplicity, R(a)=2(j+1) also at a=a_j. This gives the stated sharp counting law; counting distinct zeros changes R by at most 1, which is absorbed by the o(1) term after multiplication by delta.

## Status and source context

This provides an analytic all-lobe parameter-monotonicity and strict-ordering theorem plus explicit logarithmic threshold and counting asymptotics. It is an independent companion, not part of C8/C10's original counts. Scoped search found earlier numerical observations of conjugate zero-pair collapse (Hilfer et al., Computation of the generalized Mittag-Leffler function, 2006, especially the E_{a,1} illustration), broad zero-distribution results in Popov–Sedletskii and references, and a 2026 paper on simplicity of zeros explicitly treating the first E_{a,2} double zero as numerically unresolved. The exact Popov–Sedletskii monograph and all comparable asymptotic theorems have not been independently checked in full, so external novelty remains HOLD. Regardless of priority, the proof above is self-contained conditional on the cited pole-cut representation and certified threshold bracket. The negative-lobe method uses no unbounded numerical exploration.

## 6. Phase monotonicity and endpoint slopes (additional analytic corollary)

For every j, the two phase roots s_{j,-}(a)<s_{j,+}(a) in the interior of J_j, for a_j<a<2, are simple and satisfy s'=-partial_a q/partial_s q. Section 2 gives partial_a q<0, whereas strict convexity gives negative and positive partial_s q at the left and right root, respectively. Hence s_{j,-} strictly decreases and s_{j,+} strictly increases in a. Uniform convergence g_a(s)->0 on J_j forces the phase roots to approach its left and right endpoints as a->2. Because t=(s+theta)/w has strictly negative a derivative at fixed phase and strictly positive s derivative, the left t-root is strictly decreasing all the way to (2j+1)pi. In particular this proves strict monotonicity of the first real zero in the t variable, not of its magnitude x=t^a.

For fixed j there are also exact endpoint slopes. With delta=2-a, theta=pi/2+(pi/4)delta+O(delta²), w=1+O(delta²), and K(a)=delta+O(delta²), smooth integral domination gives g_a(s)=delta I(2,s+pi/2)+O(delta²) locally at both endpoints. Since the cosine has derivative -1 at the left endpoint and +1 at the right, the root expansions are s_{j,-}=(2j+1/2)pi+delta I(2,(2j+1)pi)+O(delta²), s_{j,+}=(2j+3/2)pi-delta I(2,(2j+2)pi)+O(delta²). Therefore, in the t coordinate,

  t_{j,-}(a)=(2j+1)pi+delta [pi/4+I(2,(2j+1)pi)]+O(delta²),
  t_{j,+}(a)=(2j+2)pi+delta [pi/4-I(2,(2j+2)pi)]+O(delta²),
  I(2,T)=integral_0^infty exp(-Tu)/(1+u²)^2 du.

Both coefficients are positive: for the right branch use 0<I(2,T)<1/T<=1/(2pi)<pi/4. This gives an explicit analytic slope for the first t-root in the related 2024 Chaudhary–Diethelm–Hashemishahraki Conjecture 2 endpoint problem, without a numerical approximation. The left t-root decreases throughout, while the right t-root increases just after birth by its positive square-root split and decreases near 2 by this slope, so the latter attains an interior maximum. No claim of uniqueness of that maximum; no additional original count or cleared novelty claim.
