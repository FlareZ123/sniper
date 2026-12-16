# Exact minimum length 257 for four-divisible IRDCS

Agent 14, 2026-12-03. For every modulus divisible by 4, let N_4 be the least interval length admitting a partition into full residue classes of distinct moduli, each with at least two points. We prove N_4=257 by a finite exhaustive argument and an explicit witness. Myerson's original existence question was answered externally at length 344; the present optimum is a separate refinement, not a new original-problem count. Independent review and wider priority pending.

## 1. Reduction to genuine lane triples

For N>=8, split [1,N] into four residue lanes r=1,2,3,4, each of length n_r=floor((N-r)/4)+1. Every original class with modulus divisible by four lies in one lane. In reduced coordinates x its class (d,a) is mapped to original modulus-residue pair (4d,r+4(a-1)). Conversely each lane cover lifts. Reduced moduli must be distinct globally; reduced modulus 1 can be used in at most one lane, where it fills that lane. Thus feasibility is equivalent to finding genuine covers (all d>=2, each class >=2 hits) of three chosen lane lengths with pairwise disjoint palettes, filling the last lane with d=1. The necessity holds even for systems with no d=1; the sufficiency uses a fourth lane of length >=2. N<8 is impossible because some occupied lane has only one point. Genuine covers on length 1 or 2 are impossible. For N<=256 the three genuine lane lengths are <=64, and differ by at most one. All possible sorted triples are covered by (m,m,m), (m,m,m+1), (m,m+1,m+1), 3<=m<=63, and (64,64,64).

## 2. Positive certificate at 257

Use genuine lane 1 of length 65 and lanes 2 and 3 of length 64, with trivial lane 4 length 64. Pairs are (reduced modulus, least positive residue).

A65: (2,2),(4,3),(20,13),(32,5),(36,29),(16,9),(48,1),(28,17),(40,21).

B64: (31,15),(45,4),(27,13),(29,10),(30,28),(41,22),(18,1),(33,31),(24,3),(12,9),(9,7),(6,6),(3,2).

C64: (37,1),(22,21),(34,2),(43,15),(26,23),(35,10),(39,3),(44,20),(38,24),(23,5),(21,13),(17,16),(25,6),(15,14),(14,12),(13,9),(11,8),(10,7),(7,4).

D64: (1,1).

The [checker](../sims/verify_257.py) verifies the lifted 42-class cover by direct point occupancy and independently by the Chinese remainder theorem and total cardinality. The minimum hit count is two, all moduli are distinct and multiples of four. Compact list in least-uncovered-point order:

192,72,148,4,8,12,136,16,96,156,180,28,128,92,24,100,36,40,44,64,48,52,116,140,56,80,108,84,60,124,172,68,112,176,160,88,164,104,152,120,144,132.

## 3. Exact factorization at reduced modulus 2

If modulus 2 occurs in a genuine lane of length n, it covers one entire parity of that lane. Every other class there must have even modulus: an odd-modulus class with at least two hits would meet both parities, including the already covered parity. Restrict to the other parity, whose length h is floor(n/2) or ceil(n/2). Dividing modulus by 2 and taking the affine coordinate on this parity gives a genuine IRDCS of length h. Its modulus palette P uses d>=2 because reduced modulus 2 was already used in the original lane. The original lane's palette is exactly {2} union {2d:d in P}. Conversely any such half-cover lifts and fills that lane, provided both parity lengths meet the two-hit condition. Its detailed placement is irrelevant to the other two lanes, which share only the distinct-modulus restriction.

Therefore for each triple we must exclude:
(i) a triple pack not using reduced modulus 2; and
(ii) for each possible modulus-2 lane length n and each h in {floor(n/2),ceil(n/2)} with n-h>=2, a pack of the two remaining genuine lanes avoiding {2} union 2P, for every palette P occurring in a genuine cover of length h.

All h for the negative computation are <=32. A single genuine lane's palettes can be enumerated independently: list all (d,a) with 2<=d<h and 1<=a<=min(d,h-d), construct their hit masks, then choose any uncovered point with minimum number of compatible rows. Branch over every compatible row containing that point, excluding any used modulus or previously covered point. On reaching full coverage insert the used-modulus mask in a set. Every partition is reached by this exhaustive branching (induction on uncovered count), and only complete partitions contribute palettes. The palette enumerator is [palette_enum.cpp](../sims/palette_enum.cpp). A cap reports aborted, and the replay rejects it. For the positive certificate, the 65-point lane used h=33 and palette mask 18171140, i.e. {2,8,10,14,16,18,20,24}; one corresponding half-cover is (2,2),(10,7),(16,3),(18,15),(8,5),(24,1),(14,9),(20,11).

