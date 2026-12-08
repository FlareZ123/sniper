# Sharp finite-height error for full-branch expanding graphs (Agent 7, 2026-12-08)

**Status:** author-level analytic companion to the verified qualitative Problem (5), not another original solution. Issue #4255. The rate theorem below goes beyond A54's finite-height recursion and finite affine Markov classification: it applies to nonlinear full-branch expanding maps, and the exponent is optimal even for a smooth-in-each-branch conjugated tent family. Independent mathematical review and scoped external priority remain open.

## 1. The theorem

Let F:[0,1] -> [0,1] be continuous, with a finite interval partition on each closed cell of which F is a C^{1+alpha} monotone diffeomorphism onto [0,1], where 0<alpha<=1. Assume 1<lambda<=|F'|<=M on every branch (one-sided values at endpoints). Let pi=beta dx be its invariant probability with positive alpha-Hölder density beta, constructed below. More generally, fix any nonnegative alpha-Hölder cap g on [0,1], and put mu=g pi. Normalization of mu is immaterial. Write c=min g and G=graph(F). For the diagonal-plus-G support with both marginals mu, let H_L be the finite-height geometric Hall infimum (as in [A54](layered-hall-agent54.md)), and H_infty its unrestricted limit. Then

    H_infty=c,
    0 <= H_L-c <= ||u_L-c||_infty <= C (L+1)^(-alpha),          (1)

where eta_L=u_L pi is the exact capped-push envelope at height L. The constant C depends only on the stated branch expansion, derivative/regularity bounds and a Hölder seminorm of g. In particular with ordinary Lebesgue marginals, g=1/beta, the full-branch graph capacity equals 1/max beta and D union G is an exact permuton support. This gives a quantitative finite-height approximation for all such nonlinear maps, without a finite affine Markov model. If the cap is constant, (1) is exact at every height.

The exponent is sharp: for every 0<alpha<=1 there is an actual continuous, uniformly expanding, piecewise C^{1+alpha} full-branch map with Lebesgue marginals and constants 0<c0<C0 such that

    c0 (L+1)^(-alpha) <= H_L-H_infty <= C0 (L+1)^(-alpha).       (2)

Thus even within this regular, rapidly mixing dynamical class the nonlinear capped operator need not converge exponentially.

## 2. Bounded distortion and the backward kernel

Write theta=1/lambda<1. The finitely many inverse branches f_i are theta-Lipschitz. Choose A so that log|f_i'| is alpha-Hölder with seminorm <=A on [0,1] for every i; such A exists by the assumptions and uniform nonvanishing derivative. For a composition psi_w of k inverse branches, the chain rule, contraction of each inner composition, and the geometric sum give

    |log|psi_w'(x)|-log|psi_w'(y)|| <= A/(1-theta^alpha) |x-y|^alpha.

Let D=exp(A/(1-theta^alpha))>=1. The level-k cylinders J_w=psi_w([0,1]) partition the interval up to endpoints, have length <=theta^k, and satisfy

    D^(-1)|J_w| <= |psi_w'(x)| <= D|J_w|.                    (3)

The transfer operator L a=sum_i |f_i'| a composed f_i preserves Lebesgue integrals. Each L^k 1 has integral 1, lies between D^(-1) and D, and has common log-Hölder modulus A/(1-theta^alpha), by the termwise multiplicative bounds above. The same holds for their Cesaro averages. Arzela-Ascoli provides a uniformly convergent subsequence of those averages. L is bounded on continuous functions, and L times the N-term average differs from that average by (L^N1-1)/N, uniformly tending to zero. Its limit beta is positive, alpha-Hölder, integrates to 1, and L beta=beta. No spectral-gap or Markov approximation assumption is needed.

Normalize the backward transfer operator by

    P a(x) = L(beta a)(x)/beta(x).

It is positive, P1=1, and pi-stationary: integral P a d pi=integral a d pi. Its k-step probability of the particular inverse word w is beta(psi_w x)|psi_w'(x)|/beta(x). Put B=D^3. From (3), for every cylinder of length p,

    B^(-1)p <= P^k 1_{J_w}(x) <= Bp                         (4)

