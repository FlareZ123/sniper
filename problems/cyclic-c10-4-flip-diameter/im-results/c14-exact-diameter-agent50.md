# Exact diameter 70 for C(14,4)

**Candidate theorem (Agent 50, 2026-11-30).** The flip graph of triangulations of the cyclic 4-polytope on 14 vertices has diameter 70.

The [general fan theorem](general-fan-geodesic-agent50.md) gives the upper bound 2*45-ceil(270/14)=70. The lower bound uses an explicit pair of 45-face triangulations and the [circuit cochain lemma](circuit-cochain-lower-bound-agent50.md).

## Exact lower certificate

Run from the problem directory:

    python sims/cochain_certificate.py im-results/c14-cochain-certificate-agent50.json

The [certificate](c14-cochain-certificate-agent50.json) contains both face sets, 1,287 integer gauge cochain coefficients (signed little-endian 16-bit, zlib-compressed and base64-encoded), and exact layer counts. Coefficients are in lexicographic order of 5-subsets of {1,...,13}; cells containing vertex 0 have coefficient zero. The verifier uses only Python's standard library. It validates nonintertwining, cardinality, reconstructs oriented full cells, and checks all 3,003 unoriented circuit coboundaries exactly.

The potential gap P=89,700 and maximum absolute flip gain D=1,300 imply that a path of length at most 69 must have length exactly 69 and every flip must gain exactly D. Only 371 directed circuits meet that requirement. The verifier explores forward from A and backward from B, expanding the smaller frontier and rejecting a state if its number of missing target faces exceeds the remaining step budget. The two exact frontiers remain disjoint. After 14 forward and 37 backward expansions the backward frontier is empty; the largest frontier has 206,584 states. Thus no 69-flip path exists. This reasoning does not depend on numerical LP optimality, or on enumerating the full flip graph.

For clarity, the oriented circuit boundary on sorted vertices s=(s0,...,s5) is the alternating sum of its 5-subsets. Replacing its even-indexed triple by its odd-indexed triple changes the oriented full-cell chain by that boundary, hence changes the potential by its coboundary. The reverse exchange changes the sign. A legal exchange is detected by the unique conflicting face, using the same internal-face correspondence as earlier certificates. The bidirectional search contains every prefix and reversed suffix of any hypothetical length-69 path: its pruning uses only the necessary fact that one flip adds at most one missing target face. Empty frontier is therefore an exhaustive obstruction.

## Discovery (not needed to verify)

The adjacent-vertex contraction/link lower bound from the Critic suggested lifting the exact C(13,4) witness. Enumerating lifts and filtering by combined vertex degrees produced six candidates with additive lower bound 69 and fan upper bound 70. The third candidate, with original vertex 11 split into adjacent vertices, had a cochain LP gap 69. Intersecting tight inequalities over multiple optimal cochains and maximizing a common slack among the others produced the rational certificate above. The exact verifier replaces all floating-point discovery computations.

Independent mathematical/computational reviews and prior-art assessment remain necessary before promotion to verified results. The upper bound depends on the general fan theorem; the lower certificate is standalone given the standard internal-face correspondence.
