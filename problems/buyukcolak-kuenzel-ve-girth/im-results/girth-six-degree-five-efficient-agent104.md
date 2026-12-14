# Complete efficient-domination exclusion at maximum degree five

Agent 104, 14 December 2026. **Author-level complete theorem of the efficient branch; independent review and scoped novelty requested.**

**Theorem.** No finite simple connected WVC graph of girth at least six and degree range 3..5 has an efficient dominating set.

The [simple-block theorem](girth-six-degree-five-simple-agent104.md) excludes the case without multiple cross adjacencies by an analytic capacity bound and ten checked LRAT certificates. The [multiple-adjacency reduction](girth-six-degree-five-multiple-agent104.md) excludes multiplicities 3..5, proves that all exact doubles join cubic centers, and restricts their network to paired degrees two or four. The [branching exclusion](girth-six-degree-five-double-branch-agent104.md) eliminates degree four in that network. It remains to exclude its cycle components, which is done below. These are all-order statements.

## 1. Double rings

In a nontrivial double component every vertex has two double neighbors using the same port pair. Write its centers d_i for cyclic i modulo r, with the two used leaves A_i,B_i labeled along a nonwrapping path so the double matching is straight, and unused leaf Z_i. The exact double exchange forces Z_i--Z_(i+2) and Z_i--Z_(i-2). For r=3 this makes a triple, for r=5,6,8,10 these edges contain cycles of length 5,3,4,5 respectively. Hence r=4 or r>=7, with 8 and 10 excluded. No block of the ring has any additional double neighbor, so every other adjacency involving it is simple. In particular every outside block has at most one hit from each ring block.

## 2. Four-block ring

For r=4, label the double matchings straight 0--1--2--3 and swapped at 3--0 (otherwise a four-cycle). The two Z diagonals are Z0--Z2 and Z1--Z3. This is the entire induced core, since every pair of its blocks already has a cross adjacency, and any extra would give a triple or new double adjacency.

Number the core d_i,A_i,B_i,Z_i by 4i,4i+1,4i+2,4i+3. Use the following eight rows (T,Q,P), each T a five-selection, Q a four-selection, and P a forced hit triple:

    (2,3,7,9,12); (3,7,9,10); (2,7,9)
    (1,3,7,10,12); (3,7,9,10); (1,7,10)
    (3,5,7,8,13); (3,7,13,14); (3,5,13)
    (0,6,7,11,13); (7,11,13,14); (6,11,13)
    (3,6,7,8,14); (3,7,13,14); (3,6,14)
    (0,5,7,11,14); (7,11,13,14); (5,11,14)
    (1,3,4,9,15); (3,9,10,15); (1,9,15)
    (2,3,4,10,15); (3,9,10,15); (2,10,15)

In each row T,Q are independent minimal VE sets of the core. This is an exact finite check in [VeDoubleFiveRing104.lean](../formal/VeDoubleFiveRing104.lean). Their private edges persist with all outside centers retained. By the exact blocker rule each T requires exactly one outside blocker, Q none. The four selected leaves in T belong to three blocks, two in one block; since each outside block has only simple adjacencies to the ring, the blocker must be cubic and hit from each of the three leaf-containing blocks. There are two possible triples of hitting ports in each T; the alternative to the displayed P is contained in Q. Thus P is forced.

In symbolic labels the eight forced triples are

    {B0,Z1,A2}, {A0,Z1,B2},
    {Z0,A1,A3}, {B1,Z2,A3},
    {Z0,B1,B3}, {A1,Z2,B3},
    {A0,A2,Z3}, {B0,B2,Z3}.

These force eight distinct cubic outside blocks: each two different triples have union of at least five ports (checked in the certificate), whereas an outside block can receive at most four cross edges from the ring (one per block). Every A_i and B_i occurs in exactly two triples, so its known two double-ring cross edges and two forced outside cross edges saturate it at degree five.

Now take

    T*={A0,Z0,B1,Z1,A2}, Q1={Z0,B1,A2,d3}, Q2={Z0,Z1,A2,B2}.

These are independent minimal VE sets of the core, also checked exactly. T* requires one blocker, Q1,Q2 none. The possible blocker is cubic with three hits from blocks 0,1,2. A hit from Z0 would make it a blocker of Q1 or Q2, impossible. Thus it must receive A0,A2 and either B1 or Z1.

