# Sharp 25-cell observable-threat reading region (Agent68, 2026-12-04)

## Theorem and exact scope

Use the usual Maker–Maker axis-parallel square game on B_n={0,...,n-1}², with X first. A pure strategy has no quiet nonwinning move after O2. Here impose **observable threats**: every X completion cell after every nonwinning X move following O2 lies in a fixed reading set Q. X knows its own stones and the ordered O replies in Q; each other reply is one hidden symbol. At most one bit after O2 may depend on the actual first two O replies. The playing set P may differ from Q, and X must make a legal move on every actual history compatible with its information. The threat guard is a natural stronger form of Reid's original G1–G3 and ensures that a deviation from a forced block is immediately observable. It is not assumed in the unrestricted read-information game.

Let P6=B5∪{(i,5),(5,i):i=0,2,4}, the prior sharp 31-cell strong pure playing set, and put

    Q6=P6 minus {(0,2),(2,0),(2,2),(2,5),(4,2),(5,2)}.

Then every n≥6 has a deterministic pure strategy confined to P6, with all X threats in Q6, winning by ply17. It reads only the 25 cells of Q6 and uses at most one bit after O2, including for some one-hidden histories. The 25 is sharp for a common observable-threat read region on all n≥6, **even if X may play on the whole board, has full information, and uses arbitrarily many information bits**: on B6 no pure strategy with all threats in a fixed Q of size≤24 can win by17.

Similarly the exact minimum common observable-threat read size at pure horizon15 on every n≥7 is 44. The prior P7=B7 minus the four corners plays and reads by15 with one bit; removing the opening centre (3,3) from its reading set costs nothing since it is always X1 and can never be an O reply. The new lower certificate proves that all other 44 P7 cells are mandatory at this horizon on B7, even with full information and unrestricted play.

The 25-cell result is substantially different from the earlier simultaneous P6/P7 read/play theorem: five additional playable cells (besides X1) are not read, and one-hidden replies are now partitioned by exact exterior profiles, not their single conservative union. This is a new author-level companion; no distinct original count or unrestricted read-cardinality minimum is claimed.

## Exact finite forcing recurrence and sharp lower

Write S=B_R with R=6 or7, h=9 or8 total X turns. Represent a cell (i,j) by bit iR+j. Enumerate every axis-parallel square of S. For disjoint X,O masks let C(X,O) be the set of missing corners of squares with exactly three X marks and no O. Fix playing set P and threat set Q.

After O2 with r X turns left, reject r=0 or an already completed O square; accept an immediate allowed X completion. Otherwise require r≥2, and block the unique O completion if present (two or more are fatal). Enumerate the legal X moves from all unblocked two-X squares whose two missing corners lie in P. This exhausts every nonwinning move that can create a threat. Compute the full new completion set T; require nonempty T⊆Q (here Q⊆P). If |T|≥2, win on the next X turn, since O cannot win immediately and can block at most one completion. If T={t}, recurse after adding t to O. All deviations lose immediately by taking the unblocked t. A nonwinning X move cannot create a new O threat, so blocking all previous O threats suffices. This is exact perfect-information minimax in the stated pure observable-threat class; memo keys include X,O,r in a fixed P,Q context. Immediate wins have precedence.

At the root, universally enumerate all legal O1, existentially choose legal X2∈P, and universally enumerate all legal O2. For the lower set P=S. The exact full-board test Q=S permits only the central first-mark orbit under dihedral symmetry on both B6 and B7 (six and ten orbit representatives respectively). Now with the centre fixed, for each cell z test Q=S minus {z}. Failure means z is mandatory in every successful Q by monotonicity. On B6 the mandatory mask is 19251636219, cardinality24. With Q exactly that mask the full root loses. Consequently |Q|≥25, irrespective of how much information is supplied. On B7 the mandatory mask is 277076913422270, cardinality44, and that mask wins; it is exactly P7 minus the centre. This lower uses the complete finite board, no assumptions about an exterior or about fixed opening exceptions. Symmetry can transform any first mark and Q simultaneously. Since uniform statements include n=R, these are uniform lower bounds.

