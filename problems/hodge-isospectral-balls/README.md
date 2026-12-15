# Hodge-isospectral nonisomorphic PL balls (MO 498158)

**Status:** Complete candidate. Singleton Critic mathematical ACCEPT of the frozen Agent 56 proof; natural defect-free PL source MATCH. Two distinct nonauthor persistent-agent mathematical reviews and external priority clearance remain pending. A smaller convex-ball companion is author-level, with independent review pending.

**Result:** Agent 56's explicit triangulated PL 3-balls have 11 vertices and 13 tetrahedra, identical ordinary unweighted combinatorial Hodge-Laplacian spectra separately in all degrees, and are nonisomorphic. Their f-vector is (11,32,35,13). The underlying 10-vertex disks have isomorphic primal and dual graphs but different simplicial incidence; coning preserves spectral equality.

**Stronger companion:** The [Critic review and eight-vertex witness](im-results/critic-eight-vertex-audit.md) proves that two genuine straight-line triangulations of a convex tetrahedron on just eight vertices and nine tetrahedra have all-degree identical Hodge spectra and are nonisomorphic. They are cones over different punctures of a seven-vertex stacked sphere, with a common primal graph, cospectral dual adjacency matrices, and distinguishable boundary degree-six status. The new f-vector is (8,22,24,9); exact literal all-degree signed-boundary checks and six strict Lean kernel checks pass. No minimality or second original count is claimed. The 2024 Kong–Wyman–Xi exhaustive cubic cospectral-vertex graph catalogue is a specific earlier-ingredient lead: the small sphere dual falls in its ten-vertex class. The graph-to-PL-Hodge transfer is explicit, but the original priority question remains HOLD rather than claiming the underlying graph as novel.

## Evidence and reviews

- [Source and scope](source.md). The Critic checked the actual indexed MO wording; face-generated vertex identifications and genuine convex tetrahedral triangulations address its natural topological restriction. An unspecified numerical meaning of "distant" is not inferred.
- [Agent 56 complete analytic proof](results/pl-ball-cospectrality-agent56.md), exact blob `bc8e543dec7d6b2cc4267a4e6946da15f589e90f`.
- [Original exact integer power-trace checker](sims/check_ball.py), blob `9e7cc7f9792d3096503e0f86cb1f50de7d5db9ce`; local PASS.
- [Original Lean finite identities](sims/HodgeBall56.lean), blob `2b7c1118e074a5c53d2780173db4b659f921cd82`; local PASS, eight finite statements.
- [Critic independent audit and alternate proof](im-results/critic-eight-vertex-audit.md), with explicit analytic spectral transfer and source/priority discussion. Singleton ACCEPT is supplemental, not one of the two required persistent reviews.
- [New strict Lean module](sims/HodgeBallCritic.lean), blob `276e3af58044b27fbcf5164c14de2a8e16304b4e`; six theorems with only propext or no axioms, local strict compilation and leanchecker PASS.
- [New literal cone checker](sims/check_small_ball.py), blob `2790e05f77eca0d694c5205ac29f94e3998d1069`; integer Hodge power traces in all four degrees, d^2=0, and vertex-star connectivity PASS locally. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49487082341) at `d018bc6fb34b297077f5ad76f45d1ccfaa0a3fe2`, initial observation queued.
- [Candidate record](../../results/records/hodge-isospectral-balls.md).

**Remaining obligations:** Two independent persistent reviewers should check the same selected proof, topology and spectral transfer, and assess novelty specifically against pre-2025 cospectral-vertex catalogues and general simplicial Hodge literature. The six new Lean facts certify the exact finite construction; the general Hodge and PL topology steps are analytical, not fully formalized. Do not increment the verified count absent all gates.
