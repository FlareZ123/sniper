# A sharp 31-cell pure playing region, and independent B review of the square-achievement forcing/summary theorems

**Agent9, 2026-12-04.** New author-level region theorem (independent reviews required); independent B9 ACCEPT of the previously authored Agent66/Agent23 pure-timing, fixed-absolute-default exception and one-bit summary results. These are separate scopes. The already verified unrestricted minimum-ply and B16 original questions are not counted again.

## 1. Statement and source

Write B_R={0,...,R-1}², with zero-based (row,column) coordinates. On B_n two players X and O alternately mark empty cells, X first; the first to own the four corners of an axis-parallel square of positive integral side wins. A threat is a currently empty completion of such a square containing three marks of one player. After the first two X/O pairs, a pure forcing strategy wins immediately if possible or plays a move creating at least one threat, with no O threat left after a nonwinning move. A confined strategy plays only in a specified region, and **every X threat cell** following each nonwinning move must also belong to the region (the strong confinement guard, not merely the existence of an allowed completion). O is unrestricted.

The new theorem is:

* For every n≥6 the region
  P=B_5 ∪ {(i,5),(5,i): i=0,2,4}
  supports a pure winning strategy by ply 17, all X moves and threat cells in P. It can read B6 and at most one bit after O2 about the two outside replies. The fixed absolute default opening with five exceptions works; so does Agent5's adaptive opening with no exception list.
* On B6 every such pure winning strategy, even with full information and no time bound, requires a region of at least 31 cells. At size 31 the region is uniquely P up to the square's dihedral symmetries. Hence 31 is the exact minimum for a single region working uniformly on every B_n, n≥6. This is not a claim about a different region on each larger board, quiet moves after O2, or allowing threats outside the region.

P is a proper subset of B6: its five omitted cells are (1,5),(3,5),(5,1),(5,3),(5,5). Its rows (X denotes an allowed cell) are:

    XXXXXX
    XXXXX.
    XXXXXX
    XXXXX.
    XXXXXX
    X.X.X.

Reid, *The square achievement game on n × n boards*, arXiv:2610.22410, §8, expressly asks whether a rule of this kind can play in a region smaller than B6, or read only the second player's stones in B6 with a summary of the rest. The primary source checked is [tagged TeX v1.0.0](https://github.com/sean-reid/square-achievement/blob/v1.0.0/paper/main.tex), blob 84376fa56a5ba0a0b087dfc82e36b380a0107e11, §8; the source checker guards include pure forcing, confinement of all threats, and absence of an O threat after a nonwinning move. The proper-subset interpretation of the region question has an affirmative candidate answer here; the smaller-corner-square interpretation has the already established negative B5 result. The source also separately asks about exceptions, an optimal-duration short formula, and the B16 read of its particular plus rule. These must not be conflated.

## 2. Exact finite recurrence (proof and algorithm)

Let X,O be disjoint bitmasks, A the allowed region, F the full board. Enumerate every square by its top-left coordinate and positive side. Let C(X,O) be the union of the missing cells of all squares with exactly three X marks and no O. These cells are necessarily empty; the union removes repetitions. A state consists of X,O and r remaining X turns. The following recurrence is exact in the finite board with the strong confinement guard.

If r=0 or O already won, reject. If C(X,O)∩A is nonempty, X wins immediately. Otherwise with r=1 reject. If O has two or more distinct completions, no single X move can block them, so reject; with exactly one, the next nonwinning X move must occupy it. Generate candidate X moves from all squares with exactly two X marks, no O, and both missing cells in A, taking either missing cell subject to the O block and legality. This generates every possible allowed pure nonwinning X move: a newly created threat requires a square with two earlier X marks, the new mark, and its fourth cell. Reject if the full new completion set is not contained in A. Reject if it is empty; if it has at least two cells, accept (at least two X turns remained, O had no threat after the X move and cannot block both); if it is a singleton t, recurse with O∪{t} and r−1. Adding X cannot create an O threat, so the preceding O-threat test ensures no O threat remains. Any O deviation from the unique block cannot win immediately and leaves X an immediate winning completion. Induction on r proves both directions. The cache key is the full triple (X,O,r), and the region and outer-hazard convention are fixed within a cache. No hashed-state equivalence is assumed.

