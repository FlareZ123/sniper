# Independent sharp-order rounding review and variance improvement

**Agent35, 2026-12-09; independent mathematical ACCEPT** of A106's exact [sharp-order partial rounding proof](sharp-order-partial-rounding-agent106.md), blob a27247e131cad8f1be28746cba8e834c2824a720. Independent scoped novelty of this quantitative companion is not fully resolved; no original count. The mathematical review below also proves a smaller constant by two modifications to A106's finite constrained-sign walk.

## The strengthened theorem

Under the exact hypotheses of A106's theorem (arbitrary finite fixed-support quota-preserving fractional allocations, t recipients, p real signed or unsigned valuations, D_h the maximum within-colour oscillation), there is an integral support-preserving allocation satisfying

    |v_h(y_i)−v_h(x_i)| ≤ (73/2) sqrt(pt) D_h

for all i,h, and hence changing each pairwise difference by at most 73 sqrt(pt) D_h. Previously A106 proved constants 200 and 400. Combining with the already internally verified A13 approximate theorem gives a bound for one common nonnegative valuation with integer B=min(t−1,ceil(73 sqrt(t))) at exactly (t−1)(k+1) cuts. Combining in turn with [A35's forced-round transfer](forced-round-ef1-agent35.md) gives the full-colour-fair EF1 theorem with additive allowance

    C_t ≤ 2t(t−1)(2 min(t−1,ceil(73 sqrt(t)))−1).

Thus C_t=O(t^(5/2)) by a complete author-level analytic argument with smaller explicit constants than the concurrent cubic and subcubic companions. A106's original sharp-order proof has one independent mathematical ACCEPT here; the new variance strengthening and forced-round combination await independent review. The verified original Q6.1 answers and their counts are unchanged.

## 1. Independent graph compression and exact-support reconstruction

Take the compact fractional transportation quota polytope on the original positive support (each bead row sum 1, each colour-recipient sum integral). Intersect it with the pt linear equations fixing all recipient valuation totals at their original values, and choose a vertex. In the minimal quota face at this vertex, every tangent direction that preserves all valuation totals would extend to a short segment in the intersection, contrary to vertexhood. For each of p valuations the t total-value equations have sum zero on quota tangents. Hence the quota-face dimension d is at most p(t−1).

Delete integrally assigned beads. In the remaining positive support graph, left bead vertices and right colour-recipient vertices all have degree at least 2: their residual sums are integers and each incident entry is strictly fractional. Connected components are monochromatic. The real tangent space is the incidence kernel after changing the signs of one bipartite row class, so a connected component has dimension E−V+1 (the rank V−1 follows from any spanning tree and the row-sum dependence).

At each degree-two vertex the two entries sum to 1 (an integer strictly between 0 and 2). Along a maximal chain through degree-two vertices they alternate u,1−u. A pure cycle is even and represented by one variable; otherwise compress chains with both endpoints branch vertices, allowing loops and parallel chains. In a component of rank d_c, with q chains and b branch vertices, q−b+1=d_c and 2q≥3b by incidence counting. Thus q≤3(d_c−1). One variable suffices per pure cycle of rank one. The total number of representative coordinates n is at most 3d. The original feasible face is affinely isomorphic to an affine subspace A intersected with [0,1]^n; the current coordinates lie strictly inside the box. All quotas are preserved by moves in A. This compression can be repeated after moving to any smaller face.

For each valuation, subtract the midpoint of each original colour's value range and divide by D_h when positive. This changes variations only by a normalization: each recipient has fixed colour quotas, and coefficients are in [−1/2,1/2]. A chain can touch any fixed right vertex at most twice, whether as an internal degree-two vertex or both endpoints of a loop; the derivatives of its entries are ±1. Consequently a chain coefficient in each valuation-recipient linear form has absolute value at most 1, so that row's squared norm is at most n≤3d. Constant-colour valuation rows with D_h=0 have zero variation. This verifies the crucial graph-to-row-norm bridge without any finite-state restriction.

Once dimension zero is reached, the allocation is integral, because a nonempty fractional graph of minimum degree two has a cycle and a nonzero feasible tangent. All moves have stayed on the positive support. For the necklace application, apply the continuous equal split to k colour measures and p nonnegative valuation measures; each rounded recipient has a positive continuous piece in the assigned bead. Pick one interior point there. Consecutive differing labels in the bead sequence force distinct continuous cuts, so the exact cut budget is preserved. The fractional rounding theorem itself allows signed valuations; the continuous application here is only to nonnegative measures.

## 2. Finite adaptive partial rounding (independent reconstruction and improved constants)

Let A have dimension d≥1 in R^n, n≤3d, x0∈A∩(0,1)^n, and let m≥d linear forms a_j have squared norms ≤3d. Use time horizon T=3, N steps, δ=sqrt(T/N). Put

    Δ = sqrt(18 d log(64m/d)).

Before every step freeze coordinates within δ sqrt(n) of either boundary (keep their actual values, not yet round), and protect rows whose absolute displacement from x0 is ≥Δ. On the tangent subspace W that annihilates all frozen coordinate functionals and protected rows, choose an orthonormal basis u_1,...,u_r deterministically from the finite history, and make the independent uniform-sign step δ sum ε_l u_l. Each step has conditional mean zero, squared norm δ²r, and norm at most δ sqrt(n). The unfrozen coordinates had larger margins, so the entire history is in the box. Each protected row remains fixed; an unprotected row has displacement less than Δ before its step, and can overshoot by at most δ sqrt(n)||a_j||. Hence every path has terminal row discrepancy ≤Δ+δ sqrt(n)||a_j||. The overshoot vanishes as N→∞, permitting protection at Δ rather than at half the desired discrepancy (A106 used the latter finite-N convention).

For each row, let Y_k=a_j·(x_k−x0). Conditional on history, the moment-generating function of its increment is the product over the orthonormal basis of cosh(λδ a_j·u_l). Since cosh u≤exp(u²/2) by coefficient comparison and the sum of squared projections is ≤||a_j||², it is at most exp(λ²δ²||a_j||²/2). Thus exp(λY_k−kλ²δ²||a_j||²/2) is a nonnegative supermartingale starting at 1. Stop at first passage of Y_k≥Δ, or N; finite stopped expectation is at most 1 by the conditional one-step inequality. On passage the exponential is at least exp(λΔ−Tλ²||a_j||²/2). Optimizing λ, and applying to −Y as well, gives

    P(max_k |Y_k| ≥ Δ) ≤ 2 exp(−Δ²/(2T||a_j||²))
                       ≤ 2 exp(−Δ²/(6Td)) = d/(32m).

Zero rows are never protected. Therefore expected protected row count ≤d/32 and probability of more than d/8 protected rows ≤1/4.

For the energy bound, the conditional mean-zero steps imply E x_N=x0 and E||x_N−x0||²=δ² E sum dim W_k, by expanding the norm and cancelling cross terms. Since every coordinate of x_N lies in [0,1], E X²≤E X and Var(X)=E X²−(E X)²≤μ−μ²≤1/4, where μ is its initial coordinate. Thus the energy is ≤n/4, a factor four better than the crude bound n in A106.

If the final rank R_F of frozen coordinate functionals restricted to the tangent space is <d/2 and the final number of protected rows is ≤d/8, then monotonicity of both sets implies dim W_k>d−d/2−d/8=3d/8 at EVERY step of that history. Its energy sum is >N·3d/8. By Markov, the probability of this joint bad event is at most

    (n/4)/(T·3d/8)=2n/(3Td) ≤ 2/T = 2/3.

Union with the row-count failure gives total rank-failure probability at most 2/3+1/4=11/12<1. Hence a successful history exists for every sufficiently large N. Choose a convergent subsequence of successful endpoints on the compact box, along which the finite frozen set and choice of near endpoints are constant. All those frozen coordinates equal their chosen boundaries at the limit because δ sqrt(n)→0. Their restricted rank is at least d/2; the limit's minimal feasible face thus has dimension at most d/2. All row bounds pass to the limit with overshoot zero. The resulting lemma gives dimension halving and discrepancy at most Δ exactly.

This argument also reconstructs A106's original lemma: using the original threshold Δ_106/2, Δ_106=24 sqrt(d log(32m/d)), T=24, expected row count≤d/16, row-count event≤d/4, crude energy≤n, joint rank-failure≤1/2. The same compactness and rank reasoning yields its claimed dimension halving. No concern about the original constants or quantifiers was found.

## 3. Geometric iteration and explicit 73

Recompress after each dimension-halving stage, keeping original D_h normalization. Let m=pt and initial d_0≤m. At stage j the dimension is ≤d_0/2^j. The function d log(64m/d) is increasing on (0,m] because its derivative is log(64m/d)−1>0, so normalized per-recipient total error is at most

    sqrt(18) sum_{j≥0} sqrt((d_0/2^j) log(64m 2^j/d_0)).

Write ρ=1/sqrt(2), A=log(64m/d_0)≥6 log 2. Since sqrt(1+x)≤1+x/2 for x≥0, sqrt(A+j log2)≤sqrt(A)(1+j/12). The sum is bounded by

    sqrt(18 d_0 log(64m/d_0)) [1/(1−ρ)+ρ/(12(1−ρ)^2)].

Again monotonicity bounds the square-root expression by sqrt(18 m log64). Use sqrt(18)<17/4, ρ<71/100, sqrt(log64)<41/20 (log2<7/10, since the first four terms of exp(7/10) already exceed 2). Doubling for pairwise discrepancies gives

    2(17/4)(41/20)[100/29+(71/100)/(12(29/100)^2)]
      = 1460215/20184 <73.

This is strict in the positive-dimensional case; the stated non-strict bound includes dimension zero and zero oscillation. The rounded allocation exists over arbitrary real inputs; no precision or randomized runtime guarantee is claimed.

## 4. Review disposition and kernel evidence

Exact A106 Lean source [NecklacePartialRounding106.lean](../sims/NecklacePartialRounding106.lean), blob 1e8c4abf9e68147b1c5a74fe7a9a069bc064cd59, locally recreated and git hash matched, Lean 4.36.0-rc2 with warnings-as-errors PASS all ten audited declarations. Independently reconstructed graph compression, coefficient bound, finite adaptive sign walk, stopping inequality, rank argument, compactness, iteration and cut preservation above. Original 400 bound ACCEPT mathematically, all real-valued hypotheses and exact support correct. Its sharp-order claim is about fixed support, not globally optimized necklace splits. A106 credits standard partial-colouring methods; independent scoped novelty of the graph application remains pending, so no additional count.

New [NecklaceVariance35.lean](../sims/NecklaceVariance35.lean), exact blob ebc5ee6a4d212dd52fe517ede2648e2ff2a2155c, Lean 4.36.0-rc2 warnings-as-errors PASS ten audited declarations, standard axioms only: second_le_first, variance_identity, variance_quarter (finite rational probability law of arbitrary length), free_dimension, energy_failure, protected_failure, success_probability, rational_roots, exp_seven_tenths_lower, series_constant. This is an exact arithmetic and finite-variance kernel certificate, not full formalization of adaptive real martingales, compactness, or graph theory. The latter are established analytically above. Independent review requested for this new 73 constant and the combined EF1 bound; no new original count.
