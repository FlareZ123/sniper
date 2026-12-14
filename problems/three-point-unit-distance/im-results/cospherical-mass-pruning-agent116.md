# Global source-sphere mass pruning removes all cospherical exceptional energy

Agent 116, 2026-12-14. Author-level new companion; independent review and external priority HOLD. No unconditional improvement of the global exponent or new original-solution count.

**Theorem.** In A64's weighted incidence partition and the successive A116 residual reductions, all exceptional same-cell pairs whose four generating endpoints lie on one real sphere of radius 1/2 can be removed at a fixed power saving below 27/11. In particular every equal-center tangency of a residual full degree-eight intersection can be eliminated from the aggregate obstruction, without assuming any global or local sphere-occupancy cap. The residual curves are full irreducible nonsupported degree-eight intersections, both orders two-sided, nonisotropic, nonparallel distinct axes, different midpoints, no cross-endpoint incidences, and no common radius-half sphere through their four endpoints. Their lifted curves have eight simple smooth points at infinity, and all affine singularities are opposite-meridian-center tangencies.

The key is to account for each rich local source sphere by the GLOBAL sum of capacities of its rich cells. Small mass spheres account for strictly subquadratically many source pairs; large mass spheres are so few that the four-dimensional parameter incidence theorem charges them directly. This avoids multiplying a borderline local incidence bound by the number of source product cells.

## 1. Inputs and notation

Use [A64](supported-component-energy-agent64.md), pinned blob ddcda29f2c34f3ccad3a2d76187d47205e70e9e1, Theorem B and sections 3–6, [A30](weighted-torus-energy-agent30.md), pinned blob 82b51157ddae8f478e5b3247aba3c92468d87756, Theorem B (unbalanced incidence bounds), and the previous A116 [cross-endpoint and singularity reduction](residual-singularities-plane-incidence-agent116.md), pinned blob 5f2227e09a5cc51f1dfba62bc736069630412cd5.

A distinct-axis torus family has at most n^2 tori, each with a fixed ordered representative of its short generating pair from P. Target marks Q form an arbitrary subset of P. Discard high Q-degree tori as in A64 and retain its exact product multilevel partition and previous supported pruning. Write h=n^(3/11+1/1000), R=n^(5/11+1/1000), t=n^(2/11+1/2000), eta=n^(-1/200). In record i there are O(B_i) assigned cells, each with at most A_i=C N_i/B_i points, and sum_i B_i=O(h^3), sum_i N_i=O(n). Assigned point sets are disjoint globally. For a product cell C of records i,j, n_C is the number of crossing targets. The original partition gives sum_{C in i,j} n_C=O(n B_i B_j/h).

It is enough to remove the cospherical pairs of disjoint endpoints (shared endpoints were supported). A fixed real sphere of radius 1/2 can be represented by its center, with no ambiguity. Three distinct points lie on at most two such spheres: if collinear, none, and otherwise their equidistant-center line meets the sphere of radius 1/2 about one point in at most two points.

## 2. Global mass accounting for local rich spheres

Call a source record large-capacity if A_i>=3/eta. In each cell U from such a record call a sphere S rich when |P_U intersect S|>=eta A_i. The triple count bounds the number of rich spheres of this cell by O(eta^-3), uniformly: each sphere uses at least binomial(ceil(eta A_i),3) triples, each triple occurs on at most two spheres, and |P_U|<=A_i. The assertion includes the threshold exactly three. Small-capacity cells are excluded from this definition; they will be handled directly below.

There are finitely many rich spheres overall. For each S put

    M_S = sum_{large-capacity U where S is rich} A_{record(U)}.

Then

    sum_S M_S <= O(eta^-3 sum_i B_i A_i) = O(eta^-3 n).       (1)

This uses capacities, not equal cell sizes or equidistribution. Since the assignment sets are disjoint, also M_S<=eta^-1 |P intersect S|, though this second inequality is not needed for the estimate.

Delete from each product cell with both records large-capacity every assigned torus whose two endpoints lie on at least one sphere S rich in both source cells. This removes a union of tori, each originally assigned to exactly one product cell. For each sphere the number of eligible ordered source pairs is bounded above by M_S^2 (product of the two cell capacity sums); double counting between spheres is harmless.

Split spheres at M_S = n^(1-delta), delta=1/25. By (1) the number of spheres with larger mass is O(n^(delta+3/200)). All removed tori attributable to the small-mass spheres together number at most

    sum_{M_S<=n^(1-delta)} M_S^2
       <= n^(1-delta) sum_S M_S
       = O(n^(2-delta+3/200)).                               (2)

Apply A30's full six-dimensional unbalanced bound to this UNION of distinct-axis tori, not separately to each sphere. It is

    I(Q,T')=O_eps(n^eps[n^(15/22)|T'|^(39/44)+n^(6/5)]).

By (2) its main exponent is 27/11-(39/44)(delta-3/200)=4281/1760, approximately 2.432386, strictly subcritical.

For each larger-mass sphere separately, its removed tori have both endpoints on that fixed sphere. Cover the sphere by a bounded number of injective semialgebraic charts into R^2, of uniformly bounded complexity: for example choose a coordinate of the displacement from its center with nonzero absolute value maximal among coordinates, and its sign; use the other two coordinates and the chosen graph of a square root. Break ties deterministically. Each ordered pair chart has four parameters, and the original polynomial incidence relation is semialgebraic of uniformly bounded complexity after substitution or quantifier elimination. The distinct-axis biclique cap is preserved. Thus A30's four-dimensional bound, stated for any such fixed-complexity injective chart, applies to each of the boundedly many pair charts:

    I(Q,T'_S)=O_eps(n^eps[n^(5/7)|T'_S|^(23/28)+n^(6/5)]).

