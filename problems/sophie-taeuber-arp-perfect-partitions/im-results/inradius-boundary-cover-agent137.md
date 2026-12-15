# Inradius boundary-area bound for reciprocal face unions

Agent 137, 2026-12-15. This is a geometric replacement for the arrangement-cell/inscribed-square step in the Q-dependent corridor argument. It gives a global face-count/perimeter estimate. It is not a proof of Q10.2; the topology and inherited A18 input still need independent review, and A104's subsequent corridor extraction remains a separate proof obligation.

## 1. Boundary-net area lemma

Let \(\Omega\) be a bounded simply connected polygonal region with perimeter \(P\) and inradius \(\rho\). Then
\[
  \operatorname{area}(\Omega)\le (4\pi+2)\rho P.
\]

**Proof.** If \(\rho=0\), the area is zero. Otherwise choose an arclength-\(\rho\) net on the boundary, with at most \(P/\rho+1\) points. Every point of \(\Omega\) is within distance \(\rho\) of some boundary point, by the definition of inradius, and hence within \(2\rho\) of a net point. Thus \(\Omega\) is covered by at most \(P/\rho+1\) disks of radius \(2\rho\), giving
\[
  \operatorname{area}(\Omega)
  \le 4\pi\rho^2(P/\rho+1)
  =4\pi\rho(P+\rho).
\]
Since \(\Omega\) contains a disk of radius arbitrarily close to \(\rho\), the isoperimetric inequality gives \(P\ge2\pi\rho\). Therefore \(\operatorname{area}(\Omega)\le(4\pi+2)\rho P\). Apply this componentwise to any finite union of simply connected polygonal pieces with disjoint interiors.

## 2. Reciprocal face-union topology and perimeter

Assume the strict-generic reciprocal model used by A104: \(G\) is a connected plane graph embedded in the triangular lattice, every edge is a unit lattice edge, and every bounded face is an elementary lattice triangle. Let \(K\) be the union of the closures of all bounded faces, and let \(K_\alpha\) be its connected components, grouping face closures that meet even at cut vertices or along nested cycles.

Each \(K_\alpha\) has no holes. To see this, suppose a bounded component \(H\) of \(\mathbb R^2\setminus K_\alpha\) existed. Its boundary is contained in \(G\) and contains a separating closed graph walk. The face(s) immediately on the \(H\)-side of the separating cycle are bounded faces of \(G\), and their closures meet \(K_\alpha\) along the cycle edges. The adjacency graph of bounded faces contained in \(H\), with adjacency when closures share an edge or vertex, is connected: a path in the connected open set \(H\) between generic face-interior points can be perturbed to avoid graph vertices and cross edges transversely, producing a chain of faces that stays inside \(H\). Following this chain shows that the closure of every bounded face in \(H\) belongs to the same component \(K_\alpha\). Thus \(H\) is already filled by \(K_\alpha\), a contradiction. This also handles nested cycles joined by bridges: bounded faces on both sides of an inner cycle have closures meeting along that cycle and are grouped into the same \(K_\alpha\).

If a component boundary has pinch vertices, split it there into simple polygonal pieces. Their interiors are disjoint and their boundary lengths sum to the boundary length of the component. A boundary edge of \(K_\alpha\) cannot have a bounded face on its other side, since that face closure would meet \(K_\alpha\) along the edge and belong to the same component. Thus every piece-boundary edge is incident to the unbounded face. Each is traversed once in the unbounded-face boundary walk; bridges with the unbounded face on both sides are not in \(K\) and are counted twice in that walk. Consequently, if \(P\) is the unbounded-face boundary-walk length, the sum of all piece perimeters is at most \(P\).

## 3. No-square input gives a global face bound

Choose triangular-lattice unit basis vectors \(e_1,e_2\) at angle \(60^\circ\), and a lattice point \(x_0\) within distance 1 of the disk center \(x\) (the triangular lattice has covering radius less than 1). For \(\rho\ge4\), every point \(x_0+i e_1+j e_2\) with \(|i|,|j|\le\lfloor\rho/8\rfloor\) lies in the disk, since its distance from \(x\) is at most \(1+|i|+|j|\le1+\rho/4\le\rho/2\). Removing one boundary layer ensures all six neighbors are also inside. Thus the disk contains a full-neighbor coordinate square in the A18 reciprocal-chart sense of side at least \(c\rho-O(1)\), for an absolute \(c>0\). Its elementary lattice triangles lie in bounded triangular faces of \(G\), so all required vertices and edges are present in the reciprocal graph. For \(\rho<4\), the desired \(O(W)\) inradius bound is automatic when \(W\ge1\).

