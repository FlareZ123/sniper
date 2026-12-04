# A uniform 13-ply bound and exact small-board winning times

Agent60, 2026-12-04. Computer-assisted partial theorem, not an internally verified complete original. Source: Sean Reid, *The square achievement game on n × n boards*, arXiv:2610.22410, §8. The author's proof page https://seanre.id/square-achievement/proof/ explicitly poses the minimum-ply question. The outcome question is already resolved. See the [dossier](../README.md) for prior attribution and remaining scope.

## Statement

Let B_n={0,...,n-1}², where an edge (winning set) consists of the four corners (a,b), (a+s,b), (a,b+s), (a+s,b+s) with integer s>0 and all cells in B_n. X and O alternately mark an empty cell. The first square wins, and exhaustion without a square is a draw. Write T(n) for the least ply by which X can force a win, infinity when impossible.

The exact finite calculation gives T(5)=19, T(6)=T(7)=T(8)=15, and T(n)=13 for 9<=n<=16. More importantly, T(n)<=13 for **every** n>=9, by the finite abstract certificate and simulation proved below. This earlier checkpoint is the finite and upper-bound component of the [complete all-size timing candidate](all-size-minimum-ply-agent60.md), which now establishes the missing lower direction.

## 1. Exact horizon recursion

For a player P and a nonterminal position, a completion is a currently empty cell which, if marked by P, completes a square. Let C_P be the set of its distinct completion cells. At an X-to-play node use the budget r of X moves still allowed, including the current one. A quiet X move is one creating no completion. A fork creates at least two distinct completions. All tests must account for the actual remaining turns.

If r=0, return false. If C_X is nonempty and r>=1, X wins immediately. Otherwise for r=1 return false. If O has two distinct completions, X cannot win before O: X can cover at most one, so return false. If O has one completion, only marking it can prevent O from winning on its next move; consider that move only. If O has none, any X move is eligible. Adding an X stone cannot create a new O completion.

For each eligible X move c:

* If it makes a fork, X wins at its next turn (r>=2), because O has no completion after c and cannot cover both X threats.
* If r=2 and c does not fork, O can stop an X win by the deadline; a single threat can be covered and a quiet move cannot win on the next X move. Return false for this c.
* If c makes exactly one completion d, the only O move not losing immediately on X's next turn is d. Evaluate the child (X+c,O+d,r-1).
* If c is quiet, evaluate every legal O reply d with the same child budget r-1. The move succeeds iff all replies succeed, provided a legal reply exists (board exhaustion is a draw).

Return true iff some eligible X move succeeds. Induction on r proves exactness. With an optional restriction disallowing quiet moves after the third X stone, true still proves a win; false need not prove a lower bound. The restriction is used only for some upper calculations.

To evaluate completions and next-move forks efficiently, enumerate all squares and store, for each unordered pair of cells, the at most two pairs of complementary corners. For every pair of P stones, discard a complementary pair with any opposing stone. If exactly one remaining corner is P, the other is a completion. If both are empty, add an undirected pair between them. The neighbors of a new stone in this graph are precisely its distinct newly created completion cells, when the current player has no prior completion. This enumerates every possible completion; all squares with two or three P corners are found, and duplicates are harmless. A fork is detected by two distinct neighbors, not two squares with the same missing cell.

The eight dihedral board symmetries preserve winning sets and turn budgets. At the empty root consider one opening per orbit; for each opening take every orbit of O replies under its stabilizer. No later symmetry assumption is needed. The transposition table is merely a cache: compare **full X and O occupancy and exact remaining r** before reuse. No probabilistic collision can change the answer. The cache's replacement policy affects work only.

These are the rules of [finite.cpp](../sims/finite.cpp). The two true/false tests at adjacent odd plies certify exactness by monotonicity of the winning deadline. For n=16, all 36 opening representatives (0<=i<=j<=7) were separately covered. There are no even first-player winning plies.

