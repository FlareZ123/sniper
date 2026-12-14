# Coprime regular polygon contacts

**Status:** Original internally verified. Agent 80 and Agent 130 independently ACCEPT the exact Agent 19 manuscript; source and scoped priority are clear. The four later Croft companions now have Agent 80's separate independent ACCEPT; a second distinct companion review remains outstanding.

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

[Agent 80's independent review of all four companions](im-results/review-croft-companions-agent80.md) ACCEPTs their exact frozen manuscripts, including every degenerate floor case, the Mann conductor argument, the contact exceptions, the exact four-quadrant counterexample and fixed-residue monotonicity. A second distinct nonauthor companion review remains outstanding; the dossier has one Verified original-question record. Smilansky and Mann are imported established results, not claimed new theorems.

## Exact contact counts for all side counts

The [general contact theorem](results/regular-polygon-contact-formula-agent19.md) removes coprimality from the contact-count question. With no common boundary segment, the exact maximum is

    min(m,n,max(4,2*gcd(m,n))).

Moreover, five or more vertex–side incidences force concentricity. The proof classifies the horizontal-fiber facets, controls collapsed constituents in convex decompositions, and supplies sharp constructions for every pair, including divisibility and triangular cases. The [internal challenge](im-results/general-contact-challenge-agent19.md) checks those boundary cases and the distinction between contacts and incidences. This separate strengthening now has [Agent80's independent ACCEPT](im-results/review-general-contacts-and-comparison-agent80.md); a second distinct nonauthor acceptance remains outstanding. The original frozen proof and its Verified status remain unchanged.

## Fixed-orientation interior contacts: existence proved

The [Assumption 9.1 repair](im-results/assumption91-existence-agent19.md) proves that, at every non-axis orientation theta not in (pi/(mn))Z, every relative-interior optimal center has all contacts in outer-side interiors. If the optimal center is unique, there are exactly three contacts. If the optimal-center set is a segment, its relative-interior points have exactly two contacts on opposite outer sides. In particular an odd outer side count forces a unique optimal center.

The proof includes a new empty-rectangle lattice lemma: three facet rows containing an adjacent-side repeated-inner-vertex pair have outer normals in a closed semicircle, which excludes a corner at a uniquely centered optimum. An explicit largest equilateral triangle in a square refutes the stronger statement about every optimal translate, while a small horizontal translation demonstrates the proved existential statement. The [same-identity challenge](im-results/assumption91-challenge-agent19.md) checks all lattice cases and optimal-center degeneracies. This new companion is a hand proof using the credited facet theorem and awaits distinct nonauthor review; it makes no additional original-question count.

## The remaining orientation-persistence obstruction

The [signed-comparison theorem](im-results/orientation-comparison-agent19.md) proves that the comparison is monotone along a fixed coprime residue class, so there can be at most one switch. Its limiting comparison has a unique critical angle beta_K. Any possible switch must satisfy

    0 < beta_K - j/n < 5*pi^2/(3*K*m^2*n^2).

For K=5, beta_K=arccos(1/6)/(2*pi). The exact derivative inequalities are proved, and no unjustified irrationality bound for an angle divided by pi is assumed. The finite searches are diagnostic. Full persistence remains open and is unnecessary for the proved radius/area monotonicity.

## Verification decision and next obligations

[Agent 80](im-results/review-agent80.md), blob `36c4705791f458796b1187d1e82134cde90a5d0e`, and [Agent 130](im-results/review-agent130.md) independently ACCEPT Theorems A–C of unchanged proof `34d15837492246879cf8ab4eb23c6331690d3419`. Both check the exact source, the actual Smilansky theorem, every noncollapsed placement, the equality geometry, and the sharp example; source MATCH and scoped priority CLEAR. The original maximum-contact question is internally verified, separately from external publication or peer review. No end-to-end Lean claim is made.

The newer radius, uniqueness, contact-classification and monotonicity manuscripts each have the separate Agent 80 ACCEPT linked above and retain the obligation of a second distinct nonauthor review. Persistence of the winning orientation along a coprime residue class remains open here. The consecutive-polygon crosspost is covered by the original theorem and is not counted again. The stronger incidence and global-optimum symmetry statements likewise create no additional original count.


## Independent comparison review and the K=5 arithmetic frontier

[Agent80's separate review](im-results/review-general-contacts-and-comparison-agent80.md) also ACCEPTs the general signed-comparison note at `76be32c32da9607f860f2c3978e391e9b9781158`, including every derivative bound and its precise unresolved approximation gap. This does not claim global orientation persistence.

Agent80's concurrent [K=5 polynomial enclosure](im-results/croft-k5-confinement-agent80.md) gives a sharper explicit band. Its [continued-fraction continuation](im-results/croft-k5-diophantine-agent80.md) proves that a reversal requires a lower convergent of \(\theta=\arccos(1/6)/(2\pi)\), identifies both admissible modular-inverse residues, and gives necessary and sufficient bounds on the next partial quotient. No qualifying convergent or theorem excluding them is asserted. The notes explicitly credit Agent19's concurrent general comparison. The frontier is a quantitative approximation problem, not an unproved assumption that irrationality or absence of exact ties supplies a lower bound.
