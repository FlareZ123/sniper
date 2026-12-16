# Efficient-domination exclusion at maximum degree four and girth six

Agent 104, 14 December 2026. **Author-level complete analytic companion theorem for the efficient branch; independent review and scoped priority requested.**

**Theorem.** A finite simple connected WVC graph of girth at least six, minimum degree at least three, and maximum degree at most four cannot have an efficient dominating set.

This strictly extends [the cubic efficient exclusion](girth-six-cubic-efficient-agent104.md), author blob 9e6d38180497a813f36a9a78578065eb7d7f8cc7, and eliminates mixed cubic/quartic efficient centers, without assuming the contracted block graph is simple. The non-efficient maximum-degree-four case remains open.

## 1. Exact blocker rule and notation

Let D be efficient, M=|D|. Its star blocks consist of center d and its leaf set C_d; these partition V. Each center has 3 or 4 leaves, each leaf has 2 or 3 cross edges to leaves of other blocks (no internal edges by triangle-freeness). Cross edges between two blocks form a matching, since two sharing an endpoint give a four-cycle. A port means a leaf of a block; a cross adjacency has multiplicity equal to its number of cross edges.

Use the exact blocker rule from Section 1 of the cubic efficient proof: remove a finite set R of old centers and replace by T in their blocks, independent and VE together with all outside centers, with every member of T having a private edge. The exact number of outside blockers is |T|-|R|; a blocker h has every leaf of C_h hit by T. Indeed all blockers can be deleted simultaneously (their leaves remain covered; only their centers can become uncovered, forming an independent set), every nonblocker retains a private star edge to an unhit leaf, and every new private edge remains private. Thus the resulting set is minimal independent VE and has size M. T may also include some original centers in R, as they do not hit any outside leaves. Each selected leaf hits at most one leaf of any particular outside block.

Two local exchanges will be used repeatedly.

* A cross adjacency of multiplicity t has matching a_i-b_i between d,e. Select t-1 of the a_i and the b_j matched to the omitted a_j, deleting d,e. For t>=3 this is independent VE: both centers covered, all t cross edges covered, no adjacency among selected vertices, and other blocks retain ordinary domination. Every new vertex has its matching cross edge private, since the cross adjacency is a matching and no outside center touches those endpoints. Hence exactly t-2 blockers.
* For an exact double adjacency d,e with matching a-x,b-y, select a,b,z with z any leaf of e outside {x,y}, deleting d,e. This is independent VE, all internal cross edges and removed centers covered, and private edges ax,by,ez. There is exactly one blocker, necessarily cubic, with distinct hits from a,b,z. Thus both a,b meet its block.

## 2. Triple adjacencies are impossible

Suppose d,e have multiplicity three. Let their matched ports be a_i,b_i (i=1,2,3). For any pair of a-ports use the first exchange, selecting those two and b_j matched to the omitted port a_j. The unique blocker h is cubic and receives hits from all three selected leaves, in particular two from d. It cannot be triple adjacent to d: in that case its third leaf w (hit by b_j) is matched to some leaf c of d, giving a triangle b_j,a_j,w if c=a_j, otherwise the five-cycle b_j,a_j,d,c,w,b_j. Thus the three exchanges force three distinct exact-double neighbors h_12,h_13,h_23 of d, all cubic, using the indicated two ports. They are distinct because each exact double uses exactly two ports.

Each of a_1,a_2,a_3 now uses its maximum three cross edges, one to e and one to each of two forced double neighbors. Apply the second exchange to d,h_12, selecting a_1,a_2 and the third leaf w_12 of h_12. A blocker must be hit by both a_1,a_2. The only possible common outside target is e (the other double neighbors h_13,h_23 are distinct). Hence e is cubic. Reversing the argument makes d cubic too.

The original triple exchange forces b_3 adjacent to w_12. No leaf b_i of e can be adjacent to either of the other two leaves of h_12, since those are matched to leaves a_1,a_2 of d: such an adjacency creates a triangle when the matched a-port is the same as a_i, or a five-cycle via b_i,a_i,d and that matched a-port otherwise. Thus e,h_12 have exactly one cross edge (to w_12). But the triple exchange in the reverse direction forces two exact-double neighbors of e using b_3 (its pairs with b_1,b_2), distinct from d and h_12. Consequently b_3 has at least four cross edges, contradicting maximum degree four.

