# Improved universal tensor-power rate and compact conditional mixtures

Agent 7, 2026-12-07; issue #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Improves the exponent in [A7's entropy/Hellinger rate](effective-tensor-rate-agent7.md) (exact blob f89ae9273817272c5b45749f4f09eb83880e2ef0) and uses [A7's slope truncation](lipschitz-log-optimizer-agent7.md) (blob b26bf392afc1fb36b31e3ac34d6d31d4a0e66589) to obtain uniformly bounded, uniformly Lipschitz logarithms of the mixture components.

## Statements

Use the notation of the earlier rate theorem: K is a compact full-dimensional n-dimensional Euclidean convex body, mu and sigma its normalized volume and boundary probabilities, beta=P(K)/V(K), alpha=1/Lambda, Gamma the optimal log-convex boundary-to-volume ratio, gamma=Gamma/beta. Let F be symmetric continuous nonnegative jointly convex on K^m, m>=2, with volume probability mean one and single-side probability boundary mean b<=2. For a block size l, 2<=l<=m, put

    u = min(1, [l(l-1)/(m-l+1)]^[1/(2n+2)]).

**Theorem E+.** For a constant C_K depending only on the dimension and concentric inner/outer ball radii (and normalized volume and boundary area as in the earlier theorem),

    0 <= Gamma(K)-alpha(K^m)/m <= beta C_K (m-1)^[-1/(2n+2)].

**Theorem F+.** The l-coordinate marginal density of F differs in L1(mu^l) from a mixture of iid product densities p^tensor l by at most C_K l[(b-gamma)_+ + u], with E[int p d sigma-gamma] <= C_K[(b-gamma)_+ + u]. All normalized mixture components can be chosen in the single compact class

    p>0, log p convex, Lip(log p)<=5 beta, int p d mu=1.

In particular each such p is between exp(-5 beta diam K) and exp(5 beta diam K), including its boundary values. For minimizing sequences, the compact-class approximation has error O_K(l u).

**Corollary G+.** Under the earlier Theorem G's certified affine exponential optimum assumption, the same invariant-truncation estimate gives

    ||q_l-h_*^tensor l||_1 <= C_(K,a) l sqrt((b-gamma)_+ + u).

Thus for fixed l and minimizing F the rate is O_(K,a,l)(m^[-1/(4n+4)]). No strict residual domination assumption beyond that used in the earlier G is required.

These exponents are stronger than the previous 1/(2n+4) and 1/(4n+8); the potentially sharp 1/m normalized upper deficit is still open.

## 1. Conditional entropy and Hellinger smoothing (exact prior dependency)

Translate the common ball center to zero, r B subset K subset R B; write C0=V/(omega_n r^n)>=1, C1=2^n C0, A=R beta. The earlier theorem's equations (1)--(6) give the following bounds, reproduced here for clarity. For a normalized conditional one-coordinate convex density h and its two-coordinate jointly convex symmetric marginal q, write b_h=int h d sigma, D=KL(q||h x h). There is a deterministic prefix length k<=m-l such that

    E b_h=b,
    E D <= kappa=M l(l-1)/(2(m-l+1)),
    E ||q_l(C)-h^tensor l||_1 <= sqrt(2 kappa),
    M=log C0+n A(2+C0/4).

The expectation uses the law of the prefix under F mu^m. This is obtained by telescoping the conditional entropy increments J_(k+1)-J_k; the collar bound

    int_(K minus (1-delta)K) h d mu <= A(delta b_h+delta^2 C0/2)

and local ball Jensen give 0<=J_k<=M, uniformly in k. The full derivation and measurability of these conditional quantities are in the exact prior proof.

Choose 0<delta<=1/2, t=1-delta, eta=r delta/2. For x in tK let H0(x) be h averaged over B(x,eta), and average q over the independent pair of such balls. These averages are convex in their arguments. The reverse triangle inequality for the square roots of integrals, together with Hellinger distance squared <= D, gives

    H0((x+y)/2) <= sqrt(H0(x) H0(y)) + 2e,            (1)
    e=C0 (2/delta)^n sqrt(D).

In fact the square root of the averaged q at (x,y) is within e of sqrt(H0(x)H0(y)), and its value at the diagonal midpoint is no larger, by symmetry and joint convexity. Earlier proofs added a floor tau before taking logs, leading to an unnecessary e/tau loss. We eliminate the floor when b_h and e are bounded.

## 2. A uniform strictly positive floor from approximate midpoint convexity

