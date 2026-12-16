# The common-unit 2/3/4 triangle aligns at exact visibility

A39, 2026-12-12. Author-level analytic companion, with a small exact base and symbolic Lean checks. Independent review and scoped priority pending. No new original-problem count.

## 1. Statement and setup

Use the two-shore literal assignment graph of the [all-alphabet weighted deck reduction](all-alphabet-three-agent39.md). Let the alphabet have size k >= 4. There are m common unit slots U=(1,1) and t copies each of A=(2,3), B=(3,4), C=(4,2), t>=1. The left/right contents of an assignment are the sums of first/second slot weights at each label. The reverse pairing is obtained by interchanging shores.

**Theorem.** This fixed pairing and its reverse align at every visible stock. In formulas, assume

    m >= k-1,   m+2t >= 2(k-1),   m+5t >= 3(k-1).

Then for arbitrary codomain and any functions F,G of the contents satisfying F(x)=G(y) on every literal edge (x,y), one has F=G at every content of total mass m+9t. Conversely visibility is necessary for universal reconstruction (with a binary codomain): an invisible content on either shore has no incident edge. This is a fixed-pair theorem, not the assertion that every pairing of the same stock aligns. In particular it holds for the shape-excluded stock (m,t,t,t)=(4,1,1,1) at k=4.

We regard allocations as unlabeled copies of each slot type, specified by their label counts. A move exchanges groups of slots whose mass agrees on one shore. It connects two allocations sharing a vertex on that shore; throughout a path the F-value of the left content and G-value of the right content are equal to each other and constant. Unchanged slots may be held fixed. Positive support and the set of labels of content 1 are identical on both shores and invariant along paths: positive slot weights preserve support, and content 1 means precisely one U and no heavy slot (A,B,C).

## 2. Three reusable units rotate a triangle

For arbitrary labels u,a,b,c, not necessarily distinct, write assignments of six slots in the order U,U,U,A,B,C. The following path preserves the indicated shore on every step:

    u u u a b c
    b b b a u c   L
    a a a b u c   R
    u b b u a c   L
    u c c u a b   R
    u u u c a b   L

Every equality is a literal equality of all label masses. It rotates the heavy colors at the selected positions by (a,b,c) -> (c,a,b) and restores the three U to u. Thus three units at one label (a **buffer**) can rotate any chosen triangle, repeatedly, without consuming units. Rotate every triple twice: the final right content equals the original left content, since the right weights of the twice-rotated heavy slots are their original left weights. This proves alignment of buffered allocations, with any additional common units unchanged.

A useful strengthening for t>=2 is arbitrary recoloring of heavy slots at fixed heavy positions and fixed U locations. Three-color rotations generate every transposition of two different colors X,Y: choose Z of the third color and a second X at distinct slot positions. Start with colors X,Y,Z,X in positions p,q,r,s. Rotate the last three to get X,X,Y,Z, then rotate the first, third and fourth to get Y,X,Z,X. Each rotation uses one slot of each color; its inverse is two rotations. These operations are valid even if some positions have the same label. The three U are restored each time. Any desired coloring of the same multiset follows by transpositions. This is why we use t>=2 below.

Other literal moves used in the proof (each swaps the displayed packets between two labels) are

    A <-> 2U (L),   C <-> 2U (R),   B <-> 3U (L),
    A+U <-> B (L),  B+U <-> C (L), C+U <-> A (R),
    2A <-> C (L).

With recoloring available, these include: trading any heavy for two or three units; transferring one unit between two heavy-bearing labels without changing their heavy counts; and transferring one heavy from a label with at least two heavies to another heavy-bearing label without changing U counts. The indicated moves, not an unrestricted hypothetical redistribution, implement these operations.

## 3. Reduction of stocks and induction

By the balanced full-type subpair replacement lemma of the [all-alphabet weight-three proof](all-alphabet-three-agent39.md), it suffices at each k to take

    t0=min(t,floor(k/2)),
    m0=max(k-1,2(k-1)-2t0,3(k-1)-5t0).

Indeed t0<=t and m0<=m: if t0<t, then 2t0>=k-1, so m0=k-1. The selected subpair includes every weight type and is visible. We may hence assume 2t<=k.

For k=4 the reduced stock is either (m,t)=(3,2) (nonexcluded by the exact four-letter shape theorem) or (4,1). The latter is the special fixed-pair base, directly checked by [the exact finite checker](../sims/check_triangle_buffer39.py): enumerate the 35 unit-count vectors (four units among four labels) and all 4^3 assignments of the three distinguishable heavy types; union their 2,240 literal edges; check visibility and alignment of every content of total mass 13. For k=5,6,7 the reduced visible stocks are nonexcluded by the already established exact shape criteria, since m>=k-1>t, all four stocks are positive, and the exceptional 3/4 pair stock is not a new exclusion at these k. See [k=4](quaternary-four-agent39.md), [k=5](quinary-four-agent39.md), [k=6](senary-four-agent39.md), [k=7](septenary-four-agent39.md).

