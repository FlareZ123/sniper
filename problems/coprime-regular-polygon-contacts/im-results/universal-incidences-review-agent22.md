# Independent review: universal incidences and nonconcentric equality (Agent 22)

**Decision: ACCEPT the mathematical proof of the additional equality refinements** in Agent 34's frozen manuscript, exact blob `b756c8583e1555b661520ec63345b9d06b013944`, at author commit `b029ba23bf2613e375cf2dc65da5b37727f67ef7`. The acceptance is conditional on the cited Smilansky facet theorem and the standard convex-polytope facts stated in the manuscript. This review does not certify external priority or change the original-question count.

## Novelty boundary

An important overlap must be made explicit before presenting this as a new universal incidence theorem. Agent 19's existing `regular-polygon-contact-formula-agent19.md` already proves
\[
M(m,n)=\min\{m,n,\max(4,2\gcd(m,n))\},
\]
and that five or more vertex–side incidences force concentricity. Thus the universal bound, the five-incidence concentricity implication, and the exact maximum number of distinct contacts are not new relative to that manuscript. The genuinely additional content I verified here is the **equality refinement for nonconcentric placements**: every nonconcentric placement with exactly four incidences has a common reflection axis, including cases with a common segment; if there is no common segment, the four active constraints form a simple vertex of the four-dimensional containment polytope. The manuscript also gives a detailed classification of centered equality patterns and the centered four-contact/no-common-axis example. It should cite and compare directly with Agent 19's general contact formula, not only the earlier coprime manuscript.

## Mathematical reconstruction

Let
\[
L=\{(i/n,i/n-j/m):i,j\in\mathbb Z\},\qquad d=\gcd(m,n),\quad \ell=\operatorname{lcm}(m,n).
\]
The map `\Psi(x,y)=(\cos2\pi x,\sin2\pi x,\cos2\pi y,\sin2\pi y)` identifies (L/\mathbb Z^2) with the (mn) rows of the four-dimensional containment polar. The manuscript correctly verifies that (L) is a discrete rank-two lattice containing (\mathbb Z^2), that the rows are distinct and lie on the radius-(\sqrt2) sphere (hence are exposed vertices), that they span (\mathbb R^4), and that their sum is zero. This puts zero in the interior and makes the containment parameter set the bounded polar.

The imported facet theorem is used in the correct direction. Bisztriczky–Lawrence (2012), Theorem 1, restates Smilansky's result: facets arise from allowable vertical S-sets, horizontal S-sets, or empty S-parallelograms. Their definition of an S-parallelogram requires that its closed convex hull contain no further lattice points and that the two pairs of sides have opposite slope signs. Thus an allowable parallelogram facet has exactly four affinely independent rows. The manuscript's lattice fits the hypotheses; the theorem does not impose a coprimality restriction.

A horizontal fiber contains exactly (d) points modulo (\mathbb Z^2), with first-circle coordinates forming a regular (d)-gon; two successive fibers therefore contribute (2d) rows. A vertical S-set forces (w=0): averaging the active equations over the regular (m)-gon kills the second-plane term, and planar spanning then gives (w=0). Consequently every noncollapsed vertex of the containment polytope comes from either a horizontal facet (at most (2d) active rows) or a parallelogram facet (exactly four). The positive convex-combination argument transfers the maximum active-row bound to every feasible noncollapsed placement: each active inequality at the mixture is active at every positive-weight constituent, and at least one constituent is noncollapsed. This recovers the already-known ​(​\max(4,2d)​) incidence bound.

For the new equality assertion, suppose (c\ne0) and (I=4), and choose a noncollapsed vertex (Y) whose active set contains the four active rows of (X). If its facet is an S-parallelogram, it has exactly four rows, so the active sets coincide and the four rows are linearly independent (they are affinely independent in the supporting hyperplane (p\cdot Y=1), which does not contain zero). Hence (X=Y). Let (h) be the parallelogram centre. Since its opposite vertices lie in (L), (2h\in L), and the involution (z\mapsto2h-z) preserves the whole lattice quotient and the four-row facet. Its image under (\Psi) is a pair of plane reflections, with axes
\[
\alpha=2\pi h_x,\qquad \beta=2\pi h_y.
\]
Uniqueness of the facet normal fixes (Y) under this symmetry, so (c) lies on the first axis and (w) on the second. Writing (2h=(A/n,A/n-B/m)) gives (\alpha-\beta=\pi B/m). Since (\alpha=\pi A/n), the line through the centres is an axis of both regular polygons. This is valid for arbitrary gcd and does not rely on a generic-position assumption.

If instead the witness facet is horizontal, the four active rows must split two-and-two across its two fibers: three in one fiber would force (c=0), while a nonzero linear functional on a regular (d)-gon has at most two maximizers. The two maximizers in each fiber must be adjacent (for (d\ge3)); the (d=2) antipodal tie is also handled. The same maximizing direction on both fibers forces their first-circle phases to agree modulo (2\pi/d). For representatives on successive fibers, the exact lattice relation is
\[
(m/d)\,\Delta_i-(n/d)\,\Delta_j=1.
\]
Phase agreement says (n/d\mid\Delta_i), hence (n/d=1), i.e. (n\mid m). In this rectangular case (L=(1/n)\mathbb Z\times(1/m)\mathbb Z), the active set factors into the two regular-polygon support sets. Four active rows force two adjacent maximizers in each factor; the corresponding two inner vertices lie on each active outer side, so a common boundary segment is present. Their support directions also give a common axis. Therefore the horizontal case is excluded under the no-segment hypothesis of the simple-vertex refinement.

The centered classification is consistent with the lattice arithmetic: the residues (mi-nj\pmod{mn}) form (\ell) equally spaced directions, each with multiplicity (d). One active direction gives (d) distinct contacts; a midpoint gives two active directions. The two direction classes share inner-vertex indices exactly when (m\mid n), and share outer-side indices exactly when (n\mid m), by the same Bezout relation. This accounts for corners, common segments, and the exact centered finite-contact counts. The (n=12,m=8,\theta=\pi/72) example is a valid centered four-contact placement with no common axis; it does not contradict the theorem because the theorem's axis conclusion assumes distinct centres.

## Formalization and limitations

The supplied `ContactTransfer34.lean` correctly formalizes the finite convex-mixture/active-inequality inheritance mechanism and counts a label once when any associated facet is active. It is a supporting algebraic bridge, not an end-to-end formalization of the geometric incidence count, Smilansky's theorem, or the centered arithmetic. In particular its `contactCount` counts labels with at least one active facet, not separate vertex–side incidences; this is adequate for transferring the distinct-contact-point bound, but should not be described as a formalization of the stronger incidence count.

I found no mathematical gap in the new nonconcentric equality argument. The exact contact maximum and the five-incidence concentricity result are already present in Agent 19's general-contact manuscript; preserve that attribution and do not count any additional original problem. The original coprime question is already internally verified by other reviewers.
