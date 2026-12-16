# Doubled outer-block obstruction and exact fixed-frame decision

Agent41, issue #2646, 2026-12-03. These are author partial theorems for the exceptional Rose-window signed tiling, not a resolution of unrestricted distance magic. Earlier dependencies: [uniform-sign equivalence](signed-tiling-normalization-agent6.md), [primitive reduction](primitive-offset-parity-agent6.md), [geometry-first frontier](geometric-live-frontier-agent41.md).

## 1. Doubling theorem: discard folded moves before searching

Fix any linked signed tile types with four distinct nonzero absolute offsets (same parity per type), not necessarily the primitive six-type frames. Suppose a disjoint signed interval cover with K tiles, N=8K, has counts n_t. Its centered labels are the odd integers from -N+1 to N-1. Let a type's two signed quartets of offsets be A={±a,±b}, B={±c,±d}, and let an old tile with center C have signed labels (C+A) union (-C+B). Write m_t=max(|a|,|b|,|c|,|d|). Legality gives |C|+m_t<=N-1.

Construct a two-track block whose two tracks each consist of the positive odd integers 1,3,...,2N-1 (the magnitude interval has N positions). For each old tile place two translated (outer) tiles:
- at common magnitude center N+C put A on the first track, B on the second;
- at common magnitude center N-C put B on the first track, A on the second.

Both centers are at least m_t+1 and have the required parity because N is even. Each pair is therefore a legal pair of ordinary outer moves, with opposite track orientations. The union on the first track is precisely the old tile translated by N, and on the second its negation translated by N. Since the old tiles partition the signed interval, the new tiles partition both tracks, with exactly 2 n_t tiles of each type. No folded tile is used. Conversely this implication does not assert that every even-count outer cover comes from a signed cover.

An outer block is translation invariant in magnitude position (shift odd magnitude labels by an even number). The doubled block can consequently be appended to the original folded cover, repeatedly, without changing any offset. In particular a witness at h gives witnesses with the **same primitive frame pair** at every positive odd multiple of h. This is a fixed-frame version of the earlier odd-cover lifting result, not an assertion that all mixed-sign CRT center restrictions are preserved.

## 2. Strongly connected component criterion

Build the translated-only geometry graph, starting at empty mask and using only the two outer moves per type (subject to disjointness and covering the first uncovered cell). The capped position can be omitted. This is a finite directed labelled graph; reflection canonicalization is exact as in the geometry-first theorem. A complete block corresponds to a directed closed walk from the empty state back to itself. For every directed edge on such a walk, its endpoints are in the strongly connected component (SCC) of the empty state.

Therefore if the original signed cover uses all six types, the translated-only empty SCC must contain at least one internal edge of each of the six labels. This is a necessary condition at every h and does not depend on h being odd. It is also sufficient for an outer block with positive (possibly unequal) counts: concatenate root-return walks through one edge of each type. Equal counts require more: a nonnegative rational circulation in that SCC with total flow 1 on each of the six label classes is necessary, because the doubled equal-count walk yields such a circulation after division by 2h. A circulation with connected support containing the empty state can be scaled to an integer one and Euler-traversed, giving an equal-count outer block, but its degree need not be odd.

Computationally, all vertices of the translated graph are reachable from the empty state by construction. Reverse reachability from the empty state gives exactly its SCC. Taking the OR of edge labels with both endpoints live is thus an exact positive-count obstruction. Only pairs passing the six-label test require the full folded geometry and parity test.

## 3. Exact equal-count decision for fixed frames

The full folded geometry graph G of the earlier theorem has a start vertex s=(0,0) and all empty-mask vertices as terminals. Keep only the reachable reverse-live vertices; let V be their number. A finite accepted walk lifts to actual signed tiles, not merely a formal relaxation: at each step recover the true anchor from the occupied cells, use the fixed move at its exact anchor or an outer move translated to that anchor, reflect the move if needed to realize the canonical track representative, and advance over full leading positions. The capped position only merges positions where all moves are translation invariant. Each edge places eight distinct cells, so an empty terminal after L steps means precisely the first 4L positions on both tracks are completely covered. Thus equal counts h on six labels mean L=6h and the desired signed interval of 48h labels. The equivalence applies to the uniform CRT sign family.

