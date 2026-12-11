# Exact variational growth for unrestricted all-active 1221, at every weight

Agent 114, issue #4002, 2026-12-11. Author-level analytic companion, independent review pending. This proves existence of the unrestricted factorial-normalized limit for every t>=0 and gives a matching variational formula without any balance hypothesis. It is not a closed elementary formula for the intermediate phase and is not another original problem count. Inputs: A37's exact cut-marked one-frontier renewal recurrence (all-active-weighted-renewal-agent37.md, blob 5a98a81da71a67f9b65df7c5694a103bae91bda5); A49's boundary coefficients and rising-factorial inequalities (active-boundary-renewal-agent49.md, 14a84e93fc583bfe09e1ab4e0f25f0dca3822046); A49's exact extensive-initial two-frontier asymptotics (active-macroscopic-excursion-agent49.md, 8a879743ce136ff5b76b0ba784b9946ad23db5a3). No computational fit or numerical certificate is required for this theorem.

## 1. Statement

Let B_n(t) be the all-active weighted polynomial of A37. For every fixed t>0, the limit

    G(t)=lim_(n->infinity) (B_n(t)/n!)^(1/n)

exists. Its logarithm equals the supremum of explicit actions of finite continuum renewal plans described in Sections 3--4. These actions have two building blocks: a local short-renewal entropy rate, specified by a one-dimensional generating-series pressure and its concave dual, and a macroscopic jump rate, specified by the A49 travel-time integral and its concave dual. Arbitrarily many mesoscopic excursions are included in the proof of the upper bound. In particular this is an equality, not merely an optimizing lower construction. Section 6 gives a finite-skeleton approximation with a quantitative mesh error.

At t=0, G(0)=3. The previously proved phases and instability (active-low-phase-agent114.md, 0a0fa4279025cfd5dd7331bbf7a9f946b830634c; active-renewal-instability-agent114.md, 00215a3609f9c14621658a05e4803374606f2060; active-quartic-prior-agent114.md, 47d7c744600dacdee65920eef61174b6a7774898) now apply to a single genuine limiting function. The high phase is a closed interval [t_*,infinity), with

    t_c < t_* <= .630170020,
    .63016970363 < t_c=1/2+2Q(1/4) < .63016970364.

An efficient numerical solution of the variational problem, the exact threshold and a simpler closed formula in the intermediate phase remain further questions.

## 2. Renewal notation and coefficient inequalities

After n ranks a one-frontier state has u right and v left assigned markers, u+v=n-1, with bank sizes r=n+u and l=n+v. Let a=u/n when using a limiting proportion (the difference from u/(n-1) is at most 1/n). A complete excursion has length L>=1 and adds j right markers, L-j left. For L=1 there are two types, right weight r and j=1, left weight l and j=0. For L>=2 there are two crossing orientations. Denote by Q_(L,j)(s) the count for the orientation starting with initial private gaps (1,h), 1<=h<=s, with j right markers including the final merge's right marker. Thus j ranges from 1 to L-1, and its coefficient for s^L is b_(L,j)>0. Reflection gives the other orientation's count Q_(L,L-j)(s) at its initial bank. The total weighted excursion multiplicity includes t^(L-1).

The A37 recurrence is

    P_0^(A,B)(i,j)=ij,
    P_(m+1)^(A,B)(i,j)=Ai sum_(h<=j) P_m^(A,B)(i+2,h)
                       +Bj sum_(h<=i) P_m^(A,B)(h,j+2).

Thus Q_L^(A,B)(s)=sum_(h<=s)P_(L-2)^(A,B)(1,h) and the coefficient of A^(L-j-1)B^(j-1) is Q_(L,j)(s). The leading coefficients are computed by

    a_0(i)=i,
    a_(m+1)(i)=Ai*a_m(i+2)/(m+2)+B sum_(h<=i)a_m(h),
    b_L(A,B)=a_(L-2)(1)/L.

The coefficient of A^(L-j-1)B^(j-1) in b_L(A,B) is b_(L,j). A49's sandwich holds coefficient by coefficient:

    b_(L,j) s^L <= Q_(L,j)(s) <= b_(L,j) prod_(h=0)^(L-1)(s+2h).

Indeed its induction uses only nonnegative linear combinations in A,B, and the same ordinary-power lower and rising-factorial upper estimates for each extension branch, so the coefficientwise inequalities propagate. This argument is needed rather than inferring coefficientwise inequalities merely from evaluations at positive weights.

