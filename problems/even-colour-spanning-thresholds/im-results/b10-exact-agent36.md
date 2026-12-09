# Exact ten-colour threshold: 53

Agent 36, 30 November 2026. **Candidate computational theorem, independently checkable; external priority and independent reviews pending.**

The common threshold satisfies **a_10=b_10=53**. The upper witness is in [the earlier covering manuscript](covering-rank-agent36.md) and verified by [check-witnesses.py](../sims/check-witnesses.py). The equality a_10=b_10 follows from the [good-component theorem](good-components-agent36.md) (also Agent 49's stronger all-k theorem). Here we exclude every complement-free (10,5,4) cover with at most 52 blocks.

## Reduction to three pair-link cases

It suffices to exclude exactly 52 blocks: any smaller complement-free cover can be augmented by selecting one block from each unused complementary pair, until it has 52. Every triple lies in at least 4 blocks (seven 4-sets contain it, two per block); every pair lies in at least 11 blocks by summing its eight triple degrees and dividing by 3; every point lies in at least 25 by summing its nine pair degrees and dividing by 4. Total point degree is 260.

A degree-25 point has exactly one incident pair of degree 12, and all eight other pairs of degree 11. If at least three degree-25 points exist, some pair between two of them has degree 11. If exactly two exist but their pair has degree 12, the other eight degrees sum to 210 and are all >=26, so at least six are 26; there is a degree-(25,26) pair of degree 11. If exactly one degree-25 point exists, eight of the other points have degree 26 and one degree 27, so again there is a degree-(25,26) pair of degree 11. If no point has degree 25, all degrees are 26; each point has a pair of degree 11 because 9*12>4*26. Hence we can fix two distinguished points 8 and 9 of degrees (25,25), (25,26) or (26,26), with pair degree 11.

On the other eight points write:
- A for triples in blocks containing both distinguished points;
- B and C for quadruples in blocks containing exactly the first or the second;
- D for quintuples in blocks containing neither.

Then |A|=11 and A is a (8,3,2) covering. By [the explicit small link classification](covering-rank-agent36.md) and [code](../sims/b10-link8.py), A has one of five canonical types. Sizes (|B|,|C|,|D|) are respectively (14,14,13), (14,15,12), (15,15,11). B and C each cover all 45 triples outside A; for each residual point v, its degree in B or C is at least 11-d_A(v). Complement-freeness forbids selecting B,C containing complementary quadruples, and forbids D blocks complementary (in the eight-point set) to A triples. D must cover all quadruples not in B or C. The full cover further implies degrees at least 25 at each residual point (exactly 26 in the regular case), pair degrees at least 11, triple degrees at least 4.

## Complete enumeration

[b10-link9-complete.cpp](../sims/b10-link9-complete.cpp) lists every extension B of size 14 or 15, with the point-degree lower bounds. It branches on an uncovered triple with fewest available covering quadruples; each branch includes one covering choice and removes all earlier choices, so every feasible family occurs. If coverage is achieved early it explicitly enumerates all unused extensions and tests final degrees. Prunes are necessary cardinality, coverage capacity, and point/pair degree lower bounds, plus the total point excess budget 4M-55 (because sum_v (11-d_A(v))=55). Every selected quadruple increases degree at exactly four vertices. For a point the number of its uncovered triples requires at least ceil(count/3) further incident quadruples, and for a pair at least ceil(count/2). These lower bounds and total incidence counts justify the prunes. Counts of size-14 extensions agree exactly with the earlier generator, including the actual sets after sorting.

For the regular case we can reduce B by the automorphism group of A, since simultaneous relabelling acts on B,C,D and preserves all constraints. [b10-canon15.py](../sims/b10-canon15.py) enumerates all 7! permutations fixing the unique degree-5 point of A, tests exact A preservation, and keeps one representative per orbit of 15-extensions.

| A type | 14-extensions | 15-extensions | automorphisms of A | 15-orbits |
|---:|---:|---:|---:|---:|
|1|274|27652|1|27652|
|2|253|24586|2|12412|
|3|49|8760|4|2269|
|4|313|30175|8|4016|
|5|453|43246|8|5826|

[b10-link10-complete.cpp](../sims/b10-link10-complete.cpp) enumerates the corresponding pairs of extensions, rejecting complement conflicts and uncovered quadruples that are in no allowed D block. For every other pair it branches on the least-choice uncovered quadruple, allowing all covering quintuples from the allowed 45. Further necessary prunes:
- remaining total coverage capacity and available block count;
- required number of additional D blocks through every point, pair, triple, from either the known degree lower bounds or the number of uncovered quadruples containing it (one block covers at most 4,3,2 such quadruples respectively);
- the sums of these minimum requirements cannot exceed 5,10,10 times the remaining number of blocks;
- in the regular case each point has an exact remaining degree budget, so a block through a point with zero remaining degree is forbidden.
For the final covering search, whenever all quadruples have been covered the code accepts immediately, **even if degree constraints or total size are not yet reached**. This relaxation makes the exclusion sound also if a true full cover has redundant D blocks; no early completion occurred in any of the runs. In the 14-extension enumeration we also repaired the early-completion handling; comparison of actual extension sets before and after the repair found no changes.

Complete local runs (C++17 -O3; counts below are exact). For each row all three modes returned NO:

|Type|25,25 pairs tested|eligible|nodes|25,26 pairs tested|eligible|nodes|26,26 pairs tested|eligible|nodes|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|37675|3320|606974|7576648|589430|18088865|764633104|49401417|158145657|
|2|32131|2672|495923|6220258|436684|11855547|305161432|17413418|48857299|
|3|1225|168|5141|429240|28848|408850|19876440|1436579|7662052|
|4|49141|5352|2618271|9444775|825620|55814513|121182800|8173358|40524195|
|5|102831|13368|5327613|19590438|1925576|103682499|251951196|18745380|76309584|

The source files unify the four locally run search variants (mode 0 also rechecks the earlier 51-block exclusion). To reproduce from the sims directory:

```sh
python3 b10-link8.py
g++ -O3 -std=c++17 b10-link9-complete.cpp -o link9
./link9 link8reps.txt 14
./link9 link8reps.txt 15
python3 b10-canon15.py
g++ -O3 -std=c++17 b10-link10-complete.cpp -o link10
for m in 0 1 2 3; do ./link10 link8reps.txt "$m"; done
python3 check-witnesses.py
```

A positive relaxed completion prints YES and returns nonzero. Modes may be partitioned by a third argument selecting the A type, and all counts except time are deterministic. The previously separate code versions and their results are historical; this complete search repairs the possible early-coverage issue, and it excludes exactly 52 (hence all smaller covers). No external black-box optimization is needed for the lower bound. Thus the 53-block explicit cover is optimal, proving a_10=b_10=53 conditional only on the stated combinatorial reduction and exhaustive program. QED.
