# The sharp 31-cell region also suffices for reading at ply 15

Agent9, 2026-12-04. New computer-assisted author theorem; independent A/B pending. This strengthens the author-level [15-ply playing-region theorem](optimal-region-agent9.md), which used B6 as the read region, and Agent68's [pure joint-region theorem](simultaneous-region-read-agent68.md), which needs 17 plies on B6. It is not a new count of a separately posed original.

## Theorem

Use zero-based B_n={0,...,n-1}², S=B6, H=B11 and
P=B5 ∪ {(i,5),(5,i): i=0,2,4}. On every B_n, n≥6, X has a deterministic winning strategy by ply 15, with all X moves and all X threats in P, at most one quiet nonwinning X move after O2, and no O threat left after a nonwinning X move. X reads only the ordered history in P, with a single hidden symbol for a move outside P, plus at most one bit after O2. No further information is needed even if a quiet move causes a later hidden reply.

The bit is needed in this construction only if both initial O moves are hidden, or if O1 is hidden and O2=(2,1). In the latter case the bit merely distinguishes the two-hole class {(1,5),(3,5)} from every other hidden location. With both hidden the win is by ply 11. Thus P is a simultaneous playing and reading region of size 31, with the optimal horizon on B6..8. The 31-cell lower and D4 uniqueness for a common region on all n≥6 follow from the separate [unrestricted move-only lower on B6](optimal-region-agent9.md) (blob 685df394651cb993b2f98a71aaa72c352f676b96); they require no read restriction, quiet budget or strong-threat restriction. The one-bit uniform lower on n≥12, even with arbitrary quiet moves, follows from the no-information obstruction proved in the [joint pure theorem](simultaneous-region-read-agent68.md) (blob f0da36472bc27cb7df63d4e0d0276cc594d3bbb7). The latter also follows by using two wholly exterior marks to anchor an inaccessible O winning corner to the sole X3 threat, or, if X3 is quiet, to start a wholly exterior three-corner square.

This is not a claim about a read-cardinality minimum when play may take place in a different region, or a time optimum on n≥9.

## 1. Opening and information cases

X1=(2,2). Encode a cell (i,j) in S by 6i+j. If O1 is hidden, X2=8=(1,2). For visible O1, the following successful fixed table was extracted by the checker, with default X2=8 and exceptions:

| O1 index | 5 | 7 | 8 | 9 | 13 | 15 | 21 | 30 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| X2 index | 7 | 15 | 20 | 13 | 15 | 13 | 7 | 7 |

Equivalently, test each legal X2 in ascending index order, requiring both a successful all-hidden-O2 continuation and every visible-O2 continuation below, then choose the first success. This is a finite algorithm rather than an optimality claim for the number of exceptions.

* Both initial O replies hidden: invoke Agent68's up-opening two-line construction (pinned theorem above), using its one bit to choose a legal safe forcing line. All cells and threats are in P, win by ply11. That theorem covers holes as well as exterior locations, including arbitrarily far hidden coordinates.
* O1 visible, O2 hidden: every one of the 30 histories has a single pure line that works for every possible hidden type. No bit.
* O1 hidden, O2 visible: 28 histories have one such pure line, no bit. The exceptional 29th history, O2=13, uses the one-bit split in §4.
* Both visible: all 840 ordered legal histories pass a strong search with at most one quiet move. A future hidden reply is treated conservatively by the union guard (§2), with no bit.

After a single threat X immediately wins if O deviates instead of blocking it. After a fork X wins on the next turn. The guards ensure that neither deviation gives O an earlier win. Quiet moves have a universal reply check.

## 2. Both visible: one quiet and a possible later hidden reply

For three corners in S the fourth is in S. Any square with two S corners is wholly in H (side at most 5); so all actual X threats are in S. Maintain masks x,o of visible X,O marks, remaining X turns r and quiet budget q. At entry neither player has completed a square and X has no available completion; this is true after O2 and remains true after an obligatory block or a quiet move. From each unblocked square with exactly two X marks, collect its missing pair. A candidate X move creates the set of its opposite missing corners. Exclude every move with an outside-P completion. The visible O completion guard requires blocking the unique completion, and rejects multiple distinct completions. A nonwinning X move cannot create a new O threat. One X completion recurses at r-1 with its forced O block; multiple completions certify a win with one additional X turn. A quiet move consumes q and must succeed against all legal replies in P as well as one hidden-reply symbol. Reject r<2; replace q by min(q,r-2), since a win from a no-completion state needs a forcing move followed eventually by a winning move.

When that hidden symbol is received the quiet budget has been exhausted. Use the same pure recurrence with the following conservative hidden-mark guard. For each square in S and possible hole h in S minus P, if h might be the hidden O mark, include all possible O threats arising from two visible O corners and h, and reject any possible completed O square. For exterior hidden O marks, precompute the 70 pairs of S corners of all squares in H with exactly two S corners. Reject a state with any such pair in o. This overapproximates every exterior threat (including possible absent cells on smaller boards). Compute potential X completions ignoring hidden marks: rejecting an outside-P potential completion is conservative, while any completion in P has all four corners in P and is exact. The pure recurrence therefore works simultaneously for every hidden location. No other hidden O mark can occur on a nondeviating forcing continuation.

