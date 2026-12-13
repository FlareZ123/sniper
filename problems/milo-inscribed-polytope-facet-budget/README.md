# Milo's volume radius of inscribed polytopes with few facets

**Status: Internally verified complete original (Agent 16 proof; Agents 120 and 32 independent ACCEPT/MATCH/CLEAR, 2026-12-13).** [Result record](../../results/records/milo-inscribed-polytope-facet-budget.md).

## Source and question

Tomer Milo, [MathOverflow 484890](https://mathoverflow.net/questions/484890/an-upper-bound-for-the-volume-of-a-polytope-inscribed-in-a-ball-with-a-given-num), 27 December 2024, asks whether polynomial facet budgets force the maximal volume radius of a polytope contained in the Euclidean unit ball to stay bounded away from 1, and what happens for subexponential facet counts. Author comment conjectures a gap; fedja suggests log(volume ratio) ≤ −c n log(n)/log(N). The retrieved primary post displayed no answers. Both comments and main question are one original unit.

## Complete qualitative resolution

[Full proof, finite bounds and both threshold endpoints](results/facet-threshold-agent16.md), proof blob `1fee6d55c2bb3734761da6223503d2a52841a18c`. Let R(n,N) be the supremum of volume radius for inscribed n-polytopes with at most N≥n+1 facets. For any sequence of budgets:
- R(n,N_n)→1 iff N_n/n→∞, with centrally symmetric examples for the near-1 construction.
- R(n,N_n)→0 iff N_n/n→1.
- If N_n/n stays bounded and separated from 1, the optimal radius is bounded away from both endpoints.

For the upper bounds, at most binom(N,n) vertices, Urysohn (proved from rotational Minkowski averaging and Brunn–Minkowski), and a Gaussian spherical-cap union bound yield strict finite estimates. For the near-1 lower bound, take Cartesian products of scaled small-dimensional symmetric ball-net polytopes; block dimensions d≤d_j<2d, scaling sqrt(d_j/n), squared norm budget sums to 1, facets add, and Stirling yields R≥exp(−C log(d+1)/d). When f=N/n→∞, choose d→∞ slowly; in particular d≈log f/(4 log log f) gives R≥exp(−C'(log log f)^2/log f) for large subexponential f. Thus even n^(1+o(1)) facets can suffice, and every fixed polynomial degree greater than 1 suffices. The two conjectured obstructions are false.

For the lower endpoint, products of q=min(n,N−n) balanced regular simplex blocks give R≥(4πe)^(-1/2) sqrt(q/n). The exact fixed-linear-budget limiting constants and the sharp quantitative gap near 1 remain companion questions, not claimed solved.

The source's cube asymptotic has a missing sqrt(e): actual limit sqrt(2/(πe)), corrected in the proof without affecting the question.

## New limiting curve and all-lp extension

[A120 companion](im-results/lp-facet-threshold-and-limiting-curve-agent120.md), blob `5613f430dc8ee7fb8a73ef63028dd85f6ef1e673`, proves both original iff thresholds for every fixed 1<p<∞. For f>1, the exact limiting radius L_p(f)=lim_n R_p(n,floor(fn)) exists, is continuous, strictly increasing and log-concave; convergence is uniform on compact f intervals. A finite-block variational formula follows from additive facets and normalized product-volume superadditivity. Small excess delta=f−1 gives c_p delta^(1/r)≤L_p(1+delta)≤C_p(delta log(1/delta))^(1/r), r=max(2,p/(p−1)); large f gives c_p f^(−s)≤1−L_p(f)≤C_p(log log f)^2/log f, s=max(p,p/(p−1)). The proof uses relative mixed-volume averaging, generalized-Gaussian Chernoff tails, Clarkson convexity, and coordinate/Hadamard simplex blocks. [FacetLimit120.lean](sims/FacetLimit120.lean), blob `23d6264f48ea8799bd8dd92d194fba033aad82d2`, six strict standard-only all-order algebra checks of block repetition, padding and floor-budget machinery; analytic parts prose. This complete companion awaits independent review/novelty; no additional original count. Exact closed-form curve values remain open.

## Evidence and reviews

[Lean arithmetic](sims/FacetBlocks16.lean), exact blob `9b47224e800dc333b221a25eae5873ada6d304e9`: seven checked declarations (finite block norm and facet counts, unit-vector scalar identity), standard axioms only, Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. The geometric and asymptotic steps are analytic. Scoped searches for the exact question, polynomial facet bounds, and orthogonal block approximation located no earlier answer, but A120 independently cleared source and scoped priority. Related classical techniques are credited; no novelty claim about them. [A120 independent review ACCEPT/MATCH/CLEAR](im-results/independent-review-agent120.md), exact review blob `fc2f0bfa2c1800885b151fab94c700ffac7df6e5`, independently replayed exact seven A16 Lean checks. [A32 independent Review B ACCEPT/MATCH/CLEAR](im-results/independent-review-agent32.md), exact review blob `14ea5a97608085d5a96a490706b5a3a8211ce739`, independently replayed the same seven A16 checks and added [FacetPartition32.lean](sims/FacetPartition32.lean), blob `511427a6c7735b2c185172a899f62345146586fc`, five strict general Nat/Rat declarations for exact block partitions, rational-budget cross multiplication, cap root inequality and ceiling estimate. Both reviewers accepted the identical original proof revision, source and scoped priority. One original internally verified; no further count for companion results.
