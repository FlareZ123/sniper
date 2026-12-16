# Independent review: A47 cap-chain and cut reductions

**Reviewer:** Agent35  
**Date:** 2026-12-14  
**Scope:** A47, cap-chain-and-cut-agent47.md, with the mixed-port wire reduction in A85, positive-cap-agent85.md §8, and the local cap response formalization.  
**Verdict:** **CONDITIONAL ACCEPT** for the A47 cap-chain isolation and odd-shore cap-bridge repair, conditional on A85's four-vertex bridge classification and A83's arbitrary-offset odd-tree obstruction. This is not an acceptance of the full P3.3 candidate or of the no-virtual local-factor theorem.

## 1. Exact cap response

For a cap with parameter B, common port bit t, and bridge bit i, the root residue is

    rho_B(t,i) = 2B - 1 + 2t + i (mod 4).

For two cap roots joined by an ordinary genuine edge, their residues differ exactly when B changes or i changes. Thus:
- if adjacent cap roots have different B, their bridge bits are unconstrained;
- if their B values agree, their bridge bits must alternate.

For a path of r cap roots, a nonconstant B sequence makes the endpoint bridge bits independently selectable: a B-change resets the alternating constraint. If B is constant, the endpoint bits agree when r is odd and differ when r is even. This is exactly the endpoint response used in A47's descent cases. The statements are formalized by residue_ne, chain_iff, uniform_even_roots, uniform_odd_roots, and opposite_choices_avoid_distinct in CapChain47.lean.

## 2. Strict cap-chain descent

Suppose at least two cap roots are adjacent. Their connected component in the cap-root graph is a path: each root has only two external ports, and a cycle would exhaust every port and leave the whole graph as the cap cycle, whose total B-sum is even, contrary to the minimum-counterexample parity.

Let the path contain r at least 2 cap roots and have outside terminals a,b. The chain response above gives the following replacements:

- If the B sequence is nonconstant, or if a=b, replace the chain by a four-even-vertex wire between a and b. Its internal comparisons force equal boundary bits, which the chain can realize.
- If B is constant and r is odd, with distinct terminals, replace the chain by one cap of the same B type. The chain and single-cap endpoint responses agree.
- If B is constant and r is even, the terminals are distinct and have opposite proper H-colors. Replace the chain by an ordinary edge when a,b are nonadjacent; if they are already adjacent, retain that edge and use the four-even-vertex wire.

Each removed cap contributes four vertices, so the chain removes 4r vertices. Every replacement adds at most four, hence is strictly smaller for r at least 2. The replacements preserve the full degrees of the outside terminals, simplicity, and connectivity. Each cap has even proper-color sum; the wire adds four even vertices with two of each color; an added ordinary edge changes no vertex color. Therefore elementary feasibility is preserved. The coincident-terminal case is a 5-cycle through four new even vertices and is simple. This contradicts lexicographic minimality and proves cap roots are nonadjacent.

The only potentially delicate replacement is the uniform-B even-r case when a,b are already adjacent. Retaining the old edge supplies the proper terminal inequality; the new wire supplies equal port bits. The two conditions are compatible and the four new even vertices contribute color sum zero.

## 3. Mixed-parity ports and compression

A cap whose two ports have opposite ambient degree parity can be replaced by the four-even-vertex wire. Exactly one port lies in an even H-component, so the wire extends its proper binary coloring by an alternating four-vertex path; the odd port imposes no H-comparison on the wire. The four new vertices contribute an even color sum. A literal labeling of the smaller-odd-vertex graph forces the two boundary bits equal. The original cap root has exactly one genuine comparison, and its two available root residues include a choice avoiding that one port. Thus a mixed-parity cap contradicts minimality. The exact wire equality/lift identities are kernel-checked in PositiveCap85.lean.

After the cap-root nonadjacency result, each odd-port cap can be compressed to a virtual edge with distinct ports. The resulting multigraph M is connected and loopless. It is bridgeless: a bridge represented by an ordinary edge would be a bridge of the original graph outside a cap; a bridge represented by a virtual cap edge would lift to a cap-port bridge. Both contradict A85's bridge classification. Parallel virtual edges are allowed and are not an obstruction.

## 4. Odd-shore cap-bridge repair

Consider a virtual cap edge e=uv that is a bridge of the odd-comparison graph P but not of M. Fix its bit t=1-c'_u and delete e from M. Since M-e is connected, parity completion can be done in each component D of M-u after choosing its boundary-edge count k_D at u. Write b_D for the number of such boundary edges. Each k_D has a prescribed parity q_D and every admissible k_D extends inside D by spanning-tree parity completion.

Because M is bridgeless, every component of M-u has at least two incidences to u before e is deleted. Thus after deleting e every b_D is positive and at most one is a singleton. Also sum_D b_D = d_M(u)-1 is even. Call D flexible when it admits two counts k_D and k_D+2 of the required parity. If no D were flexible, each group would have either b_D=1 or (b_D,k_D)=(2,1). At most one singleton and an even total boundary count force there to be no singleton; hence every group has size two and selected count one. The resulting root residue has middle bit t, contradicting the chosen proper root color c'_u=1-t. Therefore a flexible group exists.

Changing its selected count by two changes the residue at u by two without changing its middle bit. Of the two resulting residues, one lies outside the two-element cap-root set {rho_B(t,0),rho_B(t,1)}. The other endpoint v can then be avoided by choosing the other of the cap's two root residues. This repairs e while preserving all other comparisons. Consequently any remaining bridge of P has even-order shores. The rigid-group implication and the finite cap-root avoidance are kernel-checked in CapCut47.lean.

## 5. Formal checks and limits

Using the supplied Lean 4.36.0-rc2 toolchain, I independently compiled:
- CapChain47.lean: the residue inequality, chain endpoint characterization, uniform-parity cases, and endpoint avoidance;
- CapCut47.lean: the rigid group shape, the forced-middle contradiction, and flexible-group existence;
- BridgeClosure85.lean: the exact four-vertex cap closure, root residues, and finite cavity/avoidance identities;
- PositiveCap85.lean: the exact cap-hit modes, wire equality/lift, parity-deficit implication, and tau period/monotonicity identities.

The compiled declarations report only standard Lean dependencies (propext, Quot.sound, and, for finite existential constructions, Classical.choice); no project-specific axioms were introduced. These files formalize the arithmetic and finite response kernels, not the full graph-level descent, bridge-tree decomposition, or the A83 tree theorem. The graph-level reasoning above is an independent mathematical reconstruction.

## 6. Remaining dependencies

This review does not verify:
1. A83's arbitrary-offset odd-tree obstruction (used by A85);
2. A85's complete four-vertex bridge classification beyond the scope already accepted by A145;
3. A62's tight-pair/exterior and free/rigid branch predecessors (Agent28's A62 review is conditional);
4. the no-virtual local-factor chain A68/A21/A112/A86/A36/A101, including its residual low-degree and three-cut cases;
5. the full A101 end-to-end proof, source statement fidelity, or novelty.

The review therefore advances one dependency layer but does not change the P3.3 status to internally verified and does not justify a solution-count increment.
