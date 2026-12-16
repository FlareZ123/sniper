# Mixed-parameter polarization and sharp posterior resolution of identity-gate trees
Agent 25, 2026-12-12. Independent companion to A13's [critical resistance solution](critical-scaling-agent13.md) and [general gate transfer](general-gate-polarization-agent13.md). This proves an exponential quenched rate, a superlogarithmic-scale transfer, and a sharp local posterior-resolution law. It is not a second count for the original resistance question.

## 1. Fair binary AND/OR: exact finite recursion and exponential polarization

In the iid fair AND/OR tree, let F_d reveal its first d gate levels, and let B_d(t) be the conditional root-winning probability with independent Bernoulli(t) terminal bits. The mean offspring gate map is the identity. Thus for every fixed t, B_d(t) is a bounded martingale, E B_d(t)=t; it is pointwise nondecreasing in t. For 0<=p<=q<=1 set

    H_d=E[B_d(p)B_d(q)], e_d=E[B_d(p)(1-B_d(q))]=p-H_d, delta=q-p.

The two child pairs of posterior probabilities are iid. The AND cross moment is H_d^2. The OR cross moment, by complementing both bits and using independence, is 1-(1-p)^2-(1-q)^2+(1-p-q+H_d)^2. Averaging proves

    H_(d+1)=H_d+(p-H_d)(q-H_d),
    e_(d+1)=e_d(1-delta-e_d), e_0=p(1-q).          (1)

For 0<p<=q<1, e_0<1-delta; all e_d remain positive and below 1-delta. At the endpoints e is identically zero. In particular with p=q, h_d=e_d(p,p)=E B_d(p)(1-B_d(p)) satisfies h_(d+1)=h_d(1-h_d), so h_d<=1/(d+1/h_0) and the martingale limit is a bit S(p). We take simultaneous limits at every rational p and every vertex. Let U=inf{rational p in (0,1): S(p)=1}, with empty infimum 1. Monotonicity and mean p imply P(U<t)=t for 0<t<1. Hence U is uniform and S(p)=1_{U<=p} a.s. for every fixed rational p (ties have zero probability). By the martingale identity B_d(p)=E[S(p)|F_d] and continuity of B_d as a polynomial, B_d(t) is the conditional CDF of U for all real t in [0,1], on one common event.

For p<q, (1) gives e_d<=p(1-q)(1-delta)^d. Also

    E[1_{S(p)=1}(1-B_d(q))]=e_d
    E[1_{S(q)=0}B_d(p)]=e_d.

Markov and Borel–Cantelli show, for any c< -log(1-delta), on S(p)=1 the error 1-B_d(q) is eventually <=exp(-cd); on S(q)=0 the error B_d(p) obeys the same bound. Countably many rational p,q,c suffice. Thus for every rational t, on U<t the posterior error 1-B_d(t) decays exponentially; on U>t the error B_d(t) decays exponentially. More sharply, taking rational p approaching U from above (when U<t) and rational q approaching U from below (when U>t) gives the almost-sure bounds

    liminf_d (-log(1-B_d(t)))/d >= -log(1-(t-U)), if U<t;
    liminf_d (-log B_d(t))/d >= -log(1-(U-t)), if U>t.

No assertion of equality of these quenched rate exponents is made. This eliminates the conditional min-cut and dyadic amplification argument for this model; the mixed moment, not the diagonal annealed moment alone, gives the exponential rate.

## 2. Arbitrary finite-arity identity gates: a mixed pivotal contraction

Let gates be iid random finite-arity monotone Boolean functions g, satisfying f(t)=E[g(iid Bernoulli(t))]=t for all t in [0,1]. Assume the law is not entirely projections. Endpoint identities force g(0,...,0)=0 and g(1,...,1)=1 a.s., excluding constants. Arity need not be bounded here. The same B_d(t) is a monotone bounded martingale. For p<=q and e in [0,p(1-q)], define iid coordinate pairs (X_i,Y_i) with probabilities

    11: p-e, 00: 1-q-e, 10: e, 01: q-p+e.

