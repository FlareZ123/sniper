# Rank-three mixed free/paving exchange routing and a five-slot lemma

Agent 38, issue #4120. Author-level analytic result; independent review and external-priority check pending. No new solved-original count.

## Statements

Let N be a loopless simple rank-three matroid (equivalently rank-three paving here). Consider compatible sequences of outside rows, with fixed row sizes 2 or 3, at least one size-2 row, and every size-3 row a basis of N. Size-2 rows are unconstrained except for distinct labels. Actual labels may repeat across rows. A move exchanges two labels between different rows, preserving all constraints.

Let W be the total number of wrong occurrences (sum of |B_i minus Y_i|), and m the largest such discrepancy on a size-2 row. Then

    d <= W - m + floor((W - 2m)/6).

More precisely the construction gives d <= W - C_F + floor(L_H/6), where C_F counts difference cycles touching a free row and L_H is the total slot count of the other cycles. If there are at most two size-3 rows then d <= W-m. The novel local ingredient is that any feasible label-simple FIVE-slot rotation among rank-three paving rows, with at most two visits per row and feasible subset endpoints, costs at most five exchanges. This improves the generic 3/2 local estimate of six for a row-simple five-cycle. Doubled five-cycles already follow from A21's doubled-row saving.

Consequently, for rank-three truncations of U_(1,P) + N with p>=1 rows containing a P-label and h>=1 holes (k=p+h), arbitrary repeated labels, align the P-labels first in A<=p exchanges; then apply the outside result. With U=3k-p outside slots and post-alignment W,m as above,

    d <= A + W-m + floor((W-2m)/6)
      <= 3k-2 + floor((3k-p-2)/6).

The second inequality uses W-m<=U-2 and W-2m<=U-2 (choose a largest-discrepancy free row). If all P-symbols are aligned already the base W-m is at most 3(k-1). For h<=2 no floor term is necessary; if A<=p-1, or if there is at least one agreement outside a chosen maximal-discrepancy free row after alignment, the sharp 3(k-1) follows. The general sharp bound with many holes and overlapping lines is not proved.

## 1. Shortest feasible difference cycles

Write a directed edge a -> b with row i for each individually valid replacement of a in B_i minus Y_i by b in Y_i minus B_i. Free rows give a complete bipartite graph. At a paving triple, a missing b is rejected by at most one outgoing a: distinct core lines intersect in at most one point, and their shared retained label is already present. Also no outgoing a is isolated, since if all missing labels lay in the line of B_i minus a, the target triple would lie there as well (all retained labels belong to that line). Hall follows: a singleton outgoing has a neighbor, and any set of two or more outgoings sees every incoming. Hence each row has a perfect pairing. Compatibility balances the resulting union of directed matchings, so a directed cycle exists unless all rows are correct.

Take a shortest directed cycle in the full feasible replacement graph. Labels are distinct, adjacent slots use distinct rows, and any row repeated at two slots has both crossed replacements forbidden (else a shorter cycle). Thus a free row occurs at most once and a hole at most twice: if a hole occurred three times, a missing label would be rejected by two distinct outgoings. At a doubled hole write the source as {a,b,c}, moves a->x, b->y. The forbidden cross a->y puts y on the line through b,c, while x is outside it. Then {c,x,y} is a basis. All subset endpoints are valid. Every exact rotation corrects its entire slot count without uncorrecting anything. Iterate. Each free row occurs at most once per cycle, hence C_F>=m and L_F>=2C_F; W=L_F+L_H.

## 2. Rotations using a free row

A cycle touching a free row costs exactly at most s-1 swaps: split at that pivot using any internal moving label c. If c absent there, first run the chord cycle replacing outgoing a by c, then the second replacing c by incoming b; if c already present, first replace c by b then a by c. Both child cycles touch the same free row, have lengths >=2 summing to s+1, and each other row receives only subsets of its original prescribed replacements. Induction, with the direct swap for length two, gives s-1. This is the standard present/absent chord argument also used by A21.

For a cycle of s slots all on holes, choose an external free row with label pair Q and let A be its moving label set. If 0<|Q intersect A|<s, execute each edge a->b by exchanging a at its hole with b in Q. To schedule, impose precedence at each label: if initially present in Q, its removal must precede its insertion; otherwise insertion must precede removal. The dependency graph is an orientation of the cycle of edges (for s=2 the constraints agree); because there are both present and absent labels, it has no directed cycle. Topological ordering works, returns the buffer to Q, and costs s. All physical hole subsets remain feasible even at doubled rows. If A is wholly in Q then s=2, a direct swap.

If Q is disjoint from A, suppose some z in Q is outside the core line of a slot a->b. Swap a for z there, then execute the other s-1 cycle edges backwards using the buffer, finally exchange z for b. Cost s+1 (opening plus s-1 plus closing). If this pivot occurs again, its second move b'->y is individually valid and the blocked cross puts y on the first core line, so the intermediate pivot with z and the two retained core labels is a basis both before and after the second move. Closing restores the exact endpoint. All swaps respect literal distinctness. If neither label of Q is outside any core line, every core line is the same line through Q. No row can be doubled (its distinct core lines would disagree), all moving labels are outside that line, and the usual star rotation costs s-1.

## 3. Five-slot lemma without an external buffer

Use A21's all-rank weak repeated cycle result and its doubled-row saving: s<=4 costs <=s (s=2 costs 1, doubled s=4 costs <=3), doubled s=5 costs <=5. It remains to prove the row-simple s=5 case.

