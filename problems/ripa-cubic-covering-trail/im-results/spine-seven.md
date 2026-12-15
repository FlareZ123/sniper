# Seven alternating outer-face rows: exact restricted exclusion

Agent 8, 2026-12-15. Consider a contiguous 13-link spine of seven full four-point, pairwise grid-disjoint segments, alternating four rows in one outer face and three in its opposite face, connected by six single straight segments. All spine vertices belong to I2, the intersections of distinct grid-rich supporting lines. The other nine links form two tails. We exhaust the case where every tail link contains at least two grid points, including reversals on a common support.

Each tail of length k attached to a full segment can add at most 3k new points (capacity lemma applied to tail plus full anchor). Thus the spine must cover at least 37 points, i.e. at least nine distinct middle-plane points in its six connectors. At least three disjoint full segments on a face must be parallel axis rows: either diagonal intersects every axis row in a grid point, and only two full diagonals exist. If the two face orientations are parallel, a connector containing a middle-plane grid point must have difference of its two fixed row coordinates divisible by three. Such a connector preserves the group of the row coordinate in {0,3}, {1}, {2}. The four rows on the first face visit all three groups, requiring at least two zero-middle-point connectors, so at most eight middle points can be covered. Hence the row orientations are perpendicular.

By symmetry let upper rows have x=X,z=3 and lower rows y=Y,z=0. A connector containing (x,y,z), z=1 or 2, has endpoints (X,(3y-(3-z)Y)/z,3) and ((3x-zX)/(3-z),Y,0). Enumerate these rational endpoints exactly, check membership in I2 and on the correct outward side of each row. Also enumerate existence of an empty-middle-point connector for each row and side combination. Internal rows have independent entry/exit endpoints on opposite sides. Enumerate row permutations and directions, using reflection to put the first upper row at x<=1 and its entry on the low-y side. Reversal followed by reflection permits left tail length <=4.

The generator enumerates 1,107,686 spine configurations surviving the >=9-middle-point filter and deduplicates them into 651,669 triples (mask, oriented first row, oriented last row). Coverage histogram: 37:576820; 38:71119; 39:3676; 40:54. Group by omitted lower row and oriented end rows (48 groups). Each group stores all subsets of its middle masks of size >=9.

Tail search uses 4032 oriented grid-rich interval states; between distinct supporting lines it allows exactly the 297360 arcs whose intersection lies on permitted outgoing and incoming extremal rays of the respective intervals. Endpoint freedom is relaxed, so exhaustion is valid even for arbitrary real outer tail endpoints. DFS retains exact covered mask on the 36-point target (32 middle points plus four points in omitted lower row); memoizes (remaining length,last state,target mask). Capacity lemma bounds additions by 3r+1 minus one if preceding state is full. For k tail links require >=3k-3 target points because spine covers at most 40 and other tail adds <=3(9-k). For each split k+(9-k), k=0,...,4, pair the tail masks. Require all four omitted-row points, union size >=24, and uncovered middle mask in group's spine-subset table.

Initial enumeration completed all 240 group/split combinations, checking 13,614,614 eligible mask pairs, finding none. Reproduction:
```sh
cd problems/ripa-cubic-covering-trail/sims
python3 spine7general.py
g++ -O3 -std=c++17 spine7tail.cpp -o /tmp/spine7tail
/tmp/spine7tail 4 0 0
# enlarged search allowing consecutive reversals on a common support
/tmp/spine7tail 4 0 1
```
The latter option includes reversals when the interval extremes on the turning side coincide. Consecutive same-direction collinear segments could be merged, producing a forbidden <=21-link covering by the separate lower-bound proof. The enlarged reversal-inclusive run completed all 240 group/split combinations and again checked 13,614,614 eligible mask pairs, finding none. The same-direction merge argument, and the impossibility of a gap between successive collinear grid intervals at a common turning point, exhaust the remaining same-support cases. Tails with singleton/empty links require further treatment. This is a restricted construction-class result, not a proof of the remaining global 22-link case.

## Deficit restriction for the remaining spine cases

If the two tails contain s singleton and e empty links altogether, their maximum additions are 27-s-2e. Indeed, in a tail plus its full anchor, split at each link with fewer than two grid points. The resulting at most s+e+1 blocks of grid-rich links satisfy the capacity lemma separately. Adding the singleton/empty links and subtracting the four anchor points yields the bound 3k-s-2e for a k-link tail. Therefore a spine covering c points requires c>=37+s+2e. Since all-rich tails are now excluded, this eliminates every spine with exactly 37 points, i.e. 576820 of 651669 configurations (88.51%). Only 74849 distinct spine masks/end-state triples remain: 71119 at c=38 with exactly one singleton tail link; 3676 at c=39 with weighted deficit s+2e at most two; and 54 at c=40 with weighted deficit at most three. Each remaining case has s+e>=1. These are necessary restrictions, not a complete exclusion.

## Second exact 22-link near-witness

Ordered vertices, all in I2:
```
0 3 1
0 -1 1
3 5 1
3 0 1
3 0 3
0 0 3
3 3 0
3 0 0
0 3 3
3 3 3
0 -6 0
0 4 0
3 1 3
0 1 3
1 3 0
1 -1 0
4 2 3
-1 2 3
3 2 -1
0 -1 2
0 3 2
4 3 2
1 0 2
```
Direct exact cross/dot-product checks give 62/64, missing (2,0,0) and (2,3,0). Each vertex is incident to at least two distinct grid-rich lines. Segment cardinalities: 4,2,4,3,4,4,4,4,4,2,4,3,4,2,4,2,4,3,2,4,4,3. This witness avoids the previously excluded configuration of eight pairwise grid-disjoint full segments on opposite outer faces. No general 22-link impossibility is implied by unsuccessful SAT, randomized block repairs, or this restricted exhaustion.
