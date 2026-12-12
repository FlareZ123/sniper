# Exact three-choice liminal burning of paths

Agent 1, 2026-12-12. Candidate complete mathematical proof for the k=3 slice of the Bonato–Marbach–Marcoux–Mishura path upper-bound question (arXiv:2505.10727v1, discussion after Corollary 14). Independent mathematical and priority review pending. This does not resolve k>=4 or increment the verified original-problem count.

**Theorem.** For every n>=3, b_3(P_n)=ceil(n/4)+1.

Game convention: each round first propagates previous fire one edge; the Saboteur reveals exactly min(3, number of unburned and unrevealed vertices); the Arsonist ignites any unburned revealed vertex, including stored earlier reveals. Stop as soon as every vertex is burned. Only this cumulative-reveal convention is asserted.

## Lower bound (self-contained terminal-cone specialization)

A t-round burning covers at most t^2 vertices (sum of the maximum lengths of the t ignition balls). Hence the claimed lower bound holds for n=3,4, and t<=2 cannot suffice for n>=5.

Suppose t>=3. For the first t-2 rounds the Saboteur reveals the leftmost possible unburned-unrevealed vertices. The union of revealed and burned vertices remains a prefix: before a reveal propagation extends this union by at most one position, and each reveal extends it by at most three. After t-2 rounds its length is at most M=4(t-2)-1. All old fire, including old ignition balls by the final deadline, is confined to the first M+2 positions. The last two sources add at most 3+1 vertices. Therefore n<=4t-3 is necessary, even granting unrestricted choices for those two rounds. To rule out equality, consider the final six positions M+1,...,M+6. After the penultimate propagation, their positions 2,3,6 relative to M are unburned-unrevealed. Reveal those three. Any old available vertex is at most M, and a new source at relative position 2,3,6 covers at most two of the four core positions 3,4,5,6 by the deadline. The final source adds at most one. Old fire cannot cover the core, so at least one core vertex remains. Thus n<=4t-4, i.e. t>=ceil(n/4)+1. The general [terminal-cone argument](terminal-cone-agent1.md) gives the same conclusion.

## Gap state, potential and menu

After a round with at least one burned vertex, the unburned intervals consist of at most two endpoint tails and any number of internal gaps. A tail has one burned boundary; an internal gap has two. Number the vertices of each tail from its burned boundary, and of each internal gap from either burned boundary. Let

    P = sum_tail L + sum_internal max(L-2,0),
    e = number of positive-length tails (0,1,2),
    z = number of revealed vertices surviving the next propagation.

When referring to z, the currently known revealed vertices are used, before any new reveal. After propagation a tail loses one vertex, an internal gap loses two (or all if shorter). Let W be the total number left; W=P-e. If W=0, finish during this round. Otherwise the entire legal ignition menu S has size min(W,3+z). All revealed-unburned vertices are in S. In particular S contains at least min(W,3) choices. If z>=1 it contains at least min(W,4).

The potential decrease from propagation is

    D=e+sum_internal_after_propagation min(l,2),

where l denotes the residual length, and empty gaps are omitted. The additional decrease g from igniting position j in a residual gap of length l is

    tail:     g=1+min(j-1,2),
    internal: g=1+min(j-1,2)+min(l-j,2)-min(l,2).

Indeed a tail is split into internal length j-1 and tail length l-j, and an internal gap into internal lengths j-1 and l-j. These identities also hold when zero lengths are omitted. Always 0<=g<=3. Internal lengths 1,2 have gain 0; length 3 has gain 1 at every point; length >=4 has gain 1 at the two boundary vertices, gain 2 at the second-from-either-boundary vertices, and gain 3 elsewhere. A tail has gain 1 at j=1, gain 2 at j=2, gain 3 for j>=3.

A different menu vertex y survives the subsequent propagation if it is not adjacent to the existing fire (tail index >=2, or internal index between 2 and l-1) and not adjacent to the new source (in the same gap its distance from j is >=2; different gaps do not interact). Such a vertex contributes to the child's z.

Write F for the guaranteed number of remaining rounds, starting just after an ignition. For an empty state F=0. Whenever W<=1, F<=1.

## Generic bound independent of stored reveals

For every gap state,

    F <= G(P):=floor((P+2)/4)+1.

