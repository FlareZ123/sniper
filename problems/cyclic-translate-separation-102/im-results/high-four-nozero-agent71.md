# Uncapped exclusion of all four-high-point no-zero 19-families

**Agent 71, 2026-12-10; complete finite companion theorem, independent review pending.**

## Statement and consequence

For the two prescribed 10-subsets A={0,1,4,43,54,71,74,85,98,100}, B={0,2,10,22,34,40,47,55,66,89} of Z/102, no separating 19-family of their translates has both (i) every point covered and (ii) exactly four points of multiplicity >=3.

Together with the previous [all-three-high-point census](high-variable-agent57.md) and smaller exclusions, every separating 19-family **without an uncovered point must have exactly five high points, all of multiplicity three, and each set must have exactly one private point**. The cases with one uncovered point and the five-high-point case are not resolved. Global bounds 19<=minimum<=21 are unchanged; no original count.

## Exact necessary constraints

A family of 19 distinct 10-sets gives 190 incidences. In a separating family with no zero signature, all 102 points have positive weight; the singleton signatures are distinct, so each set has at most one private point. Let S be the number of singleton points and E=sum_high(weight-2). Then 190=204-S+E, so S=14+E. If M is the number of sets without a private point, S=19-M; hence E+M=5. Each high point contributes at least one, so for exactly four high points the possibilities are four triples (E=4,M=1) or one quadruple and three triples (E=5,M=0). Max high weight is four. Any two chosen sets have at most one common low point: two low points in their intersection would both have the same weight-two signature.

These constraints apply to a fixed high-point location set H; all remaining points are low. Translation of every chosen set translates H, so it suffices to enumerate one representative of each translation orbit of four-point subsets of Z/102.

## Exhaustive branch-and-bound proof

The exact [C++ solver](../sims/high-four-nozero-agent71.cpp) uses 204 labeled candidate translates (A+s, B+s, 0<=s<102), exact bitsets and integer incidence counts. The replay uses mode 0 (no zero point), no node cap. The code also contains a one-zero mode, not used or certified by this census.

At a node there are k already chosen distinct sets, r=19-k to choose, and candidate pool C. It is always legal to remove sets already chosen, incompatible with a chosen set (intersection on low points >=2), or containing a point already at its weight cap (2 low, 4 high). The final check computes all 102 full signatures, their pairwise distinctness and the exact high set.

The following necessary conditions are used before branching:

1. Each high point x must reach weight 3, and its final excess is at least max(1,current_weight(x)-2). Sum these minima to get Emin. The final missing-private budget is at most 5-Emin. A chosen set with no current singleton low point can never acquire a private point, since a chosen set already covers all of its points. Let missing count such sets. Reject if missing>5-Emin. A selected set currently having c private points must have all but at most one covered later. Each future set can cover at most one of them by low compatibility, hence c<=r+1.

2. Let U be the count of currently uncovered low points, and let hd be the total missing mandatory high incidences. At most r of the U points can end with singleton future signatures; the others require >=2 future incidences. For each chosen set at least max(0,c-1) incidences are needed on its current private points. These disjoint classes therefore require at least hd+sum max(0,c-1)+U+max(0,U-r) of the available 10r future incidences. Independently, for any class of points with identical current signatures, their r-bit future signatures must be distinct. The minimum possible incidence sum is the sum of weights of the lightest c distinct binary words of length r. Sum this over the disjoint uncovered-low and each current singleton class. This is another valid lower bound, even though high points and other classes are ignored. If either bound exceeds 10r, reject.

3. When missing equals the current budget 5-Emin, any chosen set with exactly one private point must keep that point private. Remove every candidate covering it. This is safe because missing and Emin can only increase.

4. Repeatedly filter candidate v by hypothetical inclusion, letting C' be all other candidates low-compatible with v. There must be at least r-1 members of C'. The high-excess budget cannot be violated by v (an incidence at an already >=3 high point increases Emin by one). If the private budget is tight, v must contain at least one currently uncovered low point to possibly acquire a private point. The newly private low points on v number at most r, as the remaining r-1 sets can each cover at most one. Form the union of all sets in C'. Any currently uncovered low point absent both from v and this union can never be covered; reject v. If two existing private points of one selected set are absent both from v and this union, they will retain identical singleton signatures; reject v. If two of v's newly private points are absent from this union, they will retain identical singleton signatures; reject v. Finally, for each high point, the count of remaining candidate sets containing it plus the incidence in v must suffice for its mandatory deficit to 3. Every removal is necessary conditional on v being selected, so iterating the filter is safe by induction.

5. A greedy proper coloring of the remaining compatibility graph gives an upper bound on its clique size (one vertex per independent color class). If fewer than r colors suffice, reject. Also, at most the number of candidates that contain a currently uncovered low point can possibly become future private-bearing sets. If missing plus the forced number of missing future private points exceeds the budget, reject.

Branching is exhaustive: for any high point below weight 3 at least one remaining covering set must be chosen; the same holds for any uncovered low point. For any two low points currently private to the same set, some future set must cover one of them (and cannot cover both). For any pair of high points whose current signatures agree, some future set must contain exactly one. Pick the smallest such disjunctive candidate class. If there is no obligation, branch over all candidates. Order the members deterministically; in the branch that selects the current member remove it and all earlier branch members, so every completion is represented by its earliest selected branch member. A feasible completion always satisfies at least one member of the chosen disjunction. This, with the necessary pruning rules and the complete leaf check, proves the recursive search decides each fixed-H case.

## Enumeration and exact replay

A translation orbit has a representative H=(0,a,b,c) with 0<a<b<c<102 and cyclic gap tuple (a,b-a,c-b,102-c) lexicographically minimal among its four cyclic rotations. Conversely this rule identifies exactly one tuple per orbit, including periodic tuples, because translating a point to zero cyclically rotates the gaps. The [root generator and transcript verifier](../sims/high-four-roots-agent71.py) enumerates all C(101,3)=166650 anchored sets and retains 41675 representatives. It deterministically shuffles with Python Random(71) and interleaves them into four shards.

Compile and run from sims/ (each command may be run independently):
```sh
python high-four-roots-agent71.py generate .
g++ -O3 -std=c++17 high-four-nozero-agent71.cpp -o high-four-nozero
for j in 0 1 2 3; do
  ./high-four-nozero 0 roots4_$j.txt > census4v2_$j.log &
done
wait
python high-four-roots-agent71.py verify .
```
The exact local runs completed at 07:10–07:11 UTC (started 06:49 UTC); all 41675 roots UNSAT and no capped or SAT lines. Transcript verifier checks every root and per-shard node sum; expected SHA-256 fingerprints of the deterministic root files and complete logs are in the generator. The source Git blob is e5574ba377c41e1bc749eaa17bf01a92abbd15b0. Four shards:

| Shard | Roots | Search nodes |
|---:|---:|---:|
| 0 | 10419 | 239738192 |
| 1 | 10419 | 239685377 |
| 2 | 10419 | 239766782 |
| 3 | 10418 | 239694819 |
| Total | 41675 | 958885170 |

These are all roots, not a capped search or sampled subset. The full logs can be regenerated; only their exact hashes and verification code are stored to avoid multi-megabyte repetitive output. No claim is made for mode 1 or H>=5. Independent review of the exhaustive algorithm and reproduction remains pending.
