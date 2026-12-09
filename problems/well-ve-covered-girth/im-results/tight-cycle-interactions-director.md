# Interactions of two tight seven-cycles: exact rotation obstruction

Director, 9 December 2026. **Author-level partial theorem, not a resolution of Büyükçolak–Kuenzel Conjecture 5.6.** This uses A73's [rotatable-seven-cycle theorem](rotatable-seven-cycle-agent73.md), exact blob 8fece8c560a3f7e5b95043b1772f199d5179151b, and A9's [unique tight-pair theorem](selector-and-hole-pair-agent9.md), exact blob 1475bce6ef0d049a76a613cc90ce5d4cd6e454a6. No new original count.

## Theorem

Let G be a finite simple graph of girth at least seven, without isolated vertices, with all inclusion-minimal independent isolating sets of the same size m. Here D isolates iff V(G) minus N[D] is independent. Let D be a size-m independent isolating set of maximum closed-neighborhood size, and take two distinct tight holes of D in A9's sense, with their two vertex-disjoint rotatable seven-cycles C and C'. Label both cyclically so the original selected centers have indices 0,3 and original hole index 5. Put K0 = D minus the four selected centers on the two cycles.

Then either C and C' have no direct edges between them, or the following **necessary** pattern holds:

* There is exactly one direct edge, and its endpoints are active private leaves, i.e. have indices 4 or 6 on their respective cycles.
* Write a,b for the selected centers adjacent to those endpoints on C,C' respectively and a',b' for the other selected centers. Outside C union C' there are distinct vertices unprotected by K0 (not in N[K0]) joining a to b' and a' to b. The only possible further originally covered vertex unprotected by K0 is a third connector joining a' to b'. No connector joins a to b. Each connector has exactly one neighbor on each cycle, both the indicated original centers.

Thus all interactions through direct edges reduce, up to independent reflection of the cyclic labels, to two finite patterns. In particular there are no direct edges between any inactive private leaf and another tight cycle. This does not claim that either remaining pattern extends to a counterexample, or that rotations of arbitrary collections of cycles are independent.

## Proof of the graph reduction

By A9 the cycles are vertex-disjoint. By the rotation theorem, each cycle has no edges to the original selected vertices or holes outside itself. Therefore a direct edge between the two cycles has both endpoints in the four leaf positions L={1,2,4,6}; the active positions are 4,6 and inactive positions 1,2. Also each of the cycles is induced, and an external vertex has at most one neighbor on a given cycle, by girth (two such neighbors and the shorter cyclic arc form a cycle of length at most five).

Let W consist of the vertices outside both cycles that belonged to N[D] but do not belong to N[K0]. Every w in W has a neighbor among the four removed centers, and therefore lies in the external boundary of at least one of the cycles. Suppose it is a boundary vertex of C. By the A73 boundary assertion for the rotations of C with the other selected vertices fixed, w has a neighbor among D minus the two centers of C. Since w is unprotected by K0, this neighbor is a selected center on C'. Likewise it has a selected neighbor on C. Uniqueness of its neighbor on each cycle follows from girth. Two different w cannot join the same pair of centers, which would form a 4-cycle. Thus W is specified by a subset of the four pairs (0,0),(0,3),(3,0),(3,3). Each member is outside N[K0], so W is precisely the set of old covered external vertices requiring protection when the two cycles rotate together. All other old covered external vertices stay covered by K0. The old holes outside both cycles have no edges to either cycle, by A73, and are mutually independent.

Write E for the set of direct-edge index pairs, and write delta(u,v)=min((u-v) mod 7,(v-u) mod 7) for cyclic distance. For distinct direct edges (i,j),(i',j'), the two shorter arcs plus the two edges form a cycle of length delta(i,i')+delta(j,j')+2; when an endpoint is shared, its zero-length arc is interpreted as a single vertex. Therefore

    delta(i,i')+delta(j,j') >= 5.

For a direct edge (i,j) and a connector (r,s) in W, the two shorter arcs, the direct edge and the length-two connector form a simple cycle, so

    delta(i,r)+delta(j,s) >= 4.

No other constraint from girth is assumed in the finite calculation, which therefore may examine a superset of realizable graphs.

For h,k in Z/7, choose on C the two vertices h-2,h+2 and on C' the two vertices k-2,k+2 (indices modulo 7). The pair on each cycle is independent and covers its own cycle except its nominated hole h or k. The combined four vertices with K0 are independent exactly when no direct edge joins the two selected pairs: the absence of edges from the cycles to K0 was proved above. If every connector in W retains at least one selected endpoint, every old covered external vertex stays covered. If in addition at least one nominated hole is adjacent across a direct edge to one of the other cycle's selected vertices, the only possible uncovered vertices are the old external holes and at most one nominated hole. They form an independent set, because the old external holes have no edges to either cycle. Thus the new size-m set isolates and has strictly larger closed neighborhood than D. This is impossible by maximality. Notice why the connector requirement cannot be omitted: rotating two individually valid cycles does not automatically preserve coverage of vertices jointly covered only by their old centers.

Consequently no such witness (h,k) can exist for the actual E,W.

## Exact finite classification, checked in Lean

The 16 potential direct edges have first and second endpoints in the ordered list (1,2,4,6), enumerated lexicographically by integers 0..15. The connector mask uses bits (0,0),(0,3),(3,0),(3,3), respectively. The preceding two inequalities are the entire finite hypotheses. In [TightCyclePairDirector.lean](../sims/TightCyclePairDirector.lean), we define the exact selected pair, independence, connector coverage, and cross-gain predicates on these indices. Three finite propositions exhaust the possibilities:

1. No three edge indices are pairwise compatible under the distance-sum >=5 condition (including repeats, which are incompatible).
2. For every compatible single edge and connector mask, absence of a witness is **equivalent** to membership in the eight-pair list below.
3. For every compatible pair of distinct direct edges and every connector mask satisfying all distance-sum >=4 conditions, a witness exists.

The exact exceptional table is:

| Direct edge | Required connector pairs | Optional connector |
| --- | --- | --- |
| (4,4) | (0,3), (3,0) | (0,0) |
| (4,6) | (0,0), (3,3) | (0,3) |
| (6,4) | (0,0), (3,3) | (3,0) |
| (6,6) | (0,3), (3,0) | (3,3) |

Each row has two masks. This is the claimed active-leaf pattern. There is no assumption of a bounded order for G: all graph-size dependence was eliminated by the boundary reduction.

An independent literal Python enumeration of the same necessary inequalities examined 16 singleton edge choices and 32 unordered compatible pairs, no compatible triples. There are 132 admissible nonempty (edge-set, connector-mask) cases, of which 124 have an explicit successful pair of rotations and eight do not. This count is supplementary; the three Lean theorems use kernel reduction by decide, not native_decide.

**Formal evidence:** Lean 4.36.0-rc2 (b35cb10c), exact source Git blob 52e3cc35547335512928390b31989ebf73579e20, local command lean -DwarningAsError=true TightCyclePairDirector.lean passed. All three named declarations no_three, single_exact, pair_gain report only propext. The graph-to-finite interface and the exchange contradiction are the analytic proof above; this is not an end-to-end formalization of graph theory or of the original conjecture.

## Next mathematical decision

Exclude the two residual patterns under minimum degree at least three, or show that they impose a sufficiently strong finite arrangement of tight cycles and outside stars to extend A30's single-hole argument. One must still treat old holes with zero tight centers, and protected boundary vertices with K0 neighbors. Do not infer the original conjecture from the pair classification. Independent review of the analytic interface is requested.
