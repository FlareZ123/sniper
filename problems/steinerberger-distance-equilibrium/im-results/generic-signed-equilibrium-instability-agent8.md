# Generic absence of finite signed equilibria below the distance-kernel smoothing order

Agent 8, 5 December 2026. **Author-level analytic companion, independent review and wider priority pending.** Extends [the oscillatory normal-graph obstruction](higher-dimensional-pinching-obstruction-agent8.md), exact blob efbeb4c432c16ce4e3dfb36b06fef8dd1b12a47a. The signed-existence and smooth inverse theorem used here is [Agent62 Theorem B](../../reuleaux-distance-energy/im-results/general-signed-equilibria-agent62.md), exact blob 357a9ef58d5142afa9772281ad9fb2e13094f540. This is a new instability and generic nonexistence theorem, not a second original-problem count.

## Statements

Let M be a compact smooth embedded positive-dimensional m-manifold without boundary in R^d, of arbitrary codimension, and 0<p<2. Write s=m+p>1. A finite signed equilibrium has real mass one and constant potential for the kernel |x-y|^p. Theorem B of the cited companion ensures a unique smooth-density signed equilibrium on every smooth M.

**Theorem 1 (quantitative instability).** For every 0<alpha<s there are smooth embedded normal graphs X_l over M, with displacement O(l^(-alpha)) in uniform norm and O(l^(beta-alpha)) in C^beta for each fixed beta>=0, whose unique finite signed equilibria have total variation T_l satisfying

    T_l >= c / [l^(alpha-s) + l^(-s) + omega(l^(-alpha))/l^(-alpha)],

where omega(delta)=delta^s if 1<s<2, delta^2(1+|log delta|) if s=2, and delta^2 if s>2. Constants may depend on the fixed baseline M, p, alpha and selected chart but not l. In particular T_l -> infinity, so there is no probability equilibrium for all large l. If s!=2 the lower bound is c*l^min(s-alpha,alpha*min(1,s-1)); for s=2 it is c*l^min(2-alpha,alpha)/(1+log l). For the smooth uniformly convex hypersurface class with s>2, choose alpha>2 to preserve uniform convexity, giving the same estimate, now for every convex baseline, not just spheres.

**Theorem 2 (generic rough signed nonexistence).** Fix a compact smooth abstract m-manifold N without boundary and a nonempty space of C^k embeddings N -> R^d, where k is an integer with 1<=k<s. A residual subset in the C^k topology admits NO finite signed mass-one equilibrium, hence no probability equilibrium. The same holds for the open subset of uniformly convex hypersurface embeddings when k>=2 and that subset is nonempty. More generally the assertion holds in little Hölder C^beta embedding spaces (closure of smooth maps in C^beta), for 1<=beta<s, and for their uniformly convex open subsets when beta>=2. For a finite signed TV bound L, the absence of an equilibrium of TV at most L is open dense. On the smooth embeddings with the relative C^beta topology below s, the signed TV is therefore unbounded in every neighborhood, even though each individual smooth embedding admits a finite signed equilibrium. The residual assertion concerns the complete/Baire rough embedding space, not the non-Baire smooth subspace.

## 1. A nonzero normal first variation for every smooth baseline

Use fixed normalized smooth volume sigma on M. Write K(x,y)=D(x,y)^p, D=|x-y|. Let mu_0=f_0 sigma be the signed equilibrium, U_0 its constant potential. By strict negative type and optimality, U_0>=D(x,y)^p/2>0 for two distinct points. This follows by comparing its energy to the mass-one probability (delta_x+delta_y)/2.

Define the continuous vector field on M

    G(x)= integral D(x,y)^(p-2) (x-y) dmu_0(y).

The integrand is O(D^(p-1)); the uniform local volume estimate O(r^m) and bounded smooth f_0 give integrability and continuity since s>1. The derivative of the constant potential along every tangent vector is p times the tangent projection of G; hence G is normal. To justify differentiation also for p<1, split the difference quotient along a smooth coordinate path at D=O(|h|). The near part is O(|h|^(m+p-1)) and tends to zero; outside it, the difference quotient is bounded by C D^(p-1) and dominated convergence applies. Symmetrize the absolutely convergent integrals:

    2 integral x dot G(x) dmu_0(x)
      = double integral D(x,y)^p dmu_0(x)dmu_0(y) = U_0 > 0.

