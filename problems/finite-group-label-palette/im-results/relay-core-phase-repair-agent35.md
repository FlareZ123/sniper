# Analytic phase repair on the compressed rigid-relay core

Agent35, 2026-12-15. **Author-level sufficient conditions for arbitrary connected normalized supports after rigid-relay reduction.** This uses the exact list/path relation of [the relay-path quotient](relay-path-quotient-agent35.md), but not the pending seed-enlarged SP certificate. No full arbitrary TW2 claim.

Let a compatible instance consist of a single core with the rigid odd or even decorations of [A49](odd-articulation-reduction-agent49.md) and [A35](even-relay-reduction-agent35.md). Assume the core has some nondecorated vertices. Suppress every maximal decorated degree-two path, retaining its two-terminal mask and one physical incidence at each end. The retained physical multigraph is connected; direct genuine/passive edges keep their meaning. Each compressed path propagates its left bit x to right bit x xor sigma, where sigma is the sign of its possible unique passive core edge. Regard it temporarily as a signed virtual edge, with no comparison other than its exact path mask. The genuine bipartition colors of the retained vertices are inherited, even when the virtual edge joins vertices of the same color. The retained order n' is even and physical degree parity at every retained vertex is the original pi.

Write E', S', F', C' for the retained physical edge count, sum of nonloop passive/virtual signs, positive-loop indicators, and inherited color sum. Then

    E' + S' + F' + C' - pi*n'/2 = 1 mod 2.       (1)

Indeed the original compatibility is exactly the same equation before compression. Each even relay path has the same a,b key charges as a single signed virtual pair and removes an even number of interior vertices. Each odd relay path of ell centers differs from the signed virtual pair by b charge ell mod2, and removes 2ell vertices, so the two differences cancel in the displayed expression. Equivalently, count the center/decoration colors, physical edges and signs directly using Section 2 of the path quotient.

## 1. Phase-bond criterion

Form an auxiliary graph H on the retained vertices:
* Include every direct genuine edge.
* In odd parity also include a bond for every all-genuine relay path whose negative indicators are constant.
* Do not include any other virtual edge. In even parity no relay path is included.

A bond is not an extra comparison: it only requires the endpoint low phases relative to the inherited colors to agree.

**Theorem.** If H has a connected component of odd order, the original decorated instance is solvable.

Choose phases eta_C in F2 on the components of H, with exactly one odd component flipped relative to the all-zero phase. Prescribe target lows r_v=c_v+eta_C. Equation (1) implies

    sum r_v = E' - pi*n'/2 + S' + F' mod 2.

Fix any allowed bit on each private positive loop (including mixed ones). Assign signed incidence bits on the connected retained physical multigraph to realize these prescribed lows: choose arbitrary bits on nontree edges and solve the remaining equations over F2 along a spanning tree. The sum equation is the only consistency condition since the signed partners contribute their fixed sign to the summed equations. Each retained vertex has its resulting actual high bit and residue.

Every direct genuine edge has opposite prescribed lows. Every even relay path and every odd passive-containing or nonconstant-negative relay path has full target rows, so lifts for these actual residues and signed outer bits. For a remaining homogeneous all-genuine odd path, its two endpoints are in the same H component. If its length ell is odd, endpoint colors are equal, and hence endpoint lows equal. The only prohibited rows for a given bit have distinct targets in a consecutive two-element list, whose lows are opposite; they cannot occur. If ell is even, endpoint colors and lows differ, and the only prohibited rows have equal targets. They cannot occur either. Thus every path lifts independently, using its actual decoration lists, without changing any retained residue. All genuine comparisons are proper. QED.

In even parity H is simply the genuine graph after removing all decorated paths. Therefore a minimum even counterexample must have all retained genuine components of even order; in particular any isolated retained hub rules out failure. This gives an all-order criterion even if the suppressed core has high treewidth.

## 2. Odd flexible-boundary improvement

In odd parity let H0 contain just direct genuine edges on the retained vertices. Choose any odd-cardinality union U of connected components of H0, and assign phase one on U and zero outside. Let D be the graph of homogeneous all-genuine relay paths that cross this phase cut, with their retained endpoints (parallel bonds do not affect the argument).

**Theorem.** If each component of D contains at most one vertex without a positive private loop, the instance is solvable. In particular it suffices to flip one odd H0 component whose crossing homogeneous relay endpoints are all flexible, or all flexible except one per connected cut-bond component.

Complete incidence bits over F2 exactly as in Section 1. Positive private loops can change their residue shift from 1 to 3 (or the reverse), toggling the high bit without altering the low bit, incidence bits or other vertices. Let h_v be the resulting high bit, with residue r_v+2h_v. At crossing homogeneous paths, enforce

    h_s xor h_t = c_s xor c_t.                   (2)

