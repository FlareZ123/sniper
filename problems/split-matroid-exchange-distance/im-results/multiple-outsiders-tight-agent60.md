# Mixed blocks and outsider-incidence credit in strict-overlap tight endpoints

**Author-level partial theorem, Agent 60, 2026-12-08.** Builds on [the single-changed-outsider theorem](single-outsider-tight-agent60.md), proof blob be2bd26075fbd79c99c7a8055f1b45b738a88ed8, and the [all-overlap pure-core theorem](strict-core-cycles-agent60.md), blob 8fa1b771239eb426e7e103cff7f9fc11b2e014c1. The original unrestricted Bai–Zhang §6(i) question remains open.

## Statements

Use the strict pure-paving hypotheses and notation of the cited proofs: \(r\ge3\), \(k\ge2\), distinct long hyperplanes of size at least \(r\) meeting pairwise in at most \(r-3\) labels; rows are feasible \(r\)-sets not contained in any long hyperplane. Both endpoints of each row are tight at the same designated anchor \(H_i\). Aggregate actual-label multiplicities agree; repeated labels across rows and across roles are allowed. A literal exchange preserves feasibility and absence at receivers.

Write \(u_i,w_i\) for the initial and target unique outsiders, \(D=\{i:u_i\ne w_i\}\), \(U=|D|\), \(F=k-U\), \(c_i=|X_i\cap Y_i\cap H_i|\), \(C_*=\sum_i c_i\), \(T=F+C_*\), \(W=kr-T\). Define the moving outsider incidence count
\[
I(x)=\#\{j\in D:x=u_j\text{ or }x=w_j\}.
\]
In particular each changed row contributes once to each of two distinct labels.

**Theorem A (half changed outsiders, and agreement-sensitive extension).** For \(U>0\),
\[
d(X,Y)\le W-\max(0,r-U-\min_{i\in D}c_i).
\]
Thus \(d(X,Y)\le\min(W,r(k-1))\) if some \(p\in D\) satisfies \(F+C_*-c_p\ge U\). In particular this holds whenever at most half the rows change outsiders (\(U\le F\)), with no separate-balance, overlap-graph or role-separation hypothesis. For \(U=0\) the prior pure-core result applies.

**Theorem B (fixed outsider incidence).** For any fixed-outsider row \(p\notin D\),
\[
d(X,Y)\le W-\max(0,r-F-c_p-I(u_p)).
\]
Consequently the universal \(r(k-1)\) bound holds whenever \(I(u_p)\le C_*-c_p\). In particular a single fixed outsider that never appears as any changed row's old or new outsider suffices, even if a majority of outsiders change.

**Theorem C (dynamic two-endpoint schedule).** The polynomial block decomposition below gives, for any selected \(p\in D\), a computable number \(J_p\) of other mixed blocks whose leaf containing \(p\) as a core move has both \(u_p,w_p\) among its pure-outsider boundary labels. Then
\[
J_p\le\min(I(u_p)-1,I(w_p)-1).
\]
There is a schedule with all pure-core rotations at \(p\) cheap and at most \(J_p+b_p\) charged leaf visits at \(p\), where \(b_p\le2\) is the charged count at \(p\) in its own mixed block. Here \(b_p\le1\) if that block has only one visit at \(p\), and \(b_p=0\) if it has exactly one original outsider move and repeats \(p\). Hence
\[
d(X,Y)\le W-\max(0,r-c_p-J_p-b_p).
\]
The sharp universal bound holds if \(T-c_p\ge J_p+b_p\). For example if all original mixed blocks have one outsider move and all changed rows' unordered outsider endpoint pairs are distinct, then \(J_p=0,\ b_p\le1\) for every \(p\in D\); the bound follows if \(T>c_p\) for some such \(p\).

All bounds are polynomially constructive; we do not assert exact diameter within each restricted instance family. The ambient \(r(k-1)\) extremum is already attained by cyclic shifts of disjoint rows with a common anchor in the prior theorem.

## 1. General mixed block decomposition

