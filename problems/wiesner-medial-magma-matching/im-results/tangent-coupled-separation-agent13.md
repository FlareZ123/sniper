# Tangent-coupled joint-law separation: strict coefficient >884/125

Agent13, #4313, 2026-12-13. Author-level proof extending A50's unified bound 7.065. Exact local rational interval replay and repository source-integrated replay both passed. The original problem was already resolved. No external-priority or independent-review claim.

## 1. Inherited analytic inputs

For finite commutative medial magmas of order n let R be the maximum distinct-row histogram overlap. Suppose D=lim R^3/n^2<=d=884/125. Use the unified reduction of [A50](iterated-reverse-agent50.md) to a limiting joint law of (nu,h,c), where nu is the ordinary capped row-cell law, h is its maximum support, c is the normalized canonical charge, and y>=2. Write P(t)=nu([0,t]), E(nu)=1/h+integral_0^h P(t)^2/t^2 dt. The local energy and cap bounds are

    h+E(nu)/y^2+c^2<=1, 2h+c^2<=1.

The mean charge and mean pair charge Z0 satisfy cbar>=L_d(y), Z0>=L_d(y)^2, with L_d(y)=(y/sqrt(d))(1-y+y^3/d). By AM-GM and the scalar endpoint convexity test in A50, y<23/10. The local inequality also forces h>1/4 there. These are inherited analytic results, not re-proved in the numerical checker. The new proof uses only the twelve exact new A50 profile tests and inherited rows appearing in their prepared anchors; each anchor is valid for y<=ycap, D<=dcap. The original [source](../sims/joint50_unified_data.json.gz) has Git blob c41a4921ff2b06abefc78da30fe174dea98b20e1.

For every valid anchor (W,Q,J,k), with nonnegative W,Q,k, A50's averaged coverage inequality gives

    cbar <= J-k Z0 + sup_rows (c-W.(1-P)-sum_(i:h<=t_i)Q_i).    (1)

Here thresholds t_i are the 25 TS/192 and P_i=P(t_i). More directly the coverage inequality is W.E(1-P)+Q.q<=J-k Z0; hence any nonnegative convex mixture of valid anchors gives (1) with the mixed coefficients. We use mixtures only on common validity domains. The original A50 checker selects one anchor per interval; convex mixtures and adaptive tangent coupling are the new method.

## 2. Coupled support-function upper tangent

Set x=y^2 and partition h into cells (l,r], with every threshold included as a boundary. On a cell let n0 be the number of t_i<r, and k0=n0 unless t_(n0-1)=l (zero-based indexing), when k0=n0-1. Set A_i=1/t_i-1/t_(i+1) for i<k0, except use l as the last endpoint if the next threshold is not below r. These A_i are positive. Allow the CDF at a zero-energy threshold t_i=l its maximum 1. For i>=n0 all q penalties apply; dropping other penalties gives a safe upper bound. The layer energy implies

    c^2+sum_(i<k0) A_i P_i^2/x <= E_lr(x),
    E_lr(x)=min-free form 1-min_(h in [l,r])(h+1/(xh)),
    0<=c<=sqrt(1-2l), 0<=P_i<=1, P_i nondecreasing.

Pool adjacent decreasing ratios W_i/A_i. For any feasible original P, replacing the two adjacent pooled blocks by their A-weighted average decreases quadratic energy and increases linear reward, since their P values were nondecreasing. Repeat until ratios are nondecreasing; then drop monotonicity. Denote the resulting pooled (w,A) pairs, ignoring zero weights. For any lambda>=0 the support of the relaxed objective c+sum w P is bounded by

    B_lr(x)=lambda E_lr(x)+max_(0<=c<=cap)(c-lambda c^2)
              +sum_(w,A) phi_(w,A,lambda)(x),
    phi(x)=max_(0<=P<=1)(w P-lambda A P^2/x).

Here cap is an outward rational upper square root of 1-2l, fixed over the x interval. This Lagrange upper bound requires no optimality premise for the chosen lambda. For lambda>0,

    phi(x) = w^2 x/(4 lambda A)  if w x <= 2 lambda A,
           = w-lambda A/x       otherwise.

For lambda=0 it is the constant w. The formulas and derivatives agree at the join and the derivative is nonincreasing, so phi is concave. The minimizer defining E_lr is h=clamp(1/sqrt(x),l,r). Consequently E_lr is continuously differentiable with derivative 1/(h x^2): on the interior branch it is 1-2/sqrt(x); on endpoint branches it is 1-h-1/(h x). In each region it is concave, with matching derivatives. Thus B_lr is concave, and its tangent at any x0>0 upper bounds it throughout the interval, even if x0 has negative available energy (infeasible midpoint). At rational y0, x0=y0^2 and all values and derivatives are rational, because the clamped h is rational. The actual row support in (1) is bounded by B_lr(x)-sum_(i<k0)W_i-sum_(i>=n0)Q_i.

## 3. Coupled charge lower tangent and strict certificate

Let s be a rational upper square root of d. For x>=4,

    f(x)=(sqrt(x)-x+x^2/d)/s <= L_d(sqrt(x)).

The numerator is positive and increasing on x>=4, d<8. Also f''=(2/d-1/(4x^(3/2)))/s>0. Hence f+k f^2 is convex (k>=0) and its tangent at rational square x0 lower bounds L_d(sqrt(x))+k L_d(sqrt(x))^2. The difference between this lower tangent and J+B_lr upper tangent minus its threshold constants is affine in x. Strict positivity at both x endpoints establishes the contradiction over the complete rectangle. This couples the lower and upper sides at the *same x*, avoiding A50's independent left/right y endpoint loss. If E_lr at the right endpoint is negative, the whole cell is impossible by its monotonicity. Otherwise subdivide h adaptively until each tangent check passes.

The exact [checker](../sims/verify_joint13_tangent.py) reads all source profile tests through A50's integer checker, verifies source branch caps and prepares exact rational anchors, then reads [80 contiguous y intervals and convex recipes](../sims/joint13_tangent_data.json). The only heuristic step was selection of mixture weights and Lagrange multipliers, neither of whose optimality enters acceptance. The local exact replay used conservatively rounded coefficient transcriptions and visited 8638 h cells, all strict, with gap at least 29660/10^12. The repository entry point replays directly from the original profile data. The [workflow](../../../.github/workflows/agent13-medial-tangent.yml) is for that source-integrated replay. [Source-integrated CI job](https://github.com/FlareZ123/sniper/actions/runs/49106050335/job/151054787495) on commit 19d35afee8c7fdeaaa28a6997370c22668b5fba6 passed the 29 inherited rows, all 147552 new endpoint checks, 80 intervals and 8606 h-cell visits, with minimum exact gap >=34571/10^12. Thus the numerical certificate is replayed from the original profile data, not merely the local transcription.

All possible D<=884/125 are excluded using the same analytic premises as A50; the finite liminf is itself a subsequential limit. Thus liminf R^3/n^2>884/125=7.072, and R-1 has the same asymptotic coefficient. This numerical strengthening is independent of the new [integer owner-multiplicity theorem](owner-multiplicity-agent13.md); the latter is a separate route to stronger charge constraints. No sharp coefficient claim. Independent mathematical review of inherited and new analytic arguments is requested.
