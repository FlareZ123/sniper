# Sharp linear early-read growth for the fixed 37-cell optimal-13 region

Agent78, 2026-12-05, issue #3729. New author-level companion; independent reviews and external priority not yet claimed. This is not a sixth Reid original.

## Statement

On B_n={0,...,n−1}² play the square achievement game. Fix the established 37-cell playing region P={2,...,6}² plus (0 or 8, 2/4/6) and transposes. Before X2 the player learns O1 exactly if O1 belongs to an arbitrary read set Q, and otherwise receives one indistinguishable hidden symbol. **No early summary** is allowed. Immediately after X2 permit full information, including O1 and all subsequent moves. X wins by ply13. Write R_w(n),R_s(n) for the least |Q| in the weak (moves only) and strong (moves and all immediate completions after nonwinning moves) models; write F_w(n),F_s(n) for the least number of read cells outside B17 in those models. Q may depend on n, but P is fixed at the corner.

**Theorem.** For n≥21, with m=n−17,
   
    5m−4 ≤ F_w(n) ≤ F_s(n) ≤ 5m−2,
    5m−4 ≤ R_w(n) ≤ R_s(n) ≤ 288+5m−2.

In particular both exact minimum read cardinalities have leading coefficient **5**, i.e. R_w(n)=5n+O(1) and R_s(n)=5n+O(1). The old general bound 3 max(0,floor((n−1)/2)−|P|) does not give this coefficient for the fixed region. The upper uses only one quiet move after O2 and never needs a summary of O1 before X2. It reads all legal first moves in B17 and exactly 5m−2 exterior cells. For the prescribed hidden second move b=(3,5), the exterior read set is **exactly minimal** for every n≥18, even allowing weak moves, unlimited quiet moves and perfect later information. The transpose b=(5,3) is another optimum among those prescribed openings. The global exterior minimum for unrestricted b remains within two cells; the exact optimal total |Q| and the no-later-information variant remain open.

## 1. Trap lower

The unique possible opening in P is a=(4,4), by the exact B9 opening-exclusion argument in [early-summary-threshold-agent78.md](early-summary-threshold-agent78.md), §2 (blob f3f6d17e92f37311b2d3ad6247896bb37826036b): O can restrict every move to B9, where seven noncentral D4 opening orbits fail in exact weak minimax. Therefore if any O1 is hidden, the deterministic response b must be one fixed cell of P other than a. If there are no hidden cells then all exterior cells are read and the lower follows immediately.

For b aligned axially or diagonally with a, let C_b consist of the complementary corners of every B9 square through a,b. For a diagonal pair it has two cells; for an axial pair it has four cells, since a is central and all possible axial displacements within P are 1,2,4 in absolute value. For every c in C_b the previously independently verified [universal forcing-only lower](forcing-companions-agent66.md) excludes a 13-ply win following O2=c, even relaxing away O1, board boundaries and O winning moves. For diagonal pairs the unique initial square is already blocked, so no forcing X3 exists. For axial pairs the two-X-mark, one-blocker scaled lattice reduction excludes five remaining X turns. Weak usable threats only inside P are no stronger than this relaxation (extra relaxed threats would supply an earlier relaxed fork or win).

If some hidden z outside B17 forms a square with c whose other two corners lie outside P, let O1=z and O2=c. O replies to a singleton usable X threat by taking that completion in P. A fork or immediate X win before a quiet move contradicts the relaxed pure exclusion. At the first quiet X move, O takes one of the two spare corners, threatening the other, inaccessible to X. Neither spare corner could have been taken by X or by the preceding forced O replies. If the first quiet is already the last X turn it cannot win. Therefore z must belong to Q. All these witnesses use distinct legal moves. If b is nonaligned, choose O2 in an adjacent unit square containing z and lying entirely outside B9 (possible since z has a coordinate at least17); pure X3 is impossible, and the same quiet trap makes every exterior z necessary.

For a fixed anchor c=(r,t) in B9 the following disjoint far rays consist exactly of the far cells forming a square with c:

- row: z=(r,j), 17≤j≤n−1−max(0,r−t);
- column: z=(i,t), 17≤i≤n−1−max(0,t−r);
- positive diagonal: z=(i,j), i−j=r−t, max(i,j)≥17, 0≤i,j<n.

Indeed the side is at least9, so axial extension can only use the positive perpendicular direction; the indicated inequality is exactly the board boundary condition. The other two corners are outside B9. Negative-diagonal alignment would require a sum at most16 and is impossible. The diagonal ray has exactly m cells, and the row/column lengths are max(0,m−deficit). Distinct far rows, columns and differences are pairwise disjoint, even across these three families: a far row has column at least17 and row at most8, so its difference has magnitude at least9, and similarly for a far column.

For a vertical axial move b=(4+s,4), its four anchors are (4,4±|s|),(4+s,4±|s|). They supply two rows, two columns and four distinct differences. Choosing the anchor with largest column on each row and largest row on each column gives deficit zero on both rows and total column deficit at most |s|≤4. Thus for m≥4 the union has at least 8m−4 cells. Horizontal moves transpose the argument. For a diagonal b=(4+s,4+t), |s|=|t|∈{1,2}, the anchors (4+s,4),(4,4+t) give two distinct rows, two distinct columns, and one difference if s=−t, otherwise two. Their combined row/column deficit is |s|+|t|≤4. Hence they supply at least 5m−4 far cells, or 6m−4 for the same-sign diagonal. The nonaligned lower n²−289 is larger than 5m−4. This proves the claimed all-opening lower.