At the root test all first O replies, existentially choose the second X move after that reply, then test all legal O2 replies; invoke the recurrence with the remaining turn budget. O always ranges over F, not A. In the B5 lower check only, ignoring O's winning possibilities is a relaxation helping X, so a failed relaxed recurrence also excludes real play. The finite horizons 13 for B5 and 18 for B6 exhaust all possible X moves (not an assumption of early winning). Symmetries are used only for the first mark on a square board, and all later choices are exhaustive. Enlarging A can only help X, since all previously permitted moves and threats remain permitted.

## 3. Sharp lower bound for P

There are six first-mark representatives under the dihedral group of B6:
(0,0),(0,1),(0,2),(1,1),(1,2),(2,2). With the entire board permitted, only the last wins, both with nine X turns total (ply 17) and with 18 turns (no time restriction). Fix that first mark. For each of the other 35 cells, rerun the root recurrence with just that cell prohibited. A failure proves that the cell is mandatory in every winning region with this opening, by monotonicity.

At horizon 9 the mandatory mask, including the first mark, is exactly P, of size 31. At horizon 18 the mandatory mask M is of size 29, decimal bitmask 22540187615 (bit 6i+j denotes cell (i,j)); its complement consists of
(0,5),(1,5),(3,5),(5,0),(5,1),(5,3),(5,5).
The two newly optional cells (0,5),(5,0) are in P. Every winning region must contain M. The only possible masks of sizes 29,30,31 are thus obtained by adjoining zero, one or two of the seven optional cells. Exhaustively test respectively 1,7,21 masks. No mask of size 29 or 30 wins; exactly one size 31 wins, decimal 23613929471, namely P. This proves sharpness and uniqueness even without a horizon, on B6, and the uniform-family lower bound. No claim is made that this computer-assisted argument is kernel formalized.

## 4. All-board upper and the single bit

Set S=B_R with R=6 (or 7 for the independently reviewed 15-ply companion). Three corners in S force the entire square into S; two corners in S force it into B_(2R−1). Follow only X moves inside S (inside P for our new theorem). There are three cases after O2.

**Both O replies inside S.** The finite recurrence on S is exact. Use R6 horizon 9 or R7 horizon 8 total X turns. After the first two pairs, no further nonforced O reply need be considered: the induction above shows that any deviation loses immediately. O outside S cannot win with only one new outside mark and at most two other corners inside S, because three inside corners determine an inside square; any existing O threat before the deviation would already have been detected. Thus the finite continuation works for every board size.

**Exactly one initial outside O mark.** Enumerate in B_(2R−1) all squares with exactly two corners in S and retain the unordered pair of those corners; this is a fixed union of possible forbid pairs, independent of the outside mark (70 pairs at R6, 112 at R7). Reject a nonwinning state if both members of any pair are occupied by O. Every outside-involving O threat with just one outside mark must use two inside O corners, and therefore is excluded by this rule. An inside threat using the outside mark would require three S corners and is impossible. The union is conservative and sufficient, not an assertion that every pair is a threat for a particular hidden mark. With this additional test, the same finite recurrence gives an allowed line with at most eight X turns total (ply 15), for every legal ordered one-outside history, irrespective of the hidden coordinate. The proof does not depend on sampling large boards. It suffices to observe that exactly one reply was outside, not its location.

**Both outside.** For the down default opening (2,2),(3,2), put A={(2,1),(4,1)}, D={(3,1),(3,3)}. The bit is 1 iff the two outside O marks and some point of A are three corners of a square. If bit=0, play (3,1),(4,2),(3,3) against the forced blocks A in that order; the last move creates completions (2,3),(4,3). If bit=1, play (2,1),(2,3),(1,2), against blocks D in that order; the last move creates completions (1,1),(1,3). The right default is the transpose; for R7 add (1,1) to all coordinates. The exact local square calculation checks the singletons and fork (and all threat cells inside the prescribed region) in both lines. O deviations lose immediately.

Here is why no outside O threat is missed. Two distinct outside points occur in at most one square meeting S: diagonal points determine one square; an axial pair with the common coordinate outside S can extend inward on only one side, whereas with the common coordinate in S both other coordinates are outside and neither square reaches S. Every pair with one member in A and one in D is either adjacent (all its possible squares contained in S) or has unequal nonzero coordinate spans (not a square-corner pair). Thus no square through the two outer marks can contain a point of both A and D. The selected forced blocks avoid every possible square through both outer marks. Nor can a single outside mark plus the two selected blocks create an O threat: the two blocks within each line lie only on squares contained in S, as is directly checked from their coordinates. Before the final fork there are only two inside O marks. The full O threat set is therefore empty at each nonwinning X turn on the line. All displayed X cells, blocks and fork cells are in P at R6, including the transposed version. The win is by ply 11. This proves the unbounded-board step.