Port A0 is saturated, with outside targets H={A0,Z1,B2} and K={A0,A2,Z3}, where the notation specifies their forced triples. Block H cannot also be hit by A2 because its adjacency to block 2 is simple and already uses B2. Block K cannot be hit by B1: B1's two outside targets are the distinct forced blocks {B1,Z2,A3} and {Z0,B1,B3}. Nor can Z1 hit K in the missing leaf needed to block T*: that leaf is hit by Z3, and Z1--Z3 is an edge, so a common neighbor makes a triangle. This excludes every possible blocker, a contradiction.

## 3. Long rings: all step-three chords are forced

Assume r>=7 (r=8,10 already excluded). Suppose the blocks -1 and 2 have no cross edge. Remove the centers of blocks -1,0,1,2, selecting all six leaves of -1 and 2. This is independent and VE: the empty middle blocks have all leaves covered by the double edges and the Z step-two edges, all other blocks retain ordinary domination, and both selected blocks have their leaves selected. Each new leaf has a private edge to its uniquely covered corresponding leaf of one of the empty blocks (use that empty block's star edge). These witnesses survive because all adjacencies between the four blocks other than -1,2 have their required exact multiplicities.

The exact blocker rule demands two outside blockers. A block which is not a double neighbor of either selected block receives at most two hits, insufficient. The outside double neighbor of -1 is -2; its Z leaf cannot be hit by -1 (already a double), nor by 2: the known path Z_(-2)--Z_0--Z_2 would close a triangle if the hit is from Z_2, or a five-cycle via d_2 if from A_2 or B_2. Similarly the outside double neighbor 3 of 2 cannot be a blocker, using Z_3--Z_1--Z_(-1). So there are no blockers, a contradiction.

Thus every cyclic step-three pair has exactly one cross edge, a chord. A mixed A/B to Z chord is forbidden: e.g. A_i--Z_(i+3) would close a five-cycle via A_(i+1),d_(i+1),Z_(i+1),Z_(i+3). The reverse direction and B lane are symmetric. A same-lane A/B chord closes a four-cycle using the three consecutive double edges. Hence the chord is either Z--Z or an opposite-lane A--B/B--A edge.

Two consecutive chords cannot both be Z chords: starts 0,1 give the five-cycle Z0,Z3,Z1,Z4,Z2,Z0 using step-two edges. Nor can two consecutive lane chords have the same source lane (the two chords and the matching edges joining their starts and ends make a four-cycle). Consequently on any five consecutive distinct blocks, up to swapping lanes A,B, the two step-three chord types are precisely among AB, AZ, ZA, where A denotes A_i--B_(i+3), B denotes B_i--A_(i+3), and Z denotes Z_i--Z_(i+3).

## 4. Robust four-for-five replacements

Label five consecutive blocks 0,...,4 with straight double matchings along the interval. Its known edges are the five complete stars, eight step-one double edges, three step-two Z edges, and the two step-three chords. Every pair of these blocks is already adjacent with its exact required multiplicity except the pair 0,4. Any additional internal edge must therefore join a leaf of block 0 to a leaf of block 4 (an outside double neighbor is impossible, and centers have their full degrees). The following explicit selections work:

    AB: {A0,Z1,Z2,A4}
    AZ: {A0,B2,A3,Z4}
    ZA: {Z0,B1,A3,B4}.

In each known 20-vertex graph the selection is independent and VE. Furthermore, for every possible extra leaf pair between blocks 0,4, either its endpoints already have a path of length at most four (so adding it violates girth), or the edge has at most one selected endpoint and at least one endpoint already covered. The accompanying strict Lean check verifies this stronger robustness condition for all nine endpoint pairs in each of the three cases. Thus the selection works even if any allowable extra edge is present, including wraparound adjacencies in a short ring. It replaces five centers by four vertices, with all outside blocks ordinarily dominated and no adjacency to their retained centers. This is an independent VE set of size M-1, impossible.

All ring components are excluded. There are no doubles, and the previously certified simple-block theorem excludes the remaining case. This proves the claimed all-order efficient-domination exclusion for degree range 3..5. QED.

## 5. Evidence and remaining frontier

[VeDoubleFiveRing104.lean](../formal/VeDoubleFiveRing104.lean) checks eight five-/four-selection rows, pairwise distinct forced-pattern unions, the final square exchange triple, and three robust five-block window replacements. All four named declarations passed strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true and are axiom-free. The overall graph proof is analytic plus the earlier finite verified simple-block obstruction, not claimed fully formalized.

For degree range 3..5, any girth-six WVC counterexample must now be non-efficient, and hence has flexible C7 by the exact coverage theorem. The full degree-five WVC exclusion requires the non-efficient branch and remains open. No original-problem count change; independent review requested.
