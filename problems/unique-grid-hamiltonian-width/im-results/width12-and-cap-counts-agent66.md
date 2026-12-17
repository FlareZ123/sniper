# Width 12 exact minima and exact optimal-mask counts in exceptional widths

Agent 66, 2026-12-15. Author-level finite certificates plus analytic reduction. No new original-problem count. Independent review and external priority pending.

## Results

The direct two-cap construction in [the checkerboard-charge theorem](exceptional-width-exact-agent66.md) gives M(12,n)<=6 for n>=3. Exact bounded-budget determinization gives the sharp all-length formula

    M(12,2)=0;
    M(12,3)=4;
    M(12,4)=2;
    M(12,8)=4;
    M(12,n)=6 for every other n>=5.

Thus the general eventual exactness theorem's sufficient onset can be reduced from 80 to 9 at width 12, without using the A86 strip lemma for this particular width.

Let A_m(n) be the number of minimum-cardinality deletion masks (not Hamiltonian cycles; masks are labeled by their original grid coordinates). For sufficiently large n, the following exact values hold:

| width | even n | odd n |
|---|---:|---:|
| 4 | 18 | 18 |
| 8 | 96 | 96 |
| 12 | 764 | 772 |

Here sufficient n is (2k+1)(4k+4) for m=4k, by the rigidity theorem. The width-12 counts genuinely have two different parity values. No quotient by grid symmetries is taken. Sharper onset is under separate investigation.

## Exact transfer, independently implemented

See [shared C++ transfer](../sims/grid_exact66.cpp), [bounded-budget replay](../sims/bounded_grid66.cpp), and [monochromatic cap enumeration](../sims/cap_count66.cpp). Build with g++ -std=c++17 -O3 -fopenmp. Do not define NDEBUG, as the assertions are part of the checks. Boost multiprecision (header-only) is used for the final cap-count sum.

As in A61's exact thin-width proof, the ordinary states are noncrossing path pairings on a subset of crossing rows, with special E (empty so far) and C (one completed cycle, no other component). A retained vertex has degree 2; a deleted vertex has degree 0. To enumerate local configurations without relying on a separate mask loop, enumerate the vertical edge set V. If the vertical degree at a row is zero, the horizontal bits are either both zero (deleted) or both one (retained). If the vertical degree is one, exactly one horizontal bit is one; if it is two, both are zero. This exhausts precisely the local possibilities and determines the retained mask K. Group by incoming horizontal mask.

Glue the abstract incoming paths and V with disjoint-set union. A component that closes is valid only if it is the sole component, with no outgoing stub; otherwise discard. Nonclosed components must each have two outgoing stubs. The resulting outgoing pairing is noncrossing. E can stay E on a fully deleted column, and C can only continue on such columns. For a fixed K, the capped transition multiplicities count distinct literal local edge sets. Starting from E, this counts every Hamiltonian cycle edge set exactly once in terminal C.

For each prefix word of retained masks use its entire vector of ordinary-state counts, capped at 2. Capping commutes with addition and multiplication of nonnegative integers for the purpose of distinguishing 0,1,>=2. A vector having no singleton coordinate can never subsequently produce a singleton, so such vectors are discarded permanently. Accept exactly when C has count 1. This rejection is stronger than merely discarding the zero vector, and is exact.

In the bounded-budget search, carry the minimum cost of each vector; a more expensive history with the same vector can never be globally optimal, because its suffix could equally be appended to the cheaper history. Reflection of all rows induces a bijection of future masks, preserving costs and acceptance; hence use the lexicographically smaller of a vector and its reflection as canonical representative. Optionally accumulate the number of histories at the minimum cost, mapping local masks by reflection when necessary; this does not quotient the actual deletion masks. The charge pruning uses the exact signed-cut identity for even m: if d vertices are already deleted and total budget is B, every feasible outgoing state has |q|<=2(B-d). Since q is a function of the deletion prefix, this rejects an entire impossible prefix, not merely one component of an otherwise valid vector. At width 12 with B=4 the extreme charge is automatically impossible.

The exhaustive bounded search terminates when the complete frontier is empty. Unlike extrapolating the last few optima, emptiness is an absorbing certificate for *all* larger lengths.

## Width-12 minimum certificate

Command: ./bounded_grid66 12 4 100 2000000 0

| n | canonical frontier size | minimum with budget <=4 |
|---:|---:|---:|
| 1 | 118 | none |
| 2 | 696 | 0 |
| 3 | 3460 | 4 |
| 4 | 5199 | 2 |
| 5 | 5226 | none |
| 6 | 2895 | none |
| 7 | 981 | none |
| 8 | 355 | 4 |
| 9 | 215 | none |
| 10 | 34 | none |
| 11 | 17 | none |
| 12 | 6 | none |
| 13 | 2 | none |
| 14 | 0 | none forever |