For P<=1, use W<=1. For 2<=P<=4, we have W<=4. If W<=3, all vertices are in S: ignite to leave only tails of length <=1 and internal gaps of length <=2, which burn at the following propagation. Explicitly, a tail of length 3 is ignited at its middle, any tail of length 2 is ignited if present, and if all tails have length <=1 any internal gap of length 3 is ignited; there is at most one of these obstructions. If W=4, necessarily e=0 and there are only internal gaps. In a single gap of length 4 either middle position suffices (at most two bad choices); in a gap of length 3 plus a singleton choose in the length-3 gap; otherwise every gap is at most 2. Thus two rounds suffice, as G(P)=2.

For P>=5, W>=3. We can make D+g>=4. If D>=4 this is automatic. If D=3, there are at most two gain-0 vertices: three would exhaust the entire contribution D with short internals, giving e=0 and W=P=3. If D=2, the residual cases are two original tails and no internals (at most two gain<2 frontiers); one original tail and a singleton internal (at most two gain<2 vertices); or no tails and two singletons or one internal gap. The latter must be length >=5 by P>=5, so has only two gain<2 vertices. If D=1, there is only one tail (a singleton alone would have P=1), with at most two gain<3 vertices. D=0 is impossible. The menu contains at least three, so the desired drop follows. Induct using G(P-4)+1=G(P).

## Four-point tail lemma

In a residual tail of length l>=5, given at least four menu vertices, there exist distinct menu vertices j,y with 3<=j<l, y>=2, |j-y|>=2. Remove position 1 if present, leaving at least three vertices. Write a,b for their extremes. They differ by at least 2. If either is in [3,l-1], use it as j and the other as y. Otherwise a=2,b=l. Choose a remaining point strictly between them and the farther extreme; l-2>=3 ensures distance >=2. Igniting j therefore gains 3, preserves a positive tail, and leaves a revealed vertex surviving the next propagation.

## Sharpened classes: simultaneous induction

The following four sufficient conditions are all asserted simultaneously, by strong induction on P. Small internals of lengths 1,2 have zero potential and vanish in the next propagation; they never impose extra conditions in these definitions.

* A2: P=4m+2 and either e=2 or (e>=1 and z>=1). Then F<=m+1.
* A3: P=4m+3, e=2, z>=1. Then F<=m+1, with ONE extra hypothesis in the exceptional geometry P=11, tails 4 and 7, all internals of length <=2: there must be a revealed vertex of index >=3 in the longer tail, before propagation.
* R0: P=4m>=12, two tails of lengths 3 and P-3, all internals of length <=2, and all three vertices of the short tail revealed. Then F<=m.
* R3: P=4m+3>=7, one tail of length 2, exactly one internal gap of length P among internals of length >=3, and z>=2. Then F<=m+1.

In A2 with P=2, and A3 with P=3, W<=1 suffices. For higher P the following comparisons explain the induction: in A2 a drop >=5 allows the generic bound <=m on the child, a drop 4 retaining A2 allows m, and a drop 3 reaching A3 allows m. In A3 a drop >=6 allows the generic bound <=m on the child, a drop 5 reaching A2 allows m, and a drop 4 retaining A3 allows m. The rescue transitions below have strictly smaller potential as well. If the game has already ended, no additional rounds are needed.

### A2, e=2

P>=6, W>=4, |S|>=3.

- D>=5: any source suffices. D=4: the residual internals contribute 2, so at most two gain-0 vertices exist; choose gain>=1.
- D=3: the only residual internal is a singleton. If gain>=2 is available, use it. Otherwise S consists of that singleton and the two residual tail frontiers (position 1), since there are at least three choices. Both tails are positive and their total length is >=3. Ignite the frontier of a tail of length >=2; drop 4, both tails remain, and the child is A2.
- D=2: only tails remain. Gain 3 gives surplus. Otherwise the menu lies among the first two positions of the tails; it contains at least three, so both tails are positive and at least one index 2 is available. If such a position is in a tail of length >=3, select it; drop 4 and retain both tails. If both tail lengths are 2, P=6 and selecting an index 2 leaves P'=2 and e'>=1, hence at most one round remains. Otherwise all available index-2 positions belong to the unique length-2 tail. The other length L>=3 satisfies 2+L=W=4m, so L>=6. The menu is exactly the first two short-tail positions and the long frontier. Ignite the long frontier; drop 3, child tails 2 and L-1, with the short far vertex surviving next propagation. This is A3 and cannot be the exceptional geometry.

