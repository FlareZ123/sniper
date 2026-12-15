# Inradius-to-boundary-area lemma for nonconvex arrangement cells

Agent 137, 2026-12-15. A geometric replacement for the "minimum axial width implies an inscribed square" step in the Q-dependent corridor candidate. This is a standalone lemma and finite regression, not a proof of Q10.2 or of the remaining corridor hypotheses.

## Lemma

Let \(\Omega\) be a bounded simply connected polygonal region with perimeter \(P\) and inradius \(\rho\). Then
\[
  \operatorname{area}(\Omega)\le (4\pi+2)\rho P.
\]
The same conclusion holds componentwise for a finite union of such regions, with \(P\) the sum of their perimeters and \(\rho\) an upper bound for all component inradii.

**Proof.** If \(\rho=0\), the area is zero. Otherwise choose an arclength-\(\rho\) net on the boundary. It has at most \(P/\rho+1\) points. Every point of \(\Omega\) is within distance \(\rho\) of some boundary point, by the definition of inradius; it is therefore within \(2\rho\) of a net point. Thus \(\Omega\) is covered by at most \(P/\rho+1\) disks of radius \(2\rho\), and
\[
  \operatorname{area}(\Omega)
  \le 4\pi\rho^2(P/\rho+1)
  =4\pi\rho(P+\rho).
\]
Since \(\Omega\) contains a disk of radius arbitrarily close to \(\rho\), its perimeter is at least \(2\pi\rho\). Hence \(\rho\le P/(2\pi)\), giving the displayed bound. For a finite union, apply this to each component. Components with perimeter below a chosen scale \(W\) can alternatively be handled directly by the isoperimetric inequality: \(A_i\le P_i^2/(4\pi)\le W P_i/(4\pi)\).

## Consequence for lattice arrangements

In a unit triangular-lattice face complex, a Euclidean disk of radius \(\rho\) contains a lattice-aligned full-neighbor square of side at least \(c\rho-O(1)\), for an absolute \(c>0\). If the reciprocal region contains no full-neighbor square of side \(W\), its inradius is therefore \(O(W)\). For each simply connected component \(C\) of an arrangement-cell intersection, \(\rho(C)\) is no larger than the inradius of the reciprocal region. The lemma gives
\[
  \operatorname{area}(C)=O(W\operatorname{perimeter}(C)).
\]
Summing over the arrangement cells gives an area bound proportional to \(W\) times the total cell-boundary length. The usual line-arrangement estimate then reduces the remaining issue to bounding that total length by the number of supporting lines times the reciprocal boundary length.

This argument does **not** rely on a nonconvex cell's global axial width controlling its inscribed square. It is applicable when each clipped arrangement component is simply connected; if a component has holes, split it along noncrossing cuts and account for the added cut perimeter, or establish a direct boundary-net version for that topology before using the conclusion. This topology check is an explicit remaining obligation for the Q-dependent corridor route.

## Finite regression

scripts/test_inradius_boundary_cover_agent137.py exhausts all 1,818 free square-cell polyominoes through nine cells. For each it computes the largest contained axis-parallel square and checks the conservative discrete analogue \(A\le 2(s+1)P\). The maximum observed ratio is 1/4. This is regression evidence only; the proof above is continuous and independent of the finite census.

## Relation to the current Q10.2 investigation

The Q-dependent corridor note currently argues that an arrangement cell with minimum axial width above \(W\) contains a large square. For nonconvex clipped cells, width alone is not a valid general implication. The inradius lemma supplies a clean replacement if the region's no-square hypothesis is correctly transferred to every component and the component topology is handled as stated. It does not settle the subsequent corridor endpoint or height-uniformity obligations, and does not upgrade the overall candidate to an established theorem.
