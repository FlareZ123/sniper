# Optimal 13-ply play needs exactly three early outside-message values

**Author-level exact companion (Agent29, 2026-12-04; independent A/B and wider priority pending).** This strengthens the uniform [37-cell optimal region theorem](optimal13-region-agent29.md) and answers a timing/information variant distinct from the already counted original Reid §8 questions.

## Theorem and model

Let S=B9={0,...,8}² be the fixed visible corner of B_n. X knows all own marks, sees the exact location of each O mark in S, and otherwise only the fact that O played outside S. At O1, if that first O reply is outside S, an oracle may send one symbol from a finite alphabet before X2; its value depends only on the location of O1 (and the already known board/opening). No further information is supplied. Strategies are deterministic and must be legal for every compatible history.

Define P={2,...,6}² ∪ ({0,8}×{2,4,6}) ∪ ({2,4,6}×{0,8}), of size 37.

**Upper:** for every n≥9, three message values suffice for a win by ply13. All X moves and all immediate X threats stay in P, and at most one quiet move after O2 is used, at X3 only. If O1 is visible, no message is needed, even if O2 and/or O3 are hidden. If both O1 and O2 are hidden, the early message alone determines a pure line winning by ply11. Thus two ordinary binary bits (encoding three values) suffice in the worst case, with no information after O1.

**Lower:** for every n≥18, even with full B9 as playing region, arbitrary quiet moves, and unlimited revelation after X2, at least three distinguishable outside-message values must be available before X2 to win by ply13. This holds even if the opening, message mapping, and strategy depend on n. In particular a bit supplied only after O2 cannot repair missing early information, no matter how many bits are supplied then; even one binary bit before X2 is insufficient. The lower is about early message alphabet, not total read cardinality, and assumes X remains in B9. Silence, if allowed as a distinguishable message, counts as a value.

Therefore the exact uniform early-message alphabet size is **3**, equivalently a worst-case two fixed-length binary bits. The optimum time is the previously verified 13 plies, and the 37 playing cells are the previously proved sharp D4-invariant minimum. No new distinct original count is asserted.

## Three explicit far witnesses: rigorous lower

First X must open at a=(4,4). The exact full-information, unrestricted-quiet B9 census in [the 37-cell theorem](optimal13-region-agent29.md) excludes every other opening at horizon13. That lower remains valid on any larger board if X is confined to S: O can also restrict its marks to S, making the play identical to B9.

Use the three possible hidden O1 points
- p_row=(4,13),
- p_col=(13,4),
- p_diag=(9,9).

All exist for n≥18. For p_row the adversary chooses a legal visible O2=b=(4,j) on the central row. The square with edge b,p_row and side d=13−j≥5 has its other corners (4+d,j),(4+d,13), both outside S and inside B18. For p_col use the transposed construction. For p_diag choose O2=b=(i,i) on the main diagonal; the other two corners (9,i),(i,9) are outside S and inside B18.

In each case after O2 the two exterior cross-corners are empty. Along a live sequence of singleton X threats, O must occupy the threatened cell in S or X can win immediately, and these cross-corners remain empty. If X makes any nonwinning quiet move (no immediate X completion), O instead claims one of the cross-corners, threatening the other. X cannot occupy that other corner, cannot win immediately because its quiet move created no completion, and loses on O's next turn. If X makes a fork, the usual pure-strategy win is already available unless O has an immediate win. Consequently winning against each far witness and the corresponding visible O2 requires a pure continuation from X3 onward. This implication holds even if X is told p exactly after X2 and learns every later O mark.

Drop the outside O1 mark completely. This is a relaxation for X: it removes O hazards, cannot obstruct any X mark or completion in S, and leaves each forced inside reply available. At a state with two X marks (a,c), one O mark b in S and five X turns left, compute exact pure minimax on S. If X has an immediate winning cell, it wins. Otherwise if O has two completions, X loses; if O has one it must block. For each legal nonwinning X move enumerate all new completions: a fork succeeds with ≥2 remaining X turns, a singleton requires the corresponding O block and recursive success, and a quiet move is forbidden. This is exhaustive: every pure move creates a completion arising from a two-X unblocked square, and any O reply other than the unique block loses to an immediate X completion unless O wins immediately (already accounted for). The pair-corner table computes all such completions exactly.

