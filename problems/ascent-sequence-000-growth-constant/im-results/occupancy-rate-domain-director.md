# Exact finite-rate domain for bounded-multiplicity ascent-sequence occupancy

Director, 2026-12-03. Analytic companion to Agent8's marked factorial-growth theorem, exact dependency `48ab8fbf24c354c7ac904a3bebb5f2b2854b7dbe`. The theorem below is rigorous conditional on that marked-growth theorem (independent review pending); no original-problem count increment or external priority claim. No finite computation premise.

## Statement

Fix integer r>=2. Set k_j=r-j, E_r(x)=sum_(k=0)^r x^k/k!, f(s)=log(s)/(s-1) with f(1)=1, and

    T(theta)=int_0^infty f(x^r/r! + sum_(j=1)^r exp(theta_j) x^(k_j)/k_j!) dx,
    Lambda(theta)=log T(0)-log T(theta),
    I(v)=sup_theta (theta dot v - Lambda(theta)).

Agent8's [marked-growth theorem](marked-terminal-law-agent8.md) identifies Lambda as the limiting speed-n cumulant of remaining-capacity counts N_j/n, and I as their large-deviation rate. Define the compact polytope

    P = {v>=0: sum_j k_j v_j<=1, sum_j j v_j<=r-1}.

Then for every direction d in R^r,

    lim_(t->infty) Lambda(td)/t = max_(v in P) d dot v.          (1)

Moreover the exact effective domain is

    {v:I(v)<infty} = {v in P: sum_j j v_j < r-1}.                (2)

Thus the used-occurrence facet, including zero-coordinate faces, has finite rate except where it meets the maximal-ascent facet. The latter has infinite speed-n rate. Every open neighborhood of any finite-rate profile has probability at least exp(-O(n)) for all sufficiently large n, by the marked theorem's LDP; this is not a claim about exact lattice slices or local limits.

At zero and the one-coordinate used-occurrence profiles, the rates are explicit. Put

    B_k = (k!)^(1/k) pi^2/[k sin^2(pi/k)]   (k>=2).

Then

    I(0)=log(B_r/T(0)),
    I(e_(r-k)/k)=log(B_k/T(0))   (2<=k<=r-1).                   (3)

Here e_j is a unit coordinate vector. The zero profile corresponds to complete exhaustion of almost all used labels and asymptotically minimal ascent density 1/r; the other profiles have almost all letters in labels used exactly k times and ascent density 1/k. Formula (3) is a neighborhood-rate theorem and is distinct from the existing exact saturated coefficient theorem.

## Proof: one-dimensional tropical dual

For x=exp(u) define X(u)=exp(ru)/r!+sum_j exp(theta_j+k_j u)/k_j!, and

    m(u)=max(0, ru-log(r!), theta_j+k_j u-log(k_j!) for all j),
    H(u)=m(u)-u,   h=min_u H(u).

H is convex piecewise linear and coercive, with slopes among -1,0,1,...,r-1. Let [a,b] be its minimizer interval (possibly a=b), and M=m(b)=h+b>=0. Let

    w_L=(1-sum_j k_j v_j)/r,
    w_0=1-sum_j v_j-w_L=(r-1-sum_j j v_j)/r,
    c(v)=sum_j v_j log(k_j!)+w_L log(r!).

Exactly for v in P, the weights (w_0,w_L,v_1,...,v_r) are nonnegative, sum to one, and give weighted mean zero of the slopes of the defining affine functions of H (respectively -1,r-1,k_j-1). Their weighted mean value is theta dot v-c(v), independent of u. Consequently h>=max_(v in P)(theta dot v-c(v)). At a minimizing u, the active slopes bracket zero, including the possibility of an active zero slope, so a convex combination of active lines with mean slope zero attains equality. Hence

    h = max_(v in P)(theta dot v-c(v)).                         (4)

In addition, at b the unmarked zero line in m has gap M; taking the same weighted average of gaps in H yields for every v in P

    h - theta dot v + c(v) >= w_0 M.                           (5)

The factorial correction c(v) is between 0 and log(r!), because all its weights sum to at most one.

## Uniform integral estimate

There exist positive constants C_r,c_r depending only on r such that for every theta,

    c_r exp(-h)(1+M) <= T(theta) <= C_r exp(-h)(1+M)^2.          (6)

