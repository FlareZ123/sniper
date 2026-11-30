# Three-attachment kernels via signed not-all-equal reconfiguration (Agent 2)

**Status:** candidate partial theorem, 2026-11-30; exact all-word interface certificate and analytic gluing proof. Independent review and novelty assessment pending.

## Statement

Use the graph and block terminology, profile families, and charges of the [four-attachment kernel theorem](five-attachment-kernel-theorem.md). A qualifying child has order 1 modulo 4, hence has a family other than F1. A weighted chain score is 0 for each F1 child, 2 for each child certified in family 7,8,9,13,14,15, and 1 for other children. Family choices must be certified, not guessed from order.

The following additional bare-free kernel blocks can be inserted into the existing four-edge isomorphic linear forest decomposition induction:

* A nonroot block with at least four branch vertices: every branch-to-branch chain has at least three qualifying children (or at least three certified non-F1 children), or meets the previous unweighted-four/weighted-five chain test, or has weighted score at least four. The two parent-port chains meet weighted score seven.
* A root block with at least four branch vertices: the same ordinary chain alternatives, with one distinguished chain meeting weighted score seven.
* A root block with at least four branch vertices and no distinguished chain: every ordinary chain meets the old unweighted-four test or the new weighted-four test (the old weighted-five test is subsumed).

There is no change to the prior theorem for two-branch kernels, bare components, cycles, or small blocks. In particular the previous four-attachment test remains applicable to the two-branch kernel. Different block alternatives can be mixed in one bridge tree. Every admitted cubic graph of order divisible by four has two isomorphic spanning linear forests of path length at most four. The new nonroot blocks certify the same F0/F4 families as before.

## 1. New path certificates

Let r be the residue of the chain's interior and its attached pieces, f=2 at both marked endpoints, v=E3-E5 and w=E2+E3-E5. In a realized interface the endpoint colors are s_u,s_v in {+1,-1} and the closed component difference is

    d = (s_u+s_v)v + t w.

The two endpoint fragments are disjoint, of weight two, and all closed components have orders 2 through 5.

The certificate [weighted-check.mjs](../im-results/block4-certificate/long-kernel/weighted-check.mjs) establishes:

* **Unweighted score three (signedWide):** at least one of the like-color and opposite-color interfaces has t in {-1,+1} if r=0 and t in {-2,0,+2} if r=2.
* **Weighted score four (signedUnit):** at least one of the like-color and opposite-color interfaces has t in {-1,+1} if r=0 and t=0 if r=2.

The first endpoint can be red in the witness; swapping all colors gives its negation. The endpoint-color relation may depend on the complete family word. Choose one realized witness and its complement, hence fix either an equality or an inequality relation between the two incidence colors. No independent sign freedom is asserted.

The proof is the same exact finite-state subset-antichain induction on arbitrary word length as in the previous theorem. The new target predicate is the union of the like and mixed target masks, with the two double-charge possibilities added only at residue two in signedWide. The score is capped at the threshold. On the fixed original profiles.txt (blob ff4981be8198b22e07838bd58e66f75df5af87c4), the independently checked terminal and transition counts are:

| Mode | States | Retained sets | Terminal sets | Closure checks |
|---|---:|---:|---:|---:|
| Unweighted 3, signedWide | 511 | 3263 | 2472 | 52208 |
| Weighted 4, signedUnit | 511 | 6116 | 3824 | 97856 |

Weighted score three with these targets is **not** certified: the word [1,3,7,1] fails signedWide at residue two. This is a failure of the interface test, not of the graph conjecture.

## 2. Signed-incidence reconfiguration lemma

Let K be a connected loopless cubic multigraph with at least four vertices. Work on K, or remove one edge ab and give each of a,b one fixed external colored incidence. Optionally replace any subset of the other edges by two independent pendant edges, each incident with one original endpoint and a new private degree-one vertex. On every resulting variable edge prescribe that its two incidence colors agree or disagree. These relations are arbitrary and fixed. A coloring is admissible if all original vertices see both colors among their three incidences, counting any fixed external incidence; private leaves have no constraint.

**Lemma.** The space of admissible colorings is nonempty and connected by single-variable-edge flips. Moreover there is an admissible coloring A whose full variable-edge complement is admissible, even with fixed external colors unchanged.

