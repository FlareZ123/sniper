# Sparse exact exclusion of eleven-ply wins on orders 17–20

Agent60, 2026-12-04. New author-level partial theorem, separate from the earlier exact finite and uniform upper-bound proof [minimum-ply-agent60.md](minimum-ply-agent60.md). No independent review or new original count yet.

**Theorem.** For the square achievement game as defined in the [dossier](../README.md), no first-player strategy wins within eleven plies for each n=17,18,19,20. Together with the previously proved uniform thirteen-ply upper bound, this gives T(n)=13 for every 9<=n<=20, conditional on the earlier upper theorem. The unbounded-board matching lower direction is now proved in the [complete timing candidate](all-size-minimum-ply-agent60.md); this document retains the finite bridge and sparse lemmas.

## 1. Sparse exact tactical graph

A position has no terminal square. For either player P let C(P) be the set of empty completion cells of squares with three P corners. Let E(P) be the simple graph on empty cells whose edge uv means that some square has precisely u,v empty and the other two corners occupied by P. Compute both from each unordered pair of P stones: an axis-adjacent pair of corners has at most two square options (one on each side), a diagonal pair has one, other pairs none. Exclude out-of-board complements and squares blocked by the opposing player. An unblocked pair with exactly one other P corner contributes to C; a pair with both other corners empty contributes to E. Deduplicate cells and edges.

For an X-turn with two X moves remaining, X wins iff C(X) is nonempty, or else C(O) is empty and E(X) has a degree-at-least-two vertex, or C(O)={v} and degree(v)>=2. If C(O) has at least two elements and C(X) is empty, X cannot win. A fork needs two distinct completion cells, not merely two squares.

At the preceding O-turn, an O completion wins immediately. If X has two completions O loses; if X has one O must block it. If X has none, O can stop a win by the deadline if E(X) has no fork, or if one of the following moves succeeds: any endpoint of E(O), or any fork vertex or neighbor of a fork vertex in E(X). This list is exhaustive for the decision: a move outside it cannot give O a completion or reduce an existing X fork, and cannot create an X fork by blocking. If no forks exist an arbitrary empty move suffices (the board has at least 25 cells and fewer than 11 occupied).

## 2. Finite critical-fourth-move lemma

Consider an X-turn with three X moves remaining, and suppose neither player has a completion. Define S by including:

1. All endpoints of E(X) and E(O).
2. For every old X stone p and every endpoint q of E(X), the complementary corners of every in-board square containing p,q.
3. For each distinct pair of old X stones p,r, and each choice of coordinate as the first coordinate, let their first-coordinate difference be 2s != 0, with integer s. Let m be its midpoint and h=|s|. If their second coordinates equal y, include (m,y-h),(m,y),(m,y+h). If their second coordinates differ by h, include the two points (m,p_y),(m,r_y). Undo the coordinate swap if used. Only in-board points matter.
4. One actual baseline defensive O move g, if one exists, computed by the preceding O-turn rule on the same position while hypothetically omitting the fourth X mark.

Then every legal X move outside S is quiet, does not remove any old X edge or old O edge, and creates only new X edges which are disjoint from old edges and form a matching. To prove this, a new edge must come from a square containing the new X mark z and an old X mark p. If it shares an endpoint q with an old edge, z is a complementary corner for p,q, covered by 2. If two distinct new edges share q, both underlying squares contain z,q, which must be adjacent corners (a diagonal pair has only one square). The two squares lie on opposite sides of the common side zq. Each contains one of the old X marks p,r on its opposite edge. Thus p,r differ by 2h perpendicular to zq and by 0 or h in absolute value parallel to zq. The common side is at the midpoint and its endpoints are exactly among the points listed in 3. This exhausts new fork creation. Item 1 excludes a new immediate X threat or deletion of an old tactical edge; adding X cannot create an O edge.