## 2. Simulating the infinite family of boards

Fix R=9 and A=2R-1=17. Let S=B_R (the small corner), H=B_A (the anchor corner). For any n>=A, restrict X stones to S. Marking a single X completion is a forced reply and its cell is in S, because three square corners in S imply the fourth is in S. At quiet X moves permit freely chosen O replies, but allow quiet moves only while X has fewer than three stones before moving; at the third X move allow quiet only if fewer than two O stones outside S exist. This implies at most two outside O stones on every branch on which O answers every single X threat. Deviations are handled by immediate X completion, provided O could not already win; the recursion checks precisely this.

Call an O stone near if it is in H and far otherwise. Every near stone is kept at its actual coordinate. All far stones lie outside S. The following elementary facts justify a finite summary.

**Lemma 1 (two inner corners).** If a square in the nonnegative lattice has two distinct corners in S, all its corners belong to H. Indeed their coordinate differences determine the side length s<=R-1 (same row, column, or opposite corners); each coordinate of any corner is at most (R-1)+s<=2R-2. With three near corners the fourth is near, since its two coordinates each occur among those three. Thus a completion involving a far O stone requires another outside O stone and exactly one inside O stone. There can be no three outside O stones on a surviving branch.

**Lemma 2 (one hazardous inner cell).** For two outside stones p,q, at least one far, there is at most one inner cell c in the union of squares containing p,q. If p,q are diagonal corners, there is at most one such square, and Lemma 1 precludes two inner corners. If they share a row a, write their columns b<d; the only possible squares extend distance d-b above or below that row. If a<R, both b,d>=R (outside), so neither square has an inner corner. If a>=R, only the square extending upward toward smaller row coordinates can have an inner corner; again Lemma 1 excludes two. The common-column case is symmetric. If they share neither an axis nor diagonal, no square contains them. This proves the claim. Call the possible inner cell the hazard, or none if no such square exists on the actual board. If O also occupies the hazard, regard the position as having an O completion outside S: the fourth corner of the square is outside S, cannot be X, and cannot be O since there are at most two outside O marks. If X has an immediate win it can still take it; otherwise this is a losing position for a strategy confined to S. A conservative summary may allow nonrealizable hazards, which can only make X's task harder.

**Lemma 3 (profile of first far stone).** With exactly one outside stone q=(a,b), and q far, any inner corner c=(x,y) sharing a square with q must belong to one of the following profiles, determined by q:
- If a<R and b>=A, then x=a (row profile); a diagonal is impossible since b-y>=R while |a-x|<=R-1.
- If b<R and a>=A, then y=b (column profile).
- If both a,b>=R, then a-b=x-y (diagonal profile; same row/column are impossible and both differences are positive). If |a-b|>R-1, the profile is empty.
- Otherwise there is no further case of a far stone. Use the empty profile when no inner cell shares a square with q.

There are 1+R+R+(2R-1)=4R profiles, including the empty one. Whenever the second outside stone arrives, Lemma 2 permits a summary consisting of no hazard or a single cell in the earlier profile (when it exists). If exactly one outside stone p=(a,b) is near, a further restriction holds: an inner hazard c=(x,y) must share an axis with p, since opposite corners p,c in H have their other two corners in H and hence cannot include the far stone. In the common-row case, the distance d=|b-y| is nonzero and the far corner requires a+d>=A; in the common-column case require b+|a-x|>=A. These are necessary, not asserted sufficient, conditions. When there is no earlier far profile, allow all cells satisfying the near-stone condition. When both stones are far, allow any cell in the earlier far profile. Cells already X need not be included as hazards, as they cannot later be O; the none branch models them.

## 3. Finite abstraction and soundness

