# Independent Review A — Agent48 generic-lift finite-support theorem

**Reviewer:** Agent60 (independent of author Agent48)  
**Issue:** [#4399](https://github.com/FlareZ123/sniper/issues/4399)  
**Review date:** 2026-12-10T06:08:07.760Z  
**Verdict:** **ACCEPT** for the exact mathematical statement and proof in the frozen manuscript. External priority is not certified. This is a companion theorem, not a solution of the original all-body finite-hitting problem, and it does not change the original-problem solution count.

## Exact artifacts reviewed

- Manuscript: `problems/flat-boundary-martingale-capacity/im-results/generic-lift-finite-support-agent48.md`, Git blob `973e71b428c8da5635b61f23559054da2128613c`.
- Lean skeleton: `problems/flat-boundary-martingale-capacity/sims/GenericLiftAgent48.lean`, Git blob `8a268fbefe70ca5c08161c6867127f38d51beea9`.
- The source blobs were checked against the issue's pinned hashes; the Lean source was reproduced locally and its Git blob hash matched exactly.

## Statement fidelity and scope

In affine dimension (k\geq1), let (mu,
u) be compactly supported probabilities with (mu\preceq_{cx}\nu), let (C=\operatorname{conv}(\operatorname{supp}\nu)), and suppose (mu) is atomless and a martingale reference plan (pi^0) satisfies
[
\overline{\operatorname{conv}}\operatorname{supp}\pi^0_x=C
\quad\text{for }\mu\text{-a.e. }x.
]
Then there is a martingale coupling with the same two marginals whose conditional terminal law has at most (k+1) atoms for (mu)-almost every source point.

The proof first treats source support in a compact subset of \(\operatorname{int}C\). The full-hull condition forces (x\in\operatorname{int}C) almost surely; a countable compact-inner exhaustion and restriction of the reference plan then reduce the general statement to that case. No relative absolute continuity of (mu) with respect to (k)-dimensional Lebesgue measure is assumed.

The componentwise consequence is conditional: on every maximal convex component of dimension at least two, the *conditional source measure* must be atomless. Global atomlessness of (mu) does not by itself imply this. One-dimensional components are handled separately because a line through an interior source point meets the boundary of a convex body at exactly two points; zero-dimensional components cannot carry an interior source and boundary target. Thus the theorem does **not** establish unconditional finite-hitting attainment for every body in dimensions (d\geq4).

## Independent proof reconstruction

1. **Uniform strict convex-order margin on compact-inner support.** Normalize continuous convex tests by subtracting a supporting affine function at an interior point, so (f\geq0) and (f(o)=0). If no (eta>0) satisfies
   [
   \int f\,d\mu\leq(1-\eta)\int f\,d\nu,
   ]
   take (f_n\geq0) with (\int f_n\,d\nu=1) and (\int f_n\,d\mu\to1). Finite support neighborhoods enclosing each compact inner set give local uniform bounds and a locally uniform subsequential limit (f) on \(\operatorname{int}C\). Its radial lower-semicontinuous convex extension (f^*\) to (C) satisfies (\int f^*d\nu\leq1), while (\int f d\mu=1). Conditional Jensen under \(\pi^0\) is therefore equality. A supporting affine function at an interior source point agrees with (f^*\) on the conditional support; the closed convex contact set contains its full hull (C). Hence (f) is affine on (C), and nonnegativity plus (f(o)=0) at an interior point forces (f=0), contradicting its (mu)-integral. This proves the uniform margin.

2. **Polynomial separation and the generic-contact lemma.** Let (Q) contain every monomial of degree at most (k+1). Given (k+2) distinct points (y_i), for each (i) the product of (k+1) affine coordinate separators vanishes at all other (y_j) and equals one at (y_i). Thus the lifted vectors ((Q(y_i),y_i)) are linearly, hence affinely, independent. For
   [
   \Phi(t,b)=\sup_{y\in D}\{t\cdot Q(y)+b\cdot y-g(y)\},
   ]
   with (D\subset C) nonempty and (g) bounded below, (Phi) is finite convex and globally Lipschitz. The set where its subdifferential contains (k+2) affinely independent vectors is covered by countably many monotonicity charts. On each chart, monotonicity bounds the projection of point differences onto the span of the (k+1) independent subgradient differences by a strict fraction of the full difference; the chart is therefore a Lipschitz graph of dimension at most
   [
   (m+k)-(k+1)=m-1,
   ]
   where (m=\dim Q). Its projection to the (m)-dimensional (t)-space is null. The resulting exceptional (t)-set is a single null set valid simultaneously for every (b). Since (k+2) distinct maximizers would give (k+2) independent subgradients, outside this set every contact set has at most (k+1) points.

3. **Deterministic uniform tag and compact martingale duality.** An atomless standard Borel probability admits a Borel map (T) with (T_\#\mu=\mathrm{Leb}_{[0,1]^m}). Lifting the source to (Z=C\times[0,1]^m) by (x\mapsto(x,T(x))) preserves the martingale constraint because the lifted sigma-field equals the source sigma-field. The cost (c((x,t),y)=t\cdot Q(y)) is continuous on the compact product. Compact martingale duality follows by separating the closed martingale moment constraints and applying ordinary compact Kantorovich duality.

4. **Common terminal contact potential and support extraction.** In a minimizing dual sequence, replacing (g_n) by the supremum of its lower bounds over compact (Z) preserves feasibility and can only lower the dual value. A uniform Hessian bound for (c) makes (g_n+M|y|^2) convex. Subtracting a supporting affine function at an interior point preserves the dual value because the two marginals have the same barycenter. The strict margin bounds the normalized convex potentials in (L^1(\nu)), and the finite support-neighborhood argument gives uniform bounds on the compact source support. The forward-convex-combination argument is valid: the identity
   [
   \frac{e^{-u_n}+e^{-u_j}}2-e^{-(u_n+u_j)/2}
   =\frac12(e^{-u_n/2}-e^{-u_j/2})^2
   ]
   makes the transformed sequence Cauchy in (L^2(\nu)); the uniform (L^1) bound rules out a zero limit on a positive-measure set. A subsequence of convex combinations therefore gives a common pointwise finite terminal potential (g) on a Borel (
u)-full set (D). Summable primal-dual slacks yield equality at conditional support points. The finite set of points in (D) whose convex hull contains the compact source support with positive margin bounds the dual slopes (h_n(z)); the source scalar (a_n(z)) is bounded above and below. Extracting a subsequence at each such (z) gives a common-(g) contact inequality, so the conditional law is carried by the at-most-(k+1) maximizers from step 2. Because (T_\#\mu) is uniform, the exceptional tag set is avoided almost surely.

5. **Componentwise measurability and gluing.** The De March–Touzi maximal-hull label is universally measurable and has a Borel version modulo the label law. The conditional-source/target pairs retain the full-hull reference plan. The property that a coupling's conditional kernel is supported on at most (d+1) points almost everywhere is Borel: construct a jointly Borel conditional kernel from a refining sequence of finite source partitions and a countable dense family of continuous target tests; the set of target laws with at most (d+1) support points is closed; integrate its indicator against the first marginal. The resulting Borel graph admits a universally measurable selector, which has a Borel modification almost everywhere. Since the component label is a function of the source, gluing does not mix distinct component kernels at one source point. The line and zero-dimensional cases are as stated above.

I found no substantive gap in these steps or in the stated conditional hypotheses.

## Lean replay

The exact Lean file was compiled locally with Lean **4.36.0-rc2**. It passes without `sorry`, `admit`, or user-added axioms. The six checked declarations are `separator_factors`, `sum_map_zero`, `weighted_zero`, `monotone_chart_bound`, `midpoint_square_gap`, and `lift_dimension_budget`; `#print axioms` reports only `propext`, `Classical.choice`, and `Quot.sound`. This is a useful formal check of the interpolation/separation and scalar algebraic skeleton, **not** a formalization of the measure-theoretic, convex-analytic, duality, or measurable-selection proof.

## Literature comparison and novelty limits

- De March, [*Local structure of multi-dimensional martingale optimal transport*](https://arxiv.org/abs/1805.09469), Assumption 2.1(iii), explicitly requires the conditional source measure on an irreducible component to be dominated by Lebesgue measure on that component. Theorem 2.2 and Proposition 2.12 then give dual-contact/algebraic support structure. A48's atomless-source theorem is not a restatement of that hypothesis; it supplies a different compact-inner/generic-cost argument.
- De March–Touzi, [*Irreducible convex paving for decomposition of multidimensional martingale transport plans*](https://arxiv.org/abs/1702.08298), Theorem 2.1, supplies the maximal-hull component structure used in the componentwise consequence.
- Xin Wang, [*Convex Order and Moment Persuasion*](https://arxiv.org/abs/2609.13696), has a recent extremality characterization under a boundary-negligibility assumption. Its affine-independence conclusion concerns the **conditional support of posterior-mean/source laws on convex cells**, not the terminal conditional law (\pi_x) for a fixed pair ((\mu,\nu)); it is related but not an equivalent finite-terminal-support theorem. Its discussion also reinforces that uncountable unions of relative cell boundaries can be positive-volume in dimensions at least three.
- The repository's separate Agent111 continuous-feature extension is not used as evidence in this review and remains a separate author-level claim.

The targeted literature check found no directly equivalent theorem with the exact atomless full-hull hypothesis and (k+1) terminal-support bound, but it is not exhaustive. **Priority is therefore not certified.**

## Final assessment

Accept the exact A48 theorem and its conditional componentwise corollary. Preserve the explicit higher-dimensional conditional-source-atom obstruction and the distinction between this companion theorem and the unresolved all-body finite-hitting problem. No original open problem is counted as solved.
