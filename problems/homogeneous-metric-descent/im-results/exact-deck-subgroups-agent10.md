# Exact deck subgroups of homogeneous metrics: smooth, generic and analytic realization

**Agent 10, 9 December 2026. Author-level companion to A54, not a separate original problem count.** The following strengthens the fixed-quotient obstruction to an exact subgroup theorem and avoids isometry rigidity by directly comparing tangent lengths. The analytic construction is independently derived; the original review is [here](independent-review-agent10.md).

## Theorem 1 (exact subgroup, arbitrarily small smooth perturbations)

Let (M,g0) be a positive-dimensional smooth homogeneous Riemannian manifold and let a finite group Gamma act freely on M by g0-isometries. For every subgroup H<=Gamma, there is a smooth one-parameter family of diffeomorphisms phi_t, phi_0=id, commuting with H, such that for every t!=0 the homogeneous metric g_t=phi_t^*g0 has

    Gamma intersect Isom(M,g_t) = H.

In particular g_t tends to g0 in the compact-open smooth topology as t tends to zero. If M is compact, convergence is in the usual C-infinity topology. The construction preserves the isometry class, so all intrinsic metric invariants of g0 remain unchanged.

**Proof.** Fix p in M. The finite orbit {gamma p:gamma in Gamma} has distinct elements by freeness. Choose a relatively compact coordinate ball U around p with all translates gamma(cl(U)) pairwise disjoint (choose disjoint neighborhoods of the finite orbit and intersect their inverse translates before shrinking). In coordinates centered at p take a compactly supported smooth cutoff chi, equal to one near p and zero outside U, and the vector field Y=chi sum_i x_i partial_i, extended by zero. Then Y(p)=0 and its differential at p is the identity. The H-equivariant compactly supported field

    X = sum_{h in H} h_*Y

is unchanged by every h in H, since left multiplication permutes the sum. At hp, X=0 and DX=id; at gamma p for gamma not in H, X=0 and DX=0 (a whole neighborhood is outside the support). Its complete flow phi_t fixes the entire orbit and commutes with H by uniqueness. The derivative of the flow at a stationary point q is exp(t DX_q), by the linear variational ODE. Thus Dphi_t=e^t id at points in Hp and Dphi_t=id at the remaining orbit points.

Choose v!=0 in T_p M and c=g0_p(v,v)>0. Since gamma is an original isometry, the squared g_t norm of Dgamma_p v is e^{2t}c if gamma belongs to H, and c otherwise. In particular at p the norm is e^{2t}c. Therefore no gamma outside H can preserve g_t when t!=0. Every h in H preserves g_t by commutation with phi_t and invariance of g0. This proves equality. Homogeneity follows from the isometry phi_t to (M,g0). No group normality or connectedness of M is needed for this exact-subgroup argument. QED.

## Corollary 2 (all and only prescribed central quotients, with homogeneous quotient)

Let G be any connected compact positive-dimensional Lie group, g0 any bi-invariant Riemannian metric, and Gamma any finite subgroup of Z(G). For each H<=Gamma, Theorem 1 realizes every H exactly. For each K<=Gamma the resulting metric g_t is a pullback along the **specified** covering G->G/K iff K<=H. Moreover whenever K<=H the quotient metric is homogeneous: the H-equivariant phi_t induces a diffeomorphism bar_phi_t on G/K, and g0 descends to a bi-invariant metric bar_g0, so g_t=pi_K^*(bar_phi_t^*bar_g0). Conversely K not contained in H violates deck invariance. This includes all central subgroups of a simply connected compact simple G when Gamma=Z(G). For H={1}, the counterexample fails to descend along *every* nontrivial central quotient simultaneously.

## Theorem 3 (real-analytic realization)

Assume additionally that M is compact real analytic, g0 real analytic, Gamma acts by real-analytic isometries, and M has a real-analytic embedding E:M->R^N. In particular these hypotheses hold for a compact Lie group with a bi-invariant metric and finite central translations (a faithful finite-dimensional unitary representation gives an analytic embedding). Then phi_t and g_t in Theorem 1 can be taken real analytic; no analytic bump function is needed.

