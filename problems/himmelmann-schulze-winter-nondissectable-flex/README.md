# Himmelmann–Schulze–Winter Q4.2: non-dissectable non-Minkowski flexes

**Status:** Complete author-level candidate; two independent nonauthor mathematical reviews and source/priority decision pending.

**Original:** Himmelmann, Schulze and Winter, [Rigidity of polytopes with edge lengths and planar faces, arXiv:2505.00874v2](https://arxiv.org/abs/2505.00874), Question 4.2: “Are there non-dissectable polytope flexes other than the Minkowski flexes?” See also the 2026 follow-up, §8.2, referring to this question.

**Answer:** Yes, in every dimension d≥4. Set r=(1,…,1) and K_d={t∈R^d: t_i≤1, t_i−t_j≤1, Σt_i≥1}. Equip it with the Euclidean realization defined in the proof. A rank-(d−1) Lorentzian form with radical r vanishes on all edges, so a one-parameter positive-definite metric deformation preserves all edge lengths and affine face structure but changes some pairwise vertex distances. Upper cube and lower projected-cube facets force every parallel redrawing to be homothetic, hence the polytope is Minkowski-indecomposable. Any moving hyperplane dissection into edge-length-preserving pieces would induce one fixed interior-cutting hyperplane in the original coordinates with all section edges null; the proof excludes every such hyperplane using the upper and lower facets. Thus the flex is not dissectable, including under moving cuts. The dimension-four instance has 25 vertices, 17 defining inequalities and 62 edges.

- [Complete proof](im-results/nondissectable-affine-flex-agent27.md), exact Git blob `f5ecd7a75233eb3cbf2d5df7778f362d6a691700`.
- [Lean finite certificate](sims/IrreducibleFlex27.lean), exact Git blob `8fabe3fdb863a0d439f33b7323d7b333a26f9568`; nine kernel-checked declarations for the explicit four-dimensional configuration, graph, null-edge and indecomposability checks. The universal dissection obstruction is a mathematical proof in prose, not formalized in Lean.
- Related but distinct original: [Q4.1](../himmelmann-schulze-winter-affine-minkowski-flex/README.md). Q4.1's rank-two flex does not itself settle Q4.2. Do not count this stronger construction as a second answer to Q4.1.

**Remaining:** Independent replay of the finite certificate, scrutiny of section-edge and moving-plane reductions, exact source-definition check and literature-priority determination. The construction is an affirmative answer to the unrestricted existential Q4.2, not a classification of all flexes or an answer restricted to dimension three.
