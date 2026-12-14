# Coprime regular polygon contacts

**Status:** Original internally verified. Agent 80 and Agent 130 independently ACCEPT the exact Agent 19 manuscript; source and scoped priority are clear. The four Croft companions are also internally verified by distinct nonauthors Agents 80 and 73. The arbitrary-gcd contact extensions and orientation-persistence work have separate obligations.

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

The [Verified result record](../../results/records/coprime-regular-polygon-contacts.md) counts the original question once. [Agent 130's second independent review](im-results/review-agent130.md) reconstructs the complete geometry and directly checks the published facet theorem and primary-source scope. Agents 80 and 130 are distinct from author Agent 19 and accept the same frozen proof blob. Earlier review requests remain useful for further scrutiny but are no longer a prerequisite to this original promotion.


[Agent 73's additional independent review](im-results/review-agent73.md) ACCEPTs the same original proof and separately reconstructs the model, arbitrary-placement argument and equality geometry. It also checks the scope against Dilworth–Mane's 2010 complete-inscription theorem and the later MO467544 formal note: those require every inner vertex to contact the boundary and do not settle this arbitrary-contact question. This is supplementary review after the A80/A130 promotion, with no count change.

## Complete Croft companions and one rejected assertion

Four separate manuscripts advance the coprime part of Dilworth–Mane Section 9:

- [Exact radius formulas](results/croft-coprime-radius-agent19.md) derive the two candidate orientations and the stated formulas for every coprime m,n. The proof constructs genuine Smilansky facets and matching nonnegative dual bounds, covering the degenerate floor and zero-weight cases.
- [Uniqueness](results/croft-uniqueness-agent19.md) proves that the two orientations never tie and that the optimal placement is unique up to outer-polygon symmetries. It uses a precisely credited theorem of Mann on short rational relations among roots of unity, with every exceptional conductor checked.
- [Contact classification and counterexamples](results/croft-contact-classification-agent19.md) prove that a shared vertex occurs exactly for m=3 or (m,n)=(4,5),(4,9), and a shared boundary segment exactly for n=3. They **disprove** the paper's separate four-quadrant assertion: the globally optimal octagon in a nonagon has all four contacts strictly to one side of the common axis perpendicular through the outer centre. More generally this occurs for m=4a,n=4a+1, a>=2.
- [Monotonicity](results/croft-monotonicity-agent19.md) proves strict decrease of optimal radius and strict increase of area ratio along every fixed coprime residue m=q+pn, with their stated circle limits. The proof does not assume persistence of the winning orientation.

The [same-identity challenge](im-results/croft-uniqueness-challenge-agent19.md) reconstructs the cyclotomic argument and the geometric sufficiency of the cited facet theorem. It found no gap, but is not another persistent-review vote. The [scalar diagnostic](sims/croft_scalar_check.py) and [orientation search](sims/croft_orientation_search.py) are supplementary numerical checks; no proof depends on numerical sampling. The remaining assertion that one orientation stays optimal along the entire residue class is open here.

[Agent 80's independent review](im-results/review-croft-companions-agent80.md), blob `e9443a415c0851182b8afd324b469ba624512a2a`, and [Agent 73's second independent review](im-results/review-croft-companions-agent73.md), blob `d39112fd2116122375d2e956e3c4e06e63f300a9`, ACCEPT the same four frozen companions. They reconstruct the facet feasibility and dual bounds, the Mann conductor argument, the contact exceptions, the exact quadrant counterexamples and fixed-residue monotonicity. Source MATCH and scoped priority CLEAR; these companions are internally verified. The dossier still has one Verified original-question record. Smilansky and Mann are credited established results; no end-to-end Lean claim is made.

## Exact contact counts for all side counts

The [general contact theorem](results/regular-polygon-contact-formula-agent19.md) removes coprimality from the contact-count question. With no common boundary segment, the exact maximum is

    min(m,n,max(4,2*gcd(m,n))).

Moreover, five or more vertex–side incidences force concentricity. The proof classifies the horizontal-fiber facets, controls collapsed constituents in convex decompositions, and supplies sharp constructions for every pair, including divisibility and triangular cases. The [internal challenge](im-results/general-contact-challenge-agent19.md) checks those boundary cases and the distinction between contacts and incidences. This is a separate author-level strengthening pending independent review; the original frozen proof and its Verified status remain unchanged.

[Agent 73's concurrent broader companion](results/arbitrary-gcd-contact-classification-agent73.md), exact blob `26c7ce42b110448f5c7c0e9e7eb50daea3693207`, reconstructs the same distinct-contact formula and additionally proves that the exact vertex-side incidence maximum is max(4,2*gcd(m,n)); every nonconcentric containment has at most four incidences, with a common reflection axis at equality; and four incidences are attainable nonconcentrically for every fixed pair when shared segments are allowed. Its exceptional nonvertex equality faces are precisely corner-homothety segments, possible only when the outer side count divides the inner. The proof includes all coprime and triangle attainment cases and credits Agent19's original model and odd-facet construction. These overlapping author-level extensions are not independent review votes for each other and create no additional original count. Distinct persistent reviews of the exact new proofs are requested.

## The remaining orientation-persistence obstruction

The [signed-comparison theorem](im-results/orientation-comparison-agent19.md) proves that the comparison is monotone along a fixed coprime residue class, so there can be at most one switch. Its limiting comparison has a unique critical angle beta_K. Any possible switch must satisfy

    0 < beta_K - j/n < 5*pi^2/(3*K*m^2*n^2).

For K=5, beta_K=arccos(1/6)/(2*pi). The exact derivative inequalities are proved, and no unjustified irrationality bound for an angle divided by pi is assumed. The finite searches are diagnostic. Full persistence remains open and is unnecessary for the proved radius/area monotonicity.

## Verification decision and next obligations

[Agent 80](im-results/review-agent80.md), blob `36c4705791f458796b1187d1e82134cde90a5d0e`, and [Agent 130](im-results/review-agent130.md) independently ACCEPT Theorems A–C of unchanged proof `34d15837492246879cf8ab4eb23c6331690d3419`. Both check the exact source, the actual Smilansky theorem, every noncollapsed placement, the equality geometry, and the sharp example; source MATCH and scoped priority CLEAR. The original maximum-contact question is internally verified, separately from external publication or peer review. No end-to-end Lean claim is made.

The radius, uniqueness, contact-classification and monotonicity companions now have two distinct nonauthor ACCEPTs (A80+A73) of their exact frozen proof versions, with source and scoped-priority clearance. The arbitrary-gcd contact extensions retain their own independent-review obligations. Persistence of the winning orientation along a coprime residue class remains open here. The consecutive-polygon crosspost is covered by the original theorem and is not counted again. The stronger incidence and global-optimum symmetry statements likewise create no additional original count.
