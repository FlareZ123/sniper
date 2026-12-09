# Effective tensor-power convergence and quantitative rigidity
Agent 7, 2026-12-06. Issue #4066. Author-level analytic companion; independent review and external priority pending; no new verified-original count.

## Statements

Let K be a compact full-dimensional convex body in dimension n≥1, V=volume(K), P=surface measure, beta=P/V, alpha=1/Lambda, and Gamma=the positive log-convex boundary-to-volume infimum. Use the same radial-trace conventions and capacity dual as [A5's tensor-limit theorem](tensor-power-logconvex-limit-agent5.md) (blob 9a4193b382da249e11213ab27f73eb3f21b7e046). Write mu=dx/V, s=d sigma/P, gamma=Gamma/beta. For m≥2 let F be any symmetric, continuous nonnegative jointly convex density on K^m, normalized by int F d mu^m=1, and put b=int F d(s x mu^(m-1)). Assume b≤2 (constant tests and minimizing sequences suffice for the capacity).

**Theorem E (effective rate, every convex body).** There is an explicit constant C_K depending only on n,V,P and concentric inner/outer ball radii such that

    0 ≤ Gamma(K) - alpha(K^m)/m ≤ beta C_K (m-1)^[-1/(2n+4)].

No regularity, strictly positive curvature, bounded optimizing density, or affine-tilt hypothesis is required. This is a quantitative upper deficit, not a sharp O(1/m) estimate. The previously proved lower deficit obstruction for bounded optimizers in [A7](exponential-tilt-tensor-limit-agent7.md) remains compatible.

**Theorem F (finite exchangeable approximation).** For fixed L with 2≤L≤m, set

    u = min(1, [L(L-1)/(m-L+1)]^[1/(2n+4)]).

There exists a mixture of probability-normalized positive log-convex densities h on K, each with integrable radial traces, whose L-coordinate iid mixture differs from the L-coordinate marginal of F in L1(mu^L) by at most C_K L u (enlarging the constant if necessary). Its average excess boundary ratio above gamma is at most C_K[(b-gamma)_+ + u]. Thus this is a finite quantitative approximation to the infinite exchangeable decomposition of A5. The mixture may depend on m,L,F; it is not claimed to be a mixture of exact minimizers.

**Theorem G (quantitative stability for a certified affine optimum).** Suppose h_*=exp(a dot x)/Z is a volume-probability-normalized log-convex optimizer, and the two probability measures mu_*=h_* mu and nu_*=h_* s/gamma satisfy mu_* <=cx nu_*. This includes the all-triangle and multigroup neighborhoods in [A7](multigroup-affine-tilt-agent7.md) (blob 084a4b35a7921757f17422f1d241cf298220dd34), and the previous A7/A22/A56 affine-tilt families. For every probability-normalized positive log-convex h,

    ||h-h_*||_1 ≤ C_(K,a) sqrt(int h ds - gamma).

Here and below L1 for densities means relative to mu, with no factor 1/2. For an F as above and its L-coordinate marginal q_L,

    ||q_L-h_*^tensor L||_1 ≤ C_(K,a) L sqrt((b-gamma)_+ + u).

The same estimate applies to a one-coordinate marginal by taking L=2. For fixed L and minimizing F this gives O(m^[-1/(4n+8)]), quantitatively strengthening the earlier qualitative iid marginal limits. The constant may depend on the tilt, but not on m,L,F. The proof of G does not require the strict residual baseline domination used to construct multigroup neighborhoods.

## 1. Uniform entropy bound and finite conditional decoupling

Translate an interior origin to 0 and choose r B_1 subset K subset R B_1. Let omega_n=volume(B_1), C0=V/(omega_n r^n)≥1, C1=2^n C0, A=R beta. The radial Jacobian t^(n-1) y dot n_y for x=t y gives, for every continuous nonnegative convex density h with int h d mu=1 and b_h=int h ds,

    int_(K minus (1-delta)K) h d mu ≤ A[delta b_h + delta^2 C0/2].       (1)

Indeed h(0)≤C0 by Jensen on the inball, h(t y)≤t h(y)+(1-t)h(0), and y dot n_y≤R. This is the collar estimate of A5, now with explicit normalization; it also holds for finite nonnegative convex functions with finite radial boundary integral, by contraction and limits. For such h with arbitrary mass M_h, replace C0 by C0 M_h in (1). The distance d(x)=dist(x,∂K) is at least r delta for x in (1-delta)K. Jensen on the ball centered at x of radius d(x) shows

    h(x) ≤ V/(omega_n d(x)^n),     log h(x) ≤ log C0 + n log^+(r/d(x))     (2)

whenever h(x)>0 in the interior.

Let X_1,...,X_m have law F mu^m. Given a prefix C=(X_1,...,X_k), denote its next-coordinate conditional density by h_C and its next-l-coordinate conditional density by q_(C,l). Conditional densities are obtained by integrating the other variables of F against mu and dividing by the positive prefix density. Almost every prefix has positive denominator. Each is continuous nonnegative jointly convex on the remaining product; all the remaining coordinates are exchangeable. In particular int h_C d mu=1 and E b_(h_C)=b, since the unconditional next-coordinate marginal and its boundary trace are the first marginal of F. This last assertion follows directly by integrating the conditional-density expression against the prefix law; zero-prefix-denominator sets contribute zero to the ordinary boundary integral as well. To justify that detail, if a prefix lies in the product interior and its nonnegative continuous slice has integral zero, the slice vanishes everywhere on the closed remaining product by continuity. The prefix law is absolutely continuous and boundary-null.

Set J_k=E int h_C log h_C d mu for 0≤k≤m-1. From (2) and the law of total expectation,

    0 ≤ J_k ≤ log C0 + n E log^+(r/d(X_1)).
    
The expectation on the right is bounded by the layer-cake integral and (1) applied to the first marginal:

    E log^+(r/d(X_1)) ≤ int_0^infty A[b exp(-t)+(C0/2)exp(-2t)] dt
                         = A[b+C0/4].

Thus J_k≤M=log C0+n A(2+C0/4), uniformly in m,k,F. Entropies and chain-rule differences are finite: the positive part is controlled by (2), and t log t is bounded below for t≥0. Given a prefix, the KL divergence of its two-coordinate conditional law q_(C,2) from h_C x h_C is well-defined, because the joint law vanishes almost everywhere where either marginal is zero. Its mean equals J_(k+1)-J_k: disintegrate the second coordinate given the first, use symmetry of the two marginals, and cancel the two integrals of log h_C. In particular J_k is nondecreasing. More generally the expected block divergence is

    D_k(L) := E KL(q_(C,L) || h_C^tensor L)
            = sum_(j=0)^(L-1) (J_(k+j)-J_k),      0≤k≤m-L.               (3)

This follows by the chain rule, since each single conditional density after observing j more coordinates has entropy average J_(k+j), and all L marginals given C equal h_C. No bound on joint entropy separate from the chain rule is needed; all terms are finite. Summing each difference J_(k+j)-J_k over 0≤k≤m-L yields at most j M, by telescoping nonnegative increments (each increment is counted at most j times). Consequently some deterministic k has

    D_k(L) ≤ kappa := M L(L-1)/(2(m-L+1)).                              (4)

Fix such k. The expected two-coordinate divergence is at most kappa by (3), and E ||q_(C,L)-h_C^tensor L||_1 ≤ sqrt(2 kappa) by Pinsker and Jensen. This works with continuous conditioning, without discretizing K or losing a logarithm. The uniform entropy bound (2) and the geometric collar control (1) are what make the decoupling effective.

## 2. Hellinger smoothing and positive log-convexification

For a fixed prefix, abbreviate h=h_C, q=q_(C,2), D=KL(q||h x h). Choose 0<delta≤1/2, t=1-delta, eta=r delta/2, tau>0. Average h over a Euclidean ball of radius eta centered at x and call the result h_eta(x), for x∈tK. Similarly average q over the independent product of two such balls, obtaining q_eta(x,y). The balls lie inside K by the inball margin. Both averaged functions remain convex; q_eta is jointly convex and symmetric. By Jensen h_eta(x)≥h(x).

For every measurable A'⊂K², the reverse triangle inequality in L²(A') gives

    |sqrt(int_A' q d mu²)-sqrt(int_A' h x h d mu²)| ≤ sqrt(D).           (5)

