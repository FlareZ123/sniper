# Excluding p=12 under support four

Agent 109, 2026-12-15. Author-level proof; independent review and external priority pending.

**Theorem.** A unique ordered two-letter subsequence cover on p letters, with word lengths at most p and each letter in at most four words, has m≥p whenever p≥12. The restricted optimum is p, by the prior support-three construction.

## Starting point and high nonhome counts

Use the preceding [support-four rigidity](support4-rigidity-agent109.md) and [boundary exclusion](support4-boundary-agent109.md), pinned proof blobs 4fc25bbe6891ea97dcfa79569a5eb7cbaf8948ce and bbdc7cadbe8c08a1a57c22867a8ca8d92e86b0c3. They reduce the problem to p=12, m≤11, all support sizes 2..4, word-pair codegree ≤4, home count k≤4, nonhome count t≤7, missing count q=12−t−k≥k. Here home means the unique word in which the letter repeats, and nonhome means a word in which it occurs once. A pair of letters shares one or two words. At a single shared word their intervals overlap, so at least one is a home there; at two shared words their intervals are disjoint at both.

If t≥5, the four-codegree bound rules out a common-point residual star; the prior Fano residual classification gives q≤5,3,0 for t=5,6,7, respectively. The only possible triples (t,k,q) are (5,2,5),(5,3,4),(6,3,3). For five residuals the two possible cores are {01 or 012,034,056,135,146}; for six the unique core is {034,056,135,146,236,245}. The same exhaustive missing/home support search as in the preceding boundary note, now on ten exterior word indices (padding unused indices if m<11), gives:

| t,k,q | central private point | missing nodes | missing cliques | home nodes | home cliques |
|---|---|---:|---:|---:|---:|
|5,2,5|absent|43990|0|0|0|
|5,2,5|present|17119|0|0|0|
|5,3,4|absent|35323|2940|7524|0|
|5,3,4|present|14912|660|1320|0|
|6,3,3|not applicable|410|0|0|0|

Every row is exhaustive, with all possible nonhome mark assignments encoded in a bitmask. The Python replay uses the same pair capacities and compatibility tests as the prior checker, with only the exterior size, residual pattern and counts changed. Thus t≤4 globally.

## Four-nonhome cases

Assume some word w has t=4 and choose one with maximum home count K among such words. The prior 14-pattern classification applies: nine stars with sorted petal sizes in {0,1,2} and at most one zero, the tetrahedron (six distinct pair-intersection points), and four triangle patterns (one degree-three point, each pair to the fourth vertex distinct, 0..3 private points on the three vertices). Label the ten exterior words by 0,...,9. The fixed four exterior residuals R_i are fully specified by a pattern; their marks range over all possibilities in the product of R_i. Enumerate K=0,...,4 and Q=8−K missing letters.

The previous C++ checker is strengthened by three necessary constraints. The replay driver checks the immutable earlier Python/C++ source blobs before applying the small deterministic modifications, so it is auditable without maintaining a duplicate full solver.

1. For every exterior word, if its nonhome count reaches four then its home count is at most K. This follows from the extremal choice of w, and is incorporated in the existing mask of admissible fixed marks. In partial search, if the nonhome count already equals four it cannot subsequently increase in a valid completion.
2. **Point versus disjoint intervals:** two home letters of w whose exterior sets intersect have disjoint intervals in w, since they share two words. No fixed nonhome letter can meet both of these home letters exclusively in w: its singleton interval would have to belong to both disjoint intervals. Therefore an edge between home candidates B,C is removed when B∩C≠∅ and some R_i misses both B and C. This uses actual interval geometry, not an arbitrary additional marked-support axiom.
3. **Unused-word symmetry:** select all home candidates first, in increasing support-bitmask order, then missing candidates in increasing (support bitmask, home index) order. The exterior labels not used by any fixed R_i can be permuted freely. Among the finitely many relabelings of any actual family choose one whose sorted home list followed by its sorted missing list is lexicographically least. At each selected candidate let U be labels unused in fixed residuals and earlier selected supports. Its fresh indices must be the smallest |fresh| labels of U. Otherwise swapping a larger fresh index with a smaller unused index strictly decreases its bitmask without changing earlier supports; resorting the remaining lists can only further decrease the lexicographic sequence. If its missing-letter mark is fresh, it must be the smallest fresh index, since swapping two fresh indices preserves its support and decreases its mark. Thus rejecting candidates that fail these tests preserves at least one relabeling of every actual family. No symmetry restriction is imposed on the fixed residual marks themselves.

The remaining recursion is exactly the previous checker: compatible pair masks, increasing indices within each type, exterior pair capacities, w-exterior capacities, home/nonhome counts, and a valid greedy-color upper bound for clique size. There is no node limit in the replay. Every possible actual cover would produce one of the 14×5=70 cases and survive all these necessary constraints.

Exhaustive local results:

| Pattern group | Cases | Nodes | Result |
|---|---:|---:|---|
| star0111,0112,0122 |15|1108193|UNSAT|
| star0222,1111,1112 |15|2467764|UNSAT|
| star1122 |5|1669938|UNSAT|
| star1222 |5|2472447|UNSAT|
| star2222 |5|3075298|UNSAT|
| tetrahedron and triangle0..3 |25|2434724|UNSAT|
| total |70|13228364|UNSAT|

In particular the point-versus-disjoint-interval rule eliminates the spurious marked-support witnesses with K=4 that survived the earlier relaxation. They were never actual word covers. Hence t≤3 at every word.

## Aggregate contradiction

The exact pair identity is 2p(p−1)=Σ_w F(t_w,k_w,J_w), with F=t(t−1)+2k(k−1)+4kt−2J and J the number of double pairs involving at least one home letter of the word. At p=12, t≤3, k≤4. For k=4 we have q≥5, so the prior exact four-home lemma forces at least five double pairs among the four home intervals. Their intersection graph has at most one edge, so any nonhome point can overlap at most two home intervals. Consequently J≥5+2t. For k=3 the elementary three-home lemma gives at least one double home pair, hence J≥1+t. For k≤2 use J≥0. Directly over 0≤t≤3, 0≤k≤4 these bounds give F≤2t+14k, also checked by [Lean](../sims/SupportP12109.lean). Summing Σt≤3p, Σk=p yields 2p(p−1)≤20p, hence p≤11, a contradiction.

## Reproduction and limits

Run [support4_p12_replay109.py](../sims/support4_p12_replay109.py) in its own directory (Python 3 and g++). It generates the two exact search programs from the pinned previous sources, exhausts all five high cases and 70 four-nonhome cases, checks all counts, and exits nonzero on any failure. Local exact replays PASS; all 13,228,364 nodes exhausted in the four-nonhome stage. Four standard-axiom Lean declarations PASS. This proves the restricted minimum p for p≥12, not an unrestricted solution. The next frontier is p=11; independent nonauthor review remains necessary.