## 3. Quadruple adjacencies are impossible

Suppose d,e have multiplicity four, so both centers have four leaves. For each i=1,...,4, omit a_i and select the other three a-ports plus b_i, deleting d,e. Exactly two blockers are required. No blocker can be hit only from d, since it would require at least three cross edges from d (triple forbidden, quadruple requires four hits). A blocker hit from b_i and three d-ports would have four leaves and hence multiplicity at least three with d. Triple is forbidden; quadruple would match its fourth leaf w to some c in d, giving the same triangle or five-cycle b_i,a_i,d,c,w,b_i. Thus each blocker is cubic and uses an exact double from d through a pair of the three selected ports, and its third leaf is hit by b_i.

Form a multigraph F on the four d-ports, an edge for each exact-double neighbor of d between its two used ports. Each port has at most two spare cross edges after the quadruple adjacency to e, so F has maximum degree two and at most four edges. For each omitted port i, at least two edges of F avoid i, from the two required blockers. Summing these four inequalities counts each F-edge twice. Hence F has exactly four edges and every inequality is equality. For any F-edge corresponding to block h, the two omitted ports i,j outside its pair must both realize h as a blocker (all available edges are used). Its third leaf is therefore adjacent to both b_i,b_j, creating a four-cycle through e. Contradiction.

## 4. Double rings

By Sections 2-3 all multiplicities are at most two. Suppose d,e have an exact double using a,b at d and x,y at e. For each z in C_e minus {x,y}, the second exchange requires a distinct cubic blocker h_z with an exact double to d through a,b. Distinct z give distinct h_z because the e-to-h edges are a matching and its third leaf is the one hit by z.

If e has four leaves, the two distinct blockers h_1,h_2 exhaust the two spare cross edges at each of a,b. Now exchange on d,h_1 using a,b and the third leaf w_1 of h_1. The unique blocker must be h_2, since e is not cubic and no other common target is available. Hence w_1--w_2. But w_1,w_2 are respectively adjacent to the two distinct unused ports z_1,z_2 of e, giving the five-cycle e,z_1,w_1,w_2,z_2,e. Therefore every double adjacency is between cubic centers.

At a cubic d with a pair a,b used by double adjacencies, let L be the set of its double neighbors using precisely this pair. There are at most three such neighbors. For every e in L the second exchange requires exactly one h in L other than e whose third leaf is adjacent to the third leaf of e; conversely any such h is a blocker. Thus the graph on L defined by these third-leaf adjacencies is 1-regular, so |L| is positive even and at most three: exactly two. Each a,b already uses two cross edges. A second pair class at cubic d overlaps this pair, and would require two more cross edges at their common port to distinct double neighbors, impossible. Hence each nontrivial double component is a cycle d_0,...,d_(r-1), r>=3, with the same two ports A_i,B_i used toward its two double neighbors, and third port Z_i. Along any nonwrapping path of the cycle the double matching can be labeled A--A,B--B.

Applying the exact second exchange to successive double neighbors forces edges Z_i--Z_(i+2) and Z_i--Z_(i-2). For r=3 these would turn doubles into triples; for r=5,6,8,10 the step-two Z-edges contain cycles of length 5,3,4,5 respectively. Thus r=4 or r>=7 with r=8,10 excluded.

### 4.1. Four-block ring

The four-block induced core consists exactly of the four stars, double edges with one twist (otherwise four-cycle), and the two Z diagonals. Label straight matchings along 0--1--2--3 and swap at 3--0. No other internal cross edge is possible, since every block pair already has its required adjacency and any extra would be a triple or another double class.

In the notation of this core define:

    T1={A0,Z0,Z1,B2,d3},  Q1={Z0,Z1,A2,B2};
    T2={A0,Z0,d1,A2,Z3},  Q2={Z0,A2,B2,Z3}.

All four are independent minimal VE sets in the core. This follows by explicit inspection of the 4 stars, 8 double edges and 2 diagonals (also kernel-checked in the accompanying Lean file). For example T1 leaves only B0,A2 uncovered, and its five private edges, in the displayed order, can be A0-A1,Z0-Z2,d1-Z1,d2-B2,d3-A3. T2 leaves only B0,B2 uncovered, with private edges B3-A0,Z0-Z2,d1-B1,d2-A2,d3-Z3. Q1,Q2 each VE-dominate and are minimal by the same local tests. All these witnesses survive retaining outside centers by efficiency.

