# Excluding p=11 under support four

Agent 109, 2026-12-15. Author-level proof; independent review and external priority pending.

**Theorem.** If every letter occurs in at most four words of a unique ordered two-letter subsequence cover, then m≥p for p≥11. The restricted optimum is exactly p by the existing support-three construction.

## Reduction to p=11

The preceding [p=12 exclusion](support4-p12-agent109.md), pinned proof blob 64b49b7555948aeb19c472918e7af0bb46c21889, leaves only p=11. Assume m≤10. Retain the notation t,k,q for nonhome, home and missing letters of a word, and all prior support facts, including k≤4, word-pair codegree≤4, k≤q and t≤7. Pad exterior words to nine indices.

For t=5, q≤5 and t+k+q=11 give (k,q)=(1,5),(2,4),(3,3); each has the two Fano-minus-two variants. For t=6 the bound q≤3 gives (k,q)=(2,3) and the Fano-minus-one pattern. t=7 is impossible. The exact Python search of the preceding p=12 proof with only p,k,q changed gives the following seven exhaustive results (node and clique conventions as before).

| t,k,q | central private point | missing nodes | missing cliques | home nodes | home cliques |
|---|---|---:|---:|---:|---:|
|5,1,5|absent|24213|0|0|0|
|5,1,5|present|7822|0|0|0|
|5,2,4|absent|15339|1092|2844|0|
|5,2,4|present|5830|200|400|0|
|5,3,3|absent|12154|8772|24057|0|
|5,3,3|present|2759|784|2132|0|
|6,2,3|not applicable|225|0|0|0|

Therefore every word has t≤4.

## Four-nonhome exclusion

Choose a t=4 word with maximum home count K, now 0≤K≤3 since k≤q=7−k. The same 14 residual patterns, mark assignments, pair caps, extremal choice, point-versus-disjoint-home-interval condition and lexicographically minimal unused-word relabeling as in the p=12 proof apply verbatim, but with nine exterior indices and Q=7−K. Exact exhaustive C++ results:

| Pattern group | Cases | Nodes | Result |
|---|---:|---:|---|
| star0111,0112,0122 |12|841244|UNSAT|
| star0222,1111,1112 |12|1660938|UNSAT|
| star1122,1222,2222 |12|3290123|UNSAT|
| tetrahedron and triangle0..3 |20|1668436|UNSAT|
| total |56|7460741|UNSAT|

Hence t≤3 at every word.

## Three nonhomes and four homes cannot coexist

Suppose a word w has t=3,k=4,q=4. Its three nonhome letters have exterior residuals of size 1..3, distinct and pairwise intersecting in exactly one point. If they share a common point, the remaining petals are pairwise disjoint and of sizes 0..2, with at most one empty petal. Sorted sizes give seven star patterns: 011,012,022,111,112,122,222. Otherwise the three pairwise intersections are distinct, and each residual consists of two of those points plus at most one private point; up to symmetry there are four patterns, according to the number 0..3 of private points.

The prior C++ checker changes to these eleven three-residual patterns, K=Q=4, nine exterior indices, and the global nonhome cap three. The fixed mark bitmask now has at most 27 assignments. No further restriction on the unknown word ordering is imposed beyond the established point-versus-disjoint-interval rule. All candidate types and compatibility, capacity and canonical relabeling arguments from the p=12 proof still apply. The maximum-home condition is vacuous here since K=4 already is the global bound. The seven star cases use 52,595 nodes, the four triangle cases 29,735 nodes, all UNSAT with no cutoff. Thus k=4 implies t≤2.

## Sharp aggregate equality and parity

The pair identity is 2p(p−1)=ΣF, F=t(t−1)+2k(k−1)+4kt−2J. For k=4, t≤2 gives q=11−t−4≥5. The prior four-home lemma gives at least five double pairs among homes and J≥5+2t. For k=3 the elementary three-home lemma gives J≥1+t. For k≤2, J≥0. Over 0≤t≤3,0≤k≤4 with t=3 implying k≤3, direct substitution yields

    F ≤ 2t+14k,

with equality possible only for k=0 or k=2. Both the inequality and its equality implication are independently checked in Lean over these finite integer ranges. Summing and using Σt≤3p, Σk=p yields 2p(p−1)≤20p. At p=11 both sides equal 220; therefore all local inequalities must be equalities. Every home count is even, contradicting their sum p=11.

## Reproduction and limits

[support4_p11_replay109.py](../sims/support4_p11_replay109.py) pins the p=12 generator and thus its two immutable source files, generates the exact p=11 searches, checks all seven high cases and the full 56+11 C++ results and node counts. Local exact replays PASS (7,543,071 C++ nodes total); [SupportP11109.lean](../sims/SupportP11109.lean) checks four scalar declarations with only standard axioms. The proof does not claim p=10 or the unrestricted minimum. In particular at p=10 several five-nonhome marked-support relaxations are feasible; they require interval and/or further support constraints, not just reuse of the p=11 exclusions. Independent nonauthor review and external priority remain necessary.