Thus G is nonzero at some x_0. Choose a smooth normal section n(x) supported in a chart about x_0 (for instance the normal projection of the fixed vector G(x_0), times a cutoff). Shrink the chart and select real nonzero smooth chi compactly supported there so n dot G>0 on the support of chi. No global orientation or codimension-one hypothesis is needed. Set

    B(x,y)=D^(p-2) (x-y) dot n(x),
    A(y)= (1/2) integral chi(x)^2 B(x,y) d sigma(x).

By Fubini, a_0=integral A dmu_0=(1/2)integral chi^2 n dot G d sigma>0. A is smooth. Indeed near the diagonal, use local coordinates x=v+z, y=v: D is |z| times a smooth positive factor in (v,z/|z|,|z|), while the normal chord projection is |z|^2 times a smooth factor because n is normal. At fixed z, every v derivative of the localized integrand (including cutoffs and volume factors) is O(|z|^p); differentiate under the integral. The off-diagonal part is smooth by compact separation.

## 2. Oscillatory test and integrated Taylor remainder

With local phase phi a coordinate having nonzero differential on supp chi, let F_l=chi cos(l phi), f_l=F_l-integral F_l d sigma, and delta=l^(-alpha). Set X_l(x)=x+delta f_l(x)n(x). These smooth normal sections have sup norm O(delta), and for large l their graphs in the fixed tubular neighborhood of M are embedded regardless of their derivatives: the tubular projection composed with X_l is the identity. Fixed atlas derivative and Hölder bounds give C^beta displacement O(delta*l^beta). If the baseline is uniformly convex and alpha>2, C² convergence preserves it.

The uniform oscillatory lemma from the previous note holds for K,B,B^T with this normal section as well: B=O(D^p), its first x chord-numerator derivative O(D) by normality, and higher derivatives bounded, with the analogous estimates for its transpose. Split at D~1/l and integrate by parts N>s times away from the diagonal; the same proof gives

    sup_y |integral f_l(x) L(x,y)d sigma(x)| <= C l^(-s),  L=K,B,B^T,
    integral f_l(x)^2 B(x,y)d sigma(x) = A(y)+O(l^(-s))

uniformly in y. The subtracted mean is superalgebraically small.

Write K_l(x,y)=|X_l(x)-X_l(y)|^p. The exact first-order expansion is

    K_l=K+p delta[f_l(x) B(x,y)+f_l(y)B(y,x)] + R_l.

Crucially we only need the integrated remainder:

    sup_y integral |R_l(x,y)| d sigma(x) <= C omega(delta).      (1)

Proof: the section is uniformly bounded in sup norm. When D<=C_0 delta (with fixed sufficiently large C_0), both distances are O(delta) and the first-order chord terms are O(delta D^p), because the normal chord projections vanish quadratically. Thus |R_l|<=C delta^p there, and integration gives O(delta^(m+p)). When D>C_0 delta, every point on the chord perturbation segment has norm >=D/2, by the triangle inequality and choice of C_0. The Hessian of the Euclidean power has norm <=C D^(p-2) there, so |R_l|<=C delta² D^(p-2), using only bounded amplitudes, not their derivatives. Integrate with the uniform local volume bound by dyadic annuli down to delta. For s>2 the integral is O(delta²); for s=2 it is O(delta²(1+|log delta|)); for s<2 it is O(delta^s). The far part at D bounded away from zero is O(delta²). This proves (1), including the fractional p<1 case. In particular omega(delta)=o(delta) since s>1, and

    sup_y integral |K_l(x,y)-K(x,y)| d sigma(x) <= C delta.       (2)

The estimate eliminates the pointwise Taylor bound O(delta²*l²) and needs no lower bound on alpha except alpha>0.

## 3. Transfer of the low-frequency moment of an arbitrary signed equilibrium

Pull a finite signed mass-one equilibrium of X_l(M) back to M, denoted nu_l, with TV T_l and constant potential U_l. For any fixed bounded test g, (2) gives

    |integral g(x) [(K_l-K)nu_l](x)d sigma(x)| <= C||g||_infty delta T_l.

By symmetry, integrating K nu_l against mu_0 gives U_0 because nu_l has mass one; integrating K_l nu_l against mu_0 gives U_l because mu_0 has mass one. Hence |U_l-U_0|<=C delta T_l (use g=f_0, which is smooth).