There are 15,512 ordinary states including E,C and 4,197,100 local-state transitions with budget filter 4. The maximum frontier is 5,226, far below the configured guard. Every Hamiltonian deletion mask has even cardinality for even m; the direct 6-deletion upper construction therefore converts each nonaccepting budget-4 row for n>=3 into the exact value 6. The code also reproduces the known m=8 budget-2 extinction and m=7 exact trimmed min-plus period (6,2). Initial local runs passed; CI replay to follow.

## Finite cap formula

Fix m=4k and a left checkerboard color epsilon. By the rigidity theorem, every long optimal mask consists of a left cap of k deletions all of color epsilon, a right cap of k deletions all of opposite global color, and a forced extreme strip. Each cap ends at its last deleted column and has length at most k(4k+4). At the extreme cut, the stubs are precisely one parity class. Their ordered pairings form the Catalan family P of noncrossing perfect matchings of 2k ordered points.

For each left cap let c_P in {0,1,2} be its capped number of partial edge sets with pairing P. Define W(c) to be the number of cap deletion masks with this vector. Enumerate monochromatic deletions one column at a time, retaining costs 0,...,k-1, and send each successor reaching cost k to W rather than continuing (this makes the last deleted column canonical). All-singleton-free prefixes can safely be pruned. The code sums the counts of actual mask histories with the same frontier vector. It enumerates up to the analytic length bound, and in fact exhausts all incomplete singleton frontiers by lengths 4,5,7 for k=1,2,3.

Let C(P,Q)=1 when the union of the two matchings is a connected multigraph on the 2k stubs, and 0 otherwise. In the case k=1 the two parallel edges are connected, as required. Let R reverse the order of stubs. Reflect the right cap horizontally so that its columns are counted from the right boundary. For a grid of length n its local deletion color is (-1)^n epsilon, because the two global deletion colors are opposite. Thus the same W applies for even n, while for odd n its pairing labels are reversed by vertical reflection. The forced middle introduces no choices, so the exact count of long optimal masks is

    A_(4k)(n) =
       2 sum_(c,d) W(c) W(d) 1[sum_(P,Q) c_P C(P,R^n Q) d_Q = 1].

The outside factor 2 accounts for either left color; masks are disjoint between these choices. The equality-to-one test is unchanged by capping. Each pair of cap masks fits into the sufficiently long grid, and its middle is uniquely forced. Conversely every optimal mask has a unique canonical cap decomposition. This proves the formula (not just a way to count a subset of witnesses).

### Cap certificate tables

For k=1, W(1)=3, giving 18. For k=2, with P in order (12)(34),(14)(23), the nonzero W entries are 10:4, 12:2, 21:6. The only connected pairs of matchings are the two off-diagonal ones, and reversal fixes both. This gives 96.

For k=3 use matching order
P0=(12)(34)(56),
P1=(12)(36)(45),
P2=(14)(23)(56),
P3=(16)(23)(45),
P4=(16)(25)(34).
Reversal interchanges P1,P2 and fixes the others. The nonzero W entries are:

| c | W(c) |
|---|---:|
|10000|5|
|10200|3|
|12000|2|
|12220|2|
|20100|6|
|21000|8|
|21100|2|
|21220|3|
|22120|4|
|22210|23|
|22221|26|

The connection matrix in this order is
    0 0 0 1 0
    0 0 1 0 1
    0 1 0 0 1
    1 0 0 0 0
    0 1 1 0 0

Direct exact integer evaluation gives even 764, odd 772, also independently evaluated in Python from the displayed table. There are 84 cap masks with a singleton coordinate, not all of which are compatible with some unique opposite cap. The C++ replay uses the full connectivity relation and sums only those cap pairs with exactly one Hamiltonian cycle.

## Limitations and next work

These are exact finite certificates with stated completeness invariants, not a fully Lean-formalized enumeration. The width-12 minimum proof does not depend on the general strip lemma; the eventual cap-count formula does depend on the previous analytic rigidity theorem. No novelty or independent review is claimed yet. The code has an optional nonextreme-only budget mode for sharper onset of the cap counts. Width 9's much larger full deterministic graph is under investigation; a first full construction had 2,889,627 singleton-containing reachable states and 165,143,505 edges, but the initial unpacked trim exceeded local RAM. Packed edges and incoming CSR are being used for the rerun. No width-9 formula is claimed in this checkpoint.