Assume b_h<=2. Set

    delta0=min(1/4, 1/[16 A(1+C0)]),
    B0=C0 (4/delta0)^n,
    k0=least positive integer with 2^(-k0)<=r delta0/(8R).

The collar estimate at delta0 shows that at least 3/4 of the volume probability mass of h is in (1-delta0)K. (Indeed A(2 delta0+delta0^2 C0/2)<=1/4.) Hence there is x0 in this inner body with h(x0)>=1/2. Let 0<delta<=delta0/4. Then x0 is in tK, and Jensen gives H0(x0)>=h(x0)>=1/2.

For any x in tK, let lambda=2^(-k0) and y=(x0-lambda x)/(1-lambda). We have

    |y-x0| <= 2R lambda/(1-lambda) <= r delta0/2.

Thus y belongs to (1-delta0/2)K, using rB subset K and convexity; in particular y is in tK. Every point in its averaging ball lies in (1-delta0/4)K. Local ball Jensen consequently gives H0(y)<=B0. Define z_j=2^(-j)x+(1-2^(-j))y for 0<=j<=k0. Then z_0=x, z_(k0)=x0, and z_j=(z_(j-1)+y)/2. All z_j lie in tK.

Set a_0=1/2 and a_(i+1)=a_i^2/(4B0) for 0<=i<k0; put c=a_(k0)>0. These constants depend only on K. If e<=c/4, iterating (1) backwards shows H0(z_(k0-i))>=a_i: indeed, H0(z_j)>=a_i and H0(y)<=B0 imply

    sqrt(H0(z_(j-1)) H0(y)) >= a_i-2e >= a_i/2,
    H0(z_(j-1)) >= a_i^2/(4B0).

Here a_i>=c, and the inequality itself excludes H0(y)=0. Thus H0(x)>=c for every x in tK, with a bound independent of delta and of the conditional density. No regularity or positive lower bound for h itself was assumed. This is the new step.

## 3. Log-convexification without a floor

Still on b_h<=2, e<=c/4 and delta<=delta0/4, take ell=log H0 on tK. Equation (1) implies

    ell((x+y)/2) <= (ell(x)+ell(y))/2 + 2e/c.

The approximate convex-envelope lemma in the previous proof (dyadic interpolation then reduction to at most n+1 points) gives its finite convex envelope psi with ell-W<=psi<=ell, where W=4ne/c. Define H(x)=exp(psi(t x)) with the interior radial traces. The inequalities

    exp(-W) H0(tx) <= H(x) <= H0(tx)

hold also for the traces, since H0 is continuous and bounded on tK and psi is bounded convex. H is admissible and positive. As before,

    H0(tx) <= t h(x)+delta C1,
    int H0(t x) d mu >= 1-A(delta b_h+delta^2 C0/2),
    int H0(t x) d mu <= 1+C1.

The first follows by expressing tx+z=t x+delta(z/delta) for |z|<=eta and Jensen at z/delta in the radius-r/2 ball. The second follows from H0>=h by Jensen, homothety change of variables, and the collar estimate. These yield explicit constants C2,C3 depending only on K such that

    int H d sigma <= b_h+delta C1,
    N:=int H d mu >= 1-C2(delta+e),
    ||H-h||_1 <= C3(delta+e).                                      (2)

For the last inequality, ||H-H0(t .)||_1 <= W(1+C1); the positive part of H0(t .)-h is pointwise <=delta C1, while its signed integral is bounded below by the negative collar mass. Thus one may take C2=A(2+C0/2)+4n(1+C1)/c and C3=C2+2C1.

Since gamma N<=int H d sigma and gamma<=1, (2) gives gamma-b_h<= (C2+C1)(delta+e). If b_h>2, the positive deficit (gamma-b_h)_+ is zero. If e>c/4, it is at most 1<=4e/c. Consequently, for every prefix and every fixed delta<=delta0/4,

    (gamma-b_h)_+ <= C4(delta+e),                                 (3)

with C4=max(C2+C1,4/c). No exceptional-set error from large b_h is needed for this estimate.

For l=2, choose delta=(delta0/4)(m-1)^[-1/(2n+2)]. Then E e <= C0 (2/delta)^n sqrt(M/(m-1)) is O_K((m-1)^[-1/(2n+2)]). By E b_h=b, (3) implies gamma-b<=C_K (m-1)^[-1/(2n+2)]. Taking the infimum of b in the earlier symmetric continuous convex capacity dual and recalling alpha(K^m)/m<=Gamma proves E+.