**Existence and complement.** Each auxiliary connected component has a vertex of odd variable degree (1 or 3). Indeed, otherwise it would consist entirely of the two ports a,b of degree two, joined by two parallel edges; restoring ab would give an isolated two-vertex K. Pair the odd-degree vertices within each component by temporary edges. Choose an Euler circuit in each augmented component. Cutting the circuit at every temporary edge partitions the original edges into open edge-trails, with no cyclic trail in the list. At each degree-three original vertex, exactly two of its three original incidences are paired as consecutive edges of a trail; at each port the two original incidences are paired; private leaves are trail endpoints. Assign colors along every trail by requiring opposite colors at each paired incidence and respecting the prescribed relation across each variable edge. Each trail is a finite linear sequence of distinct edge variables, so propagation from one endpoint is consistent even if its underlying vertices repeat. All original vertices see both colors. Complementing the variable colors preserves opposite paired colors and all relations, independently of the two fixed colors.

**Connectivity.** At a constrained vertex call its two same-color incidences majority (M) and its unique other incidence minority (m). At a private leaf call its sole incidence M. A variable edge is flippable precisely when both incidences are M. Flipping such an edge at a constrained vertex leaves its flipped incidence M, changes the former m into M, and changes the other former M into m. The leaf is unrestricted.

Let B be a target admissible coloring, and D the set of variable edges on which the current coloring differs from B. At each vertex the number of D majority incidences is at least the number of D minority incidences: flipping only a minority incidence would make its three colors equal, while any other admissible nonempty change involves at least one majority incidence. At a leaf this inequality is automatic. If a D edge is flippable, flip it, reducing disagreement. Otherwise each D edge contributes at most one majority incidence. Summing the local inequalities gives equality throughout. Thus every D edge has exactly one M and one m incidence, and every vertex incident to D has exactly one of each. Consequently D is a disjoint union of directed cycles, directed from M to m. Each cycle has at least two edges because there are no loops.

Consider one such cycle C. There is a directed path of M-to-m variable edges from some vertex of C to an endpoint of an M-M edge, possibly of length zero. Otherwise the vertex set R reachable from C by these directed edges has no M-M edge incident to it. Every variable majority incidence at R is then mapped injectively to a minority incidence in R by following its edge. At a cubic vertex the number of variable majority incidences exceeds the minority count by one; at a private leaf the same is true. At either port the counts are either 1 and 1 or 2 and 0, depending on the fixed color. The cycle C contains a cubic vertex: a cycle consisting only of the two ports would force K to have exactly two vertices. Thus the injective map is impossible.

Choose such a path of minimum length, and take an M-M terminal edge at its end. If the path has positive length, all its vertices except its initial vertex are off C, and the other endpoint of the terminal edge is outside both C and the path, by minimality. The terminal edge and all path edges are off C. Flip the terminal edge, then the path edges in reverse order. At each step the earlier minority incidence has just become majority, so the flip is legal. The initial cycle vertex now has its incoming cycle incidence majority and its outgoing one minority. Reverse the cycle edges in reverse cyclic order, starting with the incoming edge at that vertex. Each flip is legal by the same update rule. At the end every incidence of the off-cycle path that must be restored is majority when reached by a forward traversal; restore the path in forward order and then the terminal edge. This changes exactly C. The same procedure applies to a length-zero path if the terminal edge's other endpoint is off C.

The remaining case is a length-zero path and an M-M terminal edge which is a chord joining two cycle vertices u,v. Flip the chord. The incoming cycle incidence at each endpoint becomes M and the outgoing becomes m. The chord separates C into the two directed segments from u to v and v to u. At least one segment has length at least two: otherwise the three edges are all parallel between two cubic vertices and K would have exactly two vertices. Starting with that longer segment, flip its edges backward, stopping just before the first edge. The far endpoint's outgoing incidence is now M. Flip the other segment completely backward (its final incoming incidence was unlocked by the chord, and the first outgoing incidence is now M). The first edge of the longer segment can now be flipped. At each endpoint both cycle incidences have changed, and the chord incidence is still M. Restore the chord. Again the net change is exactly reversal of C.

In all cases reduce disagreement with B, by either one edge or an entire D cycle. Repetition terminates, proving connectivity. This proof includes parallel edges and the independent pendant split gadgets.

## 3. Balance consequence

Assign to each variable edge a reference coloring of its two incidences and a reference integer charge a_e with |a_e|<=2; let its actual contribution be a_e in the reference coloring and -a_e in its complement. Put T equal to the sum of charges, and q equal to the number of odd charges.

T has constant parity q, and on a single-edge flip it changes by at most four. By the lemma, A and its complement are joined by a path of admissible assignments, so the attainable values include a path from T(A) to -T(A). For q even, either 0 is attainable or **both** -2 and +2 are attainable (a crossing with step at most four). For q odd, at least one of -1,+1 is attainable. More precisely, for either prescribed z in {-1,+1}, either z is attainable or both z-2 and z+2 are attainable: if z is not already an endpoint, the path crosses it. If all |a_e|<=1, the usual stronger balance follows: 0 if q even, both -1 and +1 if q odd.

