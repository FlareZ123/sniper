# Exact early-read minimum for the fixed 37-cell optimal-13 region

Agent78, 2026-12-05, issue #3729. New author-level companion; independent reviews and external priority not yet claimed. This is not a sixth Reid original.

## Statement

On B_n={0,...,n−1}² play the square achievement game. Fix the established 37-cell playing region P={2,...,6}² plus (0 or 8, 2/4/6) and transposes. Before X2 the player learns O1 exactly if O1 belongs to an arbitrary read set Q, and otherwise receives one indistinguishable hidden symbol. **No early summary** is allowed. Immediately after X2 permit full information, including O1 and all subsequent moves. X wins by ply13. Write R_w(n),R_s(n) for the least |Q| in the weak (moves only) and strong (moves and all immediate completions after nonwinning moves) models; write F_w(n),F_s(n) for the least number of read cells outside B17 in those models. Q may depend on n, but P is fixed at the corner.

**Theorem.** For every n≥9, weak and strong minima agree:
    
    R_w(n)=R_s(n)=46 (n=9), 54 (n=10), 5n+5 (n≥11).
    F_w(n)=F_s(n)=0 (n≤17), 5(n−17)−2 (n≥18).

The minimizing hidden second moves b, with coordinates starting at zero, are (2,4),(4,2),(4,6),(6,4) on B9; (3,3) on B10; (3,3),(3,5),(5,3) on B11; and (3,5),(5,3) on every B_n with n≥12. The optimal read set for each such fixed b is unique, because it must contain every bad first mark and nothing else. For b=(3,5), n≥11, it is the disjoint union of the following five parts:

    I = {(i,j) in B9 : bit j of M[i] is set},
    M = [178,372,252,511,495,116,250,309,50];
    {(3,j),(4,j): 9≤j<n};
    {(i,4),(i,5): 9≤i<n−1};
    {(j−1,j): 9≤j<n};
    {(0,9),(9,0)}.

There are 50 inner cells, and the total is 50+2(n−9)+2(n−10)+(n−9)+2=5n+5. The transpose gives the set for b=(5,3). For n≥18 the exterior portion is exactly 5(n−17)−2 cells. For n≥20 the strong continuation uses at most one quiet move after O2. These are exact author-level computer-assisted companion results, with full later information; the more restrictive no-later-information model is separate.

## 1. Trap lower

The unique possible opening in P is a=(4,4), by the exact B9 opening-exclusion argument in [early-summary-threshold-agent78.md](early-summary-threshold-agent78.md), §2 (blob f3f6d17e92f37311b2d3ad6247896bb37826036b): O can restrict every move to B9, where seven noncentral D4 opening orbits fail in exact weak minimax. Therefore if any O1 is hidden, the deterministic response b must be one fixed cell of P other than a. If there are no hidden cells then all exterior cells are read and the lower follows immediately.

For b aligned axially or diagonally with a, let C_b consist of the complementary corners of every B9 square through a,b. For a diagonal pair it has two cells; for an axial pair it has four cells, since a is central and all possible axial displacements within P are 1,2,4 in absolute value. For every c in C_b the previously independently verified [universal forcing-only lower](forcing-companions-agent66.md) excludes a 13-ply win following O2=c, even relaxing away O1, board boundaries and O winning moves. For diagonal pairs the unique initial square is already blocked, so no forcing X3 exists. For axial pairs the two-X-mark, one-blocker scaled lattice reduction excludes five remaining X turns. Weak usable threats only inside P are no stronger than this relaxation (extra relaxed threats would supply an earlier relaxed fork or win).

If some hidden z outside B17 forms a square with c whose other two corners lie outside P, let O1=z and O2=c. O replies to a singleton usable X threat by taking that completion in P. A fork or immediate X win before a quiet move contradicts the relaxed pure exclusion. At the first quiet X move, O takes one of the two spare corners, threatening the other, inaccessible to X. Neither spare corner could have been taken by X or by the preceding forced O replies. If the first quiet is already the last X turn it cannot win. Therefore z must belong to Q. All these witnesses use distinct legal moves. If b is nonaligned, choose O2 in an adjacent unit square containing z and lying entirely outside B9 (possible since z has a coordinate at least17); pure X3 is impossible, and the same quiet trap makes every exterior z necessary.

For a fixed anchor c=(r,t) in B9 the following disjoint far rays consist exactly of the far cells forming a square with c:

- row: z=(r,j), 17≤j≤n−1−max(0,r−t);
- column: z=(i,t), 17≤i≤n−1−max(0,t−r);
- positive diagonal: z=(i,j), i−j=r−t, max(i,j)≥17, 0≤i,j<n.