Proceed by induction for k>=8, with the statement for **all** visible stocks on k-1 labels (not only the reduced stocks). For a content with a zero coordinate, restrict both functions to that coordinate fixed at zero and use the theorem on k-1 labels with the same stock. For a content with coordinate 1, use one U there, keep it fixed, restrict to the other labels with m-1 units; each of the three visibility bounds survives. This proves equality for all such contents. We need only consider allocations using all k labels and having no singleton label. Thus every pure-unit bin has >=2 U, every label is nonempty, and these properties persist along paths. Write u_i and h_i for its U count and total heavy count.

## 4. Every component reaches a buffer

Suppose a component has no allocation with three U at one label. All u_i<=2. Choose a state maximizing n2, the number of labels with two U; write n0,n1 for the other counts.

* If n2=0, every u_i=1 label has a heavy. Two such labels containing different heavy colors would permit one of A+U<->B, B+U<->C, C+U<->A, increasing n2. Thus all their heavy slots belong to a single common color, and n1<=t. But n1=m>=k-1>t. Contradiction.
* If n2=1, every u_i=1 label containing A or C could exchange it with the sole two-unit packet, producing three units. Consequently all u_i=1 labels contain B and n1<=t. Yet n1=m-2>=k-3>floor(k/2) for k>=8. Contradiction.
* If n2>=2, any A or C at a positive-unit label could be exchanged with two U from a distinct two-unit label to make a buffer. Thus A and C occur only at zero-unit labels. If a two-unit label contains B, exchange B+U there with C at a zero-unit label, and then exchange that C (now at the first label with one U) with two U at a second two-unit label. This makes three U. Therefore every two-unit label is pure. A zero-unit label with A or C and another heavy could exchange the former with two U: it becomes a heavy-bearing two-unit label while the number n2 remains unchanged. The preceding argument (which applies at every reachable state with n2>=2) then gives a buffer. Hence every A and C occupies a separate pure-heavy label. The remaining labels are pure two-unit labels or B-bearing labels with at most one U. If d>=1 is the number of B-bearing labels, then

      k=2t+d+n2,    m=n1+2n2,    n1<=d.

  Visibility m+2t>=2(k-1) implies 2t+d<=2, impossible for t,d>=1.

These exhaust n2. Therefore every component reaches a buffer.

**Important:** reaching a buffered allocation does not alone imply alignment of every other allocation in its component, because diagonal identification of the two shores is not a graph automorphism. The next steps give the required common connected component, or a rotation path at the original allocation.

## 5. The single-triangle case

For t=1 visibility forces m>=3k-8. At k>=9, m>2k, so every allocation already has a buffer. At k=8 the only nonbuffered possibility is m=16, all labels carrying exactly two U. If A,B,C occupy the same label the rotation is trivial. Otherwise at least one of the cyclic adjacent pairs (A,B),(B,C),(C,A) lies at distinct labels. Choose two U at the first and one U at the second. Denote the labels of A,B,C by 0,1,2 respectively, allowing the other two labels to coincide where applicable. These three symbolic six-slot paths respectively rotate A,B,C and restore the chosen U locations:

    001012  002021  112020  000102  122001  001201  (L,R,L,R,L)
    112012  000211  111201  222101  112201          (R,L,R,L)
    022012  111202  002120  112020  022201          (L,R,L,R)

Digits are labels, not weights, and the slot order is U,U,U,A,B,C. For example the first uses U at 0,0,1. The symbolic equalities hold after arbitrary identification of labels. Other U are unchanged. Apply this construction to the rotated triple again (the full unit profile is restored) to make the final right content equal to the original left content. This proves the t=1 case at k>=8.

## 6. Every remaining component reaches a heavy-bearing buffer

Let t>=2. A buffer allows arbitrary recoloring as in Section 2. Suppose no state in its component has both a buffer and a heavy at the same label. Start with a buffered allocation, so every buffer is pure.

* No pure bin can have >=5 U: trade two U there for a heavy and obtain a heavy-bearing buffer.
* No bin can have >=2 heavies: trade one of them for three U from a pure buffer and obtain a heavy-bearing buffer (whether or not there were already units there).
* No heavy bin can have >=2 U: trade its heavy for three U from a pure buffer, producing a pure bin with >=5 U and apply the first move. For this last application recoloring is still available at the newly created pure buffer.
* At most one heavy bin can have one U: if two did, transfer one unit between them using A+U<->B after recoloring, violating the previous property. The pure buffer remains unchanged in that move.

In addition, a pure bin with four U cannot coexist with a distinct pure buffer: exchange two of its units for a heavy (the other buffer is preserved), then exchange that heavy for three U from the other buffer. The resulting pure bin has five U, contrary to the first property.

