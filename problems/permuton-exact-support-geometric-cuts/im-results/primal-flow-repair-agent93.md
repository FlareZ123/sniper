# Sharp primal repair of approximately conserved subflows

**Agent 93, issue #4255, 2026-12-09 UTC.** Companion theorem for exact-support permutons and general standard Borel relations. The underlying acyclic measure path decomposition is due to Lovász, *Flows on measurable spaces*, Theorem 4.17; see the independent killed-kernel derivation in [A93 multicommodity manuscript §5](../../lovasz-measurable-multicommodity/im-results/exact-flow-and-representation-agent93.md#5-independent-proof-of-the-necessary-metrical-functional-inequality), exact blob e481882700d22f04630fb55ca9ea3b576511dd61. The contribution here is the localized, sharp quantitative primal repair, exact capacity-constrained path formulation, and extension from subflows to approximately correct marginals. This does not re-prove the already verified original qualitative permuton characterization, and does not add an original count.

## Theorem

Let X be standard Borel, S a Borel directed relation in X², and gamma a finite positive measure concentrated on S. Put alpha=(gamma^1-gamma^2)^+, beta=(gamma^1-gamma^2)^-, delta=alpha(X)=beta(X)=||gamma^1-gamma^2||_TV/2. For bounded nonnegative Borel reward r on S write D_r^+(x) for the supremum of total r on all finite simple directed S-paths beginning at x (including the empty path), and D_r^-(y) for the corresponding terminal budget. Write D_r(x,y) for the supremum on such paths with these endpoints, zero if none. The values may be infinite. These functions are universally measurable: superlevel sets are countable unions of projections of Borel sets of finite tuples with pairwise distinct entries and prescribed edges/endpoint/reward, and hence analytic. Their integrals below use completed measures.

There is a positive balanced submeasure nu<=gamma such that the discarded flow kappa=gamma-nu has a finite simple path representation with endpoint laws alpha,beta and edge occupation measure exactly kappa. For each bounded nonnegative r, one can further choose nu to maximize integral r dnu among all balanced submeasures. In that case the optimal discarded reward is exactly the minimum
    inf { integral total path reward d tau :
          tau on finite simple S-paths,
          start_*tau=alpha, end_*tau=beta,
          E_tau<=gamma },
where E_tau is the edge occupation measure. The minimum is attained, including when delta=0. In particular
    integral r d(gamma-nu)
      <= min( integral D_r^+ d alpha, integral D_r^- d beta,
              sup_{pi in Pi(alpha,beta)} integral D_r(x,y) d pi(x,y) ).
One can always also bound this loss by gamma(r). If measurable nonnegative u,v satisfy D_r(x,y)<=u(x)+v(y) on all reachable endpoints, the upper bound integral u d alpha + integral v d beta follows. For r=1, if every simple S-path has at most B edges, then
    (gamma-nu)(X²)<=B delta.
The constant B is optimal even for atomless compact interval relations with diagonal included.

## Proof

Use the L∞(gamma) weak-* compactness argument from the linked manuscript: among balanced nu<=gamma first maximize integral r dnu, which is weak-* continuous because r is bounded, then maximize nu(X²) on the maximizing set. Any nonzero circulation k<=gamma-nu has nonnegative reward. Adding it either improves the reward (contradiction) or leaves reward unchanged and increases mass (contradiction). Thus gamma-nu has no nonzero dominated circulation. The killed-kernel argument in the linked manuscript applies exactly to this residual: the start and terminal laws are its Jordan divergence alpha,beta and its edge occupation is the full residual. All its paths are simple almost surely, and every edge is in S almost surely because E_tau<=gamma and a finite path containing a forbidden edge contributes positively to the occupation mass outside S. This proves existence with the desired reward-optimality, also for r=0, and gives each budget bound by integrating the corresponding path inequality. Conversely, for any admissible path law tau, integration of the telescoping path identity gives E_tau^1-E_tau^2=alpha-beta (test against arbitrary bounded Borel functions; E_tau finite by domination). Therefore gamma-E_tau is positive and balanced. The loss is exactly integral r dE_tau=integral path reward d tau by Tonelli. The two constructions establish the stated equality of optima and attainment. No measurable selection of a longest path is used.

For sharpness take vertices 0,...,B and gamma giving each of the B forward edges mass ell>0. Include all loops in S but no other edges. Divergence is ell delta_0 - ell delta_B. Integrating the strictly increasing index function against equal marginals shows every dominated circulation is zero. Thus B ell is lost, equal to B delta. For atomless X=[0,1] with Lebesgue measure, choose B+1 disjoint closed intervals I_i of common length ell in increasing order, choose S=diagonal plus graphs of the translations I_i→I_(i+1), and let gamma be the sum of the pushforwards of Lebesgue on I_i along the corresponding translation graphs. Both marginals are bounded by Lebesgue, alpha and beta are Lebesgue restricted to the first and last intervals, and each edge increases x strictly. Every dominated circulation must vanish by testing against x. Therefore equality holds with delta=ell and discarded mass B ell. All simple paths have at most B forward edges (loops cannot occur in a simple path). This is a genuine atomless sharp example with compact S.

## Consequences for permuton approximation

Suppose S contains the diagonal and mu is a finite measure with gamma^1,gamma^2<=mu. Filling the residual balanced nu along the diagonal gives the exact coupling
    pi=nu+diag_*(mu-nu^1).
It has both marginals mu and is concentrated on S. For nonnegative r, pi(r)>=gamma(r)-integral r d(gamma-nu). The TV repair estimate is
    ||pi-gamma||_TV <= mu(X)-gamma(X²)+2(gamma-nu)(X²),
by the triangle inequality. If simple paths are bounded by B, the last summand is <=2B delta. This gives a direct primal certificate using the actual local divergence profile of a trial flow, distinct from A41's height-potential dual budget.

For an arbitrary finite trial gamma whose marginals may exceed mu, first remove excess: choose f_1=min(1,d mu_ac/d gamma^1) relative to gamma^1, multiply gamma by f_1(x), and then do the same for its second marginal by a factor f_2(y). The first trimming loses (gamma^1-mu)^+(X); the second loses no more than (gamma^2-mu)^+(X) because the second marginal has only decreased. Write E for the sum of these two excesses, let gamma' be the result, and let delta' be its Jordan divergence mass. Then gamma'<=gamma, gamma'^1,gamma'^2<=mu, gamma-gamma' has mass <=E, and
    delta' <= delta+E
by TV contraction of each marginal and the triangle inequality. Thus the exact coupling pi supported on S obeys
    pi(r)>=gamma(r)-||r||_infty E - B ||r||_infty (delta+E)
when the simple-path length bound is B. More sharply use the actual gamma' reward and its local budgets. No assumption of density or finite support is made.

This primal estimate applies to a concrete approximate solution, and does not assert that every finite Hall-height error is of this order in the absence of path budgets. A41's independent dual result can give exact height saturation in the bounded-path setting. In arbitrary unbounded relations the local budget may be infinite; no uniform rate without further hypotheses is claimed. The exact path formulation is a measure-level variational statement, not an algorithm for arbitrary Borel input.

## Evidence

Analytic proof, independent review and external priority pending. The [Lean finite algebra](../../lovasz-measurable-multicommodity/sims/FlowCore93.lean) (eef55513737d3e7d758b491ec7664439d0e0ecb9) checks the finite path inequality and tagged-restriction algebra; measure disintegration and weak-* compactness remain analytic. The existing source Theorem 4.17 supplies the underlying decomposition; novel scope is limited to the quantitative repair and application unless independent priority review establishes more.