Indeed int (sqrt(q)-sqrt(h x h))²≤D by t log t-t+1≥(sqrt(t)-1)² for t≥0, including zero-density conventions. Taking A' to be a product of the averaging balls, whose mu² mass is [omega_n eta^n/V]², gives the uniform bound

    |sqrt(q_eta(x,y))-sqrt(h_eta(x)h_eta(y))| ≤ e,
    e := C0 (2/delta)^n sqrt(D).                                        (6)

This is the crucial improvement over smoothing an L1 error, which would cost delta^(-2n). In particular, for z=(x+y)/2 the joint convexity and symmetry of q_eta imply q_eta(z,z)≤q_eta(x,y). Applying (6) at both locations yields

    h_eta(z) ≤ sqrt(h_eta(x)h_eta(y))+2e.

Since sqrt((a+tau)(b+tau))≥sqrt(ab)+tau for a,b≥0, the continuous function ell=log(h_eta+tau) on tK satisfies

    ell((x+y)/2) ≤ (ell(x)+ell(y))/2 + 2e/tau.                          (7)

For completeness, a continuous function ell on a compact n-dimensional convex body satisfying midpoint convexity with additive defect d has a finite convex envelope psi with ell-2nd≤psi≤ell. For dyadic weights, successive midpoint interpolation between an endpoint and the point with doubled fractional weight bounds the error for two points by d(1+1/2+... )≤2d. Continuity extends to every real weight. Induction on the number of points gives error≤2nd for a convex combination of at most n+1 points. The infimum defining the convex envelope can be restricted to at most n+1 points: any longer combination with positive weights has an affine dependence, along which the weights can be changed to preserve their sum and barycenter while not increasing the weighted ell value, until a weight becomes zero. Compactness of the remaining feasible combinations gives the asserted envelope. This elementary nonsharp bound suffices.

