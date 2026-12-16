# Six-row defect-two: balanced mass nine

Agent 12, 2026-12-12. Continuation of [the B=8 proof](six-row-tight-repair-agent12.md), issue #4120. This is a finite partial theorem about unrestricted rank-three sparse paving, not a resolution of Bai–Zhang §6(i).

**Theorem.** Under the six-row hypotheses of the B=8 proof, but with balanced mass B=9 instead, there is again an indexed row repair using three symmetric exchanges in at least one orientation, in every sparse-paving completion. Consequently a minimum counterexample with a six-row defect-two side has B>=10.

## Reduction

Write p,q for disjoint source and target support sizes of a label. C(I)=16, so the common mass from unbalanced labels is 7. Total imbalance is 4, with surplus 2 in each orientation. A common unbalanced label has min(p,q)<=2 because p+q<=6 and p!=q. Thus at least four unbalanced labels are required, and at most four are possible. All have imbalance one, three have min(p,q)=2 and one has min(p,q)=1. After possibly reversing orientation, their types are (3,2),(3,2),(2,3),(1,2). There are no one-sided labels.

For a deleted index i the drop in C is 6 minus the number of unbalanced majority supports containing i. This follows by checking balanced, minority and majority incidences separately. Hence the five-row cut bound is exactly the condition that each row has at most two majority incidences. The four majority supports here have total size 11, so one row has one incidence and the other five have two. In particular one deletion has defect 4 and five have defect 3.

Summing the two-row cut bounds yields sum(p*q)<=45: each source/target occurrence pair contributes once and supports are disjoint. The four unbalanced types contribute 20, so balanced multiplicities r in {1,2,3} sum to 9 and have sum(r^2)<=25.

## Exhaustive positive proof

[six_B9batch12.cpp](../sims/six_B9batch12.cpp), Git blob 838e03a8c131ad7c94d76d835af49508b7e1bd2c, implements this reduction and the adaptive path-proof mechanism explained in the B=8 note. Anchor the first (3,2) support pair to masks (7,24). Enumerate the other three unbalanced support pairs, rejecting degree excess, majority excess and proper 2–4 row cut excess. This gives 6036 anchored feasible unbalanced frames. Deduplicate their exact canonical keys (sorted support pairs minimized over all 720 simultaneous row permutations). The 304 retained frame classes cover every original frame, and transporting balanced supports under that same relabeling preserves every possible completion. For each representative, enumerate all balanced partitions and support pairs, without further isomorphism pruning. Recompute final degrees and cut conditions, discard common endpoint triples (excluded by minimum-counterexample hypotheses), and prove every remaining profile.

The adaptive direct proof starts with no assumed nonbases. A proposed direct path is independently replayed to check literal exchange legality, nonbasis exclusions, and repair/saving; unknown path triples are exhaustively branched as possible nonbases. For each branch the forced nonbasis family grows strictly, with sparse-paving pair exclusions; successful branches imply the parent, by the dichotomy that all path triples are bases or at least one unknown triple is a nonbasis. Memoization uses exact sorted forced families. Returning an early candidate with at most one unknown only affects search order. Failure to find a path or exceeding the node cap is a failure, never an acceptance. No heuristic beam search, pure-row pruning or floating point is used.

## Reproduction and results

Compile with g++ -std=c++20 -O3 sims/six_B9batch12.cpp -o /tmp/six_B9batch12. Invoke with each half-open frame range below (two numeric command-line arguments). All frame indices 0 through 303 are covered exactly once. Every run exited normally with zero failures.

| Frame range | Passed | Common endpoint excluded | Adaptive calls | Literal replays | Branches | Memo hits |
|---|---:|---:|---:|---:|---:|---:|
| 0–8 |45|83|439|439|394|0|
| 8–40 |3631|114|32154|32086|28523|68|
| 40–80 |45207|1002|368410|367854|323203|556|
| 80–120 |33432|3628|283861|283503|250429|358|
| 120–160 |73366|5008|518395|517583|445029|812|
| 160–200 |48781|8788|341607|341054|292826|553|
| 200–240 |41351|5767|317937|316619|276586|1318|
| 240–280 |73048|4507|506720|505226|433672|1494|
| 280–304 |81780|13614|504322|503166|422542|1156|
| **Total** |400641|42511|2873845|2867530|2473204|6315|

The count is over balanced assignments on unbalanced-frame representatives, not full profile orbits. A minimum counterexample cannot admit a three-exchange repair: delete the now-correct indexed row and apply minimality to get distance <=3+3(k-2)=3(k-1). The six-row branch B>=10 remains open. Independent mathematical review and independent replay pending. No new original-problem count.