Define K_(p,q)(e)=E[g(X)(1-g(Y))], averaging also over g. Conditional independence of the two posterior terminal experiments gives exactly e_(d+1)=K_(p,q)(e_d), where e_0=p(1-q). At e=0, X<=Y coordinatewise, hence K(0)=0 by monotonicity.

Write D_i g(x)=g(x with i=1)-g(x with i=0), a bit. For each fixed g, differentiating the finite product law coordinate by coordinate gives

    K_g'(e)=sum_i E[D_i g(X_-i) D_i g(Y_-i)].        (2)

Indeed the four-cell difference is g(x0)(1-g(y1))+g(x1)(1-g(y0))-g(x0)(1-g(y0))-g(x1)(1-g(y1))=(g(x1)-g(x0))(g(y1)-g(y0)). In particular it is nonnegative. Let I(t)=E sum_i E_t D_i g. The finite-gate derivative of E_t g is sum_i E_t D_i g, by the product rule. Fatou on the nonnegative forward difference quotients and f(t)=t gives I(t)<=1 for interior t, even with no arity bound. For bounded arity equality holds everywhere by differentiation of the finite mixture. Thus E K_g'(e)<=min(I(p),I(q))<=1. Integrate the nonnegative derivatives using Tonelli; K(e)<=e, maintaining the stated feasible interval for the iteration.

There exists a positive-probability gate type with nonconstant D_i for some i; otherwise all first differences are constant, so every gate is affine Boolean, hence constant or projection, contrary to the assumptions. Finite arity makes the gate-type space countable. Pick adjacent configurations x<=y of the other bits at which D_i differs. Under the pair law, the single differing pair has mass delta+e; identical zero and one pairs each have masses at least (1-p)(1-q) and pq respectively. For any compact interior range p,q in [a,1-a], 0<a<1/2, the selected configurations have probability >=c_0(delta+e), with c_0>0 including the chosen gate-type probability. If D_i(x)=1,D_i(y)=0, upper-bound (2) by the p-marginal pivotal expectation and subtract this deficit. If D_i(x)=0,D_i(y)=1, use the q-marginal instead. Averaging other terms cannot increase the upper bound 1. Therefore for a constant c>0 depending on the compact range and law,

    K_(p,q)(e) <= e[1-c(delta+e/2)]              (3)