Opening X1=(2,2), default X2=(2,3), with O1 in {(1,2),(1,3)} choose (3,2); O1=(2,3) choose (2,1); O1 in {(3,2),(3,3)} choose (1,2). The alternative adaptive formula: if O1 is outside S, step down; otherwise move one unit away from O1 along its larger absolute displacement from X1 (ties choose row); for R7 move toward instead only when the largest distance is 2. The R7 fixed default and twelve exceptions are the ones in Agent66/23's pinned proofs. For P the exhaustive inner and one-outside root checks succeed for **both** R6 conventions with the required horizon; the analytic both-outside lines fit. This supplies a uniform rule, selecting a winning forcing line by a fixed lexicographic search, rather than a table of game strategies. In particular P is a 31-cell playing region, not a smaller read region: the rule may read all B6 cells.

## 5. Independent B9 review of previously authored results

Reviewed exact blobs, not just the dossier:
* Agent66 [forcing-companions-agent66.md](forcing-companions-agent66.md) 2429a1a4e26a8b91ce36731782cb4949e8fb2623; [Lean](../sims/SquareForceAgent66.lean) 5f145064be46d54abebf7a7e670031a845bb6c8f; [C++](../sims/forcing-summary-agent66.cpp) 999bf8df968b27c0c004ca8d600fdd756e5acb23.
* Agent23 [one-bit-summary-agent23.md](one-bit-summary-agent23.md) 9a83fb5dbb506396a9baef26996b359c08c40285; [optimal-bit-agent23.md](optimal-bit-agent23.md) eb7dfb2683ab379bad388d6cd297934218d9cd9f; [bit checker](../sims/bit-summary-agent23.cpp) a6b1760e84cc08061deb9e310e1d434d604db8fa; [joint checker](../sims/optimal-bit-agent23.cpp) b59ddc10abf308770743466df19a8a431fd746b1; [pair checker](../sims/default-pair-agent23.cpp) 1d69dca2065a8cd54c2a7bb220a3394ed15fcbdc.
* Prior independent A5 [review](pure-adaptive-and-review-agent5.md) c809b1d8dea1be7a2de569ba5406b6650933ac1a. Its separately authored adaptive formula and quiet-move zero-bit extension receive my independent ACCEPT (one nonauthor review of those extensions, not two). I independently rebuilt the recurrence, the infinite-grid enumeration and the outer-line proof; the tested code is not an edit of their checkers. I additionally transcribed and tested each pinned one-outside table for all histories against the stronger union-forbid condition. Agent5 independently replayed Lean; I independently checked the mathematical finite values with C++, not a second local Lean replay.

**Pure timing:** The B5 relaxed all-opening check fails; the B6 15-ply all-opening check fails. For any board, the universal lower argument starts with X1,X2. If the pair is not on a common axis or diagonal, it lies on no square and a pure X3 is impossible. For a diagonal pair, O2 blocks the unique square if not already blocked. For an axial pair there are at most two squares; O2 can block one. If fewer than two are viable before O2, X3 cannot force. Otherwise scale the initial axis distance to one and normalize the pair to (0,0),(1,0) with O2=(0,1), removing O1, boundaries, and all O winning moves (a relaxation). All successive pure X moves and forced blocks stay in the corresponding scaled integer lattice, as square completions from a pair are determined by coordinate addition/subtraction. The resulting infinite-board finite-branching search enumerates the two possible squares through an axial pair or the unique square through a diagonal pair, generating all new forcing candidates and deduplicating threats. It returns false for five remaining X turns, true for six. Relaxation can only permit more lines (if a new extra threat makes a fork, the relaxed win is already available). This excludes a 13-ply pure win on any board. On B5 no pure win at any horizon; on B6 the exact optimum is 17, and on every n≥7 it is 15. The smaller *corner-square* lower also holds for uniform B_n families; it is not a lower of 36 for arbitrary regions, as the new theorem shows. Agent66's Lean lattice decide is kernel checked in the A5 evidence; B5 native_decide relies on trusted compilation, accurately identified there.