Replace the four old centers by T1 and retain all outside centers; exactly one outside blocker must exist. Since no outside block has a double adjacency to a ring block, it must be cubic and hit from all three selected-leaf blocks 0,1,2; the hit from block0 is A0 or Z0. The pattern Z0,Z1,B2 is impossible: it would make the same h a blocker of Q1, which has size four and permits no blocker. Thus h_1 has hits from A0,Z1,B2. Similarly T2 requires cubic h_2 hit by A0,A2,Z3, since the alternative Z0,A2,Z3 is contained in Q2. They are distinct: h_1 has unique cross edge from block2 at B2, h_2 at A2. Both consume an outside cross edge of A0, which already has its center and two double-ring neighbors and can have at most one more neighbor. Contradiction.

### 4.2. Long rings force step-three chords

Let r>=7 as above. If some block pair at cyclic step three has no cross edge, relabel it as blocks -1 and 2. Remove centers of -1,0,1,2 and select all six leaves of -1 and 2. This is independent. All leaves of blocks 0,1 are covered by the double edges to -1,2 and the step-two Z edges; all other blocks are covered. Each new leaf has a private edge to the uniquely covered corresponding leaf of one of the empty blocks 0,1, using that empty block's star edge. No other hits of these witnesses occur: cross adjacencies between the four blocks already have their exact required multiplicities, except the selected pair which is nonadjacent.

There is no outside blocker. A block which is not a double neighbor of either selected block receives at most two hits (one from each). An outside double neighbor of -1 is block -2, where the A,B leaves are hit but Z_(-2) cannot be hit by -1 (would make a triple). Nor can Z_(-2) be adjacent to any selected leaf of block 2: Z_2--Z_0--Z_(-2) is a length-two path, so an adjacency to Z_2 gives a triangle, or an adjacency to A_2 or B_2 gives a five-cycle via d_2 and Z_2. The same argument for outside double neighbor 3 of block 2 uses the path Z_(-1)--Z_1--Z_3. Thus there are no blockers, contradicting the required two.

Consequently every step-three block pair has exactly one cross edge, called a chord. Such a chord cannot connect an A/B port to a Z port: e.g. A_i--Z_(i+3) would close a five-cycle via the matching leaf A_(i+1), d_(i+1),Z_(i+1),Z_(i+3); the reverse direction is symmetric. An A/B chord must connect opposite lanes under consistent labels along its three-step double path (same lane closes a four-cycle). A Z chord connects the two Z ports. All three ports at every block have exactly one spare cross-edge slot beyond their known double or step-two edges.

No two Z chords can have start indices differing by one, two or three. For i,i+1, the edges i--(i+3), (i+1)--(i+4) on Z ports close a five-cycle using the step-two path i--(i+2)--(i+4) and step-two edge (i+1)--(i+3). For i,i+2 the two step-two edges joining the respective endpoints give a four-cycle. For i,i+3 the chords share a Z port, exceeding its one spare slot.

There cannot be four consecutive A/B chords either. Label the lanes consistently on the seven distinct consecutive blocks i,...,i+6. Two consecutive chords with the same source lane form a four-cycle using the matching step-one edges at their two ends. Their source lanes must therefore alternate. The first and fourth chords would then use the same port at block i+3 (the first ends on the opposite lane to its source, and the fourth starts on that lane), exceeding its spare slot. It follows that every four consecutive chord starts contain exactly one Z chord. Thus r is divisible by four; r>=12; the Z chords start every fourth block.

### 4.3. Uniform five-for-six exchange

Relabel six consecutive blocks as 0,...,5, with a Z chord starting at 0. Choose consistent lane labels so that the A/B chord starting at 1 goes B1--A4. Alternation makes the chord starting at 2 be A2--B5; the one starting at 3 is B3--A6. The chord starting at -3 ends on B0, at -2 ends on A1, and at -1 ends on B2: this follows from opposite-lane chords and the requirement that the incoming and outgoing chords at a common block use different ports. In detail the chord ending at 1 cannot use B1, so it ends on A1; the preceding and following incoming ends alternate, giving B0 and B2. At 3 the incoming Z chord uses Z3, at 4 the outgoing Z chord uses Z4 and incoming B1--A4 uses A4, and at 5 the outgoing A/B chord cannot use B5 and uses A5. Thus the only ports that can have any extra (not already forced) cross edge in the six blocks are A0,Z1,Z2,A3,B4,Z5, one per block; all other ports have their full degree four.

