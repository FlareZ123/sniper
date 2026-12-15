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

This argument does **not** rely on a nonconvex cell's global axial width controlling its inscribed square. More importantly, for the reciprocal graph one can avoid clipped arrangement cells altogether.

Let \(G\) be the connected plane reciprocal graph and let \(K\) be the union of the closures of all bounded faces. Each bounded face is an elementary lattice triangle. Take the connected components \(K_\alpha\) of \(K\), grouping closures that meet even at a cut vertex or along a nested cycle.

Each \(K_\alpha\) has no holes. Indeed, suppose a bounded component \(H\) of \(\mathbb R^2\setminus K_\alpha\) existed. Its boundary is contained in \(G\) and contains a separating closed graph walk. The face(s) immediately on the \(H\)-side of the separating cycle are bounded faces of \(G\), and their closures meet \(K_\alpha\) along the cycle edges. The planar dual is connected; following dual edges through the faces inside \(H\) shows that the closure of every bounded face in \(H\) belongs to the same component \(K_\alpha\). Thus \(H\) is already filled by \(K_\alpha\), a contradiction. This also handles nested cycles joined by bridges: bounded faces on both sides of an inner cycle have closures meeting along that cycle and are grouped into the same \(K_\alpha\). If a component boundary has pinch vertices, split it there into simple polygonal pieces; the pieces have disjoint interiors and their boundary lengths sum to \(P_\alpha\).

A boundary edge of \(K_\alpha\) cannot have a bounded face on its other side, since that face closure would meet \(K_\alpha\) along the edge and belong to the same component. Thus every such edge is incident to the unbounded face. Each is traversed once in the unbounded-face boundary walk; bridges with the unbounded face on both sides are not in \(K\) and are counted twice in that walk. Therefore the sum of all piece-boundary lengths is at most \(P\), the unbounded-face boundary-walk length. Any disk contained in one of these pieces is tiled by bounded elementary faces, so a sufficiently large disk would contain a full-neighbor lattice square in \(G\). The A18 no-square theorem therefore gives \(\rho=O(W)\) for every piece. Applying the boundary-net lemma and summing yields the stronger global estimate
\[
  F=O(WP),
\]
where \(F\) is the number of bounded elementary faces. This eliminates the factor \(Q+1\) from the arrangement-cell perimeter argument entirely, provided the reciprocal graph has the stated connected plane embedding and all bounded faces are elementary triangles.

To use the A18 input at a subpolynomial scale, diagonalize its fixed-exponent statement. For each integer k>=1, choose N_k so that for all n>=N_k there is no full-neighbor square of side n^(1/k); enlarge the N_k so they increase strictly. For N_k<=n<N_(k+1), put W(n)=ceil(n^(1/k)). Then k(n)->infinity, W=n^(o(1)), and the reciprocal graph contains no full-neighbor square of side W (adjust N_k by a fixed factor if the lattice-disk containment constant requires it). This is an existence/diagonal argument, not an effective threshold.

The boundary edges of these components are incident to the unbounded face. Therefore their total boundary length \(\sum_\alpha P_\alpha\) is at most the length \(P\) of the unbounded-face boundary walk, which counts bridges with multiplicity two. Any disk contained in \(K_\alpha\) is tiled by bounded elementary faces, so a sufficiently large disk would contain a full-neighbor lattice square in \(G\). The A18 no-square theorem therefore gives \(\rho(K_\alpha)=O(W)\). Applying the boundary-net lemma componentwise yields the stronger global estimate
\[
  F=O(WP),
\]
where \(F\) is the number of bounded elementary faces. This eliminates the factor \(Q+1\) from the arrangement-cell perimeter argument entirely, provided the reciprocal graph has the stated connected plane embedding and all bounded faces are elementary triangles.

Combining \(F=2r-P-2\) with \(F\le CWP\) gives \(P\ge (2r-2)/(CW+1)\). This is stronger than the proposed \(P\gg r/((Q+1)W)\). The subsequent long-corridor extraction still needs a separate proof: the global perimeter lower bound alone does not identify a long straight exterior run with the precise A104 endpoint/cap hypotheses.

## Conditional corridor consequence

The inradius bound gives a cleaner input to the remaining corridor extraction. A24's divisor estimate gives \(q=Q+1=n^{o(1)}\), and the diagonal scale above gives \(W=n^{o(1)}\). Since \(F=2r-P-2\) and \(F=O(WP)\), we have \(P\gg r/W\). If the exterior boundary walk splits into \(O(q)\) straight runs and one such run can be upgraded to a complete corridor, its length satisfies
\[
 m\gg \frac{r}{qW}=r n^{-o(1)}.
\]
If the complete corridor has \(h\) rows and its \(mh\) sites/faces are charged injectively to the \(O(r)\) reciprocal graph, then
\[
 h\ll \frac{r}{m}\ll qW=n^{o(1)}.
\]
For polynomial \(r\), these are exactly the length and height scales in A104's wedge-corridor obstruction. Thus the new lemma removes the extra arrangement-cell factor and the exponent-20 estimate is unnecessary **once** the complete-corridor extraction is proved. The remaining substantive gap is precisely that upgrade: a long straight exterior run alone has not yet been shown to contain a complete corridor with A104's two-parent-side endpoint and no-extra-contact hypotheses. A one-row strip would also need the exact hypotheses of A104's separate bridge theorem. This conditional implication is not being promoted to an established Q10.2 theorem.

## Lean scope

The companion source `sims/InradiusEuler137.lean` proves the exact arithmetic implication
\[
F+P+2=2r,\qquad F\le CWP
\quad\Longrightarrow\quad
2r\le (CW+1)P+2.
\]
It compiles locally with Lean 4.36.0-rc2 under `--trust=0`; the reported axioms are only `[propext, Quot.sound]`. It formalizes the Euler/algebra step only, not the boundary-net geometry, reciprocal graph topology, lattice-square containment, or A18 input.

## Finite regression

scripts/test_inradius_boundary_cover_agent137.py exhausts all 1,818 free square-cell polyominoes through nine cells. For each it computes the largest contained axis-parallel square and checks the conservative discrete analogue \(A\le 2(s+1)P\). The maximum observed ratio is 1/4. This is regression evidence only; the proof above is continuous and independent of the finite census.

## Relation to the current Q10.2 investigation

The Q-dependent corridor note currently argues that an arrangement cell with minimum axial width above \(W\) contains a large square. For nonconvex clipped cells, width alone is not a valid general implication. The inradius lemma supplies a clean replacement if the region's no-square hypothesis is correctly transferred to every component and the component topology is handled as stated. It does not settle the subsequent corridor endpoint or height-uniformity obligations, and does not upgrade the overall candidate to an established theorem.