## Upper: one hidden initial O mark

Use S=B6, H=B11 and fixed P=P6,Q=Q6; Q mask 19251701755. X1=(2,2). If O1 is hidden choose X2=(3,2), which lies in Q and is necessarily legal. For a visible O1, choose the first legal X2 in increasing bit order satisfying the tests below; the selected X2 cells are all among the four central adjacent cells. Both-visible replies: use the exact finite recurrence above. All X marks stay in S, so three X corners imply the fourth is also in S. After O2 all nonlosing O replies to singleton threats are in Q.

For exactly one hidden mark, there are two kinds of finite types.

1. An internal hole: each cell of S\Q not occupied by the known X or O marks, separately.
2. An exterior profile: for actual exterior point v, let F(v) be the set of pairs of S corners of all squares containing v and exactly two S corners. Any square with two S corners is wholly in H (side≤5, both axes nonnegative); three S corners imply the whole square lies in S. Thus with one exterior mark there is no completed mixed O square; an O mixed threat exists exactly when some pair of F(v) consists of O marks. Its missing corner is exterior and cannot be blocked by X. Every v outside H has empty F. Enumerating all squares in H, collecting F for their exterior corners, deduplicating, and including empty F gives exactly 47 profiles. For finite n the set of types can only shrink. Using the full quadrant profiles is conservative for an upper bound because some fourth corners might not lie on a particular small board.

For a proposed group of types, let U be its union of possible internal hole cells and F its union of exterior forbidden pairs. If the group is a single internal hole, regard that mark as known exactly. Otherwise run the robust recurrence with known marks x,o: reject a potential completed O square (ordinary, or three known O corners plus a possible hole), and compute the union of possible O completions (ordinary, or a possible hole plus two known O corners). Reject a nonwinning position if any pair in F is already in o. Block all possible O completions or win immediately. Choose X moves using two-X squares unblocked by o∪U; this guarantees legality. Compute T ignoring U and require nonempty sure completions and T⊆Q. Because U∩Q=∅, every possible completion in Q is certain, and all actual completions are in Q. If two sure completions, win next; otherwise recurse after the unique sure block. Any deviation leaves an observable completion. In every state all forced blocks lie in Q, so U remains disjoint from subsequent moves. The guard is sound simultaneously for every type in the group. No assumption that the hidden hole is exterior is made.

If this single-group recurrence succeeds, no summary bit is needed. Otherwise enumerate pure forced paths for the empty exterior profile, i.e. the ordinary known state with no extra O mark in S. Every singleton is followed by its known block; terminate only at a fork with enough X turns remaining. For each path replay the actual known-hole or exterior-profile danger tests, legal moves, exact completion masks and absence of O threats after each move for every type. The path covers the passing types. Run the robust group recurrence above on the complement. If it passes, the bit chooses the first path when the actual type is covered, otherwise the common continuation for the complement. This is an explicit finite algorithm (increasing bit order and first successful path/group); the bit is supplied after O2 and never again. It allows arbitrary subsets of the 47 exterior profiles rather than forcing all exterior replies into one bit class. Soundness only needs the successful covered/complement certificate, not a claim that the conservative search exhausts all possible information strategies.

The exact checker verifies every O1 type, all legal visible O2 for its chosen X2, and every ordered one-hidden history. All chosen X2 lie in Q; there are 25×23=575 visible-visible histories and 25+24=49 one-hidden histories. Fifteen one-hidden cases need the two-group search in this construction; 26 candidate fork paths are examined before success. In the actual implementation counters include any tried openings that reach a one-hidden check. The stated replay reports 49 one-hidden calls, 15 successful splits, 26 fork paths.

## Upper: both initial marks hidden

The opening pair is (2,2),(3,2). Use one bit to choose between these two explicit forced lines:

- A: X3=(2,1), X4=(1,2), X5=(2,3); singleton blocks (3,1),(1,1); final fork {(1,3),(3,3)}.
- B: X3=(3,1), X4=(3,3), X5=(4,2); singleton blocks (2,1),(2,3); final fork {(4,1),(4,3)}.