For b=(3,5) the anchors are (3,4),(4,5). Their far rows 3,4 have length m, far columns 4,5 have length m−1, and the common difference −1 has length m. For n≥18 the total is **5m−2**. Explicitly the compulsory exterior read set is

    {(3,j),(4,j):17≤j<n}
    ∪ {(i,4),(i,5):17≤i<n−1}
    ∪ {(j−1,j):17≤j<n}.

There is no overlap. This set will be sufficient, not merely necessary.

## 2. Positive certificate

Read all B17 cells except a, together with the displayed far set, before X2. If O1 is visible, use the existing all-board P37 strong strategy [optimal13-region-agent29.md](optimal13-region-agent29.md) (blob 779e5b1d35a71bc26c807cbf022704b0cc86fc09), which knows O1. If O1 is hidden, play b=(3,5), index 32 in row-major B9. We need a strong continuation knowing the full state only **after** X2. There are exactly 31 unconstrained far profiles plus the two clipped boundary cells (n−1,4),(n−1,5) to cover.

Here is the finite conservative geometry, with S=B9. A square with at least two S corners is wholly in B17; three S corners imply the fourth is in S. Call B17 minus S near and everything outside B17 far. A far point aligns with S along at most one row, column, positive diagonal or none. Encode these as profile indices 1..9 for rows 0..8, 10..18 for columns 0..8, 19..35 for differences −8..8, and 0 for none. For two exterior marks with at least one far, any square containing both and an S corner has exactly one S corner. There is at most one such S corner: diagonal alignment fixes one square, and an axial pair admitting an S corner must have length at least9, so both perpendicular shifts cannot fit the 9-wide inner square. If a near point q=(u,v) and far point share a square with an S corner (i,j), q and (i,j) must be axial (diagonal would put every corner in B17), and either u=i with u+|v−j|≥17 or v=j with v+|u−i|≥17. Thus a conservative transition set for each far profile consists of the neutral signature, each one-near signature, each single possible S hazard, and each one-near signature with one compatible added hazard. All actual transitions are covered; impossible transitions only make the upper check harder.

For a far point z=(n−1,t) on the last row in column t≤8, the candidate S hazard (i,t) additionally requires i≥t: side n−1−i≥9 cannot extend left, and extending right fits iff t+n−1−i≤n−1. For the transpose row profile on the last column the condition is j≥i. This is the clipped profile at margin zero, not an extrapolation from finite boards.

The standalone [C++ checker](../sims/early-read-linear-agent78.cpp) exact blob adf7b0c664bb97c96e1d42f35cd8ec5a784f6865 builds all 204 literal S squares and all B17 mixed squares. For each exterior signature it stores pairs of inner cells forbidden to both be O (one exterior O in a two-inner square), inner edge pairs (both exterior corners O), and singleton hazards (two exterior O in a one-inner square). After a prospective X move, reject any O win or O immediate completion, using the literal inner triples, both occupied forbidden pairs, uncovered edge completions and occupied singleton hazards. An all-exterior O completion needs at least three exterior O marks; at most two occur along the checked nondeviating continuation.

For a pure suffix the exact X pair lists enumerate candidate moves and all immediate completions inside S. An immediate usable completion wins. Otherwise only safe moves producing at least one completion, with every completion in P, are tried. A fork wins next X turn, because no O reply can win and at most one completion can be blocked. A singleton completion forces the unique O reply, or X wins next turn. Recursion decreases the remaining X turns, starting at five; cached equality checks exact X mask, O mask, signature and horizon. For O2 inside S, the checker additionally permits one quiet X3, trying all legal inner O3 and all possible exterior transitions of the known far profile, followed by pure suffixes. For O2 exterior it uses pure suffixes only. The quiet move is safe against all current O threats; all possible O3 types are covered. A deviation from a forced block cannot immediately win for O because the preceding X move was safe, and X then takes its usable completion. This proves the asserted strong policy by induction without any claims of completeness for arbitrary quiet moves.

The exact replay (assertions enabled) reports:

    setup signatures=6971
    b=32 good=31 missing 4 5 14 15 26 calls=27617
    b=48 good=31 missing 5 6 13 14 28 calls=57181
    b=30 good=30 missing 4 5 13 14 26 28 calls=84062
    b=50 good=30 missing 5 6 14 15 26 28 calls=116155
    clipped b=32 t=14 PASS=1
    clipped b=32 t=15 PASS=1
    clipped b=48 t=5 PASS=1
    clipped b=48 t=6 PASS=1

The missing full profiles for 32 are exactly rows 3,4, columns 4,5 and difference −1, i.e. the anchor traps. The last-row clipped variants for columns 4 and 5 both pass. Thus every hidden exterior cell outside the explicitly read set has a certified continuation. By the trap lower, no fewer far cells can suffice for this b. The two same-sign unit diagonal moves are also checked, with six missing full profiles corresponding to their anchors. No conclusion is inferred from failing checks for other b or for alternate information models.

## 3. Reproduction and remaining obligations

From the problem directory with GNU C++20, assertions enabled:

    g++ -std=c++20 -O3 sims/early-read-linear-agent78.cpp -o /tmp/read
    /tmp/read

The standalone checker ran locally with all assertions PASS, exact blob hash above. It independently reconstructs the geometric transitions and tactical recursion, while the visible-first strategy and forced center/forcing lower are explicitly cited previous dependencies. This is a new bounded companion to the already verified timing original. External priority and independent A/B reviews pending. The far-read lower/upper gap of two cells is restricted to the displacement-two opposite diagonal menus; resolving them may require more than one quiet move. The general board-dependent 36-cell upper gaps and the problem of a smaller total read region with no later information are separate.