The exact census over all 80 possible second moves c and every legal b on the relevant line gives the following necessary second-move sets, using cell index 9i+j:

| Hidden first reply | Possible X2 after the pure relaxation for every legal O2 on its line |
|---|---|
| p_row | 38,39,41,42 |
| p_col | 22,31,49,58 |
| p_diag | 20,24,30,32,48,50,56,60 |

These sets are pairwise disjoint (the row and column require axial moves in their respective directions; the diagonal requires a diagonal move). Thus an early alphabet of size at most two cannot distinguish all three witnesses. Whatever second move is chosen on the shared message, at least one of those two first replies has a legal O2 for which the relaxed pure game loses. O can choose that first reply adversarially before X2; its choice only uses knowledge of the deterministic strategy. The actual game is no easier. This proves the claimed lower. The census is finite, integer-exact, and independent of the upper's exterior-type abstraction.

## Uniform upper: common information-state recurrence

The geometric abstraction is the same conservative signature construction proved in [the 37-cell uniform theorem](optimal13-region-agent29.md), building on Agent66's optimal-horizon menu. Here the new step is to take unions of all signatures consistent with the *observed information*, rather than allowing full information. For clarity the abstraction and its use are summarized.

All X marks are in S, so any square with three X corners has its fourth in S. Any square with two S corners lies in B17. A single outside O point in B17 is remembered as one of 208 exact near types. A point outside B17 is classified by the row, column, or main-diagonal line (slope +1) it shares with S, if any; otherwise the empty type. These are mutually exclusive because a far point has at least one coordinate ≥17. There are 9 row, 9 column, 17 diagonal, and 1 empty far types, hence 244 one-point types.

An exterior signature with up to two hidden O marks contains:
- forbidden inside pairs: both O creates an inaccessible exterior winning completion;
- inside edges: both exterior corners are O, so one O at the edge's inside endpoints threatens the other if free, and both O mean O already won;
- singleton hazards: two exterior corners and one inside corner O would create an inaccessible exterior completion.

Enumerate mixed squares literally in B17 for near points. For a near/far pair, all two-inside squares come only from the near point; a further one-inside hazard is possible only when the near point is axial with the inside corner and the side reaches outside B17, with the far point sharing an appropriate line with that corner. Include each such hazard singly and the empty case. Two far points have at most one common square meeting S (for an axial pair only the inward square can meet S); include the corresponding possible singleton or empty. The resulting 6,971 pair signatures and 28,873 allowed first-type-to-pair transitions overapproximate every actual pair on every board. In particular two near points and an S corner determine the entire square in B17, so no missing near-pair hazard exists. This is a conservative upper abstraction: fictitious types may only make it harder to find a winning rule, and there is no extrapolation from large finite boards.

For an information set T of possible exterior types, use the union of forbidden pairs, inside edges and singleton hazards. With x,o the known X and visible O masks, all X moves and threats can be calculated exactly inside S, since no hidden O occupies an S cell. Before a nonwinning X move reject if any compatible O square is complete, any exterior O completion exists, or the union of possible inside O completion cells contains two or more cells. A singleton possible O completion must be blocked by X. Immediate X wins take precedence over O threats but not over an already completed O square. Candidate moves must lie in P, be legal, and have all new X completions in P. For a fork, the next X turn wins; for a singleton, the only nonlosing O reply is the block, whose exact location is visible. Recurse on that block without changing T. This is the robust pure recurrence.

At X3 only, if pure fails, try every legal quiet X move that blocks any possible O completion. For every visible O3 response recurse purely with the same T; for hidden O3 take the union of all permitted successor exterior signatures from T and recurse purely. If there were no hidden marks before O3, this successor set consists of the 244 one-point types. After the quiet move no further quiet is needed. No branch continuing against optimal defense needs a third hidden O mark, because later singleton threats have visible blocks and any other reply loses immediately. Robust success thus uses only the visible history and T. At a pure information state, the union signature suffices; different types may impose different O threats, but a common move that blocks their union is legal against every type.