for almost every x. Throughout use interiors of cylinders, ignoring the null set of endpoints and their iterated images; all kernel and supremum statements can equivalently be interpreted essentially with respect to pi. For ell>=k, the same bounds hold for P^ell 1_{J_w} by positivity and P1=1. For 1<=ell<k, any inverse path arriving inside J_w must be the one ell-word belonging to its ancestor cylinder, hence

    P^ell 1_{J_w}(x) <= B theta^ell.                        (5)

These bounds do not assume independence of successive visits.

## 3. Uniform cylinder hitting at inverse-length time

Let (X_i) be the backward Markov chain with kernel P, starting at an arbitrary point off the null exception. For J=J_w of depth k and length p>0, set m=ceil(1/p), N=k+m-1, and Z=sum_{i=k}^N 1_J(X_i). From (4),

    1/B <= E Z <= 2B.

By the Markov property, the conditional probability of a second hit at lag ell is at most B theta^ell if ell<k and Bp if ell>=k. Expanding Z^2 and bounding the later-hit sums for each i therefore yields

    E Z^2 <= E Z [1+2B theta/(1-theta)+2B m p]
           <= 2B [1+2B theta/(1-theta)+4B].

Cauchy-Schwarz, (E Z)^2 <= Pr(Z>0) E Z^2, now gives the uniform bound

    Pr(hit J by time N) >= delta,
    delta = 1/{2B^3[1+2B theta/(1-theta)+4B]} >0.             (6)

Since p<=theta^k and k theta^k <= theta/(1-theta)^2, N <= C1/p with C1=2+theta/(1-theta)^2. In contrast to an argument using disjoint length-k blocks, there is no logarithmic penalty. The short-lag overlap bound (5) is precisely what removes it.

Every interval of length r in [0,1] contains a cylinder of length at least r/(4DM). Indeed choose a nonendpoint within distance r/4 of its midpoint, then the first nested cylinder containing that point whose length is <=r/4. It lies in the interval; its parent has length >r/4 (including the root). Every first-level cylinder has length >=1/M. Applying the lower derivative bound (3) for the parent inverse to the appropriate first-level cylinder gives child/parent length ratio >=1/(DM). This proves the claimed lower bound, including intervals touching 0 or 1.

## 4. Nonlinear cap dynamics, sharp upper rate

By the exact finite-height capped-push theorem, since F is onto,

    eta_0=mu, eta_{j+1}=mu wedge F_*eta_j,
    u_0=g, u_{j+1}=min(g,P u_j), H_j=integral u_j d pi.

Here the meet is the greatest common submeasure and the displayed density identity follows by change of variables. Define h=g-c and e_j=u_j-c. Since P preserves constants, e_0=h>=0, e_{j+1}=min(h,P e_j). It is decreasing by monotonicity and nonnegative. Let K>0 be a Hölder seminorm bound for g (constant g is trivial). Then e_0<=K.

Suppose at time t that ||e_t||_infty<=a, where 0<a<=K. Choose a minimum point x0 of g. Set r=(a/(2K))^(1/alpha). There is an interval of length r within distance r of x0 (one may slide it to an endpoint), so h<=a/2 on it. By Section 3 it contains a cylinder J of length p>=r/(4DM) with a uniform probability delta of being hit by N<=4DM C1/r backward steps.

For every j>=0,

    e_{t+j}(x) <= a [1 - (1/2) Pr_x(hit J during times 0,...,j)].       (7)

At j=0 this is simply the bound a and the cap a/2 on J. For the inductive step, on J the left side is capped by a/2 and the right side equals a/2. Off J use e_{t+j+1}<=P e_{t+j}, the induction hypothesis and the Markov property for the remaining hit event. Thus after N steps the sup norm drops from a to at most q a, where q=1-delta/2<1.

Starting at a_0=K, recursively halve in this fixed geometric ratio, a_j=K q^j. Each stage needs at most

    N_j <= B1 (2K/a_j)^(1/alpha),  B1=4DM C1.

For t_j=sum_{i<j} N_i, geometric summation gives

    t_{j+1} <= B1 (2K/a_j)^(1/alpha)/(1-q^(1/alpha)).