### A2, e=1, z>=1

P>=6, W>=5, |S|>=4.

- D>=5: automatic. D=4: residual internals contribute 3, hence at most three gain-0 vertices; choose gain>=1.
- D=3: residual internals contribute 2. There are at most three gain<=1 vertices except when the internal gap has length 3 and the residual tail is positive. (Two internal singletons, a length-2 internal, or the boundary pair of a longer internal give at most two such internal vertices.) If no gain>=2, the entire menu is the three internal vertices and the tail frontier. The tail has length >=2 by W>=5. Ignite its frontier; drop 4, preserve the tail, and the revealed internal middle survives. The child is A2.
- D=2: a residual singleton internal and at most one tail give at most three gain<=2 vertices; choose gain 3.
- D=1: only a tail remains, of length >=5. The four-point lemma gives gain 3, hence drop 4, with a positive tail and a survivor. The child is A2.

### A3

P>=7, W>=5, |S|>=4.

- D>=6: automatic. D=5: residual internals contribute 3, so at most three gain-0 vertices; select gain>=1.
- D=4: residual internals contribute 2. Gain>=2 gives surplus. If no such choice, there are three possibilities. (i) One internal gap of length >=4: its two boundary vertices and the two tail frontiers are the only possible low-gain vertices. All four must be present. Choose an internal boundary; drop 5 and retain both tails (A2). (ii) One internal gap of length 3: if both residual tails are positive, choose any eligible internal vertex, which must exist, giving drop 5 and both tails. If just one residual tail is positive, all three internal vertices and the tail frontier constitute the menu; the tail has length >=2 by W>=5. Choose the frontier; drop 5, preserve the tail, and the internal middle survives. With no residual tail, the four-choice menu would be impossible. (iii) Two singletons or one length-2 internal: the two internal vertices and both tail frontiers constitute the menu. At least one tail has length >=2 by W>=5; choose that frontier. Drop 5 with both tails, A2.
- D=3: the sole residual internal is a singleton. Gain 3 gives surplus. Otherwise the menu is among the first two positions of each tail and the singleton. At least four choices force two positive tails and at least one available index 2. If such a position is in a tail of length >=3, ignite it for drop 5 with both tails, A2. If both tail lengths are 2, W=5 and P=7; choose either available index 2, leaving P'=2 and a positive tail, so one further round suffices. In the remaining case only the unique short length-2 tail has an available index 2; the other tail has length L>=3, and 2+L+1=W=4m+1 gives L>=6. The menu is exactly the two short positions, the long frontier and the singleton. Ignite the long frontier, drop 4, retaining both tails 2 and L-1 with a surviving short far vertex. The child is nonexceptional A3.
- D=2: all internals vanish in propagation. If only one residual tail is positive, its length is >=5 and the four-point lemma gives drop 5 with tail and survivor, A2. Otherwise there are two positive tails. A menu position 3<=j<l in either tail gives drop 5 retaining both, A2. We can therefore assume that every gain-3 menu vertex is a far endpoint. If such a vertex exists and selecting it leaves a survivor, choose it: drop 5, retain the opposite tail and a survivor, A2. If selecting a gain-3 far endpoint in a tail A of length l>=3 has no survivor, the opposite tail can contribute only its frontier, and A contributes at most {1,2,l}. Since |S|>=4 all four are present; the index 2 would survive if l>=4. Thus the sole obstructing menu has A of length 3 and B of length R=W-3=4m-2, with S={A1,A2,A3,B1}. For m=1, ignite A3, leaving P'=2 and a tail, hence finish in one further round. For m=2 this menu is impossible: before propagation the tails were 4 and 7, and the A3 extra hypothesis supplies a long-side revealed vertex of residual index >=2. For m>=3 ignite B1 instead, giving drop 3 and P'=4m, with tails 3 and 4m-3 and all short-tail vertices revealed. This is R0, and the child has bound m.

  Finally, if no gain-3 menu vertex exists, S consists exactly of both first-two pairs. Both tails have length >=2 and W>=5, so choose index 2 in a tail of length >=3: drop 4 and retain both tails with the opposite index 2 surviving. To ensure A3 even at P'=11, avoid creating the unordered tail pair {4,7}. If one tail has length 2, choose the other, leaving the short length 2. If both lengths l,r are >=3, the two choices give (l-2,r) or (l,r-2); they cannot both be unordered {4,7}, since that would require l and l-2 both in {4,7}. Choose a nonexceptional child.