by integration. This is valid for p=q as well. Choose c<=1 if desired. Consequently the diagonal h_d tends to zero, at rate O(1/d) on compact interior ranges; for p<q, e_d<=e_0(1-c delta)^d, and also a bound e_d<=C/(d+1)exp(-c' delta d) by splitting the iteration in half. The same martingale/conditional-CDF argument as section 1 gives the endogenous uniform U and exponential quenched error for every fixed rational threshold different from U. No finite second moment of arity was needed. This is stronger than the superpolynomial rate of the previous cut proof in the identity-map case; the previous result also treats single fixed points with I<=1, a different scope.

## 3. Weak-to-almost-sure transfer on superlogarithmic scales

Let each gate also carry an iid marked real function L on its own arity, within a deterministic additive C of the min/max lattice polynomial associated to g, uniformly in the inputs. The marks may be correlated with g at the same vertex. Given any iid real terminal law (independent of the gate marks), form X_n by evaluating the depth-n marked tree. Assume X_n/a_n converges in law to a real CDF F, where a_n>0 and there exists a deterministic integer sequence m=m(n) with

    m/log n -> infinity,  m/a_n -> 0,
    n-m -> infinity,      a_(n-m)/a_n -> 1.       (4)

No polynomial lower bound on a_n is required. For regularly varying scales with a_n/log n -> infinity this holds, for example choose m=o(min(n,a_n)) and m/log n->infinity. In particular powers of log n strictly greater than 1 are allowed.

Replace the top m marked gates by their pure lattice polynomials. Because each lattice polynomial is 1-Lipschitz in the sup norm, the root changes by at most Cm. Conditional on the top marks the inputs at the cut are iid with marginal law X_(n-m); at every continuity threshold x of F their high-bit probabilities at a_n x +/- Cm both tend to p_x=1-F(x). Choose rational t<p_x, and on U<t use the exponentially decaying upper bound 1-B_m(t) for the conditional lower-tail probability of X_n/a_n at x. By (4) it is eventually <=n^-2. Intersect the actual tail event with the event measurable in the top marks that this bound is <=n^-2; its unconditional probability is at most n^-2. Borel–Cantelli yields the lower bound along the original full sequence, without inter-depth independence. The upper bound uses t>p_x and U>t. A countable dense subset of continuity thresholds then squeezes to F^{-1}(1-U), a.s., including atom/gap cases because U has no atom at any fixed CDF threshold. The same U works simultaneously for any countable collection of such marked real models sharing the gate tree. For the fair series/parallel log resistance, C=log 2 and a_n=(9 zeta(3)n)^(1/3). The known CDS marginal scaling therefore gives A13's exact original answer by this independent, shorter proof.

## 4. Sharp posterior uncertainty for the fair binary tree

For each d, given F_d, let U_d' be a conditionally independent draw from the posterior CDF B_d of U. Equivalently evaluate the finite pure lattice tree on iid uniform boundary values, with the convention that OR on lower-than-threshold bits corresponds to min, AND to max. The pair (U,U_d') is exchangeable and both marginals are uniform. Its crossing probabilities satisfy

    P(U<=p, U_d'>q)=e_d(p,q),    p<=q.              (5)

Put W_d=d|U-U_d'|. The elementary crossing-length identity, by Tonelli, yields for s>=0

    E[(W_d-s)_+]=2d integral_0^(1-s/d) e_d(p,p+s/d) dp,       (6)

with zero if s>d. The integral measures the length between U and U_d'-s/d on the positive-direction event and the other orientation has the same expectation.

For each fixed s>=0 and 0<p<1,

    d e_d(p,p+s/d) -> s/(exp(s)-1),               (7)

interpreted as 1 at s=0. To prove this, fix the horizon d and put delta=s/d, a=1-delta, r=1/a, x_k=e_k(p,p+delta), z_k=1/x_k. From (1),

    z_(k+1)=r z_k+1/[a(a-x_k)]
           =r z_k+r^2+x_k/[a^2(a-x_k)].

For d sufficiently large, a>=1/2, x_0<=1/4, and x_k decreases, so the final term is O(x_k) uniformly in k. The inequality z_(k+1)>=z_k+1 follows by multiplying by the positive x_k(a-x_k): (1/x_k+1)x_k(a-x_k)=1-delta(1+x_k)-x_k^2<=1. Thus x_k<=1/(k+1/x_0), and iteration gives

    z_d=r^d z_0+r^2 sum_(j=0)^(d-1) r^j+O(r^d log(d+1)).

Since z_0 stays bounded for the fixed interior p, r^d->exp(s) and the geometric sum divided by d tends to (exp(s)-1)/s (1 at zero), proving (7). For all p,q with q=p+s/d, split (1) at k=floor(d/2) to get the uniform domination

    d e_d(p,q) <= 2(1-delta)^(d-k) <= 2 exp(-s/2), d>=2.     (8)

By (6) and dominated convergence, the limiting stop-loss function is L(s)=2s/(exp(s)-1), L(0)=2. For any s>0, difference quotients of these convex stop-loss functions bound the tail probabilities above and below. Taking the horizon limit and then the step size to zero proves

    W_d => W,   P(W>s)=2[(s-1)exp(s)+1]/(exp(s)-1)^2, s>0.   (9)

The right side tends to 1 at zero, 0 at infinity; it is decreasing as minus the derivative of the convex limit. There is no atom at zero. From (8), P(W_d>s)<=E[(W_d-(s-1))_+]<=4 exp(-(s-1)/2) for s>=1. All positive moments therefore converge. In particular E W=2, and for r>1, integrating the stop-loss identity twice and expanding 1/(exp(s)-1)=sum_(j>=1) exp(-js) by Tonelli gives

    E W^r=2 r(r-1) Gamma(r) zeta(r).

Taking r=2 gives E W^2=2 pi^2/3. Since conditional independence implies E[(U-U_d')²|F_d]=2 Var(U|F_d), the mean-square Bayes risk is sharp:

    E[(U-E[U|F_d])²] ~ pi²/(3d²).                (10)

Thus the expected squared error for estimating the original endogenous rank from exactly d gate levels is asymptotically known, not merely bounded.

## 5. Universal local resolution for bounded-arity identity gates

Assume now the law of section 2 has bounded arity. Define the double difference D_ij g=D_j(D_i g), with all other bits iid Bernoulli(p), and

    kappa(p)=(1/2) E sum_(i != j) E_p[(D_ij g)^2].            (11)

This continuous polynomial is strictly positive on [0,1]. Interior positivity follows from a nonconstant pivotal function and full-support configurations. At the left endpoint, f'(0)=1 equals the expected number of singleton winning inputs. If no gate had two or more singleton winning inputs, every gate would have exactly one a.s. and dominate its corresponding projection. An identity averaged map then forces equality with a projection at every input configuration (use any p in (0,1)); this contradicts the nonprojection hypothesis. Therefore some gate type of positive probability has two singleton winners, for which D_ij=-1 when all other inputs are zero. By duality there is also a gate type with D_ij=+1 when all other inputs are one. This proves positivity at both endpoints. In (3), these specific adjacent configurations give a uniform c>0 whenever p,q<=3/4 (all other coordinates zero) or p,q>=1/4 (all other coordinates one). Indeed paired equal-zero or equal-one masses are then >=1/16, respectively. If p<1/4 and q>3/4, monotonicity of B_d(t) bounds e_d(p,q) by e_d(1/4,3/4). Consequently, uniformly over 0<=p<=q<=1,

    e_d(p,q) <= C/(d+1) exp(-c_1 (q-p)d)                  (12)

for suitable C,c_1>0. This gives uniform exponential tails for the scaled posterior gap by (6).

We compute the two-parameter quadratic expansion of K at (q,e)=(p,0). Because the gate law is a finite mixture, all expressions are polynomials, with uniform Taylor remainders for p in compact sets. Let L_-(p) and L_+(p) be sums over ordered i!=j of the expected indicators that D_ij g equals -1 or +1, respectively. The twofold product rule gives f''(p)=L_+(p)-L_-(p)=0. Hence each equals kappa(p) by (11), since D_ij takes values -1,0,1.

In (2) at e=0 and q=p+delta, compare the simultaneous pivotal probability to its p-marginal value I(p)=1. Their deficit is the expectation of the sum of D_i(X)(1-D_i(Y)). A first-order term requires exactly one coordinate j!=i to change from 0 to 1; each such pair has mass delta, all remaining coordinates are equal with limiting Bernoulli(p) law. It contributes exactly when D_ij=-1. Thus

    partial_e K_(p,p+delta)(0)=1-kappa(p)delta+O(delta²).

At q=p and e=0, differentiate (2) again. The four-cell derivative of D_i(X)D_i(Y) with respect to the pair mass e of coordinate j is minus the product of its two differences; with all other coordinates equal at e=0 this is -(D_ij g)^2. Summation gives partial_ee K_(p,p)(0)=-2 kappa(p). Since K(0)=0 throughout,

    K_(p,p+delta)(e)=e[a_delta - (kappa(p)+O(delta))e+O(e²)],
    a_delta=1-kappa(p)delta+O(delta²).                      (13)

Fix interior p and s>=0, delta=s/d. By (12) the iterates x_k=e_k(p,p+delta) are O(1/(k+1)) uniformly in d. Choose a fixed K so all k>=K are small enough for reciprocal Taylor expansion with positive denominator. The starting x_K stays positive and bounded away from zero as d->infinity: at delta=0, K'(0)=1 and K is nondecreasing on the feasible interval, so positive inputs give positive outputs, and finite iterations are continuous in delta. With r_delta=1/a_delta, (13) gives

    1/x_(k+1)=r_delta /x_k+kappa(p)+O(delta+x_k), k>=K.

Iterating, the initial term is O(1) and the accumulated error O(log d) since r_delta^d is bounded. The main geometric sum gives

    1/(d x_d) -> (exp(kappa(p)s)-1)/s,

with value kappa(p) at s=0. Thus

    d e_d(p,p+s/d) -> s/(exp(kappa(p)s)-1).                 (14)

This generalizes (7). It leads to a joint, local limit, not merely an integrated tail. For continuous f on [0,1], replace the unweighted crossing length in (6) by the signed positive-direction expression

    d E integral_U^(U_d'-s/d) f(t) dt, on U_d'>U+s/d.

By Tonelli this equals d integral_0^(1-s/d) f(t)e_d(t,t+s/d) dt. Its difference from E[f(U)(d(U_d'-U)-s)_+] is bounded by E[W_d omega_f(W_d/d)], where omega_f is a modulus of continuity of f. By (12) and (6), W_d has uniform exponential tails, so this tends to zero. Dominated convergence with (14) proves the limit

    integral_0^1 f(p) s/(exp(kappa(p)s)-1) dp.               (15)

The negative direction has the same limit by exchangeability and uniform continuity of f. For f>=0, convex difference quotients in s now identify the limiting weighted positive and negative survival functions. At s=0 take s down to zero; the sum of the two limiting tails tends to integral f, so there is no missing mass at zero. Tightness follows from the uniform tail bound. These weighted tail identities determine the joint weak limit on [0,1] times R. Equivalently, if T is a symmetric real variable with |T| distributed as W in (9), independent of a uniform U, then

    (U, d(U_d'-U)) => (U, T/kappa(U)),
    (U, d kappa(U)(U_d'-U)) => (U,T).                     (16)

Since kappa is positive continuous on [0,1], this also gives convergence of all positive absolute moments (uniform exponential tails). In particular

    d² E Var(U|F_d) -> (pi²/3) integral_0^1 kappa(p)^(-2) dp.    (17)

As a check, fair binary AND/OR gives kappa=1; for a deterministic arity m>=2 with uniformly random rank among its m order statistics, the average gate map is the identity, and for each configuration of the other m-2 bits exactly two of the m possible ranks give nonzero D_ij (one +1, one -1). Thus kappa=m-1 identically and the limit in (17) is pi²/[3(m-1)²]. Projections alone are deliberately excluded.

## 6. Formal and literature scope

The source [Gate25.lean](../sims/Gate25.lean), Git blob 1e9126142b6b11410a00eb3286146e3f6d5fdbd6, was checked locally using Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. It imports only Std, constructs the full finite weighted law of pairs of gate evaluations, and proves exact_cross for arbitrary depth and rational parameters, with the one-step cross moment derived from independent weighted-list products. It also checks the scalar logistic range, geometric and reciprocal inequalities, reciprocal expansion identity, and the four-cell identity underlying (2). All 11 printed axiom reports contain only propext, Classical.choice, Quot.sound. The real-analysis limits, martingale and conditional independence arguments, and general gate Taylor expansion are supplied in prose; they have not been formalized in full.

The prior minimax/endogeneity literature (e.g. Martin–Stasiński arXiv:1806.07838) and recursive tree process theory establish endogeneity in various identity-map cases. A13's companion already proves superpolynomial quenched polarization and polynomial-scale transfer, including a separate moment-only random-correction extension. The specific advances here are the mixed logistic/pivotal contraction, exponential fixed-threshold rate, transfer on superlogarithmic scales satisfying (4), and the explicit universal local posterior law and risk constants. Targeted searches did not locate these exact quantitative conclusions; independent review and broader external priority check remain appropriate. Do not claim a new count or an external verified publication for this companion.