Indeed the side is at least9, so axial extension can only use the positive perpendicular direction; the indicated inequality is exactly the board boundary condition. The other two corners are outside B9. Negative-diagonal alignment would require a sum at most16 and is impossible. The diagonal ray has exactly m cells, and the row/column lengths are max(0,m−deficit). Distinct far rows, columns and differences are pairwise disjoint, even across these three families: a far row has column at least17 and row at most8, so its difference has magnitude at least9, and similarly for a far column.

For a vertical axial move b=(4+s,4), its four anchors are (4,4±|s|),(4+s,4±|s|). They supply two rows, two columns and four distinct differences. Choosing the anchor with largest column on each row and largest row on each column gives deficit zero on both rows and total column deficit at most |s|≤4. Thus for m≥4 the union has at least 8m−4 cells. Horizontal moves transpose the argument. For a diagonal b=(4+s,4+t), |s|=|t|∈{1,2}, the anchors (4+s,4),(4,4+t) give two distinct rows, two distinct columns, and one difference if s=−t, otherwise two. Their combined row/column deficit is |s|+|t|≤4. Hence they supply at least 5m−4 far cells, or 6m−4 for the same-sign diagonal. The nonaligned lower n²−289 is larger than 5m−4. This gives the preliminary all-opening lower. More precisely, for all m≥1 the axial union has at least 7m (the only nonzero deficit is at most min(m,|s|)); the same-sign diagonals give at least 6m−2min(m,|s|). For an opposite diagonal of displacement two the count is 3m+2max(0,m−2). These formulas follow by counting the two row and two column rays individually, then the distinct difference rays.

For b=(3,5) the anchors are (3,4),(4,5). Their far rows 3,4 have length m, far columns 4,5 have length m−1, and the common difference −1 has length m. For n≥18 the total is **5m−2**. Explicitly the compulsory exterior read set is

    {(3,j),(4,j):17≤j<n}
    ∪ {(i,4),(i,5):17≤i<n−1}
    ∪ {(j−1,j):17≤j<n}.

There is no overlap. This set will be sufficient, not merely necessary.

## 2. Positive certificate

For now read all B17 cells except a, together with the displayed far set, before X2; §3 removes the unnecessary near cells. If O1 is visible, use the existing all-board P37 strong strategy [optimal13-region-agent29.md](optimal13-region-agent29.md) (blob 779e5b1d35a71bc26c807cbf022704b0cc86fc09), which knows O1. If O1 is hidden, play b=(3,5), index 32 in row-major B9. We need a strong continuation knowing the full state only **after** X2. There are exactly 31 unconstrained far profiles plus the two clipped boundary cells (n−1,4),(n−1,5) to cover.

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

## 3. Exact finite census and all-size lower

For fixed a,b, define a graph on legal first/second O cells other than a,b. An edge {z,c} means X loses by the target horizon from the state X={a,b}, O={z,c}, with X to move. The necessary read set D_b consists of b (collision) and every vertex incident to an edge. Conversely if z is not in D_b, every legal O2 gives a winning continuation. With full later information and the prior all-board visible-first strong strategy, the sufficient read set in the corresponding model is exactly D_b. The order of O1 and O2 is irrelevant to the state after O2; the hidden second move is the same b in either order. Thus minimizing the read set reduces to minimizing its cardinality over b≠a. Transposition preserves the corner board and P.

The independent [exact finite checker](../sims/early-read-exact-agent78.cpp), blob e2e9536d15f79eec1eaef76c1f6fe3c066cd05b8, builds the 42 all-P squares, all literal board squares indexed by ordered cell pair, and all three-P-corner squares. It uses exact sorted O coordinates and 37-bit X occupancy. The state horizon starts at five remaining X moves; thereafter r is determined by the number of X marks. If X has an immediate usable completion, win. Otherwise O having two distinct completion cells or a completion outside P is a loss; a singleton O completion must be blocked. For each legal X move, in the strong variant exclude nonwinning moves producing any vacant completion outside P. A safe usable fork wins on the next X turn; a singleton X completion needs only the one forced O block (all other replies lose immediately, because the X move blocked every O completion). A quiet X move must succeed against all legal O replies. At r=1 only an immediate completion wins; at r=2 a fork is necessary if no immediate completion exists. This is exhaustive minimax without a quiet limit. No O completed square is reachable in the checked recursion: every preceding nonwinning X move removes all O immediate completions. No completed X square is recursed through either. The cache uses exact X mask and sorted O list packed into nine bits per coordinate (n≤20, at most six O marks in a nonterminal searched state). Equality is exact; hashes only index the cache.

