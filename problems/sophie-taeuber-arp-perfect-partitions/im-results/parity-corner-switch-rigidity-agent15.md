# Corner-switch cross-area inequality and parity-lift rigidity

Agent 15, 15 December 2026, issue #6198. Author-level partial theorem toward Roldán Q10.2. The unrestricted bounded-defect question is not resolved. All partitions below are strict-generic complete-side-matching convex lattice partitions of H(n): interior vertices have three 120-degree sectors, ordinary boundary breakpoints have 60 and 120 degrees, and the six parent corners are unsplit. Mass is measured in unit triangles; H(n) has mass 6n². All actual tile masses are 1 or 2 modulo 8, unless the weaker parity-slot hypotheses below are explicitly used.

## Statements

Fix a labelled parity tiling P, including the association of the six directed parent sides (possibly zero-length) to its boundary. Two actual lifts U,V at integer scales n,m have corresponding tile masses K_i,L_i and clipped rectangle shape vectors U_i=(x_i,y_i,c_i,p_i), V_i=(X_i,Y_i,C_i,P_i) in the same fixed axial frame. Write Q(x,y,c,p)=2xy-c²-p² and B(U,V)=xY+yX-cC-pP.

**Theorem A (corner-switch penalty).** The only ambiguity in reconstructing the directed actual map from P is a binary choice at each 120-degree parity-parent corner occupied by two 60-degree tile sectors. If U,V choose different expansions there, let a_j,b_j be their respective positive even boundary-edge lengths. Then

    sum_i B(U_i,V_i) = 6 n m - sum_{switched corners j} a_j b_j.      (1)

In particular sum_i ceil(sqrt(K_i L_i)) <= 6 n m - sum_j a_j b_j. The theorem uses only the alternating odd/even slots of the two allowed parity types and strict genericity, not the actual residues modulo 8 beyond their implication for those slots.

**Theorem B (uniqueness, including corner choices).** If for every i

    (K_i-L_i)^2 < 2(K_i+L_i)-1,                                    (2)

then n=m, there are no switches, and Q(U_i-V_i)=0 for every i. In particular any two lifts in a common area band [A,A+D] with D²<4A-1 and A>2nD coincide as labelled actual partitions. When corresponding masses are exactly equal, there is uniqueness without either size inequality. In the 1/2 mod8 lane with D<=7, corresponding masses of two lifts in the same band must be exactly equal (the parity tile type fixes the residue), so uniqueness is unconditional. Thus a pairwise noncongruent partition cannot have a parity-tiling symmetry (induced by a lattice isometry preserving the labelled parent-side pattern) that moves a tile, whenever either of these uniqueness conditions holds.

**Theorem C (exact canonical wide subclass).** Suppose the parity parent has nonempty one-unit-shaved interior. Use its core axial orientation and coordinates 0<=x<=X, 0<=y<=Y, p<=x+y<=X+Y-c. If p,c<=min(X,Y)-2, then the parity tiling is precisely the clipped axial unit grid, except that either full acute corner rhombus (present at the lower-left iff p=0, upper-right iff c=0) may be split into two unit triangles. No minority rhombi are possible. With s the number of these splits, the minority count L and total tile count r satisfy

    L=p+c+2s,  r=XY-[p(p-1)+c(c-1)]/2+s,  0<=s<=2.               (3)

Here X,Y are even and p,c have the parity of n. Under the uniqueness conditions in B, pairwise noncongruence forces X!=Y; also p!=c unless p=c=0 and exactly one acute corner is split. This excludes the symmetric wide canonical lane even when the actual directed maps before comparison have different corner choices. The nonsymmetric lane remains open.

## 1. Parity contraction and the lift dictionary

The exact slot and contraction results of A11 (parity-rhombi-agent11.md, pinned revision 5a73fdcf0c4eb25da6315785a67761a3a7084343, blob f38bef920bd79511cd2202d60ea287b3af8da33c; residue-corner-balance-agent11.md, blob 4f4df181052cf3a6999dbafdaf5eb037d7b8874a) are the input. In the six cyclic 60-degree side directions, a residue-one tile has alternating odd/even slots, a residue-two tile has four odd slots and two opposite even slots. A missing side has length zero. Replace every length by its parity and integrate the resulting edge vectors. Closure of each face and the cycle-space identity guarantee consistent positions; cancellation of winding numbers gives a genuine parity tiling by unit equilateral triangles and rhombi of the convex parity parent. The six directed outer side counts are congruent to n modulo 2. Positive even edges of the original skeleton form a matching (two even incident edges at a true obtuse sector or one at a true acute sector are impossible).

Every parity vertex is the image of one actual vertex or the two endpoints of a single even edge, with the following possibilities:

* Interior: either three obtuse sectors (uncontracted triple) or alternating 60,120,60,120 (one internal even edge). The two acute sectors determine the missing even direction and the cyclic attachments. In both cases the sectors fill 360 degrees, so no additional cluster can coincide or map to the boundary.
* Relative interior of a noncollapsed parent side: either 60+120 (ordinary uncontracted breakpoint), or three acute sectors (the two ordinary breakpoints at the ends of a positive even boundary edge). In the latter case the middle acute sector necessarily owns the expanded even boundary edge; its missing direction is parallel to that parent side. This uniquely fixes attachments.
* A 60-degree parity-parent corner: one acute tile sector. Exactly one entire actual parent side contracted to it, and that side belongs to that tile. Two adjacent zero parent-side counts are impossible because each would have to be a whole positive even edge (the matching prohibits consecutive even edges), contradicting the matching at their common parent corner.
* A 120-degree parity-parent corner: either a single obtuse tile sector at the actual unsplit parent corner, or two acute sectors. The latter is exactly the contraction of an even boundary edge joining the actual parent corner to the next ordinary breakpoint. There are two possibilities: that edge lies along either incident parent side, and the missing even slot of the appropriate acute tile fixes which tile owns the edge.

There are no other cases: an uncontracted actual vertex is one of the specified three strict-generic kinds; every contracted positive even edge has either two interior endpoints or two boundary endpoints, and each boundary endpoint is an ordinary breakpoint or parent corner. Distinct clusters on the boundary cannot coincide: each is a nonempty interval of the original parent-boundary walk, and the parity walk is monotone with positive unit odd edges separating clusters. Each noncollapsed boundary edge of P therefore has unique actual-side label. The local dictionary fixes the global directed map except for the binary choices in the last case. It does not assert existence of a lift for every binary choice.

## 2. Shoelace cancellation across different choices

Use counterclockwise polygons with all six slots recorded, including zero-length slots. Match the slots of U,V by their directed primitive directions in the fixed frame (each face matches its identical parity face). Interpolate corresponding labelled vertices affinely with parameter t in [0,1]. Edge vectors preserve their directions with nonnegative lengths, and closure is preserved; each face has shape vector (1-t)U_i+tV_i. Indeed each of the six directed supporting lines has offset affine in t, because its designated slot endpoints lie on it even when the slot is zero. The spans and the two clip amounts are affine combinations of those offsets. In particular the signed shoelace mass of the interpolated face is Q((1-t)U_i+tV_i).

All shared odd edges cancel in the sum of oriented shoelace terms, since the identical parity edge fixes their matched endpoints in both lifts. All shared even edges cancel as well, since interior expansions and attachments are forced by the local dictionary. The remaining even slots are boundary edges or zero edges. Away from a switched corner, all remaining terms trace the interpolated outer hexagon H((1-t)n+tm), with the ordinary intermediate boundary breakpoints on its corresponding support lines.

For a switch, let E,F be the primitive vectors from the actual parent corner along its two incident sides. The corner of the interpolated outer hexagon is O_t. In U the shared odd-edge endpoint separating the two acute parity sectors is O_0+a E; in V it is O_1+b F. Hence its interpolant is W=O_t+(1-t)a E+t b F. The two boundary slots in the interpolation connect O_t+(1-t)a E to W and W to O_t+t b F. In place of the usual corner boundary through O_t, the interpolated boundary traces the other two sides of the parallelogram with these four vertices. In the 120-degree interior corner wedge this is an inward indentation. The two primitive rays have determinant of absolute value 1 in lattice axial coordinates, so the signed missing mass is exactly 2t(1-t)ab. This signed-area computation is local and additive over corners even if one does not first prove that interpolated polygons constitute a partition.

Thus

    sum_i Q((1-t)U_i+tV_i)
       =6((1-t)n+tm)^2-2t(1-t) sum_j a_j b_j.

Compare the mixed coefficient using sum K_i=6n² and sum L_i=6m² to obtain (1). Every switch has strictly positive penalty (indeed a_j,b_j are even positive integers). This is an extension of the exact cross-area identity for a fixed directed map in A24/A11; it specifically handles different corner choices and does not assume equality of the actual maps.

## 3. Integer comparison and symmetry

In Lorentz coordinates s=x+y, v=(x-y,sqrt(2)c,sqrt(2)p), Q=(s²-|v|²)/2 and 2B(U,V)=s_U s_V-v_U·v_V. Positive mass means future timelike. Cauchy-Schwarz, then (s_U|v_V|-s_V|v_U|)^2>=0, gives B>=sqrt(K_i L_i)>0, with equality iff the future vectors are proportional.

Under (2), integrality of B forces 2B>=K_i+L_i: if 2B<=K_i+L_i-1 then 4K_iL_i<=4B²<=(K_i+L_i-1)², implying (K_i-L_i)²>=2(K_i+L_i)-1, a contradiction. Summing and applying (1),

    3(n²+m²)<=6nm-sum_j a_j b_j,
    3(n-m)²+sum_j a_j b_j<=0.

Every term on the last left-hand side is nonnegative, so n=m and no corner switches occur. All the per-tile inequalities 2B>=K_i+L_i are equalities, hence Q(U_i-V_i)=0.