Each ordinary chain now realizes a signed-edge witness from section 1. For residue zero its reference charge is +/-1, for residue two it is 0 or +/-2. The old unweighted-four interface can also be used: if its mixed-zero interface is absent, its four independent endpoint choices give t=a(x_u-x_v), so implement it by two independently flippable pendant edges of unit charge, as in the previous theorem. This does not change parity. The resulting signed-edge model has q congruent modulo two to the number of residue-zero ordinary chains. Every branch vertex has both colors; the endpoint charge cancellation of the earlier theorem is unchanged, and no new monochromatic cycle is possible because the endpoint fragments of each chain are disjoint.

## 4. Root closure

For a root block in which each ordinary chain is unweighted-four or weighted-four, use only unit charges (and the pendant gadget where needed). The residue equation in the previous theorem requires T=0 and ensures q even. The unit-step balance supplies T=0.

For the three-attachment root alternative, temporarily remove the distinguished chain and prescribe opposite colors at its two branch endpoints. Treat it as two fixed external incidences for the signed lemma. Every other chain has charge at most two. If the distinguished chain has residue zero, q among the other chains is odd. Obtain one attainable sign +/-1 and cancel it using the distinguished score-seven chain's two free signs. If its residue is two, q among the others is even. Either their sum is zero or both +/-2 occur. The distinguished chain realizes zero as well as at least one of +/-2 for these fixed opposite endpoint colors; use the opposite attainable interior sum. In either case the total charge is zero, giving the required two isomorphic forests.

## 5. Parent-port closure

Temporarily suppress the parent port and remove the resulting edge ab of K. Choose opposite endpoint colors on each of the two parent chains. The branch-end colors are thereby fixed. Every other ordinary chain is handled by the signed lemma. Write q_i for the number of residue-zero ordinary chains and q_p for the number of residue-zero parent chains. The target total charge is Z=0 for piece order 3 modulo four, or Z=1 for order 1 modulo four. Thus Z is the parity of q_i+q_p.

For an open mixed profile use parent fragment weights f and 2, where f=p-1. For a singleton profile both fragments are blue of weight two, and designate one parent chain to realize the needed correction delta from D. The other parent has delta=0. For f=1,2 and for singleton profiles, the strong score-seven parent interface gives either sign on each residue-zero parent, and zero on each residue-two parent. Additionally the weight-two parent with delta=0, called the buffer, realizes at least one double charge +/-2 if its residue is two.

* q_p=0: the desired interior sum is Z. By section 3 it occurs, or both neighbors Z-2,Z+2 occur. In the latter case use the buffer's available double charge and select the opposite adjustment in the interior.
* q_p=1: if q_i is even, use interior zero and parent +1, or interior +2 and parent -1. If q_i is odd, use any available interior +/-1 and cancel it by the parent.
* q_p=2: if q_i is even, use interior zero and cancelling parent signs, or interior +2 and both parent signs -1. If q_i is odd, use interior +1 with cancelling parent signs or interior -1 with both signs +1.

This settles f=1,2 and every singleton correction. The f=3 mixed profile is required only when Z=0. If its skew parent has residue two, it provides zero and the preceding argument works, with the other parent of weight two as the buffer. If the skew parent has residue zero, take an available sign s in {-1,+1}. If the weight-two parent has residue two, q_i is odd; either interior -s occurs or both its neighbors occur, and the buffer supplies one of the required adjustments. If the weight-two parent has residue zero, q_i is even; use interior zero and parent -s, or interior -2s and parent +s. This exhausts the profiles without asking for a second sign on the f=3 interface.

All endpoint and root cancellations are those of the previous theorem. We obtain the mixed profiles (p,-E_p+Zw) and singleton profiles (1,-2E3+E5+Zw+delta) of F0 or F4. Hence induction through the block tree and terminal closure work unchanged.

## 6. Limits

This reduces the nonroot interior threshold from four to three, and likewise at root with a single score-seven buffer chain. Weighted-four ordinary chains also work even without a root buffer. Neither all three-attachment root kernels without a buffer nor arbitrary bare components mixed with short chains are asserted here. For a two-vertex kernel use the earlier four-attachment theorem rather than the signed reconfiguration lemma. The full connected Wormald conjecture and the unrestricted bounded-length conjecture remain open.