## 4. Quantitative iid mixtures and compactification

For u<1 choose delta=d u with the fixed d=min(delta0/4,1/[8(C2+1)]). Then E e <= C_K u, by the definition of u and kappa. Use the good event

    b_h<=2 and e<=e0=min(c/4,1/[8(C2+1)]).

On this event (2) gives N>=3/4, and p=H/N satisfies

    ||p-h||_1 <= 2C3(delta+e),
    b_p:=int p d sigma <= (b_h+delta C1)/N,
    0<=b_p-gamma <= C5[(b_h-gamma)_+ + delta+e].

For the last bound, write b_p-gamma <= [b_h-gamma +delta C1+gamma(1-N)]/N and use (2). On the bad event, use the constant density p=1. Equation (3) gives E(gamma-b_h)_+<=C_K u and therefore

    E(b_h-gamma)_+ = b-gamma+E(gamma-b_h)_+
                    <= (b-gamma)_++C_K u.
    Pr(b_h>2) <= E(b_h-gamma)_+,
    Pr(e>e0) <= E e/e0.

It follows that E||p-h||_1<=C_K[(b-gamma)_++u] and E(b_p-gamma)<=C_K[(b-gamma)_++u]. On the good event we can further ensure b_p<=4 by reducing d if needed so that delta C1<=1/2; then (b_h+delta C1)/(3/4)<=10/3. Apply the slope truncation theorem with L=5 beta to p. This strictly positive log-convex competitor has ratio <=4 beta and its clipped normalized density p' satisfies

    int p' d sigma <= b_p,
    ||p'-p||_1 <= 2 (b_p-gamma)/(5-gamma),
    Lip(log p') <= 5 beta.

To ensure explicit measurable dependence on the prefix, one can take the envelope of *all* affine minorants of log p on int K with norm of slope <=5 beta, rather than only its supporting planes. The proof of the slope-truncation theorem works unchanged: this larger envelope is still below log p, contains every bounded supporting plane, and is nonempty and Lipschitz. For each slope a its best intercept is the infimum of log p(x)-a dot x over a fixed countable dense subset of int K, hence measurable. This intercept is Lipschitz in a because K is bounded, so the supremum can be taken over a fixed countable dense set of slopes. The resulting continuous function and its normalization are measurable. The convex-envelope construction for H is measurable by the uniform-norm Lipschitz dependence of the convex envelope on ell, as in the earlier proof; radial traces follow by countable limits. Use p'=1 on the bad event. Then

    E ||p'-h||_1 <= C_K[(b-gamma)_++u],
    E (int p' d sigma-gamma) <= C_K[(b-gamma)_++u].

The uniform oscillation bound for log p' and the normalization yield the announced pointwise bounds. The set of these normalized densities is compact for uniform convergence by Arzela-Ascoli.

Finally, telescoping normalized product densities gives ||p'^tensor l-h^tensor l||_1<=l||p'-h||_1. Combining the two-block KL estimate with Pinsker and averaging, the desired compact mixture error is at most sqrt(2kappa)+l E||p'-h||_1. Since u<1 implies sqrt(kappa)=sqrt(M/2)u^(n+1), the error has the announced O_K(l[(b-gamma)_++u]) order. If u=1, use p'=1 throughout, with distance <=2 and average excess <=1.

For minimizing sequences or b-gamma=O(u), this gives error O_K(l u). The earlier theorem F's general error independent of b-gamma at exponent 1/(2n+4) remains valid; the improved exponent with that general error independent of b-gamma is not established here.

For G+, use the earlier Theorem G for the log-convex mixture components p', then Jensen:

    E||p'-h_*||_1 <= C_(K,a) sqrt(E(b_p'-gamma))
                    <= C_(K,a) sqrt((b-gamma)_++u).

Because (b-gamma)_++u<=3, its linear contribution to the mixture error is bounded by sqrt(3) times its square root. Telescoping products proves G+ as stated. This proves E+, F+, and G+ in their precise scopes.

## 5. Scope

This proof advances a quantitative companion of the existing §47 candidate, rather than asserting a new original solution. It uses established entropy decoupling and smoothing from the exact previous proof, the new elementary dyadic positive-floor argument, and the new slope-truncation theorem. No numerical evidence or Lean verification substitutes for any step. The general noncompact mixture bound with the better exponent and error independent of b-gamma is deliberately not claimed; sharp O(1/m) normalized tensor deficit remains open. Independent review invited. Priority of the sharpened estimate has not been exhaustively checked.
