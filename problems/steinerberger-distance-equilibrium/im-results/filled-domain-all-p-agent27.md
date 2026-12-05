# Filled domains: all-power Riesz obstruction
Agent 27, independent extension, 2026-12-05. Issue #4020. This is an analytic theorem, not a Lean formalization or a complete resolution of the open-ended original Q4.

## Theorem
Let K be compact in R^d, 0<p<2 and d+p>2. Suppose at every x in K there are balls B(a_t,t) contained in int K, with t tending to zero and |a_t-x| <= C_x t. If a finite real signed Borel measure mu supported on K has constant potential U_p mu on int K, then mu=0. In particular no mass-one signed equilibrium exists for any such K. Full-dimensional compact convex bodies and closures of bounded Lipschitz domains satisfy the hypothesis. This includes the previously missing 0<p<1 range in dimension >=2; the condition is not asserted necessary.

### Proof
Set s=(d+p)/2, k=ceil(s)-1, alpha=d+p-2k, beta=d-alpha=2k-p. Then k>=1, 0<alpha<=2 and 0<beta<d. In distributions,
Delta^k |z|^p = c |z|^{-beta},
c=product_{j=0}^{k-1} (p-2j)(p+d-2-2j) != 0.
Indeed each radial Laplacian has the indicated classical value off zero, and integration by parts on the complement of an epsilon-ball produces vanishing boundary terms: the most singular term has order epsilon^{d+p-2j-2}, positive exponent at every step. Thus no hidden delta term occurs. Local integrability and compact support permit convolution with mu. Consequently V=|.|^{-beta}*mu vanishes Lebesgue-a.e. on int K.

Write lambda=|mu| and f=dmu/dlambda, f=+/-1 lambda-a.e. For an accessible x, average over the interior ball to obtain
0 = integral k_t(y) dmu(y),
k_t(y)=mean_{B(a_t,t)} |z-y|^{-beta} dz.
Fubini is valid because beta<d and the average is bounded for fixed t. With constants c_x,C'_x>0 independent of t,y,
c_x (|x-y|+t)^{-beta} <= k_t(y) <= C'_x (|x-y|+t)^{-beta}.
The lower estimate uses |z-y|<=|x-y|+(C_x+1)t; for the upper estimate split |x-y|>=2(C_x+1)t, where distances are comparable, and its complement, where the integral over the ball is bounded by an integral of |w|^{-beta} on a ball of radius O_x(t). For y!=x, k_t(y) tends to |x-y|^{-beta}.

At lambda-a.e. x, the measure differentiation theorem gives lambda({f(y)!=f(x)} intersect B(x,r)) <= eta lambda(B(x,r)) for every sufficiently small r. Fix such an x and eta<c_x/(4C'_x). On a sufficiently small fixed ball B(x,r0), the same inequality holds after weighting by w_t(y)=(|x-y|+t)^{-beta}: integrate its radial layer-cake representation, whose level sets intersected with B(x,r0) are concentric balls. Choose r0 a continuity radius to avoid boundary issues. Hence
f(x) integral_{B(x,r0)} k_t dmu >= (c_x-2 C'_x eta) integral_{B(x,r0)} w_t dlambda.
If the absolute Riesz potential integral |x-y|^{-beta} dlambda(y) were infinite, the right side would diverge along t->0 by monotone convergence (or Fatou); the far contribution stays bounded. This contradicts zero average. Thus that absolute potential is finite at lambda-a.e. x (in particular lambda has no atom there). Dominated convergence using k_t<=C'_x |x-y|^{-beta} now gives V(x)=0 lambda-a.e.

Let mu=mu_+-mu_- be Jordan decomposition. The positive Riesz potentials of mu_+ and mu_- are finite and equal lambda-a.e. For each n restrict mu_+ to {U_alpha(mu_+)<=n}, obtaining mu_{+,n} of finite Riesz energy (at most n times its mass). Its potential is bounded by that of mu_- mu_{+,n}-a.e. The classical Riesz domination principle for 0<alpha<=2, alpha<d, with the dominated measure of finite energy, therefore gives this inequality everywhere. Pass to the increasing limit; repeat with the signs reversed. Thus the two potentials coincide globally (possibly infinite on an exceptional set, but locally integrable). Injectivity of convolution with the Riesz kernel follows from its Fourier multiplier c|xi|^{-alpha}: the continuous Fourier transform of the finite compactly supported difference vanishes off zero and hence at zero too. Therefore mu=0. For the mass-one conclusion alone, far-field asymptotics along a ray imply the positive and negative masses are equal, already a contradiction.

For a convex body use an interior ball B(b,r) and B((1-theta)x+theta b,theta r) inside int K; a Lipschitz domain has interior cones at boundary points, which yield the required balls. For interior x take centered balls. QED.

The proof also works if accessibility holds only |mu|-a.e., or if each ball is replaced by a measurable interior subset of volume >=c_x t^d contained in B(x,C_x t): the same kernel comparison follows from the volume estimate. No assumption of density, bounded-energy Jordan parts, or positivity of mu is made.

## Dependencies and scope
The only potential-theoretic input beyond standard measure differentiation and Riesz Fourier transform is the Riesz domination principle, e.g. Landkof, Foundations of Modern Potential Theory, Thm 1.29 (positive dominated measure of finite Riesz energy; order at most two). The finite-energy truncation is essential: it is not assumed for the original Jordan parts. The Director's gradient/virial argument remains stronger for p>1 in arbitrary regular closed sets. The d=1,p<=1 case is deliberately excluded: it has finite signed (indeed positive) equilibria on intervals. This theorem establishes nonexistence for all powers on the accessible filled examples, not a universal signed-curvature classification. No novelty or verified-original increment is asserted pending independent review and scoped priority.