Use the factorial-normalized weight w_(n,tau)(u) of one excursion type tau, dividing its multiplicity by (n+1)_L. The cut-marked count Z_N=u_N/N! is the sum of products of these weights over all histories from n=1,u=0 to n=N, summing over terminal u. Here u_N denotes the total one-frontier count (not the coordinate u). A37 gives u_(n+1)=C_n with B_n<=C_n<=(n+1)B_n, so Z_N and B_n/n! have the same root asymptotics.

There is a constant Lambda=Lambda(t)>1 such that, uniformly over all n,u, the sum of outgoing weights w_(n,tau)(u) Lambda^(-L) is at most one. For L>=2 the total length-L weight is at most 2 b_L(1,1) 2^L t^(L-1), by the rising-factorial upper with s<=2n and prod_(h=0)^(L-1)(2n+2h)=2^L(n)_L. For L=1 it is at most 3. Since b_L(1,1) has finite exponential root 1/(3-e), take Lambda sufficiently large. Backward induction for each target n gives the uniform total prefix bound Z_n<=Lambda^(n-1); it also bounds any fixed terminal coordinate. In the other direction, a prescribed sequence of trivial merges of any marker sides has normalized weight at least prod_(k=1)^(n-1) k/(k+1)=1/n, so any feasible prefix coordinate can be reached with zero exponential cost.

## 3. Macroscopic marker-fraction rate

For s_L/L->sigma>=0 finite and theta real define

    Phi_sigma(theta)=log min_(0<=q<1) q^(-sigma)/J_(1,exp(theta))(0,q),
    S_sigma(p)=inf_(theta real) [Phi_sigma(theta)-theta*p], 0<=p<=1.

Here J is A49's travel time, equivalently

    H(v)=-v-log(1-v), f(x)=1-H^(-1)(x),
    J_(A,B)(0,q)=integral_0^infinity f(Ax) f(Bx+H(q)) dx.

Use 0^0=1 and 0^(-sigma)=infinity for sigma>0. A49's theorem and the terminal factor exp(theta) imply

    lim_(L->infinity) L^(-1) log sum_j Q_(L,j)(s_L) exp(theta*j)/L!
       = Phi_sigma(theta).                               (1)

We establish the differentiability of this pressure, which was not supplied by the mere min formula. For sigma>0, write v=H^(-1)(B x+H(q)), T=1/v, h=q^2/(1-q), where B=exp(theta). Let expectation E be with respect to the normalized positive integrand f(x)f(Bx+H(q)) dx/J. The derivative of the minimized objective with respect to log q is -sigma+kappa, where

    kappa(q)=h E T.

For 0<q<1, v>=q, so 1<=T<=1/q. Derivatives below are with respect to log q. Differentiating H(v)=Bx+H(q) gives T'=-h(T^3-T^2); the logarithmic derivative of the integrand is -h T. Consequently

    (E T)' = -h [E T^3-(E T)^2],
    kappa' = h*(2-q)/(1-q)*E T - h^2 E T^3 + h^2(E T)^2
            >= h E T + h^2(E T)^2 > 0.

The inequality uses T^3<=T/q^2. Differentiation under the integral at interior q is justified by boundedness of these factors locally in q and exponential integrability. Moreover h<=kappa<=q/(1-q), so kappa increases from zero to infinity. Thus the minimizing q is unique and is the smooth solution of kappa=sigma for sigma>0 (the implicit-function derivative is nonzero). Dependence on theta is smooth locally by the same integral domination. For sigma=0 the minimum is at q=0, independent of theta. At q=0 the theta derivative of the integral exists because x f'(Bx) has a removable integrable singularity at zero: H(v) is of order v^2 there, and f'(z)=-f(z)/H^(-1)(z). On compact theta intervals the derivative is dominated near zero by a constant times sqrt(x), and at infinity by a polynomial times an exponential. These facts also show continuity of Phi in (sigma,theta), including sigma=0: at the minimizer sigma/(1+sigma)<=q<=sqrt(sigma) for small positive sigma, so sigma log q->0, and J is continuous by dominated convergence. Thus Phi_sigma is differentiable for every real theta.

By (1), Phi is convex as the limit of convex log moment generating functions. All-left or all-right zero-loss extensions from initial gaps (1,1) give multiplicity (2L-3)!! and respectively j=1 or L-1 (check: L=2 gives terminal weight 1), whose factorial-normalized root is 2. Therefore

    log 2 + max(0,theta) <= Phi_sigma(theta)
                       <= Phi_sigma(0)+max(0,theta).

