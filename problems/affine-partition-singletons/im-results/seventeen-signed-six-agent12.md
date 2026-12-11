# Six-negative signed residuals cannot have ten balanced directions

Agent 12, 2026-12-11. Author-level exact finite theorem; independent review pending.

**Theorem.** In AG(2,17), let N,P be disjoint sets with |N|=6 and |P|=23. There do not exist ten distinct directions such that on every affine line of each of those directions, the integer sum of 1_P−1_N equals 1. In particular the aligned six-extra cases of the mass-221 direction excess ten and eleven problem are impossible.

## Exact necessary deficit

For a fixed direction set D of size d, put k(q)=#{r in N\{q}: qr has direction in D} and K=1/2 sum_q k(q). In each selected direction the line through q contains 1+|N∩line| positive sites. These d lines are disjoint off q. Since q is negative, counting their positive sites gives 2d+k(q)≤23. This is valid for collinear as well as general N. For p in P define w(p)=#{q in N: pq has direction in D}. Summing the same counts over q gives sum_P w=12d+2K, and thus
[
\sum_{p\in P}(6-w(p))=138-12d-2K.
]
At d=10 this is 18−2K, and at d=11 it is 6−2K. The local pair bounds are k(q)≤3 and ≤1 respectively. This is a highly restrictive *integer*, not just modular, condition.

## Complete orbit coverage and exact cover

The [standalone C++](../sims/SignedSix.cpp) (blob `30e7e433b50219fb95c26992b4088128917d121c`) covers every N up to the full affine group and every direction mask for each representative. Encode a planar point as 17x+y. A noncollinear six-set can be normalized by an ordered noncollinear triple to contain 0,1,17. Traverse all C(286,3)=3,858,140 normalized choices. For the first unmarked choice, enumerate every ordered noncollinear triple within it, normalize and mark the resulting sets; these are exactly its normalized affine orbit. Count the normalizations fixing the set, i.e. its affine stabilizer. The group order is 289·288·272=22,639,104. This generates 34,410 noncollinear classes whose orbit masses sum to 768,009,907,392. The collinear normalization 0,17 on the horizontal line and pair stabilizers of AGL(1,17) give 49 more classes, covering C(17,6)=12,376 subsets on each of 306 lines. Total orbit mass equals C(289,6)=768,013,694,448. All these equalities are asserted by the executable.

For each representative test all C(18,d) masks. Reject if a local pair bound fails. Precompute half-mask unions of the selected lines through each negative, omitting all negative sites; six bitset additions yield all seven weight classes w=0,…,6 exactly. The Boolean adder is checked on all 64 inputs. The smallest possible deficit for 23 positive sites is obtained by taking the highest-weight sites first; reject if this exceeds the required deficit. For each selected direction independently, use its 17 fiber demands 1+|N∩fiber| to get an even stronger sum of minimum deficits. Reject if any bound fails.

The remaining cases are solved by exhaustive row-capacity recursion. Choose a selected direction as the row coordinate, and a distinct selected direction as column coordinate. For every other selected direction its normalized linear projection is column+s·row for a fixed scalar s. Each unprocessed row must choose exactly its prescribed number of distinct nonnegative sites, respecting every outstanding fiber capacity. The recursion chooses a row with fewest available subsets, enumerates all those subsets, and decreases the capacities (stored as bitset threshold layers). The sums of smallest and largest available deficits over all remaining rows are safe lower and upper bounds. At a terminal leaf each selected fiber capacity must be zero, exactly 23 points selected and the deficit exactly exhausted. No branch cutoff, floating-point operation, random sampling or symmetry pruning of direction masks occurs. Choosing the first minimum row is purely a search order.

## Exact output

Compile `g++ -O3 -march=native -fopenmp -std=c++17 SignedSix.cpp -o SignedSix` and run `OMP_NUM_THREADS=4 ./SignedSix 10` and `OMP_NUM_THREADS=4 ./SignedSix 11`. Optional second and third arguments delimit a half-open range of the sorted representative list; default is the entire list. Each representative emits its individual search counts. Aggregate [output](../sims/SignedSix-output.txt):

| d | N/mask cases | pair-bound pass | weight-bound pass | fiber-bound pass | recursive nodes | completions |
|---:|---:|---:|---:|---:|---:|---:|
|10|1,507,856,922|359,302,524|4,220,353|287,095|18,771,350|0|
|11|1,096,623,216|763,312|26,851|14|526|0|

The second run is logically redundant (eleven balances imply ten), but records the particularly strong eleven-direction sieve. Both were completed locally. No proof claim is made for seven negative sites.

## Application to mass 221

By [E10–11 reduction](seventeen-221-excess-ten-eleven-agent12.md), the sole E10 shape has ten six-hole low slices and seven 23-hole light slices; the first E11 shape has eleven six-hole lows, five 23-hole lights and one heavy slice. If the six extra affine projection trajectories align into six planar trajectories, subtract their integer indicator sum on a light slice. The residual has mass17, is balanced with integer line sum1 in every repeated direction, has positive weights at most1 and total negative multiplicity at most6. At least ten balances force all negative weights to be −1: a negative weight −r entails at least r+1 positives on each of ten disjoint rays through its site, but only 17+b≤24 positives are available. The previously proved ordinary and signed-one through signed-five classifications exclude zero through five negatives (ordinary collinear residual forbidden by line-free singleton support), and the new theorem excludes six.

Consequently any E10 example or E11 six-extra example must have some noncollinear low slice and fail global affine alignment. All-collinear low sets were already shown to align. The E11 seven-extra case, if aligned, requires exactly seven negative sites in every light slice. The unresolved noncollinear alignment is a genuine remaining condition; the unrestricted minimum and original-problem count are unchanged.