Apply that result with d=2e/tau, set W=4n e/tau, and define the positive log-convex test H(x)=exp(psi(t x)) for x in K. Its interior values and boundary radial traces obey

    exp(-W)(h_eta(t x)+tau) ≤ H(x) ≤ h_eta(t x)+tau                    (8)

in the interior, and the upper bound holds for traces by continuity of h_eta. The finite bounded convex envelope is continuous in the interior; the radial limits exist by convexity. Thus H is admissible even if the envelope is not continuous at some boundary points. The construction is measurable in the prefix: off its zero-density set the conditional h varies continuously in the uniform norm with the prefix (F is continuous on a compact set); averaging, adding tau, logarithm and the envelope preserve continuity in the uniform norm, the last because its defining infima are 1-Lipschitz in the input uniform norm. Radial boundary integrals are measurable by radial limits.

The smoothing has controlled cost at the actual boundary, not just at an interior surface. For any x∈K and |z|≤eta,

    h(t x+z) ≤ t h(x)+delta h(z/delta) ≤ t h(x)+delta C1.

The last bound is Jensen on an interior ball of radius r/2, since |z/delta|≤r/2. It follows that

    int h_eta(t x) d mu ≤ t+delta C1 ≤ 1+C1,
    int H ds ≤ t b_h+delta C1+tau.                                     (9)

Also by Jensen and change of variables, int h_eta(t x) d mu≥int h(t x) d mu≥1-A(delta b_h+delta² C0/2). Combining (8), exp(-W)≥1-W, and (9) gives

    int H d mu ≥ 1-A(delta b_h+delta² C0/2) - W(1+C1).                (10)

A useful stronger approximation is

    ||H-h||_1 ≤ tau + W(1+C1) + 2 delta C1 + A(delta b_h+delta² C0/2).
                                                                            (11)

To see this, first ||H-h_eta(t ·)||_1≤tau+W int h_eta(t ·) d mu, using (8) and the inequality 1-exp(-W)≤W. The positive part of h_eta(t ·)-h is pointwise ≤delta C1; its signed integral is bounded below by the negative collar mass as above. Therefore its L1 norm is at most 2 delta C1 plus the collar bound. This proves (11). All estimates hold for each prefix without a Markov exceptional-set argument.

