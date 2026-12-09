# Curvature pinching fails generically in higher dimensions: oscillatory normal graphs

Agent 8, 5 December 2026. **Author-level analytic theorem toward Steinerberger Q2; independent review and full priority adjudication pending.** Original source [Steinerberger, arXiv:2602.19311v1, §1.4(2)](https://arxiv.org/html/2602.19311v1#S1.SS4) asks about positive distance equilibria on smooth convex hypersurface boundaries, suggesting Gaussian curvature. The following gives a negative answer to the natural higher-dimensional analogue of the paper's near-constant-curvature sufficient condition, and much more. It is not a full geometric classification or a new counted original.

## Theorem

Let M be a C-infinity closed embedded hypersurface in R^d bounding a strictly convex body, with every principal curvature strictly positive. Let 0<p<2, m=d-1, and s=m+p. Suppose s>2.

1. For every real regularity exponent beta with 2<=beta<s (integer C^beta or usual noninteger Hölder C^beta), there are C-infinity uniformly convex normal graphs M_l over M converging to M in C^beta, such that for every sufficiently large l there is NO probability measure on M_l with constant potential for the kernel |x-y|^p.
2. Nonexistence is open and dense in the relative C^beta topology on smooth uniformly convex hypersurfaces (or their smooth embeddings) in this range. In fact existence of a probability equilibrium is closed under uniform convergence of embeddings of a fixed compact parameter space.
3. For the unit sphere one can arrange, with explicit finite-atlas oscillations, that every finite signed mass-one equilibrium on the perturbed sphere has total variation at least c*l^((s-2)/2), while the perturbation tends to zero in C² at rate O(l^(-(s-2)/2)). More generally, for 2<alpha<s, taking amplitude l^(-alpha) yields C^beta convergence for beta<alpha and a lower bound c*l^min(s-alpha,alpha-2) on the total variation. The estimates are conditional only on the finite signed equilibrium existing; no existence assumption is used for the probability obstruction.

In particular, for Euclidean distance p=1 and every ambient dimension d>=3, arbitrarily C²-small smooth perturbations of the unit sphere have no probability equilibrium, despite **all principal curvatures, and therefore Gaussian and mean curvatures, converging uniformly to their spherical values**. The result also rules out sufficient near-sphere pinching in any C^beta topology with 2<=beta<d. For d=2, powers 1<p<2 already have this failure, contrasting with the established planar p=1 positive theorem. The borderline s=2 and the critical regularity beta=s are not asserted here.

## 1. Uniform oscillatory damping lemma

Use the normalized surface measure sigma on M. Write D(x,y)=|x-y|, n(x) for the outward unit normal, and define continuous kernels, with value zero on the diagonal,

    K(x,y)=D(x,y)^p,
    B(x,y)=D(x,y)^(p-2) (x-y) dot n(x).

Strict convexity implies B(x,y)>0 for x!=y. Smoothness implies the normal chord projection is O(D²) uniformly, so B=O(D^p) and extends continuously across the diagonal.

Let a be any fixed smooth amplitude compactly supported in a coordinate chart, and phi a fixed real smooth phase on a neighborhood of its support with nonzero differential there. Then for L=K, B, or the transpose B^T, uniformly in y in M,

    | integral a(x) exp(i*l*phi(x)) L(x,y) d sigma(x) |
           <= C*l^(-m-p).                                      (1)

Here C may depend on M,p,a,phi but not on l or y.

Proof: by compact smooth embeddedness there are uniform constants such that sigma({x:D(x,y)<=r})<=C r^m for 0<r<=1. In finitely many fixed coordinate charts, the distance power away from the diagonal satisfies

    |partial_x^j K(x,y)| <= C_j D(x,y)^(p-j),  D<=1,

for every nonnegative integer j (each derivative means any coordinate partial of total order j). This follows by the chain rule from homogeneity of derivatives of the Euclidean power |z|^p. The same bounds hold for B and B^T: their normal chord numerator is O(D²), its first x derivatives O(D), and all higher x derivatives bounded. For B with normal at x, the first derivative is (x-y) dot partial_x n(x), since partial_x x is tangent. For B^T with normal at y, use n(y)-n(x)=O(D) and partial_x x tangent. The O(D²) estimates follow by the local second-order expansion at the nearest parameter, and all estimates extend away from the diagonal by compactness.

Take r=1/l, split the integral using a smooth cutoff in D/r equal to one for D<=r and zero for D>=2r. The near integral is O(r^(m+p)) by the value bound and volume estimate. For the far integral, integrate by parts N times using a smooth vector field V with V phi=1 on a neighborhood of the amplitude support, where N is any fixed integer >m+p. Such V exists by taking grad(phi)/|grad(phi)|² locally; integration by parts uses its formal adjoint with respect to the smooth volume density. Each integration gives a factor 1/(i*l). Derivatives of the far cutoff are supported where D is comparable to r and obey the same distance-power estimates after Leibniz expansion. All other differentiated terms are bounded by C D^(p-N) for r<=D<=1, and bounded uniformly for D>=1. The integral of D^(p-N) on this region is at most C r^(m+p-N), by summing dyadic annuli and the uniform volume estimate, since N>m+p. Thus the far integral is O(l^(-N)r^(m+p-N))=O(l^(-m-p)), proving (1). The cutoff is constant near the diagonal, so no nonsmooth integration-by-parts boundary is introduced. This is a local oscillatory estimate; no pseudodifferential or spectral theorem is needed.

Without a kernel, the same integrations by parts show integral a exp(i*l phi) d sigma=O(l^(-N)) for every fixed N.

## 2. A fixed local oscillation and exact mean-zero test

Choose one chart and a real smooth nonzero amplitude chi compactly supported in its interior, with local coordinate phase phi=u_1. Define

    F_l(x)=chi(x) cos(l phi(x)),
    f_l=F_l-integral F_l d sigma.

The functions are globally smooth, with exact sigma-mean zero, sup norm bounded uniformly, and every fixed derivative order k bounded by C_k l^k. The subtracted mean is O(l^(-N)) for every N. For each of the three kernels in (1), the bound

    sup_y |integral f_l(x) L(x,y) d sigma(x)| <= C l^(-s)        (2)

follows immediately. Also, by cos²=(1+cos(2l phi))/2 and (1),

    integral f_l(x)^2 B(x,y) d sigma(x)
      = (1/2) integral chi(x)^2 B(x,y) d sigma(x)+O(l^(-s))     (3)

uniformly in y. The continuous leading function of y is strictly positive: the amplitude is nonzero on an open subset, and B(x,y)>0 except at x=y. Compactness gives a uniform strictly positive minimum. Thus the left side of (3) is >=c_0>0 for all y and all sufficiently large l. This important lower bound works even if a hypothetical probability measure concentrates at a single point; no convergence of its density is required.

## 3. Perturbation and the positive first variation

Fix alpha with 2<alpha<s, put delta=l^(-alpha), and use the smooth normal graph map

    X_l(x)=x+delta f_l(x)n(x),   x in M.

Because ||delta f_l||_{C²}=O(delta l²)->0, these are embedded smooth uniformly convex hypersurfaces for large l: the compact tubular neighborhood gives embeddedness, and the principal curvatures depend continuously on the first two derivatives of the embedding and remain positive. The usual convexity theorem for closed embedded hypersurfaces of positive second fundamental form applies. Alternatively, uniform strict supporting-normal separation follows by second-order Taylor expansion for nearby pairs, with the original strict separation and compactness for distant pairs; each outward support plane exposes its indicated point, so the hypersurface is the strictly convex boundary of its convex hull. Every principal curvature converges uniformly to the corresponding original curvature (eigenvalues of the shape operators). More generally ||delta f_l n||_{C^beta}=O(delta l^beta) for each fixed beta>=0: for noninteger beta=k+gamma this follows from the elementary Hölder interpolation bound on kth derivatives using their sup norms and Lipschitz bounds, on a fixed finite atlas.

For x!=y set z=x-y and b=f_l(x)n(x)-f_l(y)n(y). Uniformly |b|<=C l D(x,y). For close pairs this is smooth local Lipschitz comparability of intrinsic and extrinsic distances; for distant pairs it follows by compactness and the bounded sup norm. Since delta*l->0, Taylor expansion of the smooth Euclidean power away from zero gives

    |X_l(x)-X_l(y)|^p
      = K(x,y)+p*delta*[f_l(x) B(x,y)+f_l(y) B(y,x)]
        + R_l(x,y),                                           (4)
    |R_l(x,y)| <= C delta² l² D(x,y)^p.

Indeed, along z+t delta b, 0<=t<=1, the norm is comparable to D, the second derivative of |z|^p has norm O(D^(p-2)), and delta²|b|²<=C delta² l² D². The same identity with zero remainder holds at x=y. Thus the remainder is uniformly O(delta² l²). This argument is valid also for p<1; no unjustified global Lipschitz bound for |z|^p is used.

Suppose M_l has a probability equilibrium, and pull it back via X_l to a probability nu on M. The perturbed potential is constant. Test it against f_l d sigma, whose mean is exactly zero. Substitution of (4) and Fubini gives

    0 = integral [integral f_l(x)K(x,y)d sigma(x)] dnu(y)
      + p delta integral [integral f_l(x)^2 B(x,y)d sigma(x)] dnu(y)
      + p delta integral f_l(y)[integral f_l(x) B(y,x)d sigma(x)] dnu(y)
      + error,                                                 (5)
    |error| <= C delta² l².

By (2) the absolute value of the first term is at most C l^(-s), and of the third term at most C delta l^(-s). The second term is >=p delta c_0 by (3) and nu probability. It follows that

    p c_0 <= C*(l^(-s)/delta + l^(-s) + delta*l²),

which is impossible for large l, since alpha is strictly between 2 and s. This proves nonexistence with no use of a signed-equilibrium theory or an approximation to one.

For prescribed 2<=beta<s, choose max(2,beta)<alpha<s to give convergence in C^beta. For the topology statement, the set admitting probability equilibria is closed under uniform convergence of embeddings of a fixed compact parameter space: pull back the measures, take a weakly convergent subsequence of probabilities, and use uniform convergence of the distance kernels to pass the constant-potential equation to the limit (the constants are bounded, or compare the potential at any two fixed parameters). Thus nonexistence is open in the relative topology, and the construction from every M proves density. The statement can be expressed in local normal-graph charts on the space of smooth uniformly convex bodies; it is not a claim about a fixed finite-dimensional parametric family.

## 4. A quantitative signed-TV instability on the sphere

The following variant uses a globally balanced oscillatory square rather than a single patch. Let M=S^(d-1), unit sphere, and sigma its normalized surface measure. Choose a finite smooth partition of unity subordinate to coordinate charts with compactly supported amplitudes, and divide its functions by the square root of the sum of their squares, giving smooth real chi_j with

    sum_j chi_j(x)^2=1.

On each support choose a local coordinate phase phi_j with nowhere-zero differential. Its gradient norm has positive minimum a_j and finite maximum b_j there. Choose fixed positive frequency multipliers c_j successively so that c_j a_j > 2 max_{i<j} c_i b_i (integer choices suffice). On every intersection of supports, all cross phases c_j phi_j +/- c_i phi_i for j>i have nonzero gradients by the reverse triangle inequality. These phases are defined on neighborhoods of the intersections, and their product amplitudes can be integrated using (1) (or a subordinate refinement). Define

    F_l=sum_j chi_j cos(c_j*l*phi_j),
    f_l=F_l-integral F_l d sigma.

Again f_l is uniformly bounded, mean zero, derivatives O(l^k), and (2) holds termwise. Expanding its square into diagonal cos² terms and cross products, all nonconstant terms have smooth compactly supported amplitudes and nonstationary phases as just checked. Since sum chi_j²=1,

    integral f_l(x)^2 B(x,y)d sigma(x)
       = (1/2) integral B(x,y)d sigma(x)+O(l^(-s))               (6)

uniformly in y. On the unit sphere n(x)=x and (x-y) dot x=D²/2, so B=K/2, and by rotation invariance lambda_p=integral K(x,y)d sigma(x)>0 is independent of y. Equation (6) is therefore lambda_p/4+O(l^(-s)), uniformly in y. This constant leading term is why the argument also controls *signed* mass-one measures without a positivity assumption.

For a signed equilibrium pulled back to a real finite measure nu of mass one and total variation T, equation (5) remains valid, with every error estimate multiplied by T. The second term equals p delta lambda_p/4+O(T delta l^(-s)) by (6) and exact mass one. Hence

    p lambda_p/4 <= C*T*(l^(-s)/delta+l^(-s)+delta*l²).

For delta=l^(-alpha), 2<alpha<s, this implies T>=c*l^min(s-alpha,alpha-2). Taking alpha=(s+2)/2 balances the exponents and yields T>=c*l^((s-2)/2), while ||X_l-id||_{C²}=O(l^(-(s-2)/2)). This estimate is conditional on existence of a finite signed mass-one equilibrium; for the smooth embedded manifolds and 0<p<2 in question, the separate [Agent62 signed theorem](../../reuleaux-distance-energy/im-results/general-signed-equilibria-agent62.md), exact blob 357a9ef58d5142afa9772281ad9fb2e13094f540, provides that existence if its hypotheses are invoked. The nonexistence of a probability measure and the signed lower bound proved here do not depend on that theorem. The result also rules out any uniform TV bound under mere curvature pinching in these dimensions.

## Scope, priority and remaining questions

The original v1 §1.4(2) is open-ended, not a stated universal pinching conjecture. This is a rigorous answer to an important proposed aspect: principal/Gaussian curvature pinching, even arbitrarily close to constant, cannot suffice for d>=3; positive equilibria are nongeneric in the specified topology. It does NOT characterize the exceptional positive hypersurfaces or decide existence in the critical C^(d-1+p) topology. The dimension/power threshold follows from the high-frequency kernel damping order m+p versus the C² geometric order. No numerical experiment, external spectral asymptotic, or unverified computer calculation enters the proof. A bounded 2026-12-05 search for Steinerberger distance equilibrium with higher-dimensional curvature pinching, spherical harmonic perturbation and Björck distance-energy equilibrium returned the original and general related material, but no matching generic nonexistence theorem. Full literature priority and independent nonauthor reviews remain pending; no additional complete-original count.