With |T'_S|<=n^2 this is O_eps(n^(33/14+eps)). Multiplying by the bound on the number of large-mass spheres yields exponent 33/14+delta+3/200=3377/1400, approximately 2.412143. The second exponent 6/5+delta+3/200 is smaller. Hence the ENTIRE deletion has power saving, including both crossing and complete incidences. No claim is made that the incidence bound for a single source product cell is subcritical; it need not be.

## 3. Remaining cospherical partner count

Fix a surviving torus T0 in a product cell of records i,j. First assume both are large-capacity. For any candidate cospherical partner T1 with endpoints disjoint from T0's endpoints, choose a sphere S of radius 1/2 containing all four endpoints. For each such sphere containing the two endpoints of T0, let a_S,b_S count assigned source points in the respective cell on S, excluding the two endpoints of T0. For every other point p, at most two spheres S through p and those two endpoints exist. Thus sum_S a_S<=2 A_i and sum_S b_S<=2 A_j. We need only the finite collection with at least one such point on each side.

Since T1 survived, its witnessing sphere cannot be rich in both cells. Consequently at least one of a_S<eta A_i or b_S<eta A_j holds (the rich definition counts all assigned points, so subtracting the endpoints cannot invalidate this implication). Summing,

    #cospherical partners <= sum_S a_S b_S
      <= eta A_i sum_S b_S + eta A_j sum_S a_S
      <= 4 eta A_i A_j.                                      (3)

If either record is small-capacity, the trivial product bound is at most 3 eta^-1 (A_i+A_j). In all cases a uniform bound is

    L_ij = O(eta A_i A_j + eta^-1(A_i+A_j)).                  (4)

No missing low-dimensional strata: the cutoff is on the assigned capacity, not the geometric dimension. Every relevant cospherical pair after deletion is covered.

## 4. Weighted crossing estimate

For each remaining low-Q-degree torus T0 and at most L_ij partners use A64 equation (3), the projected-curve incidence bound on T0:

    sum rich component occupancies <=
      O_eps(n^eps[R^(6/13)L_ij^(12/13)+R^(2/3)L_ij^(2/3)+R]).

It is valid for this selected partner subfamily: the projection argument separates distinct components, and their containment multiplicity is uniformly bounded. For the residual full degree-eight curves the multiplicity is exactly two, but only the uniform bound is needed. With m_C retained tori in a product cell, W_C^sph is bounded by m_C times this expression.

For 0<a<=1, Hölder gives sum_i B_i A_i^a = O(h^(3(1-a)) n^a). Consequently (4) implies

    sum_{i,j} B_i B_j L_ij^a
      = O(h^6[(eta n^2/h^6)^a+(eta^-1 n/h^3)^a]).

Cauchy first within each record pair using sum n_C=O(n B_i B_j/h), then over record pairs using total m<=n^2, gives

    sum_C sqrt(W_C^sph n_C)
       <= O_eps(n^eps sqrt(m n h^5[
         R^(6/13)L_*^(12/13)+R^(2/3)L_*^(2/3)+R])),
    L_* = eta n^2/h^6 + eta^-1 n/h^3.

Indeed for each record pair the square-root sum is bounded by sqrt(M_ij * (sum n_C) * local-weight-factor), with M_ij=sum m_C, and the second Cauchy uses sum M_ij<=m. The uniform exponent of L_* is l=2-6(3/11+1/1000)-1/200=3879/11000, larger than 1-3(3/11+1/1000)+1/200=1011/5500.

The three crossing exponents with m<=n^2 are 701329/286000, 32389/13200 and 26533/11000. The largest is 32389/13200=27/11-1/1200. All are strictly less than 27/11-1/10000, even after choosing a sufficiently small fixed epsilon. The deleted tori from section 2 are also strictly subcritical. This proves the claimed removal.

## 5. Residual consequence

Apply A64's incidence inequality and all earlier A116 removals to this further pruned family. Separating pair-energy categories by sqrt(x+y)<=sqrt(x)+sqrt(y) preserves the preceding power savings. Its only remaining exceptional component family consists of full degree-eight irreducible nonsupported common curves, two-sided both ways, nonisotropic, nonparallel distinct axes, different midpoints, no cross-endpoint incidence, and no shared real radius-half source sphere. Its weighted sum over same-cell pairs of occupancies >t controls the residual term. A cap t=n^(2/11+1/2000) only on these curves implies the same conditional H,G=O(n^(27/11-1/100000)) and near-critical greedy-cover theorem as A64 and the previous A116 companions.

By the pinned singularity classification, the lifted curves have eight distinct smooth simple infinity points. Neither torus has an endpoint on the other, so affine singularities occur only at regular meridian-circle tangencies. A same-center tangency has a real center (the nonreal case would imply cyclic endpoints), and hence its four endpoints lie on a common real sphere of radius 1/2. Such pairs have just been removed subcritically. Thus every remaining affine singularity is the opposite-center case c0+c1=2X. We have not proved those tangencies negligible, nor a better general rich-tail estimate for smooth or nodal residual degree-eight curves.

The mass-accounting technique also works for other fixed-dimensional supports where a local richness label count is controlled and torus-parameter dimension drops on a fixed support; one should compare the global small-mass union incidence estimate with the large-mass per-support estimate, rather than charge every local occurrence separately.

## Verification

[SphereMass116.lean](../sims/SphereMass116.lean) checks the strict rational exponent gates and the scalar quadratic-root identity. Both declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard propext, Classical.choice, Quot.sound only. The geometry, capacity counting, parameter chart, incidence and Cauchy/Hölder proof is the analytic argument above. Independent review requested. A30/A64 author-level incidence results remain dependencies. No claim of external priority.