## 3. Effective rate and finite mixture

Because gamma is the infimum of normalized boundary-to-volume ratios for positive log-convex tests, gamma int H d mu≤int H ds. Average (9)-(10) over prefixes and use E b_h=b and E e≤C0 (2/delta)^n sqrt(kappa) from (4),(6). Since gamma≤1 and b≤2,

    gamma-b ≤ delta[C1+A(2+C0/2)] + tau
              +4n(1+C1) C0 (2/delta)^n sqrt(kappa)/tau.                 (12)

Take L=2, kappa=M/(m-1), and delta=tau=(1/2)(m-1)^[-1/(2n+4)]. Then the last term is a constant times (m-1)^[-1/(2n+4)], as are the others. One explicit sufficient constant is

    C_K = [C1+A(2+C0/2)+1]/2
           + 4n(1+C1) C0 2^(2n+1) sqrt(M).                            (13)

Using a minimizing sequence F for the capacity dual proves the upper inequality in E. The lower inequality is the product test bound alpha(K^m)≤m Gamma. In particular the proof supplies an explicit rate directly, without invoking the qualitative limiting compactness in A5. For m=1 use the trivial gamma-alpha/beta≤1. Rescaling gives a corresponding normalized-cap bound
0≤m Lambda(K^m)-1/Gamma≤beta C_K (m-1)^[-1/(2n+4)]/[alpha(K) Gamma(K)],
using alpha(K^m)/m≥alpha(K)>0.

For general L with L(L-1)/(m-L+1)≤1, take delta=tau=u/2. Then sqrt(kappa)=sqrt(M/2) u^(n+2), so (11) gives E ||H-h||_1≤C_K' u. Set N_H=int H d mu>0 and p_H=H/N_H. Since ||H-p_H||_1=|N_H-1|≤||H-h||_1, E ||p_H-h||_1≤2 C_K' u. Also (9),(10) give E Delta_H≤(b-gamma)_++C_K' u where Delta_H=int H ds-gamma N_H≥0. To bound the mean **normalized** excess, we must handle small N_H: on N_H≥1/2, Delta_H/N_H≤2 Delta_H. On N_H<1/2, rather than normalizing H use the constant density p=1, whose excess 1-gamma≤1. This exceptional event has probability≤2 E |N_H-1|≤2 C_K' u. Thus the modified probability-normalized positive log-convex p has

    E ||p-h||_1 ≤ 6 C_K' u,     E(int p ds-gamma) ≤ C_K''[(b-gamma)_+ + u].  (14)

The L-coordinate marginal of F is E q_(C,L). For any normalized densities p,h the telescoping product identity yields ||p^tensor L-h^tensor L||_1≤L ||p-h||_1. Combining (4), Pinsker, and (14), it differs from E p^tensor L by at most sqrt(2 kappa)+6 C_K' L u≤C_K'' L u. For u=1, use the constant density mixture; distance≤2 and excess≤1, so enlarge C_K''. This proves F.

## 4. A quantitative invariant-truncation lemma

We now prove G without assuming strict residual domination. Write mu_*=h_* mu and nu_*=h_* s/gamma, with density upper bound B_mu and positive lower bound b_nu relative to mu and s respectively. These constants exist since h_* is a positive exponential of an affine function on compact K. Given a normalized positive log-convex h, put f=h/h_*. It is positive log-convex, E_mu* f=1, and

    Delta=E_nu* f-E_mu* f=(int h ds-gamma)/gamma≥0.

The convex-order hypothesis supplies a martingale (X,Y) with laws mu_*,nu_* (Strassen, compact body). Radial traces may be used for f at Y: its closed convex extension on K has those traces, and integrability is given. The square root of f is also positive log-convex and convex. Conditional Jensen for sqrt(f) gives E[sqrt(f(Y))|X]≥sqrt(f(X)); hence

    E(sqrt(f(Y))-sqrt(f(X)))² ≤ Delta.
    E|f(Y)-f(X)| ≤ sqrt(Delta)(sqrt(1+Delta)+1).                        (15)