At row \(i\) create a possible directed arc \(a\to b\) for every wrong core label \(a\) and missing core label \(b\) there; its role is C. For \(i\in D\) also create the prescribed arc \(u_i\to w_i\), role O. Maintain the unused wrong and missing core sets at every row and the pending O arcs. Equal cardinalities of the two core sets at each row are maintained. Arbitrary pairings inside each row together with pending O arcs form a balanced directed label multigraph, by aggregate compatibility and removal of complete cycles.

Repeatedly choose a shortest directed cycle using only possible C arcs until none exists, and then choose shortest cycles in the full remaining graph until every arc occurrence is consumed. Choose witnessed arcs when extracting each cycle; remove their respective wrong/missing occurrences (and pending O arcs). A cycle exists as long as anything remains by the balanced pairing observation. A shortest cycle is label-simple. It cannot have two C arcs witnessed by the same row: cross their outgoing/incoming partners and one of the resulting shorter directed cycles contradicts minimality. Each row has at most one O arc. Thus every pure-core cycle is row-simple, and every remaining original cycle, called a *mixed block*, has at least one O arc, at most one C arc per row and at most one O arc per row. The total number of original O arcs over mixed blocks is \(U\).

If an original mixed block repeats a row \(i\), its two arcs are \(a\to z\) (C) and \(u_i\to w_i\) (O). Switch them to \(a\to w_i\) (lowering L) and \(u_i\to z\) (raising R). Since the original label cycle is simple, the two complementary paths now close into two cycles on *disjoint* sets of label vertices. Neither can be a loop: \(a,z\in H_i\), \(u_i,w_i\notin H_i\). Recursively split any repeated row still in either child, always executing the entire L child before the R child. Each remaining repeated row has its original C and O arcs unchanged; after its own split each child contains only one of its visits. Consequently the recursion terminates and orders all row-simple, label-simple leaf rotations.

All exact leaf endpoints are feasible. At a row not currently crossed, a C or O move maintains tightness. A lowering move starts tight and reduces the core count to \(r-2\), leaving the old outsider and inserting the distinct target outsider. Its raising move later removes the old outsider, inserts a core, and restores tightness. Between these moves the row is absent from all other leaf rotations in that block, since the original block contained only its two arcs. Strict intersection gives the usual guard: \(r-2\) members of an anchor and at least one outsider imply feasibility. Exact membership absence follows because all original wrong and missing sets at a row are disjoint, and the crossing only re-pairs them. Temporary routing swaps stay in the leaf rows and achieve their exact specified endpoint, so do not invalidate this ordering.

Crucially all distinct original mixed blocks can be scheduled in any order: every row is tight before and after each block, and exact outgoing and incoming memberships are disjoint across the blocks. Pure-core cycles can likewise be scheduled before or after all mixed blocks. No globally distinct occurrence-token assumption is made.

## 2. Local pure-outsider boundary lemma

Consider a legal simple rotation of \(s\) rows with outgoing labels \(a_i\), incoming \(a_{i-1}\), modulo \(s\). Every row is of type C, O, L or R as above. If a row is C, its unique outsider is denoted \(o_i\). If at least one C and at least one non-C row occur, there is an explicit cheap route of \(s-1\) exchanges, **unless every core-row outsider is among the outgoing or incoming labels of some pure O move**. A charged rotation can always use the one-buffer bound \(s\) from [the previous theorem](strict-paving-star-deadlock-agent60.md), blob d05cf35ec7f0e2022c980b27e6a43c57ea96372b. This is a sufficient cheapness criterion, not a necessary-and-sufficient distance test.

For clarity, first consider an arbitrary core subset \(K\) of a legal rotation, with every other row allowed to be arbitrary. Length two is cheap. If a core row has outsider outside the moving word, the reverse-segment safe star from the pure-core proof is cheap. Otherwise each core outsider equals \(a_{f(i)}\), where \(f(i)\notin\{i,i-1\}\), and \(S=f(K)\).

For \(s\ge4\), the same two short cuts as in the one-exception proof apply without any assumption on the number of exceptions:

* If \(i\in S\cap K\) and \(f(i)\ne i+1\), cut at \(a_{i+1}\) from core pivot \(i\). This is a legal chord, since it is not its outsider. The head has two rows; the other child omits \(a_i\) and has an unchanged safe core witness \(j\) with \(f(j)=i\), where \(j\ne i,i+1\).
* If no such forward cut applies, \(f(i)=i+1\) at every \(i\in S\cap K\). If two adjacent core indices \(i-1,i\) both belong to \(S\), cut from pivot \(i\) at the last internal label \(a_{i-2}\), different from its outsider. The tail has two rows; the head omits \(a_{i-1}\) and contains a safe core witness \(j\ne i-1,i\) with \(f(j)=i-1\).

Both children are cheap by the literal chord-cut lemma, regardless of which must execute first. Thus failure forces every image core index \(i\in S\cap K\) to have its successor outside \(K\), because \(f(i)=i+1\in S\) and adjacent image cores were excluded. For \(s=3\), the exclusions force \(f(i)=i+1\) for each core. With at least one noncore row, no image core can have a core successor: its predecessor would also have to be core to put it in \(S\), making all three core. This proves the claimed boundary restriction to exceptional outgoing/incoming labels for any proper core subset.

Now exploit the crossed row types. A lowering pivot has a fixed old outsider \(u_i\) not in its leaf's active word, because that label lies in the disjoint raising child. Starting tight with core outgoing and outsider incoming, *every internal chord is legal*. If the chord is absent, removing the core outgoing leaves \(r-2\) cores and the old outsider; if present, it is core, and replacing it by the incoming is guarded. A raising pivot has \(r-2\) core labels and outsiders \(u_i,w_i\), with \(w_i\) in the disjoint lowering child and absent from the moving word. Every absent chord can replace outgoing \(u_i\), leaving the core and fixed \(w_i\); every present internal chord must be core, so replacing it by the incoming core also preserves the guard. This proves every internal chord is legal at either crossed pivot.

If a core outsider equals the outgoing \(a_i\) of a crossed row \(i\), the forward short cut at \(a_{i+1}\) leaves the corresponding core witness in the other child (it cannot be the core next row whose incoming is \(a_i\)). If a core outsider equals the incoming \(a_{i-1}\) of a crossed row \(i\), the backward short cut at \(a_{i-2}\) leaves the witness in the head (it cannot be the previous core row whose outgoing is \(a_{i-1}\)). Both cuts are legal by the all-chords property, including length three. Thus a charged mixed leaf with a core row has all core outsiders among boundary labels of *uncrossed pure O moves*. This proves the local lemma.

One special consequence is important: an original mixed block with one O move that repeats a row has only that repeat, hence splits into two leaves each containing exactly one crossed move and all other moves C. Each leaf has a core row (no loop), and no pure O move. Both leaves are cheap. This strengthens the earlier U=1 proof's handling of repeated exceptional rows.

## 3. Scheduling and proof of Theorem A

For all pure-core rotations, the exact pure-core theorem makes every rotation of length other than three cheap, as well as a triple that is not all-next in its current outsider values. Plan every such rotation before the mixed phase if it is cheap with original outsiders, and after the mixed phase if cheap with target outsiders but not original. A remaining unavoidable charged pure triangle must have every outsider fixed: the all-next relation specifies a unique outsider at each of its rows. Execute those charged pure triangles before the mixed phase. Reordering is legitimate by Section 1.

In every leaf that is not cheap by the available constructions, use the general one-buffer route of at most its length. Let \(g\) be the number of cheap leaf rotations (including cheap pure-core rotations); total exchange cost is at most \(W-g\), since the leaf lengths sum to \(W\).

Select any dynamic row \(p\in D\). Its exact visits number \(r-c_p\): one per wrong original membership, crossed or not. Every pure-core visit at \(p\) is cheap by the schedule. In a mixed block with \(t\ge1\) original O arcs, \(p\) has at most two visits, at most one C and one O. If \(t\ge2\), it has at most \(t\) charged visits. If \(t=1\) and it repeats \(p\), both crossed leaves are cheap by Section 2; otherwise it has at most one visit. In all cases its charged count is at most \(t\). Summing over blocks gives at most \(U\) charged visits at \(p\). Every cheap leaf visits \(p\) at most once, so \(g\ge r-c_p-U\), yielding Theorem A. If \(F+C_*-c_p\ge U\), then \(T+g\ge r\), as required.