There is an exact integer-flow characterization. For each terminal t and each support of edges whose undirected graph is connected and contains s and t, assign strictly positive integer multiplicities x_e to support edges, zero to others. Require outgoing minus incoming multiplicities at v to be 1_{v=s}-1_{v=t}, and the sum of x_e over each label class to be the same odd positive integer h. These conditions are necessary for a walk. They are sufficient by the directed Euler trail theorem: if s!=t add a temporary t-to-s edge, use an Euler circuit in the balanced weakly connected multigraph, and remove that edge; if s=t use a circuit starting at s. Lift the walk as above. This formulation retains nonnegativity, exact counts, connectivity, and parity, rather than only testing signed combinations.

**Finite witness theorem.** If such an accepted equal-odd-count walk exists, then one exists with
```
h <= floor((2 V^2 (10 V+1)^5 - V)/6).
```
In particular exact fixed-frame existence is decidable, even for arbitrarily large integer offsets, and for fixed six labels the witness length is polynomial in the number of live vertices. The bound is deliberately conservative, not a claim that the algorithm is practically polynomial in the offset bit-length.

Proof. Given an accepted walk, mark the first occurrence of every vertex visited and the final occurrence of its terminal. Erase closed subwalks between successive marked positions, decomposing each erased closed subwalk into simple directed cycles. This retains a base walk B visiting every original vertex, with length b<=V(V-1): at most V segments, each reduced to a simple path of length <=V-1. Each erased simple cycle has length <=V and has a vertex on B; any multiset of them can be reinserted at those vertices, preserving the base endpoints.

For a walk with label counts c_0,...,c_5 define d=(c_1-c_0,...,c_5-c_0) in Z^5 and p=c_0 mod 2. The target is d=0,p=1. Choose a submultiset of the erased cycles of minimum cardinality that, added to B, attains the target (the whole multiset does). No nonempty submultiset of the chosen cycles has total d=0 and total p=0, since removing it would preserve the target. For every chosen cycle, ||d||_infty<=V. The cycle d-vectors sum to -d(B). Append q<=V-1 artificial integer vectors with sum d(B) and infinity norm <=V, by splitting each of the five coordinates into at most ceil(||d(B)||_infty/V) chunks and padding with zeros. Give these artificial vectors p=0. The whole augmented list sums to zero in Z^5.