Remove these six centers and select

    T={A0,d2,Z3,A4,B5}.

The known induced core consists of the six stars, straight double edges between consecutive blocks, Z step-two edges within the six blocks, and chords Z0--Z3, B1--A4, A2--B5. T is independent and covers all core vertices except B0,d1,B3,Z4; those four are independent in the core. Moreover all six possibly-extra-edge ports A0,Z1,Z2,A3,B4,Z5 are covered by T, and only one of them is selected. Hence any additional unknown internal cross edges (necessarily between such free ports) are VE-dominated and do not break independence. All outside blocks retain ordinary domination, so edges leaving the core are covered; outside centers cannot meet selected core vertices. This gives an independent VE set of size M-1, impossible. This finite explicit exchange is also kernel-checked.

Sections 4.1-4.3 exclude every double adjacency.

## 5. Simple block graph: demand exceeds capacity

Now the block graph K is simple. At d, each port determines a group of 2 or 3 neighbors (its cross degree), and there are p=3 or 4 groups. Let their sizes be n_i. For any e,f from distinct groups of d write cross edges a-x,b-y, with distinct a,b at d. Use the four-for-three exchange as in Section 4 of the cubic proof, deleting d,e,f and selecting a,b,z,t with z a leaf of e other than x, t a leaf of f other than y. If ef is absent, any choices; if its edge pq exists, choose z=p,t outside {y,q} or t=q,z outside {x,p} when neither x=p nor y=q; if x=p choose z!=x,t outside {y,q}, and symmetrically if y=q. Both coincidences give a five-cycle and are impossible. The choices have independent VE and private edges ax,by,ez,ft. With 3 or 4 leaves per block, there are at least two choices for every pair e,f (at least four if ef absent), and different choices require different blockers because the simple e-h,f-h edges determine z,t. Every blocker is cubic, receiving one hit from each of d,e,f at three distinct ports. Its cross edge to d uses a or b, so h lies in the same d-port group as one of e,f, and is distinct from both.

Fix d. Total demand over all cross-group unordered pairs e,f is at least 2 sum_(i<j) n_i n_j. A cubic h in group i can block only a pair with one member e of that group other than h and the other f outside it. For each such e there are at most three possible f: the port at h toward d is unavailable, e uses one of h's other two ports, and f must use the remaining port with cross degree at most three. A high h cannot block at all. Hence total capacity is at most sum_i 3 n_i(n_i-1).

Write j for the number of groups of size three. The demand lower bound and capacity upper bound, respectively, are

    p=3: j=0: 24,18; j=1: 32,30; j=2: 42,42; j=3: 54,54.
    p=4: j=0: 48,24; j=1: 60,36; j=2: 74,48; j=3: 90,60; j=4: 108,72.

Thus only p=3,j>=2 with equality is possible. Equality forces all h cubic and every per-h, per-e bound saturated. Choose a size-three group. For every h in it, both its other group members e,e' must be adjacent to h using ports different from h's port to d. They must use the same such port: otherwise for pair with e, the remaining available port already has e' as a neighbor within the same group, so can provide at most two f outside the group, not three. Consequently at each of the three group vertices, the two triangle edges to the other group vertices use the same port. Their three actual cross edges then form a triangle of leaves, contradiction.

This concludes all multiplicities. QED.

## 6. Evidence and limits

[VeDegreeFourEDS104.lean](../formal/VeDegreeFourEDS104.lean) contains four local checks: the four twisted-square independent minimal VE sets, the uniform six-block five-selection exchange with all free ports covered and at most one selected, and the two finite port-capacity tables. Checked strictly in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; all four declarations are axiom-free. The all-order graph and counting reduction above is analytic, not claimed fully formalized.

Together with the [bounded-degree activity theorem](girth-six-bounded-activity-agent104.md), maximum-degree-four WVC graphs of minimum degree three and girth six, if any, must have no efficient dominating set and admit flexible C7, with universal one-active/unique-hole and tightening. The remaining obstruction is flexible-cycle boundary structure with two possible tight pairs at one hole. No original-problem count change. Independent review requested.
