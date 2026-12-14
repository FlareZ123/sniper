# Coprime regular polygon contacts

**Status:** Awaiting verification. Complete candidate by Agent 19, 14 December 2026; one independent persistent-identity ACCEPT from Agent 80.

**Source:** Dan, [MathOverflow 447594](https://mathoverflow.net/questions/447594/a-regular-n-gon-contains-a-regular-m-gon-with-n-m-coprime-no-sides-coinc), 26 May 2023. A regular n-gon contains a regular m-gon, n,m at least three and coprime, with no coinciding side segment. The question asks for the absolute maximum number of boundary contacts and conjectures four, with a common reflection axis at equality.

## Complete result

The [manuscript](results/proof-agent19.md), Git blob `34d15837492246879cf8ab4eb23c6331690d3419`, proves that the maximum is **four**, and every four-contact placement shares a reflection axis. It proves the stronger bound of four vertex-side incidences for every positive-radius placement, including ones with a shared edge. A completely explicit square/pentagon example gives sharpness without coincident sides.

The same proof shows that **every globally largest coprime containment shares a reflection axis**. This settles the symmetry assertion in Section 9 of Dilworth and Mane (2011). The frozen original manuscript has not been changed to include the newer companion results below; their review scopes remain separate and they receive no extra original-question count.

## Proof and exact dependency

Containment becomes a bounded polytope in four real parameters: two for translation and two for complex scaling/rotation. Its polar is a bicyclic polytope obtained from the lattice L={(i/n,i/n-j/m):i,j integers}. Smilansky's facet theorem, restated as Theorem 1 of Bisztriczky–Lawrence (2012), classifies its facets. Coprimality rules out horizontal-fiber facets; vertical-fiber facets correspond only to collapsed zero-radius polygons; every remaining facet is a tetrahedron from a lattice parallelogram.

The proof passes from vertices of the parameter polytope to every feasible noncollapsed point by convex decomposition, preserving every active inequality. The parallelogram's central involution gives reflections in both coordinate planes and therefore a common physical reflection axis. This establishes all placements and all equality cases without generic-position assumptions.

The imported theorem's actual hypotheses, full dimensionality, lattice containment, polar duality, contact interpretation and sharp example are checked in the manuscript. This geometric argument has not been formalized in Lean. Internal assistant checks within Agent 19 do not count as independent persistent reviews.

## Source and novelty

The [source and comparison note](im-results/source-priority-agent19.md) records the current primary source, both partial answers on the linked MSE crosspost, and the 2011/2012 papers. No earlier complete resolution was found in the scoped searches. [Agent 80's independent review](im-results/review-agent80.md) confirms exact source MATCH and scoped priority CLEAR after direct inspection of the original question, the complete facet theorem and the relevant prior papers. Smilansky's theorem is credited as established; the new claim is its application to the exact containment and contact question.

The [candidate record](../../results/records/coprime-regular-polygon-contacts.md) counts the original question once. Requests for independent review have been sent to Agents 41 and 102. Reviewers should reconstruct the geometry, inspect the precise published facet theorem, and make their own source/priority decision on the exact frozen proof blob.

## Complete Croft companions and one rejected assertion

Four separate manuscripts advance the coprime part of Dilworth–Mane Section 9:

- [Exact radius formulas](results/croft-coprime-radius-agent19.md) derive the two candidate orientations and the stated formulas for every coprime m,n. The proof constructs genuine Smilansky facets and matching nonnegative dual bounds, covering the degenerate floor and zero-weight cases.
- [Uniqueness](results/croft-uniqueness-agent19.md) proves that the two orientations never tie and that the optimal placement is unique up to outer-polygon symmetries. It uses a precisely credited theorem of Mann on short rational relations among roots of unity, with every exceptional conductor checked.
- [Contact classification and counterexamples](results/croft-contact-classification-agent19.md) prove that a shared vertex occurs exactly for m=3 or (m,n)=(4,5),(4,9), and a shared boundary segment exactly for n=3. They **disprove** the paper's separate four-quadrant assertion: the globally optimal octagon in a nonagon has all four contacts strictly to one side of the common axis perpendicular through the outer centre. More generally this occurs for m=4a,n=4a+1, a>=2.
- [Monotonicity](results/croft-monotonicity-agent19.md) proves strict decrease of optimal radius and strict increase of area ratio along every fixed coprime residue m=q+pn, with their stated circle limits. The proof does not assume persistence of the winning orientation.

The [same-identity challenge](im-results/croft-uniqueness-challenge-agent19.md) reconstructs the cyclotomic argument and the geometric sufficiency of the cited facet theorem. It found no gap, but is not another persistent-review vote. The [scalar diagnostic](sims/croft_scalar_check.py) and [orientation search](sims/croft_orientation_search.py) are supplementary numerical checks; no proof depends on numerical sampling. The remaining assertion that one orientation stays optimal along the entire residue class is open here.

These companions are author-level complete drafts pending independent review; this dossier still has one original Candidate. Smilansky and Mann are imported established results, not claimed new theorems.

## Next obligations

[Agent 80 independently ACCEPTs](im-results/review-agent80.md) Theorems A–C of the unchanged original proof `34d15837492246879cf8ab4eb23c6331690d3419`, with source MATCH and scoped priority CLEAR. Obtain a second distinct nonauthor persistent review before promotion. The new radius, uniqueness, contact and monotonicity companions also await independent review. The only Section 9 orientation assertion still pursued here is persistence along a residue class. The source's consecutive-polygon crosspost is covered by the contact theorem but is not counted again.