### R0 (rescue for the exceptional menu at larger potential)

The short residual tail has length 2, both vertices already revealed; the long tail has length l=4m-4>=8. There are no residual internals. At least three eligible long-side vertices exist: if fewer than three new reveals are made, all remaining vertices are revealed, and otherwise every new reveal is on the long side. Thus a long index >=3 is available. If one is strictly less than l, ignite it. Drop 5, child P'=4m-5, with both tails and a surviving short far vertex, so nonexceptional A3 gives F(child)<=m-1. Otherwise the long-side menu is exactly {1,2,l}. Ignite l. Drop 5 and leave one tail of length 2 and one internal gap of length l-1=P'. Both the short index 2 and the long index 2 survive (l>=8). The child is R3 and has F<=m-1. This proves R0.

### R3

After propagation there is a tail of length 1 and an internal gap of length P-2>=5, so D=3 and W=P-1>=6. There are at least five choices by z>=2. Gain 3 gives a drop 6, and the generic bound suffices. Otherwise the menu consists exactly of the tail vertex and the first two and last two internal vertices. Ignite the second internal vertex from one boundary, gain 2, and leave the tail intact. The second vertex from the opposite boundary survives: its distance from the new source is (P-2)-3>=2. Drop 5, reach A2, and use its smaller bound. This completes the simultaneous induction.

## First ignition

The first menu is any three distinct vertices. After a first ignition, P=n-1. If n is 1 or 2 modulo 4, the generic bound gives F<=ceil(n/4). If n=3, ignite the middle and finish next propagation. For n>=4 congruent to 0 or 3 modulo 4, select an interior menu vertex with another menu vertex at distance >=2. Such a choice exists: if either extreme of the three choices is interior, choose it and the farther extreme; otherwise the extremes are the two path endpoints and the middle choice has distance >=2 to one of them. This gives e=2,z>=1, and hence A2 or A3. The only possible exceptional A3 geometry at the initial step occurs when n=12, with first ignition x=5 or 8. To handle it put X={1,5,8,12}. If the triple contains an interior vertex outside X at distance >=2 from another choice, use it. If an interior choice outside X is adjacent to both others, the triple is consecutive; its two extremes differ by 2 and cannot both belong to X, so one is a suitable nonexceptional interior vertex. Otherwise the triple is contained in X. Choose 5 if it is present along with 8 or 12, or choose 8 if it is present with 1 or 5. At least one such choice exists for any three of X, and the longer tail has an already revealed vertex of index >=3. This satisfies the exceptional A3 hypothesis. In all cases the child needs <=ceil(n/4) rounds. Including the first round proves the upper bound. Together with the lower bound this proves the theorem.

## Reproducibility and scope

The proof above is analytic for all orders; finite experiments are checks, not premises. [ThreeChoiceAgent1.lean](../sims/ThreeChoiceAgent1.lean) kernel-checks 17 local arithmetic and combinatorial lemmas (Lean 4.36.0-rc2, only standard axioms, no sorryAx). It checks the gain identities, rounding, four-point lemma, aggregate low-gain counts, exception avoidance and rescue arithmetic, not the entire game induction. [three_certificate_agent1.cpp](../sims/three_certificate_agent1.cpp) implements the four classes and checks every minimum-size eligible menu for each applicable class of each geometry up to a chosen potential, with the exceptional long-side condition and R0 short-side condition. Extra reveals cannot hurt the certificate. Running with argument 15 checked 4802 geometries, 2,002,710 local menus, 4,082,925 initial triples through order 100 and 1500 complete randomized legal games at orders through 2000, all PASS. The separate exact minimax solver in terminal-cone-agent1.md agrees through order 23 at k=3.

This resolves the full three-choice slice, not the all-k original question. No claim is made for alternative reveal rules, k>=4, or novel priority without independent review. The previous k=2 result is Agent 10's, not a duplicate count.