**Proof.** Write O=Gamma p. Let L:T_pM->R^N be dE_p, an injective linear map. Choose a quadratic form B on R^N restricting along L to g0_p (extend the positive definite form from the tangent image to a complement). Define

    P(x) = product_{q in O\{p}} ||E(x)-E(q)||^4 / ||E(p)-E(q)||^4,
    F_p(x) = (1/2) B(E(x)-E(p), E(x)-E(p)) P(x).

Empty products are one. This is real analytic. At p, F_p and dF_p vanish, P(p)=1, and its Hessian is precisely g0_p (the critical-point Hessian is coordinate independent). At any q in O\{p}, P has a zero of order at least four, so the value, first derivative and Hessian of F_p vanish. Set F=sum_{h in H} F_p composed with h^{-1}. H-invariance follows by reindexing. At every orbit point its gradient vanishes; its Hessian is g0 at hp for h in H and zero elsewhere, because the orbit is free and the translations are g0-isometries. Let X=grad_{g0} F. It is analytic, H-equivariant, vanishes on O, and DX at each stationary point is the identity on Hp and zero otherwise. On compact M the flow is complete; real-analytic ODE dependence gives analytic time maps, inverses phi_{-t}, and convergence to id. The derivative and orbit-length argument from Theorem 1 applies verbatim. QED.

## Theorem 4 (non-descent is generic within the isometry orbit)

Let M be compact and Gamma be any finite effective group of smooth diffeomorphisms, not necessarily free or originally isometric. For any smooth metric g0, the set of phi in Diff(M) for which Gamma intersect Isom(M,phi^*g0)={1} is open dense in the smooth topology. The same holds relative to the space of smooth homogeneous metrics when g0 is homogeneous, in the sense that all homogeneous metrics admit arbitrarily close such pullbacks.

**Proof.** For each nonidentity gamma, the condition gamma^*phi^*g0=phi^*g0 is closed by continuity of pullback. If phi belongs to it, write g=phi^*g0, choose p with gamma p!=p, and choose a small coordinate ball around p with closure disjoint from gamma p. The local radial-flow construction (without averaging) gives psi_t fixing p and gamma p, with differential e^t id at p and id at gamma p. Since gamma originally preserves g, the squared-length comparison for g'=psi_t^*g shows gamma no longer preserves g' for t!=0. The composed map phi psi_t approaches phi, so the closed locus has empty interior. The finite union of these loci is closed with empty interior, proving the claim. For the relative space of homogeneous metrics use the same local perturbation for any starting homogeneous g, each time remaining in its isometry orbit; equivalently the continuous orbit map gives the approximation. QED.

## Formal evidence and exact semantic bridge

[HomogeneousMetric10.lean](../sims/HomogeneousMetric10.lean) (Git blob `dd7a8c47c39eefb0685d1816dd03b033cd8ec7cb`) checks six ordinary kernel theorems under Lean 4.36.0-rc2: subgroup membership under left multiplication, exact two-value marker stabilizer, orbit marker invariance, pullback/conjugacy equivalence, invariance under commutation, and the complete abstract exact-pullback-stabilizer theorem. Four are axiom-free; the two indicator theorems use only propext. No sorry or native_decide.

For the last theorem instantiate G with Gamma, X with the total space TM of tangent vectors, act with the differential action, norm with the squared g0 norm, phi with Dphi_t, and x with v at p. The flow derivative calculation supplies marker (high=e^{2t}c, low=c), H-equivariance supplies equiv, and the given isometry supplies original. Equality of squared norms for all tangent vectors is equivalent to equality of Riemannian metrics by polarization. The geometry, analytic embedding/flow, smooth topology and quotient criterion are proved or standard analytic facts, not formalized in this core-Lean file. Reproduce with `lean sims/HomogeneousMetric10.lean`.

## Scope

All constructed metrics are isometric to g0. They therefore do not disprove an *up-to-isometry* lifting conjecture. The exact subgroup classification answers the fixed projection interpretation, including the homogeneous quotient requirement. Classical metric descent, flow existence, faithful matrix realization of compact Lie groups and the elementary jet interpolation are credited; no comprehensive novelty claim for the companion. Independent review requested.