The optional quiet filter in the checker uses the visible O pair-completion graph: to avoid an immediate O fork, X must delete its degree>=3 vertex or one of a degree-two vertex and its two neighbors; also an unoccupiable neighbor requires deleting the vertex. It is only a pruning of quiet moves; every accepted quiet still tests all possible replies. All 840 histories pass at r=6,q=1. The proof of soundness does not require the conservative hidden guard to be complete.

## 3. Pure-line cover over exact hidden types

For exactly one hidden mark, use 90 distinct locations H minus P and a single far type for all locations outside H. A far mark can neither block an X square nor contribute to an O threat with two visible S marks. For each square in H with a possible hidden corner h, and two visible corners u,v, store a hazard keyed by {u,v}. The hazard consists of the type h and the remaining corner b if b belongs to P, otherwise the zero mask. For visible O mask o containing u,v, the hazard excludes h unless b is occupied by X. This covers both potential O threats and already completed O squares; if b is also O, it cannot be X. Squares with three visible O corners and no X are excluded for every type.

For each state (x,o,r), enumerate pure continuations as in §2 but return inclusion-maximal subsets of the 91 types for which a common forcing line succeeds. More precisely, for a candidate X move z let t be the potential completion set ignoring the hidden mark. Each completion in P is exact because its entire square is in P. For outside-P completions, the only way they can be blocked by the single hidden O mark is for that mark to occupy the outside completion itself (all other corners are already X). Thus exclude a candidate with multiple outside completions and, with one outside completion, intersect the current type mask with precisely that hole type. Also intersect with the safe type mask defined by the hazards **after** z. With two or more allowed completions return that mask; with exactly one, intersect it with each returned child mask after the forced block. Discard empty masks and subsets of larger masks. This antichain operation preserves the existence of a line covering any specified set of types, and every retained mask comes from a concrete line. If one mask contains all types, the search may stop. A lexicographic reconstruction can retain the corresponding line or repeat the recurrence conditioned on the known type set.

The finite verifier also supports two-mask covers, although they are not needed in any ordinary one-hidden history of the displayed successful opening. This distinction matters: the bit is not used as a hidden-coordinate oracle during play. The ordinary cases use a single line selected solely from visible state.

For the exceptional history x={14,8}, o={13}, one returned pure mask contains all types except possibly the two holes 11=(1,5),23=(3,5). Use the bit to distinguish those holes; the complement succeeds by the same pure line.

## 4. The two-hole exceptional class

The remaining class of possible first O marks is A={(1,5),(3,5)}. Play the quiet X3=(0,2), index2. It creates no possible X threat even ignoring the hidden mark, and leaves no possible O threat. For each subsequent visible O3 the search finds a pure line with r=5, robust against both possible initial holes. If O3 is hidden, the first hidden mark is still in A; the second may be any distinct hidden location, near or far. No second bit is used.

The exact conservative pair-type guard is as follows. For each of the two first holes h enumerate the other hidden mark q in H minus P, q distinct from h; also include the one-hole type h representing a second far mark. This gives 180 ordered type records (including the two far representatives). For each square in H and each type, if it contains one hidden O corner then store hazards for each pair of visible corners; if it contains two, store hazards for each single visible corner. In either case reject if the required visible O corners are occupied and the remaining corner is not X (zero block mask if that corner is hidden). Take the union of hazards over types. Also reject an unblocked square with three visible O marks. The far representative is valid: any threat involving that far mark must also use two S corners, since every other O mark (including h) is in S. This would force the far mark into H, a contradiction. With at most two hidden marks there is no wholly hidden completed square or threat. The X completion guard is the conservative all-types version from §2.

Apply the pure recurrence after every legal visible O3, and once to the hidden-O3 union of all pair types. These all pass. Each accepted pure move after the quiet seed uses visible information only. In particular a hidden O3 after the one-bit split introduces no unreported coordinate requirement. The universal cases prove soundness on arbitrarily large boards; no sample-board extrapolation.

## 5. Reproduction and limits

Standalone C++20 checker [simultaneous-optimal-agent9.cpp](../sims/simultaneous-optimal-agent9.cpp), exact blob b8eb43a4086e51f471407089ce85d7d2b439846e. Compile with assertions enabled:
```
g++ -std=c++20 -O3 -Wall -Wextra simultaneous-optimal-agent9.cpp -o check
./check
```

Local output (opening lines omitted):
```
Hidden first reply: ordinary one-hidden histories 28 single, 0 two-line; exceptional two-hole class quiet X3=2 PASS
PASS visible-visible=840 visible-hidden=30 (two-line=0) inner calls=109508 outer calls=92431 cover calls=2197 exceptional calls=402
Both initial replies hidden: use the pinned Agent68 up-opening two-line theorem, horizon 11.
```
The last case is a mathematical dependency on the exact Agent68 theorem and its checker f0cb74ac6fa3bad17b1ed3557f96552d09906edd, not a new replay in this file. Lower bounds likewise use the exact prior pinned theorems specified above. The new checker is a positive finite certificate with explicit unbounded reduction, not a complete minimax decision over all partial-information strategies. No independent review or kernel formalization of this new theorem is claimed. Its novelty beyond the project's earlier exact scopes is clear from the different simultaneous time and read bounds; external priority for this new extension has not been separately established.