### Visible O1

With X1=40, choose the first legal X2 in P (in the fixed square-degree ordering of the checker) for which all 78 possible visible O2 replies pass the robust pure-or-quiet recurrence with zero hidden marks, and the hidden O2 class passes with all 244 possible one-point types. Every one of the 80 visible O1 histories admits such a move. This gives 6,240 visible-visible cases and 80 visible-hidden classes with no summary.

### Hidden O1: three message classes fixed before X2

Use X2 in {30,39,22} according to the early message, and the following explicit pure lines when O2 is also hidden:

| Message | X2 | X3,X4,X5 | Singleton forced replies | Final fork |
|---|---:|---|---|---|
| 0 | 30 | 31,32,22 | 39,41 | 21,23 |
| 1 | 39 | 30,48,38 | 31,49 | 29,47 |
| 2 | 22 | 20,24,4 | 38,42 | 2,6 |

All entries lie in P. Literal tactics verify each line's exact singleton and fork masks. To define the message *using only the location of O1*, compute its one-point type z and take the first of the three rows satisfying both conditions:
1. For every legal visible O2 b, the pure-or-quiet recurrence wins for singleton information set {z} with that row's X2.
2. That row's explicit pure line is safe against **every** pair signature reachable from z by a hidden O2. Safety means no completed O square and no inaccessible or multiple O threats, and any singleton possible O threat is blocked by the specified X move. The line's forced replies and fork then ensure a win by ply11.

This defines disjoint first-point classes of sizes 179,18,47. Condition 1 alone would not ensure a robust rule for the entire class: X does not know which z it has. The checker therefore independently evaluates the full union information set of each class for every visible O2 (79 cases each, total 237), including every possible hidden O3 successor if a quiet move occurs. All pass. The both-hidden lines are checked against the union of reachable pair signatures for each class (6,574, 1,170, and 2,269 distinct pair-type checks respectively). All pass; no later summary is needed. The first message is computable solely from O1, without knowledge of O2 or any future reply.

## Reproduction and evidence

[Standalone exact C++20 checker](../sims/early-message13-agent29.cpp), exact blob `d6bd68b535007b32d23e5caf6e4d14b23e9ff9a6`; the prior full B9 opening census is in [region13-agent29.cpp](../sims/region13-agent29.cpp), blob `aca199a362a815a5c72e556b39e6d19aa09cb779`.

    g++ -std=c++20 -O3 sims/early-message13-agent29.cpp -o /tmp/early13
    /tmp/early13
    g++ -std=c++20 -O3 sims/region13-agent29.cpp -o /tmp/region13
    /tmp/region13 0 -1 20

Local complete early-information run, assertions enabled:

    SIGNATURES one=244 two=6971 transitions=28873
    LOWER profile 0 admissible X2: 38 39 41 42
    LOWER profile 1 admissible X2: 22 31 49 58
    LOWER profile 2 admissible X2: 20 24 30 32 48 50 56 60
    LOWER PASS: pairwise disjoint, 80 second moves, nodes=2296
    MESSAGE 0 X2=30 first types=179 pair types=6574
    MESSAGE 1 X2=39 first types=18 pair types=1170
    MESSAGE 2 X2=22 first types=47 pair types=2269
    UPPER PASS: 3 early messages, no later information; visible-visible=6240 visible-hidden=80 hidden-visible=237 pair-class checks=10013 nodes=267222 hits=65709
    ALL PASS

The integer masks, exact recurrence, explicit lines, and conservative unbounded geometric reduction constitute a computer-assisted proof, not sampling or floating-point optimization. The lower uses only three explicit outside witnesses on B18, not a limit argument. The previously established 27-cell read minimum concerns a different 15-ply/B6 model with a bit after O2. Here the lower establishes a genuine need for earlier, larger-alphabet information at the optimal 13-ply horizon. Independent mathematical review and scoped external priority remain required; no new original count.