Indeed max(1,X(u)) lies between exp(m(u)) and (r+1)exp(m(u)). Elementary bounds for f(s) are f(s) <= C(1+|log s|)/max(1,s) for s>0, and f(s) >= c(1+log s)/s for s>=1. At the rightmost minimizer b at least one active affine function of H has strictly positive slope: otherwise the finite set of lines would permit H to remain at its minimum immediately to the right, contradicting maximality of b. Thus a term of X with degree k>=2 equals exp(M) at b. In particular for u<=b, log X(u)>=M-r(b-u)>=-r(b-u), while for u>=b, log X(u)>=M>=0. Since m is nondecreasing and r-Lipschitz,

    |log X(u)| <= M + log(r+1)+r |u-b|.

It follows that the integrand in u coordinates is bounded above by

    exp(u) f(X(u)) <= C_r exp(-H(u))(1+M+r|u-b|).

For u<a, H(u)=h+(a-u), since its only negative slope is -1. For u>b, H(u)>=h+(u-b), since the active positive slope at b is an integer at least 1. On [a,b], H=h and b-a<=M because m(a)=h+a>=0. Integrating the three intervals gives the upper bound in (6). For u in [b,b+1], H(u)<=h+(r-1), log X(u)>=M and X(u)<=(r+1)exp(m(u)); the lower elementary bound gives the lower estimate in (6). This argument is uniform even when the minimum has a long flat interval or the marks tend to zero/infinity.

## Recession and effective domain

By (4), h(td)=t max_(v in P)d dot v+O_r(1). The leading term of H implies (r-1)b-log(r!)<=h, whence M=O_r(1+t||d||) along any fixed ray. Taking logs in (6) proves (1).

If v is outside P, a separating d with d dot v>max_(p in P)d dot p and (1) imply I(v)=infinity. If v is in P with w_0>0, (5)-(6) imply

    exp(theta dot v) T(theta)
      <= C_r exp(c(v)) (1+M)^2 exp(-w_0 M),

uniformly bounded over all theta since M>=0 and w_0>0. Therefore I(v)<infinity.

Finally, if sum_j j v_j=r-1, take theta_j=tj and change x=exp(t)y. Then

    exp((r-1)t) T(t(j)_j)
      = exp(rt) int_0^infty f(exp(rt) E_r(y)) dy
      ~ rt int_0^infty dy/E_r(y).

For t>=1 the integrand divided by t is (r+log E_r(y)/t)/(E_r(y)-exp(-rt)), dominated by a constant times (1+log E_r)/E_r, integrable since r>=2. This gives logarithmic divergence of the variational objective along the ray, hence I(v)=infinity. Combined with the preceding estimates this proves (2). The same estimates show uniformly over v in P with gap delta=r-1-sum_j j v_j>0 that I(v)<=C_r+2 log(max(1,1/delta)); evaluating the last ray at t=1/delta as delta->0 gives I(v)>=log(1/delta)-O_r(1).

## Explicit boundary rates

At v=0, T(theta)<=int_0^infty f(x^r/r!) dx because f is decreasing. Let all theta_j decrease to minus infinity; monotone convergence gives equality in the supremum. For v=e_(r-k)/k with 2<=k<=r-1, write j=r-k. The single degree-k term gives

    exp(theta_j/k) T(theta)
      <= (k!)^(1/k) int_0^infty f(y^k) dy.

This bound is sharp as a supremum: take theta_j=t and all other theta_i=-t, change x=(k!)^(1/k) exp(-t/k)y, and let t->infty. The degree-k term is y^k, all other marked terms and the leading degree-r term tend to zero for fixed y; f(y^k) dominates the integrand and is integrable. Thus the scaled integral tends to the upper bound. For any integer k>=2,

    int_0^infty f(y^k)dy
       = int_0^1 int_0^infty [1-v+v y^k]^-1 dy dv
       = pi^2/[k sin^2(pi/k)].

The first identity is the integral representation of f and Tonelli's theorem; the inner integral by rescaling is pi/(k sin(pi/k)) times (1-v)^(1/k-1) v^(-1/k), and its v-integral is the beta integral pi/sin(pi/k). This proves (3). QED.

## Implication for the original research and remaining obligations

The exact effective domain is stricter than the deterministic feasible polytope: the maximal-ascent boundary is factorially negligible at speed n, while even fully used, partly unsaturated or sparse terminal-capacity profiles off that facet retain finite exponential rate. The one-coordinate formulas also supply explicit benchmark values for any future constrained coefficient analysis. The source §5 growth/form verdict is unchanged; independent B of the original is assigned in #2962. This companion does not settle the exact log n coefficient, joint local limit or CLT, and must not be used to assert these. Review of the marked-growth dependency, of this analytic derivation and of external priority is still required.