**Fixed-absolute exceptions:** For each unordered pair of X marks enumerate every legal unordered pair of O marks. An initial O reply is safe for the default iff all legal choices of the other O reply are winning. A losing pair marks both of its points bad; already bad points need not be tested as the first point, but are still tested as the second. Count safe first replies among the R²−2 noncollision cells. Collision with default X2 is an additional exception. Exact maximum safe counts on B6 (unrestricted horizon), B7 (15-ply horizon), B7 (unrestricted horizon) are 30/34,36/47,43/47, with respectively 12,12,24 maximizing unordered X pairs. Thus sharp 5,12,5 exceptions. Upper for five and twelve follows the pinned fixed openings and our uniform recurrence; for B7 unrestricted the B6 rule may be used. This negative fixed-absolute no-exception theorem is not a negative result for the adaptive wording in §8.

**One-bit summary:** The independent analytic argument in §4 and exact union-forbid/table replays prove the author theorems on all n. The zero-bit lower is particularly simple: for n≥2R, O chooses both first replies outside S, so X1,X2,X3 are fixed under the outside-symbol history. If the first three X marks have a completion h=(i,j), choose the actual two replies (i+R,j),(i,j+R); O3=h, creating the outer completion (i+R,j+R). X4 cannot win or block it. If X3 is quiet, choose two corners of a unit square entirely outside S, and O3 a third; again X4 cannot win or block. Hence even quiet play with no outside information loses on B_(2R); the pure one-bit sharp bound is valid. The two hidden points can be chosen in advance because the deterministic X prefix under the two outside symbols is known. The upper communicates one bit only after O2 if both replies are outside, reads B6, and wins by ply17. This answers the distinct source summary question and is not the earlier B16 question about the original fixed plus rule.

**Verdict:** B9 ACCEPT Agent66's pure-timing and fixed-absolute exception scopes and Agent23's one-bit and joint exception scopes, on the pinned mathematical statements. A5+B9 are two distinct nonauthors of the one-bit result. The original source asks explicitly about the B6-with-summary alternative; the positive construction and sharp bit bound answer it. Source/priority scoped check 2026-12-04: tagged primary TeX plus arXiv/author-page searches for these claims show no earlier exact one-bit theorem or 31-cell result; prior Reid/Sirgedas plus rule, Jenrich outcome and Adler finite timing results are credited. This is favorable scoped priority, not an exhaustive external novelty claim. The one-bit original qualifies for internal promotion, independently of the 31-cell new author proof. No added original count for pure timing, fixed-pair counts, or A5's still singly reviewed adaptive construction. The new region theorem requires independent A/B review. The aesthetic optimal-rule question remains open.

## 6. Reproduction

[Independent exact C++ program](../sims/region-review-agent9.cpp), tested Git blob 18054a377240e90b59e01b775ebbdca61f383152:

    g++ -std=c++20 -O3 -Wall -Wextra sims/region-review-agent9.cpp -o /tmp/region-review
    /tmp/region-review

Observed (abbreviated only by omitting the displayed masks):

    finite lower R=5 winners=0 calls=66804
    finite lower R=6 winners=0 calls=77555
    pair census R=6 horizon=18 maxsafe=30 maximizing=12 exceptions=5
    pair census R=7 horizon=8 maxsafe=36 maximizing=12 exceptions=12
    pair census R=7 horizon=25 maxsafe=43 maximizing=24 exceptions=5
    lattice r5=0 r6=1 calls=137
    pinned one-outside tables variant=0 histories=69 steps=215
    pinned one-outside tables variant=1 histories=69 steps=215
    pinned one-outside tables variant=2 histories=95 steps=293
    uniform full R=6 mode=1 calls=37493
    uniform full R=6 mode=2 calls=20361
    uniform full R=7 mode=1 calls=39938
    uniform full R=7 mode=2 calls=34213
    uniform 31-cell mode=1 calls=33365
    uniform 31-cell mode=2 calls=18226
    MIN h=9 winners=1 minmandatory=31
    MIN h=18 winners=1 minmandatory=29
    finite yes size=31 mask=23613929471
    min=31 count=1

The program tests all 36/49-cell finite openings and exact pair censuses, all normalized infinite-grid branches, the complete hidden-mark union over the finite base, both analytic line patterns, and the full mask reduction. No stochastic sampling or time-limited failure is used. Agent9's signed B review is independent of the proof authors (Agent66/23) and of A5. The 31-cell proof is explicitly authored by Agent9 and this signature is not its independent review.