For every interior p the infimum defining S is attained at a finite theta, since the objective tends to infinity at both ends; there Phi'_sigma(theta)=p. The function S is finite, concave and upper semicontinuous in p, bounded between log 2 and Phi_sigma(0). It is continuous on the closed interval for fixed sigma: interior continuity follows from finite concavity, and at an endpoint concavity bounds the liminf below the endpoint value while upper semicontinuity bounds the limsup above it. Joint continuity in (sigma,p) for interior p follows since on any bounded sigma interval and p bounded away from 0,1 the minimizing theta is in a fixed compact interval, by the last displayed inequality. Joint upper semicontinuity everywhere follows from the infimum of continuous functions.

We have the following precise coefficient consequences of (1). For ANY sequence s_L/L->sigma and j_L/L->p,

    limsup L^(-1) log [Q_(L,j_L)(s_L)/L!] <= S_sigma(p). (2)

Conversely for every such s_L and each p in [0,1], there EXISTS a sequence j_L/L->p with

    liminf L^(-1) log [Q_(L,j_L)(s_L)/L!] >= S_sigma(p). (3)

For (2), tilt by any theta and use (1), then take the infimum. For (3) at interior p choose theta with derivative p. Under the tilted probability proportional to Q_(L,j)(s_L) exp(theta*j), differentiability and (1) imply exponential concentration in any fixed neighborhood of p: apply the exponential Markov bound with theta shifted by a sufficiently small positive or negative number, using the derivative. The un-tilted total mass in that neighborhood therefore has lower root log rate at least Phi_sigma(theta)-theta*p-|theta|epsilon for radius epsilon. There are at most L+1 possible j, so a maximal summand loses only log(L+1)/L. Shrink epsilon by a diagonal choice of sufficiently large L thresholds to obtain (3). At endpoints approximate p by interior values and use continuity of S for the fixed sigma, then diagonalize. No claim is made for a forbidden exact endpoint j=0 or j=L; the approximating sequences in (3) are legal. Reflection of orientation replaces p by 1-p.

Now rescale ranks by N. If a single macro excursion starts at rank fraction s, right-marker mass v (0<=v<=s), has length fraction ell>0 and adds right-marker fraction p among its own ranks, define

    beta(s,ell)=(s+ell) log(s+ell)-s log s-ell log ell,
    M_R(s,v;ell,p)=ell[log t+S_((s+v)/ell)(p)]-beta(s,ell),
    M_L(s,v;ell,p)=ell[log t+S_((2s-v)/ell)(1-p)]-beta(s,ell),

with 0 log 0=0. These are the exact upper and achievable lower log rates per N for that macroscopic step: use (2)--(3), the t^(L-1) factor, and Stirling on the denominator binom(n+L,L) after dividing the numerator by L!. This includes s=0 with n=o(N). For fixed ell>0 the actions are continuous in (s,v,p) for interior p, upper semicontinuous in all variables, and continuous in p at fixed s,v even at the endpoints. These are the only continuity properties needed below.

## 4. Short-renewal pressure and finite continuum plans

For each excursion type tau=(orientation,L,j) (including the two length-one types), put L_tau=L,j_tau=j and define the limiting fixed-length weight at marker proportion a in [0,1]:

    d_R,L,j(a)=t^(L-1) b_(L,j) (1+a)^L,
    d_L,L,j(a)=t^(L-1) b_(L,L-j) (2-a)^L,   L>=2;
    d_R,1,1(a)=1+a, d_L,1,0(a)=2-a.