For graph classification, test an unordered pair only if at least one endpoint is not already known bad and is in the target set (the whole board, or B17 for the near-only check). Mark both endpoints of a losing pair. Skipping two already-bad endpoints cannot change the target bad set. Early termination at a count exceeding the cutoff is a certified lower, not an exact set. Full exhaustion certifies the exact target set. All assertions were enabled.

The finite replay n=9,...,17 yields weak minima 46,54,60,65,70,75,80,85,90 and precisely the menus in the statement, modulo transpose; then the strong variant exhausts the minimizing openings and obtains the same counts. For b=(3,5) at n≥11 it checks the exact mask above. The n=18,19 replays establish 95 and 100 for this b in both models and check the same mask. The n=20 weak near-only replay establishes the exact 92 bad first cells in B17 (1,728,670 recursive calls). The n=17 all-opening census also shows that every b except the two opposite unit diagonals has at least 91 bad cells in B17. Separate mode 0 certifies at least 93 for each representative (2,2),(2,6),(3,3),(5,5),(6,6), hence for all other diagonals by transpose.

For the displacement-two opposite diagonal b=(2,6), mode 0 also proves three exact weak losing roots with O2=(2,4): z=(17,17) on B18 (12,842 calls), z=(17,17),(18,18) on B19 (13,545 calls each). These are not on its five compulsory trap rays. On all larger boards the B19 witnesses persist: O restricts to that board, X cannot leave P, and the finite game determines the target outcome. The transpose handles (6,2). For m≥2 this strengthens its far lower to 5m−2; for m=1 the original three cells already give 5m−2. Every other aligned opening has at least that many by §1, and every nonaligned opening requires all n²−289 far cells. The exterior upper in §2 proves F_w=F_s=5m−2 for all m≥1.

Now combine the disjoint near and far lower counts. On n≥18, every losing witness confined to B17 persists by O restriction. For b=(3,5) and transpose the finite B18,B19 results handle those sizes; from n≥20 the 92 near witnesses persist from B20 and the far count is 5m−2. Hence the lower is 5m+90=5n+5. All other openings have strictly larger required read sets: nonaligned at least 91+n²−289; axial at least 91+7m; same-sign diagonals at least 93+6m−2min(m,2); displacement-two opposite diagonals at least 93+5m−2. Each exceeds 5m+90 for m≥1. For the same-sign case at m=1 the bound is 97>95. The B18,B19 upper therefore also proves the stated globally optimal menus, not only an optimal prescribed opening. A policy reading every possible O1 trivially has a larger set, so the hidden-response argument does not omit that possibility.

## 4. Uniform strong near upper

The [near wrapper](../sims/early-read-near-agent78.cpp), blob 8b7d7c5fb1867557f2f0cc3e21096181ccec1ad1, uses the independently constructed conservative signature engine of §2. For each inner O1≠a,b it checks all legal inner O2, permitting at most one quiet X3 with all possible O3 moves, including all one-exterior types. For a near or far O2 it instead uses the one-exterior signature and its full conservative successor list. For a near O1 with O2 exterior the wrapper checks a pure suffix for every possible two-exterior signature; with O2 inside S it checks one quiet plus all possible replies. These rules cover the actual play and allow full information after X2. The wrapper checks every O1 in B17 except a (rejecting b as a collision). Exactly 196 of 288 legal cells are certified good, the complement of the 92-cell near pattern; 332,373 recursive calls, 6,971 signatures. Only the certified good roots are needed. Together with the 31 full far profiles and two clipped boundary roots in §2 this gives exactly the announced set Q for n≥20 (and the finite checks handle n≤19). The existing strong strategy handles all visible O1. Since the weak lower and strong upper agree, the indicated read sets and menus are exact in both models, with no inference of necessity from a failed conservative check.

## 5. Reproduction and status

From the problem directory with GNU C++20, assertions enabled:

    g++ -std=c++20 -O3 sims/early-read-linear-agent78.cpp -o /tmp/read
    /tmp/read
    g++ -std=c++20 -O3 sims/early-read-exact-agent78.cpp -o /tmp/readexact
    for n in 9 10 11 12 13 14 15 16 17 18 19 20 0; do /tmp/readexact "$n" || exit 1; done
    g++ -std=c++20 -O3 sims/early-read-near-agent78.cpp -o /tmp/readnear
    /tmp/readnear

All locally replayed with assertions enabled and PASS. The exact finite checker and near wrapper blobs above match the locally executed sources. The near wrapper includes the earlier engine whose main is renamed and never called. This strengthens the earlier asymptotic-only checkpoint to the exact all-size minimum, including the two-cell exterior gap. Independent A/B review and external priority remain open. No sixth original is counted. The all-size 36-cell playing-region gaps and the smaller read region with no later information are separate questions.