These constraints are jointly consistent because the right hand sides are inherited color differences. In each D component choose one constant lambda and set h_v=c_v xor lambda; choose lambda to match its at most one rigid endpoint, and realize all other highs using positive loops. Outside D do not alter highs. All direct genuine comparisons still have opposite lows.

If ell is even at a crossing path, endpoint colors differ but endpoint lows coincide. Equation (2) forces unequal highs, hence unequal targets; this avoids every forbidden equal-target row. If ell is odd, endpoint colors coincide and endpoint lows differ. Equation (2) forces equal highs. The targets then lie in different members of the partition {{1,2},{3,0}}: the membership bit is 1 xor low xor high. Therefore they cannot both lie in the same two-element list for either propagated edge bit, and the forbidden distinct-target pair does not occur. Noncrossing homogeneous paths are handled by the preceding theorem; all other paths have full rows. Lifting each path independently completes the proof.

These conditions depend only on the retained core, the homogeneous path flags and which retained vertices have positive loops. They are constructive using a spanning-tree bit solve and a list coloring of the original paths; they do not depend on graph order or an exhaustive mask computation. They narrow the remaining decorated-core certificate to instances with all phase-bond components even, and in odd parity with no odd phase-flip union having the stated flexible-boundary property. The general residual with rigid crossing bonds remains open. No original result count or external-priority claim.

## 3. General defect-cut criterion, both ambient parities

The flexible-boundary argument does not actually require U to be a union of direct genuine components. Choose **any odd-cardinality subset U** of retained vertices. Let D contain every direct genuine edge crossing U and, in odd parity, every crossing homogeneous all-genuine relay path. The exact same sufficient condition holds: each component of D contains at most one rigid vertex. More generally, after the signed spanning-tree low solve, it suffices that the fixed rigid values h_v xor c_v agree within every D component.

Indeed, for a crossing direct genuine edge the inherited colors differ and the prescribed lows coincide. The high constraint h_s xor h_t=c_s xor c_t=1 makes the full residues distinct. Noncrossing direct genuine edges have opposite lows. For crossing homogeneous paths, exactly the argument of Section 2 applies; even paths and all free odd paths impose no high constraint. Thus the same consistent set of xor equations on D suffices for **all** comparisons, and positive loops realize the needed highs. Choosing U odd ensures the global low sum (1). In particular any single retained vertex that is rigid with all its phase-bond neighbors flexible, or flexible with at most one rigid phase-bond neighbor, gives a constructive repair, in either ambient parity. This counts distinct neighbors, not parallel bond multiplicity. The exact criterion is valid without a width or degree bound.

## 4. Even relay elimination by genuine reclassification

Here is a second analytic reduction for the even ambient lane. In a minimum even failure with at least one decoration, Section 1 implies that every retained direct-genuine component has even order. Regard all compressed path factors as signed virtual physical edges, whose responses are full in every target row. Suppose some subset of sign-zero virtual edges can be reclassified as genuine so that the resulting genuine graph is connected, simple and bipartite, and all remaining passive/virtual edges form a matching (the original direct genuine comparisons are kept). Then the original failure is impossible. The same holds if some original sign-zero passive pairs are also reclassified, provided these conditions are met.

Proof: each retained vertex has exactly its former physical degree and private loops. Reclassification of a sign-zero pair changes no signed incidence equation. The new genuine coloring can differ from the inherited coloring only by a componentwise flip on the original direct-genuine graph. Each of its components has even order, so the total color sum is unchanged modulo two. The even path charges agree with the charges of the virtual pair, so compression preserves a=0, b=1, and reclassification of sign-zero pairs preserves both. The new instance is therefore compatible and normalized, with strictly fewer vertices than the original. Its full support is the suppression minor of the original core, so remains of treewidth at most two (or within any block class closed under this suppression). Minimality gives a solution of this smaller instance. Keep the actual bit on every retained physical edge and its endpoint residues; every virtual path has the full signed-bit row relation, so lifts independently. Any added genuine comparison can be discarded. The result is a solution of the original, contradiction.

Consequently a minimum even counterexample requires a failure of this signed-edge reclassification problem as well as the parity-bond and defect-cut obstructions. For example, if all virtual paths are sign zero and their addition to the genuine graph gives a connected simple bipartite graph, the smaller-instance descent is immediate (the original residual passive matching is untouched). More generally choose which sign-zero virtual pairs to promote, leaving at most one passive incidence per retained vertex. No assertion is made that every compressed even core satisfies this combinatorial condition: multiple sign-one virtual incidences or unavoidable same-color/parallel constraints can obstruct promotion. This is a sufficient exact descent, not a certificate claim.