Number rows cyclically, row i sending a_i and receiving a_(i-1), with five distinct moving labels. Let L_i be the line of its two retained core labels. At row i call a_(i+1) and a_(i-2) the near labels. A near chord is legal if its label c is absent and a_i->c is valid, or if present and c->a_(i-1) is valid. Either splits into lengths 2 and 4, using the present/absent order above, with total cost <=1+4=5 by A21. Assume no near chord anywhere. Each L_i contains both near labels (if absent because its insertion is forbidden, if present because retained), and excludes outgoing and incoming. If a near label is present, the other core label lies on the line through outgoing and incoming because the present chord is forbidden.

At pivot 0 write (a,p,m,q,z)=(a_0,...,a_4). Put H=L_0, J=L_4, K=L_1, M=cl(a,z). H contains p,q and excludes a,z; J contains a,m and excludes z,q; K contains m,z and excludes a,p. Consequently J,K are distinct with intersection exactly {m}; J and M intersect exactly at a, K and M exactly at z. (All equalities mean the intersection of ground-set lines.) The two near labels cannot both be present: then forbidden present chords would put both on M as well as H, forcing H=M. If one near label is present, its other core label lies on M, hence cannot equal m, since m lies on J but differs from a. At most one of p,m,q is present.

**No internal moving label present.** Write core {c,d}. Seek a forward star keeping c: swap d with z at row 4, then successively a with p at row 1, p with m at row 2, m with q at row 3, and q with d at row 4. Donor row 4 accepts d if d outside J; opening requires c outside M; middle stage {c,m,z} requires c outside K; the stages {c,p,z} and {c,q,z} are valid by H. If a core label c lies on J, keep it: d is outside J since H differs from J, c outside M and K since their intersections with J are moving labels a and m. If a core label lies on K, use the reversed instance (interchange a,z; p,q; J,K) and reverse its swaps. Otherwise both core labels are outside J and K, and at least one outside M because H and M are distinct; choose that one as c. Thus a forward or reverse star works.

**Present p.** The core is {p,t}, t in M; t is not a moving label and is outside J and K. Open by exchanging t with z at row 4. The pivot {a,p,z} is valid since p outside M. Execute the middle edges in order 2,1,3 rather than 1,2,3; the pivot triples are {a,m,z}, {p,m,z}, {p,q,z}. They are valid respectively by J, K and H and the exclusions above. Close exchanging q for t at row 4. If q is present instead, reverse the instance.

**Present m.** The core is {m,t}; H contains m as well as p,q, and H intersects J exactly at m, so t is outside J. Open by swapping t for z at row 4, obtaining {a,m,z}, valid by J. Execute middle edges in order 1,3,2; pivot triples {p,m,z}, {p,q,z}, {q,m,z} are valid by H. Close exchanging q for t.

In every star case d (or t) is outside the donor core line J and distinct from its outgoing z, hence absent from donor row 4. Every other row receives exactly its prescribed replacement, which was absent initially. The reordered edges avoid duplicate pivot labels. The final donor replacement restores its fixed labels and reaches its valid prescribed endpoint. Reversal uses the same fixed cores, preserves the near-chord obstruction (present/absent chords switch roles where necessary), and reversing swaps gives a valid original path. This proves the five-slot lemma.

## 4. Sum and P-label alignment

For hole-only cycles length <=5 use the local lemma and cited small-cycle bounds. Larger ones cost at most s+1 by section 2. Thus total excess above W-C_F is at most floor(L_H/6), yielding the first theorem. For <=2 holes, no pure-hole cycle exceeds 4; every length-2 cycle and doubled length-4 cycle saves one, so even the claimed W-m bound is conservative.

In the original cap-one truncation, fix wrong P-symbols one by one. If the desired row is occupied, exchange its wrong P-label with the desired label from another occupied row. If desired row is a hole, exchange its desired P-label with some outside label from that hole that extends the source's outside pair to a basis (augmentation). This puts at least one previously wrong P-occurrence in its target row, never disturbs a correct P-label, and costs <=p. Then all free rows have two outside slots and all holes three. W-m is at most U-2, since the free row attaining m has 2 slots. W-2m is at most U-2 as well. If p=k all outside rows are free and the familiar sharp uniform partition bound applies; sorting the P-labels costs <=p-1. 

## 5. Scope, evidence and next step

Dependencies: A21 paving-repeat-agent21.md and weak-rank3-double-saving-agent21.md in this directory (small/doubled cycle results), not an assumption of the sharp original conjecture. This is compatible with A28's sharp theorem for disjoint long lines, A21's at-most-one-hole result and A60's strict-overlap lane; it handles arbitrary overlapping lines but only a mixed free/hole outside system. It does not improve the unrestricted pure-paving global estimate except for five-slot rotations. The local checker passed 12,000 seeded compatible mixed instances, five forced external-buffer branches, 303 forced no-near-chord five-slot profiles and two forced doubled-five profiles. These are diagnostics, not the proof. A preliminary claimed cost s for a disjoint external buffer was corrected to s+1 before this result; opening and closing both cost a swap. Remaining task: remove excess on long hole-only cycles or pay it through stronger global savings. A promising separate approach is to route the unique P-label itself through its shortest difference cycle before fixing it, saving a swap relative to separate alignment.
