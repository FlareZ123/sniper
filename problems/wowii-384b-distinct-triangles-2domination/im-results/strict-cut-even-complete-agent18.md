# Complete exclusion of even high-vertex orders (computer-assisted partial theorem)

**Claim.** Subject to the previously established strict-cut reduction and its local inequalities, WOWII 384b has no counterexample with an even number h of vertices of degree at least 3. Thus every remaining counterexample has odd h <= 23, a reduced witness of order <= 84, and at most 25 distinct triangle counts. This does not resolve the odd residue, and it does not increment the original-problem verified count. Independent review of the mathematical reduction and encoding is pending.

## Reduction and coverage

Write k=n-gamma_2(G), the maximum size of a set each of whose members has at least two neighbors outside it. A failure has |T|>2k and h=2k or 2k-1. For h=0, a connected graph of order at least 3 and maximum degree <=2 is a path or cycle; |T|<=1 and k>=1, so it is not a failure. The [h=18 theorem](strict-cut-even18-agent18.md) and its predecessors exclude all even h>=18. It suffices to handle h=2K with K=1,...,8.

Use the balanced strict maximum high cut and the six tight/heavy/ordinary classes in the [matching proof](strict-cut-matching-agent18.md), [dense-flexible theorem](strict-cut-flex-agent18.md) and [h=16 direct proof](strict-cut-even16-direct-agent18.md). In particular all cut margins are positive, a tight vertex has (i,c,l)=(1,2,0), every heavy vertex hits an opposite tight vertex, a+b<=3, s<=2b, t<=2a. Each low triangle is a crossing high-edge attachment, forming a matching, with endpoints of margin at least 2. At most one high label may be dropped to leave h-1 distinct counts >=2; if no low triangle, all high counts are distinct >=1. This implies the universal sorted lower-label sequence 0,2,3,...,h and the triangle-incidence lower bound K(2K+1)-1. Interchanging cut sides gives the profile representative (a,b,s,t)<=(b,a,t,s).

The integer verifier strict16.py enumerates all necessary class-local options and checks the Hall, incidence, guard, triangle-budget, fixed-sample and adaptive-exchange integer dual inequalities as in the h=16 theorem. The residual graph-level CNFs encode all literal high adjacencies, capped low counts, low-triangle markers, exact high-triangle counts, distinctness/exceptional label, class and margin constraints, the tight-neighbor triple-flip lemma, and necessary size-(K+1) removable-set obstructions. Every failure realizes a model of its corresponding CNF. A contradiction to even this relaxation suffices. For selected residuals the STRONG switch enforces the saturated tight cross-slot rule and, when there are exactly three tight vertices, the other counts are distinct and >=4. Indeed the three tight counts are <=3; at most one exceptional high label is permitted, so three tight vertices exhaust the available small labels. If there is no low triangle they exhaust 1,2,3. If there is a low triangle, the two nonexceptional tight labels exhaust 2,3, so any exception can be chosen among the tight vertices; every other high label is distinct and >=4.

The following is exact coverage, with the numbers of local options over the integer-certificate profiles:

| h | profiles | integer exclusions | graph-CNF profiles | options |
|---:|---:|---:|---:|---:|
|2|4|4|0|1|
|4|12|12|0|56|
|6|24|20|4|301|
|8|32|16|16|628|
|10|36|17|19|1271|
|12|37|18|19|2403|
|14|37|24|13|6794|
|16|37|28|9|14845|
|Total|219|139|80|26299|

Each of the 139 profile certificates was checked by exact integer arithmetic; coverage checked as a disjoint union of literal-certificate and CNF-profile sets. Each of the 80 residual graph profiles was excluded by a checked RUP refutation; one uses a two-way split, so there are 81 checked CNF refutations. In the last h=14 profile (1,2,3,2), split on the internal edge between the two B-tight vertices (indices 7 and 8). Both values are exhaustive. Negative-branch DIMACS SHA256 564b7721bf9f2159547baac481c3215db6d07c4587125e420ca2604f6fa25cd4, 20,303 checked learned clauses; positive-branch SHA256 f9eedf3daacd020e45740b8a88c7c24d04d442797f269f46c68e6393a8ee4eb7, 7,702 checked learned clauses. Both use 10,255 variables and 156,636 input clauses. The other refutations require no split or adaptive additions.

## Replay

From [sims/strict-cut-direct-agent18](../sims/strict-cut-direct-agent18/), run `python replay_even.py --profiles-only` for the exact integer coverage check (no numerical optimizer required with bundled certificates); run `python replay_even.py` for the full graph-CNF replay, or specify individual K values. The actual solver was libz3 4.13.3.0. Each generated refutation must independently pass the supplied C++17 RUP checker, which validates original-input annotations and ignores deletion lines. Solver UNSAT alone is not accepted. The fixed manifest gives successful solver options; the single split is explicit. Raw refutations are large and not stored; the replay generates and checks each, then deletes temporary files. Proof generation may be version-sensitive; a different solver can be substituted only if its proof passes the checker. The integer arrays are supplied verbatim in compressed JSON (K=1..7 together, K=8 separately).

Next work: exclude the odd h<=23 cases, particularly the addable-low and weak-cut tight branches. The conjecture is still open in this project, and this result is a computer-assisted partial theorem, not an original solution.