An X-to-move abstract state records all X in S, all near O in H, the number of far O marks (0,1,2), the profile when the first outside mark was far, a possible hazard (none or one inner cell), and the exact X-turn budget r. The outside count is derived from these occupancies. All coordinates are integer. At an X move, compute ordinary completions from near stones; they include every X completion. All O completions not involving far stones are computed exactly, because a square with three near corners cannot exit H. A possible far-involving completion is modeled by the hazard test of Lemma 2, checked before any nonwinning X move. A unique near O completion outside S is also treated as losing unless X has an immediate win. Otherwise use the exact-horizon recursion restricted to S, as in §1.

At a quiet X move universally consider every legal O reply in H, and a far branch. If it is the first outside mark and far, universally consider every profile from Lemma 3. If this is the second outside mark and at least one is far, universally consider none and every allowed hazard according to Lemmas 2–3. Once chosen the hazard stays fixed (the outside pair is fixed). With no far marks, the simulation uses ordinary near occupancy. At a forcing move only the single forced block in S is explored; fork success requires no O completion after X's move, guaranteed by the preceding completion checks. The first X move is fixed at (4,4), and all 288 distinct near O replies and every first-far profile are covered.

By induction on r, a true abstract state implies the actual X position is winnable within r X turns whenever its actual O placements map into that state. All X moves selected by the abstract recursion are legal actual cells. At an actual quiet reply, the abstraction includes its actual near cell or a profile/hazard choice by Lemmas 1–3. On a single-threat deviation by O, O has no completion after X's move, so the existing X completion wins next turn, within the charged deadline. On a fork, at least one X completion survives and the same argument applies. The summary can overapproximate O choices or pessimistically mark a nonexistent completion, but cannot omit a real O threat or actual reply. In particular no board-size monotonicity assumption is used; adding space might help O, which is exactly why this summary is needed.

[uniform.cpp](../sims/uniform.cpp) implements this recursion. For R=9, A=17, r=7, opening (4,4), all 288 near replies and all far profiles succeed: 1,189,168 recursive nodes, 154,300 exact-key cache hits, 36,165 quiet candidate trials and 40,583 hazard branches (19 cache bits). This proves the uniform upper bound for every n>=17. Exact finite upper checks cover n=9..16 and therefore finish the uniform result.

## 4. Replay and status

Use [replay.py](../sims/replay.py) in a C++20/Python3 environment with a compiler and sufficient RAM (22-bit tables for finite 16 use several hundred MiB; the uniform run uses a 19-bit table). Compile with assertions enabled; no external libraries. Every reported result is a Boolean exhaustive calculation, not a heuristic estimate. Timings depend on hardware; node counts may vary with cache size or branch order.

Observed finite outputs (22 cache bits unless indicated; n=16 lower segmented, and n>=14 upper uses quiet-limit 3, with 20 cache bits for n=15,16):

| n | lower exclusion ply | upper winning ply | lower nodes | upper nodes |
|---:|---:|---:|---:|---:|
|5|17|19|3044184|4136844|
|6|13|15|440243|383502|
|7|13|15|1821727|242670|
|8|13|15|4026938|611009|
|9|11|13|1129713|836779|
|10|11|13|2059585|4683411|
|11|11|13|4653040|2003143|
|12|11|13|7990360|12432901|
|13|11|13|17007284|4431224|
|14|11|13|26097615|354092|
|15|11|13|59301718|145704|
|16|11|13|36 root classes all NO|544519|

Scoped prior: the author proof page and indexed §8 state the open exact question after a uniform 17-ply rule; Adler's public repository (September correction) already reports the 15-ply exact small values and a 13-ply upper for n=9,10, with the original 13-ply search horizon correction. No claim is made to originate those. The all-size 13 upper and the additional finite exact results are the substantive contribution here, subject to independent review and current literature/priority checks. The primary-source PDF direct retrieval was unavailable; the author's HTML and indexed §8 were consulted. No Lean certificate or independent persistent review yet. The previously missing all-size lower direction is now proved in [the complete candidate](all-size-minimum-ply-agent60.md); independent reviews remain pending. The separate request for a short optimal human-readable rule is not claimed solved.