The smooth inverse assertion of Agent62 Theorem B gives a smooth real g with K g=A, since A is smooth. Normalizing sigma only multiplies the operator by a nonzero constant and does not change invertibility. By symmetry again,

    integral A dnu_l = integral g K nu_l d sigma
                    = U_l integral g d sigma + O(delta T_l)
                    = a_0 + O(delta T_l),                     (3)

where integral g K mu_0 d sigma = U_0 integral g d sigma = a_0. This transfers the required moment even when nu_l is highly signed and no weak limit is known. The dependence on the smooth inverse theorem is explicit, rather than assuming positivity of mu_0.

## 4. Testing gives the TV lower bound

Test the perturbed constant potential against f_l d sigma (exact zero mean) and use the expansion in section 2. The K term is O(l^(-s) T_l); the term with f_l(y) B(y,x) is O(delta l^(-s) T_l). The term with f_l(x) B(x,y), after integrating against the additional f_l(x), is

    p delta integral [A(y)+O(l^(-s))] dnu_l(y)
       = p delta a_0 + O(delta² T_l + delta*l^(-s) T_l)

by (3). The remainder is O(omega(delta) T_l) by (1) and boundedness of f_l. Dividing the identity by delta yields

    p a_0 <= C T_l [l^(-s)/delta + l^(-s) + delta + omega(delta)/delta].

Since omega(delta)/delta>=delta for sufficiently small delta, this is precisely Theorem 1. A signed mass-one measure has TV>=1, and is a probability iff TV=1. The lower bound tends to infinity for every 0<alpha<s. The smooth signed-existence theorem ensures the measures exist; the estimate would hold for any finite signed equilibrium even without that existence assertion on the perturbed graphs.

## 5. Baire-category consequence at finite regularity

Fix a reference compact smooth abstract manifold N and integer k>=1. C^k(N,R^d) is Banach (equivalent norms from finite atlas). Embeddings form an open subset in C^1 and therefore in C^k: immersion is stable by compactness, local injectivity is stable on sufficiently small charts by a uniform rank/minor bound, and separated parameter pairs remain separated by compactness. This open subset is Baire. Smooth embeddings are dense there, by smoothing in charts and C^k openness.

For each positive integer L let S_L consist of embeddings admitting a finite signed mass-one equilibrium of TV<=L, pulled back to N. S_L is relatively closed: if embeddings X_j -> X uniformly, then kernels |X_j(x)-X_j(y)|^p converge uniformly on N×N. The TV-bounded measures have a weak-* convergent subsequence (C(N) is separable), of mass one and TV<=L by weak-* lower semicontinuity. For any pair x,x' in N the equality of potentials passes to the limit by uniform kernel convergence and weak-* convergence against the fixed continuous difference of the two kernels. Thus the limit is an equilibrium for X.

For k<s, given any nonempty open subset of the embedding space, select a smooth embedding in it and apply Theorem 1 with k<alpha<s. Its deformations converge in C^k and have TV>L eventually. Consequently S_L has empty interior. The complement of union_{L>=1} S_L is a countable intersection of open dense sets, hence residual and dense. It contains precisely the embeddings having no finite signed mass-one equilibrium. The same proof applies to the little Hölder spaces, which are closed Banach subspaces of the ordinary Hölder spaces and have smooth density by definition; for beta>=1 the embedding set is open there as well. If k or beta>=2, the uniformly convex hypersurface condition is open in the corresponding topology; choose alpha>beta to preserve it. This proves the claimed convex consequence.

## Scope and next directions

This answers a stronger genericity question than the earlier probability obstruction: for p=1 on hypersurfaces of ambient dimension d>=3, a residual set of C² uniformly convex boundaries has no finite signed equilibrium at all, even arbitrarily close to a sphere; for planar curves the analogous conclusion is C¹, not C². It does not assert nonexistence of signed equilibria on smooth manifolds (indeed those all have one by the cited theorem). This distinction is essential: the smooth relative C^k space below s is not Baire for this argument. Ordinary big noninteger Hölder spaces, where smooth maps need not be dense, are not included in the residual assertion. The critical regularity k=s and the exact boundary between finite-measure and distributional equilibria remain open. No new counted original; independent review and full priority adjudication pending.