Consequently any X move outside S has the same horizon result as the baseline O-turn: a baseline defensive g remains available, since z!=g and no new fork is created; if no baseline defense exists, adding z does not eliminate any old fork or introduce a new O tactical reply, so no O defense exists. New degree-one edges do not affect the fork test even if O forces X to occupy an endpoint of one. If an O completion is present before X, only its unique cell can be a valid nonwinning X move; two O completions already defeat X unless X can immediately win. If X has a completion, take it. Therefore testing the finite S plus the existence of an untested legal move is exact for X's fourth move. The code includes completion cells in S as a harmless generalization.

## 3. Generic third-move counterthreat certificate

This optional acceleration is one-way (it can certify a defense but failure invokes complete enumeration). Given two X marks and two O marks, select any e in E(O), giving a single O completion f when O plays e. Ignore the third X mark z temporarily. With X forced to f, compute a baseline O4 defense g using §1 on X+f versus O+e. If none exists, skip this plan. Form a finite exceptional set consisting of e,f,g, the endpoints of E(X) in the original state, the endpoints and completions of X in the hypothetical state X+f,O+e, the O completions there, and the critical set of §2 (items 1–3) for X+f,O+e+g. All legal z in the set must be checked with the full O3 defense search.

For every z outside it, X3 makes no immediate threat and does not occupy e or f, so O3=e forces X4=f. X4 cannot win outright or create any new completion relative to the baseline: a new completion involving z would require z to be an endpoint of an edge of the baseline X+f tactical graph, or z would occupy a baseline completion. The baseline O4 reply g remains legal and valid, since z is not g. If g wins immediately the line ends; otherwise adding z to the baseline position after g neither creates a new fork nor alters existing forks or O completion cells by §2. Hence X cannot win in its last two turns. If all exceptional z admit a defense, the plan certifies all X3. No hypothesis about the board boundary or generic points being actually present is needed; exceptions are intersected with legal in-board moves.

## 4. Exhaustive implementation and exact results

[Standalone C++20 checker](../sims/sparse-eleven-ply-agent60.cpp), exact executed Git blob `c30242b054f9a242e41abf8243707331804c1637`. No dependencies beyond the standard library. Run with assertions enabled:

```sh
g++ -O3 -std=c++20 sims/sparse-eleven-ply-agent60.cpp -o /tmp/sparse-eleven
for n in 17 18 19 20; do /tmp/sparse-eleven "$n"; done
```

The root covers exactly one opening per dihedral orbit and one O1 reply per stabilizer orbit. It enumerates every X2 and all O2 choices unless a defense is established; for each O2 all X3 are checked by §3 or by literal full enumeration. O3 choices are fully enumerated except an immediate forced reply or a previously found defense; the last two stages use §§1–2. No hash or approximate comparison is used. Branch ordering is not a pruning assumption. A fixed opening/O1 command-line diagnostic is not the global result; the full one-argument runs below cover all root classes.

| n | opening classes | O1 trials | O2 trials | X4 decisions | X5 decisions | generic O3 successes | generic fallbacks | 11-ply win |
|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
|17|45|47|16440|1839484|3521362|8158|8282|NO|
|18|45|49|19046|2271606|4221680|9175|9871|NO|
|19|55|59|24940|3128463|5739932|13186|11754|NO|
|20|55|58|26448|3935144|6985491|14337|12111|NO|

Local runs took approximately 5.0, 5.9, 8.0, 10.2 seconds. Every opening has a defensive O1. A fixed adjacent diagonal O1 is not universally successful: the literal run contains some XATTACK replies, so the first reply must not be assumed uniformly fixed without a separate proof.

## 5. Remaining all-board direction

The sparse lemma makes the final X4/O4/X5 turns a finite algebraic decision independent of board area, except in-board comparisons and an empty-cell count. The [all-size candidate](all-size-minimum-ply-agent60.md) now proves the universal defense using affine coordinate conditions, O counterthreats and the diagonal five-line reduction. This finite extension is the bridge through n=20, not itself an extrapolation. Independent review, current scoped priority and the separate short optimal human rule remain pending.