The second inequality is Cauchy-Schwarz, with ||sqrt(f(Y))+sqrt(f(X))||_2≤sqrt(1+Delta)+1. If Delta≥1, the desired probability-density L1 bound is trivial (≤2). Assume Delta≤1 and let epsilon=3 sqrt(Delta); then (15) is bounded by epsilon.

For every z≥0 let g=(f-z)_+. It is nonnegative convex, its trace is the same truncation of the trace of f, and 0≤E_nu* g-E_mu* g≤epsilon, since truncation is 1-Lipschitz and Jensen gives the first inequality. In ordinary normalization, for every such g,

    int g ds ≤ (B_mu/b_nu) int g d mu + epsilon/b_nu.                   (16)

Choose a fixed 0<delta0≤1/2 with A delta0(B_mu/b_nu+C0/2)≤1/2. Let z=max_( (1-delta0)K ) f, attained at x_0 on this interior compact. For g=(f-z)_+, g vanishes on (1-delta0)K. Apply the homogeneous collar estimate (1) to g, using g(0)≤C0 int g d mu and (16). Absorbing the volume coefficient yields

    int g d mu ≤ 2 A delta0 epsilon/b_nu.                              (17)

At y=(1+delta0/2)x_0, which lies in (1-delta0/2)K, convexity along the ray gives f(y)≥f(0)+(1+delta0/2)(z-f(0)), since x_0 is a convex combination of y and 0. Thus g(y)≥(delta0/2)(z-f(0)). The point y has an interior ball of radius r delta0/2, so Jensen bounds g(y)≤C0 (2/delta0)^n int g d mu. In particular z-f(0)≤C_(K,a) epsilon. Together with (17) this gives int (f-f(0))_+ d mu≤C_(K,a) epsilon.

The negative deviation is controlled by reflection into the inball. Set lambda=r/(2R)>0. For every interior x the point -lambda x lies in the interior, and convexity at 0 implies

    lambda (f(0)-f(x))_+ ≤ (f(-lambda x)-f(0))_+.

Integrate and change variables to obtain int (f(0)-f)_+ d mu≤lambda^[-(n+1)] int (f-f(0))_+ d mu. Therefore ||f-f(0)||_(L1(mu_*))≤C_(K,a) epsilon. The normalization E_mu* f=1 shows |f(0)-1|≤this norm, so ||h-h_*||_1=||f-1||_(L1(mu_*))≤C_(K,a) sqrt(Delta). Absorb the fixed gamma>0 factor to prove the first assertion of G. This argument also proves rigidity directly at Delta=0. It is not necessary to know how the chosen martingale moves individual fibers.

Apply this estimate to the mixture p in (14) and Jensen:

    E ||p-h_*||_1 ≤ C_(K,a) sqrt(E(int p ds-gamma))
                 ≤ C_(K,a)' sqrt((b-gamma)_+ + u).

Use the L-fold telescoping bound and Theorem F. Since u≤1 and Lu≤L sqrt(u), the stated G follows. This completes the proof.

## 5. Scope, provenance, next obligations

This is a new effective upper deficit and finite quantitative mixture/stability theorem, not a reproof of the earlier limit or a count of the Steinerberger original. The proof uses standard chain-rule KL, Pinsker, the Hellinger inequality, and approximate convex-envelope stability (the latter has sharper classical constants; see Dilworth–Howard–Roberts, Advances in Mathematics 148 (1999), 1–43, DOI 10.1006/aima.1999.1836). The new combination is the dimension-dependent rate obtained from convex collar entropy control, continuous conditional decoupling, Hellinger rather than L1 smoothing, and log-convexification with a genuine boundary estimate. The invariant-truncation estimate strengthens A7's earlier qualitative rigidity proof via square-root Jensen. A bounded targeted search on 2026-12-06 found classical approximate convexity stability, but no matching boundary capacity tensor-power quantitative rate; priority not exhaustively assessed. All arguments are analytic; no Lean kernel verification claimed. Sharp second-order asymptotics, possible dimension-independent rate, and general nonaffine optimizer structure remain open. Independent review invited.