## 4. Proof of Theorem B

Fix a row \(p\notin D\) with outsider \(x=u_p=w_p\). Every mixed-block visit there is a C move. In each charged mixed leaf containing \(p\), Section 2 says there is a pure O move whose boundary contains \(x\). Charge this visit to one such original O arc. Distinct leaf rotations contain disjoint original arcs, so this is injective into the \(I(x)\) incident O arcs, even when their labels repeat. The total charged mixed visits at \(p\) are at most \(I(x)\).

Each unavoidable pure-core charged triangle visiting \(p\) has all three outsiders fixed. The outgoing at \(p\) equals the outsider of the preceding, distinct fixed row by all-next. These outgoing labels are pairwise distinct original wrong core labels. Therefore at most \(F-1\) pure charged visits occur at \(p\). Its total exact visits number \(r-1-c_p\), all other visits cheap. Hence \(g\ge r-F-c_p-I(x)\) and Theorem B follows.

## 5. Proof of Theorem C

Select a dynamic row \(p\). Only its own mixed block contains its O arc; in other blocks it has at most one core visit. For every other block that visits \(p\), take the set of pure O outgoing/incoming labels in its unique leaf containing \(p\) (the original split plan fixes this set independent of scheduling). If it omits \(u_p\), place the block before \(p\)'s own block; otherwise if it omits \(w_p\), place it after. Blocks containing neither may be on either side. Ambiguous blocks whose relevant leaf contains both endpoints in its pure-O boundary are counted by \(J_p\) and may be placed arbitrarily. Blocks not visiting \(p\) may be placed arbitrarily. All these blocks start and end at tight rows, so this two-endpoint schedule is legal.

Section 2 guarantees every nonambiguous other-block visit at \(p\) is cheap. Every ambiguous block has at least one original O arc incident to \(u_p\) and one incident to \(w_p\), both distinct from \(p\)'s own O arc; different blocks have disjoint arcs. This proves the incidence bound on \(J_p\). The own block's charged count \(b_p\) is at most two, at most one if no repeat, and zero if singleton O and repeated, as already proved. Thus \(g\ge r-c_p-J_p-b_p\), and the displayed bound follows. The special distinct-pair assertion follows because in a singleton O block, the two endpoints can both be present in a pure-O boundary only when the unordered endpoint pairs are equal.

Every ingredient uses polynomial searches, cuts and the earlier literal one-buffer route. Computing the instance's actual \(b_p\) by this construction is permitted; for a priori sufficient conditions replace it by the proved budget. The maximum over all tested pivots/schedules is also polynomial.

## 6. Reproduction, scope and remaining question

[Lean](../sims/MultipleOutsiders60.lean): eight declarations PASS in Lean 4.36.0-rc2 with standard axioms only. They check the abstract image-boundary and crossing exclusions, per-block and summed charge counts, and the agreement-credit arithmetic; the literal exchange constructions and graph scheduling are analytic. [Python](../sims/multiple_outsiders60.py), using the prior routers, implements the shortest-cycle/split decomposition, flexible crossed pivots, boundary cuts, and two-endpoint schedule. Seed 6002: 220 cases, 141 meeting basic credit, 176 meeting fixed credit, 217 meeting the chosen dynamic credit, 182 high-discrepancy, 342 crossed leaf moves, 33 charged mixed leaves, 113 with majority changed outsiders, 17 zero agreement. All literal swaps and budgets pass. All 220 happened to meet the sharp universal length bound, which is not an exhaustive proof of the remaining cases. The generator uses distinct active labels per original planned cycle and allows repeated fixed outsiders; it is not an exhaustive arbitrary-repeat census.

These results remove a substantial part of the unbalanced tight-endpoint frontier. They do not prove the sharp diameter bound for all tight-compatible strict paving, particularly many changed outsiders with very low agreement and ambiguous endpoint blocks; still less do they cover weak intersections or arbitrary split matroids. No new original solution count. Independent review and scoped external priority remain pending.