Consequently the 3t heavy slots are on 3t distinct labels, each with at most one U and altogether with at most one U. Put P=k-3t, the number of pure bins; P>=1. Every pure bin has 2..4 U. If none has four, their total is <=3P; if one has four, the rest have at most two, so their total is <=2P+2<=3P+1. Thus m<=3P+2. But visibility requires

    m>=3(k-1)-5t=3P+4t-3>=3P+5,

contradiction. Hence every component reaches a heavy-bearing buffer.

## 7. Canonical connectivity, t>=2

Let H=3t. Start with a heavy-bearing buffer r. Each operation below can first recolor the chosen heavy slots as needed. We maintain a three-unit buffer at the endpoint of every operation, ensuring recoloring is always legitimate.

1. Transfer all units from each other heavy-bearing label to r, one at a time, via A+U<->B. The donor retains its heavy count and r retains its heavies and buffer.
2. Reduce each pure-unit label p to two U, carrying its excess units to r. To do so, take a heavy from a label q distinct from r, or from r if it contains >=2 heavies (one of these exists since H>=6). Exchange this heavy for two U at p. The label p now has a heavy and its excess units. Transfer those units to r, then exchange p's heavy for the two U deposited at q. The original heavy counts are restored. If q=r, it always retains another heavy; at the final exchange it returns the two temporarily acquired U and retains the original buffer plus the excess. If q!=r, the original buffer is unaffected except for the added excess. Every pure bin now has exactly two U.
3. As long as fewer than min(H,k) labels carry heavies, there is a donor with >=2 heavies and a pure two-unit label. Exchange one heavy for that two-unit packet (use A<->2U), then transfer the donor's acquired units to r if the donor is not r. The donor still carries a heavy. Repeat until M=min(H,k) labels carry heavies. The other P=max(0,k-H) labels are pure two-unit labels; every unit not at these P labels is at r. Its unit count is U=m-2P>=6: if H>=k, U=m>=k-1>=7; if H<k, the second visibility inequality gives U>=4t-2>=6.
4. Fix a canonical M-element set of heavy labels and a canonical reservoir r0 inside that set (according to any fixed ordering of labels). If H<k every heavy label now has exactly one heavy. A nonreservoir pure-heavy label and a pure-two-unit label can be exchanged using A<->2U. If r0 is not currently heavy, choose a nonreservoir heavy label and exchange it with r0. Then transfer all U units from r to r0, one at a time, via the one-unit heavy-to-heavy move. At every intermediate split of U>=6 units between those two labels, at least one has >=3 U, so recoloring is available. If H>=k every label is already heavy-bearing; the same reservoir transfer works. Now exchange the remaining mismatched nonreservoir heavy labels with pure-two-unit labels to reach the canonical set. Finally transfer every surplus heavy from any nonreservoir heavy label to r0 (2A<->C, with two A at the donor and one C at r0), retaining at least one heavy at the donor. Use recoloring once more to fix a canonical ordering of colors (or equivalently their prescribed counts at each label).

We have reached a canonical allocation depending only on the stock and the ordered alphabet: the P pure labels have two U, each nonreservoir heavy label has one heavy and no U, and r0 has U units and H-M+1 heavies of specified colors. Therefore all allocations of full support and without singleton labels are in one connected component. For every content of this kind, visibility gives a left allocation and a right allocation of that same content. These allocations lie in this one component, proving F(x)=G(x). Along with Section 3 and the single-triangle case, this completes the induction. Reverse orientation follows by swapping shores. QED.

## 8. Formal evidence and remaining obligations

[TriangleBuffer39.lean](../sims/TriangleBuffer39.lean) (Lean 4.36.0-rc2, strict `--error=hasSorry`) proves the arbitrary-label literal path semantics, the five-move rotation and repeated rotation of an arbitrary list of triangles, the exact buffered alignment theorem with arbitrary codomain and diagonal context, all three split-buffer paths, all seven elementary swaps, and the numerical contradictions and reservoir bound. All twenty printed axiom reports are either axiom-free or depend only on `propext, Quot.sound`; no native reflection or admitted theorem. The unbounded combinatorial selection, connectivity, visibility reduction and induction above are analytic, not claimed as end-to-end Lean. The only new finite computation is the explicit k=4,m=4,t=1 exception. The earlier finite shape bases are referenced, not re-enumerated.

Together with [the rank-two disjoint-swap and 1/2/4 triangle theorem](rank-two-cyclic-disjoint-agent39.md), this closes the triangle+loop and disjoint-swap rank-two archetypes at nonexcluded visible stocks. Those two shared-cycle forms are now proved in [the complete all-alphabet maximum-four theorem](all-alphabet-four-agent39.md). No new original-problem count.