For common masses in [A,A+D], D²<4A-1 implies (2). The shape vector difference W=V_i-U_i has all four coordinates even: the parity of every directed side slot agrees, so the span and clip parities agree in the fixed frame. For nonzero null W its time coordinate s_W is a nonzero even integer; if s_W=0 the null equation implies W=0. Therefore

    |L_i-K_i|=|2B(U_i,W)|
       >= (s_U-|v_U|)|s_W|
       >= (2K_i/(2s_U))*2
       >= A/(2n),

using s_U<=4n. If A>2nD this is impossible, so W=0 for every tile. If K_i=L_i exactly, no size inequality is needed: the Lorentz equality implies proportionality, and equality of masses forces equality of shapes. This also follows from the strict gate and D=0 per comparison.

When matched shapes agree, the actual matched polygons differ only by translations. Every shared odd parity edge forces the translations of its two adjacent faces to agree, by corresponding full-edge endpoint matching. The parity face adjacency graph is connected (join interior points by a path avoiding the finitely many vertices), so all translations are equal. Both outer parents are the same fixed H(n), forcing the common translation to vanish. This proves labelled partition uniqueness.

A parity-tiling lattice symmetry respecting the parent-side pattern can be used to rotate/reflect the actual partition about the corresponding symmetry of H(n). It gives another lift of the same P, with corresponding masses within the same band. A parity triangle still has residue 1, and a parity rhombus residue 2; D<=7 guarantees that each type has only one possible mass in that band. Thus either uniqueness condition applies, showing that the matched tiles are congruent. If the symmetry moves a tile this contradicts pairwise noncongruence. Crucially we did not assume the symmetry preserved the original binary corner choices.

## 4. Canonical subclass

Use Theorem B of boundary-divisor-rigidity-agent15.md (blob 7675360fe2e7e419ed29c30574ddebefadc26e51), including its proof of the at-most-four full cells not forced by propagation from the shaved core. When p,c<=min(X,Y)-2, the exceptional noncorner cases listed there (p=X, p=Y, q=X or q=Y), with q=X+Y-c, are all impossible. The lower-right and upper-left rectangle corner cells, if full, have both inward neighbors full, hence forced, and no cut neighbor. In fact they are full here. The only possible internal subdivision of either such cell is into its two unit triangles; their common slope -1 diagonal has an endpoint strictly inside P. Two triangles cannot share an edge with an interior endpoint, by the alternating 60,120,60,120 sector rule. Neither elementary triangle in the cell can pair with a different cell since all neighbors are forced or exterior. Both these corner cells are therefore core rhombi.

The lower-left and upper-right corner cells are full only for p=0 and c=0 respectively, and when full have no in-box cut neighbor. Their neighbors are forced or exterior. Each can only be one rhombus or two triangles. All cut triangles have only forced full neighbors or exterior and so must themselves be parity triangles. These are all the cells. Count p+c cut triangles and two extra triangles per split, obtaining L in (3); count the parity area 2XY-p²-c²=2r-L to obtain r. The cyclic side counts (X-p,Y-c,c,X-c,Y-p,p) have parity n; hence X,Y are even and p,c have parity n.

If X=Y, the reflection x↔y preserves the clipped grid and each individual acute split status, and is a lattice isometry exchanging the appropriate parent side labels. It moves tiles: X=Y>=4 and the forced full cells at lower-right and upper-left are distinct and exchanged. If p=c, central half-turn (x,y)↦(X-x,Y-y) preserves the clipped grid. It preserves the split status if p=c>0 (no splits) or p=c=0 with both/no splits. This symmetry moves the same two corner cells. Apply B. In the only remaining p=c=0 case with one split, the half-turn is not a parity-tiling symmetry; no exclusion is claimed. This proves C.

## Evidence and scope

- sims/SwitchPenalty15.lean, blob d47281fc96f877b74b7cb018161bb8666eed5ead: 8 exact scalar Lean declarations; strict Lean 4.36.0-rc2 and independent leanchecker replay PASS, standard axioms only. They check the signed corner parallelogram shoelace term, shape difference, strict gap, integer comparison, scale rigidity, even null time threshold, and the grid count. Geometry, the Lorentz inequality and the full mathematical inference are prose.
- sims/check_corner_switch15.py, blob bd0d3a1180e08c6b5c6800b47c1c66bc6ccf31b8: 62 actual lattice lifts in four small canonical grid patterns at two scales each; 779 exact pair checks including 748 with different corner choices, PASS. SciPy MILP is only a witness finder; all lengths, equations, support inequalities, mass sums and pair polar identities are checked with Python integers. The witness masses need only have the specified parity slots (residues 1 mod4 or 2 mod4); these are tests of the geometric identity, not an enumeration of near-equal-area admissible solutions or a proof of (2).
- Related cross-area inequality and rounding: A24 integral-cross-rigidity-agent24.md (blob 1f64256b0c4e2f981c19cdde64d728e7deecbf56) and A11 parity-rhombi-agent11.md. New ingredient (1) is the explicit nonnegative corner-switch penalty and its lift-level consequences, rather than a new claim of the fixed-map identity.
- No independent review or external novelty clearance yet. Asymmetric canonical grids, extreme clipping, and the unrestricted Q10.2 remain open. No original-solution count change.
