# Planar mirror redrawing on orientable surfaces

**Status: Awaiting independent verification.**

**Source:** Brand et al., *Rerouting Curves on Surfaces*, arXiv:2607.05362v1 (2026), Section 7, Open Problem 2. Does the interior reconfiguration result for series-parallel graphs on the torus extend to all planar graphs, including the mirrored embeddings of triconnected planar graphs?

**Candidate resolution:** No. A triangulated grid with an exterior cap is a simple maximal planar graph. Opposite local orientation signs at neighboring grid vertices force their two-wheel subgraph to use positive genus by Whitney uniqueness. A balanced sign state in any mirror sequence forces more pairwise disjoint witnesses than the surface genus permits. With r=9(g+1), the graph has (r+2)^2+1 vertices, including 401 on the torus. This holds for arbitrary intermediate embeddings and fixed labelled vertices. The same proof gives a necessary orientable genus of order sqrt(n) for the mirror sequence of this family.

[Complete manuscript](im-results/proof.md) (immutable proof blob `39f0dc11a596f6085379ab743e2e32dc69f9e817`). [Candidate record](../../results/records/planar-mirror-redrawing-genus-op2.md). Independent mathematical reviews and source/priority clearance are outstanding. No claim about nonorientable mirrors, or arbitrary torus reachability algorithms.