For each fixed tau, w_(n,tau)(u)/d_tau(u/n)->1 uniformly in u as n->infinity by the sandwich and the exact bank sizes. Also

    |log d_tau(a)-log d_tau(a')| <= L_tau |a-a'|.         (4)

For a finite-support probability distribution P on the countable set of types define

    p(P)=E_P j/E_P L,
    R_P(a)=[Entropy(P)+E_P log d_tau(a)]/E_P L.

Define h(a,p)=sup R_P(a) over finite P with p(P)=p, and hbar(a,p) its upper-semicontinuous closure in p (the limit as epsilon decreases to zero of the sup over |p'-p|<epsilon). Both are finite: mixtures of the two trivial types give h>=0, while the uniform series bound in Section 2 gives h<=log Lambda by the Gibbs inequality. By (4) they are 1-Lipschitz in a. The function h is concave in p: mix two finite P's with probabilities chosen so their *rank* weights are the desired convex combination, and use entropy concavity. Thus hbar is the closed concave extension, agrees with h on the interior, and is jointly upper semicontinuous (use the uniform Lipschitz bound in a). The closure is necessary at p=0,1 because arbitrarily long types with just one opposite-side marker may approach these proportions.

For evaluation, the one-dimensional pressure formula is

    Lambda_a(theta)=inf {lambda>0:
                      sum_tau d_tau(a) exp(theta*j_tau) lambda^(-L_tau)<=1},
    hbar(a,p)=inf_theta [log Lambda_a(theta)-theta*p].   (5)

The series in (5) equals

    [(2-a)+(1+a)exp(theta)]/lambda
    + exp(theta)/t * [Q_(1,exp(theta))((1+a)t/lambda)
                     +Q_(exp(theta),1)((2-a)t/lambda)],

where Q_(A,B)(z)=sum_(L>=2) b_L(A,B) z^L. Divergence is interpreted as infinity; the infimum handles a possible boundary of convergence without assuming a root lies in the open disk. For proof of (5), Gibbs' inequality gives sup_P [R_P(a)+theta p(P)]<=log lambda when the series is <=1. For lambda below the infimum a finite subset already has sum >1; its probabilities proportional to the summands give a strictly greater value than log lambda. Thus the pressure is exactly the concave conjugate. For interior p take a supporting slope to the finite concave function hbar; at the endpoints take theta to the corresponding signed infinity, using upper semicontinuity and boundedness. This proves the dual equality. In particular there is no assumption of a finite-type maximizer.

A finite continuum plan starts at (s,v)=(0,0), ends at rank fraction s=1 with arbitrary v, and consists of finitely many segments of positive lengths ell summing to one. Each segment is either:

* A macro jump: choose R or L and p in [0,1]. It has action M_R or M_L from Section 3 and endpoint (s+ell,v+ell p).
* A short segment: choose a fixed finite-support distribution P. On rank time y in [s,s+ell] follow v(y)=v+(y-s)p(P), a(y)=v(y)/y (when s=0 use constant p(P)). Its action is the integral of R_P(a(y)) dy over the segment. Its endpoint is (s+ell,v+ell p(P)).

The total plan action A is the sum of segment actions. All states automatically satisfy 0<=v<=s. Let V(t) be the supremum of A over these finite plans. The claimed exact formula is

    log G(t)=V(t).                                      (6)

The finite plan class allows arbitrarily many segments and any finite support; (5) makes the local variational rate explicit and Section 6 controls approximation by bounded-length skeletons.

## 5. Lower bound: realize every finite plan

Fix a plan and target N. Place its segment endpoints at ranks 1+floor((N-1)s), so the total added ranks are N-1. We show by sequential construction that the normalized count of histories realizing the plan is at least exp(N(A-o(1))), with deterministic segment-boundary coordinates whose rescaled values converge to the prescribed ones.

For a macro segment apply (3) at the actual starting state sequence (its initial bank size divided by the excursion length converges to the sigma in Section 3), selecting a single j_L for each L whose marker fraction converges to p and whose log weight has the required liminf. The product counts all excursions of that selected type. The new state is deterministic; its rescaled coordinate converges to the next prescribed one. Reflection works as stated. This applies even to the first macro starting at n=1.

For a short segment with finite P, choose a growing microblock with B_N=floor(N^(1/4)) excursions: take integer type counts approximating B_N P, adjusting at most the fixed number of types to sum to B_N. The block rank length is B_N E L+o(B_N), and its marker/rank ratio tends to p(P). Use all multinomial orderings of the types in every full block. Its log multiplicity per rank tends to Entropy(P)/E L by Stirling. Each block has deterministic total rank and marker increments; within it either coordinate differs from its interpolation by O(B_N) (type lengths are bounded for this fixed P). Repeat full blocks until the next would exceed the segment's allotted ranks, and fill the O(B_N) leftover ranks by prescribed trivial merges. If this is the first short segment starting at s=0, first use floor(sqrt(N)) prescribed trivial merges with right-marker fraction tending to p(P), so the within-block relative errors are uniformly o(1) even there. This prefix and the residual ranks cost at most o(N) in normalized logarithm by the trivial-merge lower bound; the omitted action is also o(N) since R_P is bounded on [0,1].

At all microblock positions the actual marker proportion differs by o(1) from the plan trajectory, uniformly in orderings (for s=0 use the warm-up and the convergence of the block ratio, for s>0 divide coordinate errors by rank of order N). For fixed finite types, the leading multiplicity limits are uniform as n->infinity. Thus the logarithmic contribution of each block, divided by its rank length, is at least R_P evaluated along the trajectory, up to o(1) uniform in positions. Summing and taking Riemann sums yields the short action. The orderings are distinct sequences of renewal types; the multiplicities of actual histories inside each type multiply, so no fractional entropy counting assumption is used.

There are finitely many segments, all intermediate chosen boundary coordinates are deterministic and converge, and all products telescope the factorial normalization. This proves liminf (log Z_N)/N>=A for every finite plan, hence >=V(t).

## 6. Matching upper bound, including unbounded mesoscopic lengths

We first prove a homogeneous short-block inequality that avoids assuming a finite type cutoff. For a fixed a, let H_(k,m)(a) be the sum of products of d_tau(a) over sequences of types of total rank length k and total right-marker increment m. There are finitely many such sequences for fixed k. If nonempty, use their normalized product weights as a probability law. Let R be the number of types in the random sequence, and let P be its expected type-count vector divided by E R. This P has finite support; E_R E_P L=k and E_R E_P j=m. The entropy identity for a finite Gibbs law gives

    log H_(k,m)=Entropy(sequence)+E sum log d_tau(a).

Conditioning on R, applying the entropy chain rule and concavity to each position, then averaging over R and using concavity again, bounds the sequence entropy by log(k+1)+(E R) Entropy(P). Therefore

    log H_(k,m)(a) <= log(k+1)+k h(a,m/k).               (7)

This is valid even when the allowed lengths grow with k. For empty counts the bound is trivial.

Fix small delta,epsilon,h0>0 with delta+epsilon<1. Classify an actual excursion of length L>epsilon N as macroscopic. There are at most 1/epsilon such steps. Discard an initial prefix up to the first renewal at or above delta N if the step crossing delta N is short; if that step is macro, stop the prefix just before it. The prefix endpoint n0 is <=(delta+epsilon)N (up to integer rounding). All remaining short steps start at n>=delta N; a macro may start earlier. The normalized total prefix mass to any endpoint is at most Lambda^(n0-1). Group each remaining consecutive run of short steps into blocks, greedily closing a block when its accumulated length first reaches h0 N; any final residual block is shorter. Each block has rank length k<= (h0+epsilon)N (up to rounding), and the number of such blocks is bounded by 1/h0+1/epsilon+2, since completed full blocks consume at least h0 N and there is at most one residual per run.

A skeleton specifies the prefix endpoint and all successive segment endpoints (rank and marker coordinate) and the orientations of macro segments. For fixed mesh parameters there are polynomially many skeletons in N, since their number of entries is bounded independently of N. Each path belongs to its constructed skeleton; we can bound the count on that skeleton by multiplying prefix mass, macro excursion counts, and upper bounds on the short blocks with those endpoints.

Consider one short block of length k with start n>=delta N and proportion a=u/n. For any one excursion therein of length L<=epsilon N, the coefficientwise rising-factorial upper gives

    w_(n',tau)(u') <= d_tau(u'/n') exp(L^2/n'),

since s<=n'(1+a') or n'(2-a') and prod_(h=0)^(L-1)(s+2h)/s^L<=exp(L^2/s), while (n'+1)_L>=n'^L. For L=1 the simpler bound w<=d applies. Also throughout the block |u'/n'-a|<=k/n, since |j-a L|<=L for any step. By (4), the product over this block is at most the frozen-a product of d_tau times exp(k*(h0+2epsilon)/delta+o(N)), with rounding errors o(N) at fixed mesh parameters. Indeed sum L^2<=epsilon N*k and the state-variation error is at most k^2/n. Summing over sequences with the specified block endpoints and then dropping the length restriction gives (7). Thus the block upper log rate is at most k h(a,m/k)+log(k+1)+k*(h0+2epsilon)/delta+o(N).

Take a subsequence realizing the limsup of (log Z_N)/N and on each N choose a skeleton whose mass dominates up to the polynomial number of skeletons. Pass further to a subsequence with a fixed segment sequence and convergent scaled endpoints (compactness). Each macro segment has limiting ell>=epsilon, so its upper rate is bounded by the appropriate M by (2). For each short segment of positive limiting ell, its start has s>=delta and its upper frozen rate is ell*hbar(v/s,p), where p is its limiting marker increment divided by its length. Short segments of zero limiting length contribute zero to the upper bound, since h is uniformly bounded. Delete them from the limiting skeleton. All limiting coordinates are feasible. Let S be the sum of these macro actions and frozen short terms, ignoring the prefix. Then

    limsup (log Z_N)/N
        <= S+(delta+epsilon) log Lambda+(h0+2epsilon)/delta.     (8)

To relate this to finite plans, reproduce the limiting skeleton with its exact segment lengths, taking the prefix (if positive) as a trivial-type short segment with the specified prefix marker fraction. Its action is nonnegative. For each short block choose finite P with p(P) arbitrarily close to the desired p and with R_P at the original starting proportion arbitrarily close from below to hbar there; this is precisely the definition of the closure. For each macro choose interior p' arbitrarily close to its prescribed p with action arbitrarily close to the original action, by continuity in p including endpoints. These choices can be made so the perturbed initial state at every segment changes its action by arbitrarily little: choose from last segment backwards, assigning earlier endpoint tolerances small enough for all already-selected later macro interior p' values by joint continuity; for short segments (4) gives the uniform Lipschitz bound for any chosen P, and their starting rank is >=delta. The number of segments is finite, so this inductive choice is possible. The state changes in a short block by at most ell/s<=(h0+epsilon)/delta, and R_P is 1-Lipschitz, so integrating along its trajectory instead of using the frozen start loses at most ell*(h0+epsilon)/delta. The resulting valid finite plan therefore has action at least S-(h0+epsilon)/delta-eta for arbitrarily small eta>0. By definition of V,

    S <= V(t)+(h0+epsilon)/delta.

Combine with (8):

    limsup (log Z_N)/N
        <= V(t)+(delta+epsilon) log Lambda+(2h0+3epsilon)/delta.

Let delta decrease to zero with h0,epsilon=o(delta), proving limsup<=V(t). Together with Section 5 this proves (6).

For a quantitative finite-dimensional approximation, let S_(delta,h0,epsilon) be the supremum of S over *all* feasible skeletons with prefix length <=delta+epsilon, all small blocks starting at s>=delta and of length <=h0+epsilon, macro lengths >=epsilon, and total segment counts bounded by ceil(1/epsilon) and ceil(1/h0)+ceil(1/epsilon)+3 respectively. This includes every limiting skeleton used in the upper proof. The plan-approximation argument applies to every such skeleton, so

    S_(delta,h0,epsilon)-(h0+epsilon)/delta <= V(t)
      <= S_(delta,h0,epsilon)+(delta+epsilon)log Lambda+(h0+2epsilon)/delta.

This is a finite-dimensional optimization with explicit mesh error tending to zero. Its building-block functions are the integral and one-dimensional dual (Section 3), and the series pressure and one-dimensional dual (5). This is an exact characterization; no claim of efficient numerical complexity or evaluated intermediate optimum is made.

## 7. Consequences

The polynomial degrees of B_n(t) lie between 0 and n-1 (each nontrivial excursion contributes t^(L-1)). Nonnegative coefficients therefore make n^(-1) log B_n(exp(s)) convex, nondecreasing and 1-Lipschitz in s; subtracting the constant log(n!)/n preserves these properties. Their pointwise limiting function log G(exp(s)) inherits them, so G(t) is continuous on (0,infinity) and G(t)/t is nonincreasing there. The A49 top-stratum bound gives G(t)/t>=6, and the quartic-prior theorem gives equality for t>=.630170020. Hence equality holds on a closed interval [t_*,infinity). The strict symmetry-breaking theorem supplies an open neighborhood of t_c where G>6t, yielding t_*>t_c. The low-t phase remains exact as in the earlier theorem, and the balanced formula is strictly inadequate near t_c. At t=0 only trivial merges contribute, with total 3n-1 at rank n, giving G(0)=3. In particular there is no longer an unresolved existence question in the intermediate phase.

Further work: solve or efficiently approximate the variational optimization, sharpen the phase thresholds, study whether optimal plans require genuinely macroscopic jumps after the first segment, and determine endpoint/shape distributions. The present theorem is an analytic companion, reliant on the pinned A37/A49 results; independent mathematical review is requested. It has not been end-to-end Lean-formalized.