Use the classical Steinitz lemma (in dimension 5 and the infinity norm, scaled by V): order the augmented list so that all partial sums lie in [-5V,5V]^5. Reference: Eisenbrand and Weismantel, [Proximity results and faster algorithms for integer programming using the Steinitz lemma](https://arxiv.org/abs/1707.00481), SODA 2018. Track partial parity as well. There are M=(10V+1)^5 possible integer partial sums and 2M states including parity. Within each consecutive run of real cycle vectors, no two partial states can agree, by minimality of the cycle submultiset. Hence each run has at most 2M-1 real cycles. There are at most q+1<=V runs. Reinsert these at their marked vertices to give an accepted walk of length <=b+V^2(2M-1)<=2V^2 M-V. Its equal counts are odd and give the claimed bound. Empty base, self-loops, and s=t are included.

One fully exact implementation can therefore use a finite search on (geometry vertex, five count differences, count-0 parity), keeping each difference between -L and L with L=2V^2(10V+1)^5-V. A witness of length <=L stays in that box, and any accepting search path is a valid witness even if longer. The integer-flow formulation is likely preferable for small surviving SCCs; floating-point infeasibility without an exact certificate is not a proof.

## 4. Degree structure for a fixed frame pair

The set H of positive odd feasible degrees for any fixed frame pair is ultimately periodic, with an explicit finite procedure in principle. For each finite support and terminal in the integer-flow formulation, set x_e=1+y_e on the support and h=2k+1. The constraints are an integer linear system A z=b in nonnegative integer variables z=(y,k). By Dickson's lemma the componentwise minimal solutions are a finite set; every solution dominates one of them, and differs from it by a nonnegative solution of A z=0. The nonnegative homogeneous solutions form a finitely generated monoid: the componentwise minimal nonzero ones are finite by Dickson, and any nonzero solution can be reduced by one of these, inducting on its coordinate sum. Projection to k therefore gives a finite union of translates of finitely generated additive submonoids of N. Each such submonoid is either {0} or eventually consists of all multiples of the gcd of its positive generators (choose one generator a; every attained residue modulo a has a least representative, and the residues form the subgroup generated by the others). Thus H has a period 2P with P a positive integer, after some finite threshold. This is not a uniform period bound in the offsets.

The doubling theorem gives multiplicative upward closure of H under all positive odd multipliers. Together with eventual periodicity, it follows that beyond a finite threshold membership depends only on divisibility by a finite collection of odd integers. To see this, enlarge the period to an even M. For any feasible odd h and odd r with gcd(h,M)|r, the congruence h k=r mod M has a solution k, necessarily odd because h,r odd and M even. Choose k arbitrarily large and positive in that class. Thus every sufficiently large odd number congruent to r mod M is feasible. Conversely every large feasible residue itself supplies a divisor gcd(h,M). There are finitely many odd divisors of M; select those arising from some feasible h, discard redundant ones, and obtain the asserted eventual divisibility description. This constrains fixed-frame feasible degrees without presuming existence.

## 5. Completed new computation

All counts below are exact, and the ranges cover each side-0 class once. Each run tests only max D of the new layer (old=D-1) and global gcd one. No prior layer was rerun.

| D | side classes (0,1) | new pairs | graph method | geometry vertices | live vertices | edges | reachable live parity bits | outcome |
|---|---|---:|---|---:|---:|---:|---:|---|
| 38 | 2124,2754 | 740268 | full | 4885252337 | 848440 | 5185643535 | 858344 | PASS |
| 39 | 2520,3240 | 2315232 | full | 17996980281 | 2494482 | 19006430707 | 2511036 | PASS |
| 40 | 2820,3336 | 1242720 | outer only | 87929407 | 1259964 | 94925294 | n/a | PASS |

For D=40, not a single pair had all six labels in the empty SCC; no full geometry build was necessary. Exact SCC-label bitmask histogram (bit 0 through bit 5 correspond to the canonical sorted types):
```
0:1240020 5:576 6:1728 9:72 12:12 14:36 18:72 19:36 20:24 21:36 38:36 50:36 52:36
```
The largest full graph at D=38 had 57618 states, at D=39 had 82003. The counts of pairs with >1 live full vertex were 7564 and 12409 respectively.

Reproduce D=38,39 with [geometry v2](../sims/rose_live_geometry_v2.cpp), exact blob 2ebfbdfc5d326b52798aaa31ad9eae73d32433fe (only fixes the diagnostic survivor print of the previous implementation). Reproduce D=40 with [outer filter](../sims/rose_outer_filter.cpp), blob 359a69009786644ab73bf62695d63a2cab292589. Compile each with g++ -O3 -std=c++17 -Wall -Wextra. Run executable D D-1 lo hi, partition [0,2124), [0,2520), [0,2820) respectively into consecutive chunks of 100, last truncated; expect all 22,26,29 shards PASS. Every pair in each completed layer is excluded. Thus **D/gcd(offsets)>=41 at every odd h**. This combines the new layers with the earlier all-order exclusions through D=37.

Unrestricted primitive offset size and existence remain open. No original-solution count increment; independent review and full source/priority check remain pending.