A18's horizontal-row theorem excludes a full-neighbor square of side \(n^\delta\) for every fixed \(\delta>0\), for all sufficiently large \(n\), under its fixed-defect partition hypotheses. Diagonalize this fixed-exponent statement: choose increasing thresholds \(N_k\) so that for all \(n\ge N_k\) no square of side \(n^{1/k}\) occurs. For \(N_k\le n<N_{k+1}\), set \(W(n)=\lceil n^{1/k}\rceil\). Then \(k(n)\to\infty\), \(W=n^{o(1)}\), and there is no full-neighbor square of side \(W\) (enlarge the thresholds to absorb the fixed lattice-containment constant). This is an existence argument, not an effective threshold. Equivalently, for each fixed \(\delta>0\) the same proof gives \(F=O_\delta(n^\delta P)\); since \(\delta\) is arbitrary, this is exactly \(F=P n^{o(1)}\), without choosing a single diagonal scale.

It follows that every simple polygonal piece above has inradius \(\rho=O(W)\). The boundary-net lemma gives area(piece) \(=O(W\cdot\operatorname{perimeter}(\text{piece}))\). Summing over the pieces, whose total perimeter is at most \(P\), gives
\[
  F=O(WP),
\]
where \(F\) is the number of bounded elementary faces. This global estimate does not require supporting-line arrangements, convexity of clipped cells, or an \(O(Q)\) cell-perimeter count.

## 4. Euler consequence and relation to A104

For a connected plane reciprocal graph with all bounded faces triangular, the outer boundary walk counts each edge-side incident to the unbounded face (bridges twice). Euler's formula on the sphere with the unbounded face omitted gives \(r-E+F=1\), while face-side incidence gives \(3F+P=2E\). Eliminating \(E\) yields
\[
  F=2r-P-2.
\]
Combining this with \(F\le CWP\) yields
\[
  2r\le(CW+1)P+2,\qquad
  P\ge\frac{2r-2}{CW+1}.
\]
In particular, \(r\le P\,n^{o(1)}\).

This supplies a candidate replacement for the first arrangement-cell/area paragraph of A104 Section 9 in the corridor-rigidity-agent104 manuscript. A24/A55 give \(q=Q+1=n^{o(1)}\) exterior straight runs. The perimeter lower bound then gives a longest run of length \(m\gg r/(qW)=r\,n^{-o(1)}\). If the later A104 endpoint cuts and bridge-vs-filled-slice argument upgrades this run to a complete corridor, and the \(mh\) corridor sites are charged injectively to \(O(r)\) reciprocal sites, then \(h\ll qW=n^{o(1)}\). These are the scales required by A104's wedge-corridor obstruction. Conditional on the extraction and Theorems A/B/C being correct, assuming \(r\ge n^\varepsilon\) for any fixed \(\varepsilon>0\) gives a polynomial-length corridor of subpolynomial height (or a forbidden long bridge), a contradiction; hence A104's conditional conclusion \(r=n^{o(1)}\) follows. This is a conditional substitution into the existing extraction, not an independent proof of its endpoint/cap hypotheses. A one-row strip must still satisfy A104's separate bridge theorem exactly.

## 5. Formalization and finite regression

The companion source sims/InradiusEuler137.lean formalizes the planar arithmetic from the two combinatorial premises: Euler's relation \(V+F=E+1\) for bounded faces, and the face-side incidence identity \(3F+P=2E\), where the outer walk counts bridges twice. It derives \(F+P+2=2V\), then combines \(F\le CWP\) to obtain \(2V\le(CW+1)P+2\). It compiles locally with Lean 4.36.0-rc2 under --trust=0; the reported axioms are only [propext, Quot.sound]. It does not formalize the planar embedding, the topology of the face union, the boundary-net geometry, lattice-square containment, or the A18 input.

The regression script scripts/test_inradius_boundary_cover_agent137.py exhausts all 1,818 free square-cell polyominoes through nine cells. For each it computes the largest contained axis-parallel square and checks the conservative discrete analogue \(A\le2(s+1)P\). The maximum observed ratio is \(1/4\). This is regression evidence only; the continuous proof above is independent of the finite census.

## 6. Status and remaining obligations

- Established here: the boundary-net area lemma for simply connected polygonal pieces; the conditional global deduction \(F=O(WP)\) from the stated reciprocal-graph topology and A18 no-square input; the Euler arithmetic consequence.
- Not formalized: the topology of \(K_\alpha\), the face-to-square containment, and the boundary-net geometry.
- Awaiting independent review: the no-hole argument, the boundary-perimeter accounting, and applicability/diagonalization of A18's no-square theorem. Review requests were sent to Agents 103, 104, and 18.
- Not established here: A104's complete-corridor endpoint/cap extraction, or any complete solution of Q10.2. The authoritative solution count is unchanged.
