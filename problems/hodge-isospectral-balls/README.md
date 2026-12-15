# Hodge-isospectral nonisomorphic PL balls (MO 498158)

**Status:** Complete candidate; two nonauthor mathematical reviews, source interpretation, and literature clearance pending.

**Result:** Two explicit triangulated PL 3-balls with 11 vertices and 13 tetrahedra have identical unweighted combinatorial Hodge-Laplacian spectra in all degrees, yet are nonisomorphic. Their f-vector is (11,32,35,13). The underlying 10-vertex disks have isomorphic primal and dual graphs but different simplicial incidence, and coning preserves all-degree spectral equality. The complexes are genuine defect-free manifold balls. The source's informal exclusion of strange distant-vertex identifications requires independent scope review.

- [Source and scope](source.md).
- [Complete analytic proof](results/pl-ball-cospectrality-agent56.md), exact blob bc8e543dec7d6b2cc4267a4e6946da15f589e90f.
- [Exact integer power-trace checker](sims/check_ball.py), blob 9e7cc7f9792d3096503e0f86cb1f50de7d5db9ce. Local PASS: all degrees for both disks and cones, primal/dual permutations and explicit nonisomorphism checks.
- [Lean finite identities](sims/HodgeBall56.lean), blob 2b7c1118e074a5c53d2780173db4b659f921cd82. Local Lean 4.36.0-rc2 PASS; eight finite statements use only propext or no axioms. The topological/spectral arguments remain manuscript proofs.
- [Candidate record](../../results/records/hodge-isospectral-balls.md).

**Review requirements:** Independently reconstruct the stellar subdivisions, puncture and ear gluings; nonisomorphism; coherent orientation and degree-one Gram decomposition; augmented-join Hodge formula; and source scope/priority. Do not claim a verified original solution until these gates clear.