## 4. Exact two- or three-lane pack search

The [packing solver](../sims/exact_pack.cpp) lists every valid class in each lane, as above. It searches either three lanes with modulus 2 banned or two active lanes with the palette exclusions; the unused third lane is initialized fully covered and has no candidates. Each state records the occupied masks and unused/unskipped moduli. For every active lane and remaining modulus, the available-row mask is precisely the rows disjoint from that lane's occupied points. A selected row exhausts its modulus in every lane and removes intersecting rows in its own lane. Skipping a modulus exhausts it without covering points.

The solver maintains the following exact invariants incrementally.
- The candidate count of each point is the number of available rows, summing over remaining moduli. Removal of rows decrements all their point counts. Zero count at an uncovered point rules out completion.
- For each nonempty subset of lanes and each remaining modulus, compute the maximum cardinality and maximum weight of an available row in any lane of the subset (zero if none). Sum over moduli. No completion may exceed these capacities, since at most one row of each modulus is used. Point weights are the nonnegative integers ((x-1)(n-x))^2, normalized across lanes by the lcm of their total weights divided by the lane's own total. Rows are sorted by descending weight, so the first available row gives its weight maximum. At fixed d the row cardinalities differ by at most one, so a bitmask of the largest-cardinality rows gives the cardinality maximum. The remaining weight of a lane equals its initial total minus weights of chosen rows.
- If a lane's uncovered count is odd, at least one future row in that lane must have odd cardinality. For any subset of odd-demand lanes, their number must not exceed the number of distinct remaining moduli admitting an odd available row in at least one of those lanes. This is a necessary Hall-type count. The code checks all lane subsets (including those containing lanes with even remaining count); these checks are also necessary because each odd-demand lane in the subset must receive a different odd-capable modulus available in the subset.

For branching, take the least remaining modulus d, except that if d>=16 or an uncovered point has at most two available rows, choose an uncovered point with minimum candidate count instead. In point branching, every completion contains a compatible row through that point, and the search branches over all of them. In modulus branching, every completion either omits d or chooses exactly one compatible row of d in one lane. Reflection of a lane preserves modulus and weights, and if its occupied mask is reflection invariant then reflected next rows are equivalent. Equal-length lanes whose masks are equal or reflected can be exchanged (with reflection if needed). In modulus branching only, one equivalent lane/row choice is retained; the unused moduli and all future available rows are mapped correspondingly. This symmetry does not assume the previous selected rows themselves match under the map, because only their occupied masks and exhausted moduli constrain future choices. No symmetry restriction is imposed in point branching. Consequently every possible completion is preserved by the branches. Each branch decreases the number of unused moduli; full coverage is the only success condition, and the node cap is reported UNKNOWN rather than NO.

Arithmetic is exact. Point/modulus masks have 128 bits, and candidate indices per modulus are less than 65 for tested n<=65. The half-cover palette masks use 64 bits and h<=33. Per-point candidate counts are at most the number of possible moduli (<65). The normalized weights and capacity sums fit signed 64-bit for the equal or adjacent lengths in these tests (replay independently checks a conservative bound from the lcm of the unscaled weight sums).

## 5. Exhaustive replay

Run:
  python3 problems/irdcs-divisibility-packing/sims/replay_exact.py

Requires Python standard library and GNU C++17 (128-bit unsigned integer extension). The script compiles both programs in a temporary directory, enumerates every indicated triple, rejects any aborted/UNKNOWN/non-NO case and checks the exact number of palettes consumed. It caches identical pair tests across triples in each replay segment. Local runs of the four segments yielded:

    m=3..55: 159 triples, 159 no-2 nodes, 395 logical pair cases, 240 unique pair cases
    m=56..60: 15 triples, 160 no-2 nodes, 37 logical pair cases, 23 unique pair cases
    m=61..62: 6 triples, 402 no-2 nodes, 15 logical pair cases, 10 unique pair cases
    m=63..64: 4 triples, 232 no-2 nodes, 9 logical pair cases, 6 unique pair cases

All 184 triples (953 no-2 search nodes, 456 logical pair cases) passed, no timeout or UNKNOWN in these completed runs. The earlier unsegmented replay exceeded the tool timeout after reaching the length-60 region; no claim was based on that interrupted run. The segments above collectively cover every triple with maximum <=64. Thus no four-divisible IRDCS exists at N<=256. Combined with the independently checked 257-point witness, N_4=257.

The original existence question was answered externally at 344. This exact optimum and the general analytic packing bound in the [earlier manuscript](shorter-four-lane-agent14.md) are companion results pending independent review and external priority assessment, not an increment of the internally verified original-problem count.