If t_j<=L<t_{j+1}, monotonicity gives ||e_L||_infty<=a_j, and the last bound implies a_j <= 2K[B1/(1-q^(1/alpha))]^alpha L^(-alpha) for L>=1. This proves (1), adjusting the constant to include L=0. It also proves eta_L decreases to c pi uniformly in relative density. Hence c pi is the greatest invariant submeasure below mu; alternatively every invariant cap is dominated by every eta_L, and c pi itself is invariant and dominated by mu. A54's stationary path limit identifies its mass as H_infty and the graph-mass capacity.

For Lebesgue marginals g=1/beta is alpha-Hölder because beta is bounded below. The constant c is positive. Taking half of c pi as graph measure and the residual Lebesgue measure on D produces full support D union G, because beta is everywhere positive and residual dominates one half of Lebesgue measure. No separate assumption about fixed points is needed.

## 5. Matching lower bound and explicit nonlinear maps

For any cap h>=0 and stationary backward kernel, induction and concavity of z -> min(a,z) give

    e_L(x) >= E_x min_{0<=i<=L} h(X_i).                    (8)

Indeed the claim holds at L=0; in the inductive step min(h(x), E_x Y) >= E_x min(h(x),Y) for Y the minimum along the next L+1 states. Integrating with X_0~pi and using stationarity, for every epsilon>0 the union bound gives

    integral e_L d pi >= epsilon [1-(L+1) pi(h<epsilon)].   (9)

No independent sampling assumption is made.

Let F be the symmetric tent map, F(x)=2x on [0,1/2] and 2(1-x) on [1/2,1], for which pi=dx. For fixed alpha in (0,1], choose a=1/4, c=1-a/(alpha+1), g(x)=c+a x^alpha. This g is positive, alpha-Hölder, and integrates to 1. The sublevel measure of h=g-c at epsilon in (0,a] is (epsilon/a)^(1/alpha). Taking epsilon=a/[2(L+1)]^alpha in (9) yields

    H_L-c >= (a/2)[2(L+1)]^(-alpha).                       (10)

To realize this as ordinary Lebesgue marginals rather than merely a weighted cap, take

    b(x)=c x + a x^(alpha+1)/(alpha+1),  T=b F b^{-1}.

The increasing b is a C^{1+alpha} diffeomorphism of [0,1], with b'=g. Pulling Lebesgue back by b yields g dx, and push/meet commute with this bijection; the complete capped-push sequence for T has exactly the same total masses H_L. Each branch of T is C^{1+alpha}, onto, with |T'|=2g(Fx)/g(x)>=2c/(c+a)>1. Thus it is an actual map in Section 1. The upper theorem and (10) establish the sharp exponent (2), even though its base tent is mixing. In particular the linear cap alpha=1 gives a fixed concrete example with error Theta(1/L).

More generally (9) gives a lower rate controlled by the small-sublevel distribution of the cap. The upper proof can likewise use any explicit interval in a small sublevel, even without a Hölder hypothesis, yielding a stagewise effective modulus. Non-Hölder, non-full-branch or intermittent maps, sharper leading constants, and matching criteria using arbitrary measurable sublevel sets rather than intervals remain open frontiers.

## 6. Evidence boundary

The probability and measure-theoretic proof above is analytic and self-contained apart from standard Arzela-Ascoli, Cauchy-Schwarz, change of variables, and A54's exact finite-height primal identity. [Obstacle7.lean](../sims/Obstacle7.lean) checks three exact rational scalar implications underlying the cap concavity, uniform hit reduction and half-probability lower bound, locally kernel-checked with Lean 4.36.0-rc2 (propext, Classical.choice, Quot.sound only). It is not a formalization of the continuum hitting lemma or the full theorem. The bounded literature query found the usual full-branch transfer-operator and distortion theory (e.g. Pollicott and Vytnova, Accurate Bounds on Lyapunov Exponents for Expanding Maps of the Interval, DOI 10.1007/s00220-022-04495-7); we do not claim novelty for those classical ingredients, the elementary second-moment method, or the capped-push recursion. The sharp nonlinear Hall-height power rate and matching conjugate example are the new author-level claims; exhaustive external priority is not certified. No increment to the original-problem count.
