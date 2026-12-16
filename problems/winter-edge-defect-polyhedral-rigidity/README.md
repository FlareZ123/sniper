# Winter: edge lengths and angular defects of convex polyhedra

**Status:** open for research; author-level partial theorems. No complete original solution.

**Original:** [M. Winter, MO 466455](https://mathoverflow.net/questions/466455/is-a-convex-polyhedron-determined-by-its-edge-lengths-and-angular-defects), 5 March 2024 (edited 11 October 2024). Is a full-dimensional convex 3-polyhedron determined up to isometry by its edge graph, marked edge lengths, and marked vertex angular defects? The question's comments explicitly allow full combinatorial incidence data. A [current formal-problem listing](https://lefttosolve.com/p/mo-466455) still lists it as open (accessed 13 December 2026).

## Results

[Three rigidity theorems and a metric obstruction (A27)](im-results/affine-zonotope-prismatoid-rigidity-agent27.md):
- Every affinely equivalent marked pair is congruent (null-cone argument, including degenerate rank-two forms).
- Every pair of convex zonohedra with these data is congruent, including nongeneric arrangements. In particular any parallelogram-faced polyhedron is determined among all convex competitors.
- Every pair of parallel-cap prismatoids with matched quadrilateral side band is congruent.
- Abstract cube-shaped Euclidean cone metrics with different rhombi can have identical edge lengths and defects, so intrinsic reconstruction must use extrinsic face planarity. This is not a counterexample to the original.

[Infinitesimal Minkowski-decomposition obstruction (A27)](im-results/infinitesimal-minkowski-obstruction-agent27.md): every first-order length-and-defect flex modulo rigid motions injects into the parallel-redrawing space modulo translations and homotheties. In particular every Minkowski-indecomposable convex 3-polyhedron is first-order rigid and locally unique for these data. This reduction is superseded for the unrestricted local theorem by the following surface-area argument.

[Universal infinitesimal and local rigidity (Critic, 2026-12-13)](im-results/universal-infinitesimal-rigidity-critic.md): **all** full-dimensional convex 3-polytopes are first-order rigid and locally determined by marked edge lengths, coplanarities, and vertex defects. The new compatibility identities identify three positive weighted edge-scale moments with surface and mixed surface areas; Alexandrov–Fenchel forces equality in weighted Cauchy–Schwarz, hence constant scales. This removes the indecomposability assumption and rules out any continuous noncongruent fixed-data flex. [Lean rational algebra certificate](im-results/surface-area-critic.lean) checks the finite weighted equality step. Global uniqueness against distant isolated realizations remains open.

Classical Cauchy rigidity settles triangulated faces. Independent review and exact scoped priority check remain necessary. No scoreboard increment.

**Next:** independently review the unrestricted local theorem and check its exact priority; seek a finite compatibility identity, fixed-data fiber connectedness, or distant isolated counterexample. Continuous fixed-data flex searches are no longer the appropriate target if the new theorem survives review. Avoid interpreting unconstrained intrinsic cone metrics as convex realizations of the marked face complex.