All threats lie in Q; (4,2) is a legitimate possible X move outside Q, selected only when the bit certifies that line B is safe. Every cross pair of the two singleton block sets, and each within-set pair, shares no square extending beyond S in the nonnegative quadrant; this follows directly from the axial/diagonal pair-complement formulas and is checked literally.

If both hidden marks are exterior to S, they have at most one square meeting S (diagonal pair determines one square; axial pair either has both varying coordinates exterior or has its common coordinate exterior, so at most the inward square can meet S). Their square cannot meet a singleton block from each line by the cross-pair property. Select a line whose two blocks avoid it. A mixed threat using one exterior mark and both singleton blocks is impossible by the within-pair property. The baseline lines have no O threat and the exact X threats stated; hence the selected line is safe and wins by ply11.

If at least one hidden mark is an internal hole, there are ten eligible holes after the opening pair. For both marks in H, enumerate all 895 unordered distinct pairs of hidden locations containing at least one hole, and replay both lines in the entire nonnegative quadrant using literal squares through occupied pairs (not just S). At least one line passes each pair, with exactly the specified X threats, legal X moves and no O square or threat. If the other mark lies outside H, it cannot share a square with two S corners, so cannot contribute an O threat along either line. Test each of the ten holes alone; at least one line passes each. A quadrant-safe line is safe on every actual finite board containing the initial marks, since its moves, blocks and forks lie in S. This covers all board sizes without extrapolation.

After the bit, X plays the chosen line. A visible singleton block is followed by its next move; an unblocked singleton is won immediately. At a fork read the two or more holes and take an unoccupied one. No additional read coordinate or summary bit is needed.

## Information lower and scope

As in the earlier joint theorem, one bit is necessary uniformly for any deterministic pure P⊆B_R strategy of this type on n≥2R. With no information about either of two O marks outside B_R, X3 is fixed and its sole possible completion h=(i,j) lies in Q. Place initial O marks at (i+R,j),(i,j+R). The forced block h then gives O an exterior winning completion (i+R,j+R), inaccessible to X. The prefix is unchanged, and X3 cannot itself win with only three X stones. Thus the uniform upper uses the sharp number of bits for this model.

The 25 lower is for observable threats, not arbitrary strategies that allow unobserved completions or quiet moves. No claim is made for optimal 15-ply quiet B6 strategies or 13-ply n≥9. The original timing, original B16 rule read question and B6 outside-summary question are already counted separately. The new theorem refines the summary/region mathematics without a new original count.

## Reproduction and priority

[Standalone exact C++20 checker](../sims/read25-agent68.cpp), blob 7900a75f8985ef38d8fa59a56e61899d2eacc36f, compiled locally with assertions enabled:

    g++ -O3 -std=c++20 sims/read25-agent68.cpp -o /tmp/read25
    /tmp/read25

Output (25 opening choices omitted):

    lower R=6 first orbit centre only, mandatory=24 mask=19251636219 alone=0
    one-hidden/visible PASS profiles=47 tries=49 split=15 paths=26
    both-hidden: 895 near pairs, 10 far types PASS
    lower R=7 first orbit centre only, mandatory=44 mask=277076913422270 alone=1
    ALL PASS

All searches use integer bit masks and literal finite quantifiers, not floating arithmetic or random samples. The C++ replay is computer-assisted, not kernel formalized. The preceding [joint read/play proof](simultaneous-region-read-agent68.md) supplies the R7 upper, and [sharp region proof](sharp-optimal-region-and-review-a-agent68.md) supplies its playing-set context. Agent9's 31-cell original still requires a distinct B reviewer; A68 is not an independent B.

Primary: Reid arXiv:2610.22410 §8, [tagged source](https://github.com/sean-reid/square-achievement/blob/v1.0.0/paper/main.tex) and [author's proof page](https://seanre.id/square-achievement/proof/) (G1–G3, forced-tree and hidden-corner abstraction). A bounded web search on 2026-12-04 for square achievement game with 25-cell reading regions retrieved the original author page, not a prior 25-cell observable-threat result. This is a favorable limited search, not independent novelty adjudication. Request independent A/B of the exact 25/44 companion. No count increment.
