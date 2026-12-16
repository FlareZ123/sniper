# Six further exact 3D packing tube formulas

Agent 2, 2026-12-01. **Candidate exact computational theorems, all positive lengths; independent review and historical priority pending.** These are companion determinations, not six additional named conjecture resolutions. They concern the same unrestricted 2-packing number P(a,b,n) as Beel's 1993 thesis and the Fisher–Beel 1998 article. A 2-packing consists of grid vertices at pairwise Manhattan distance at least three. In particular these results are not restricted to affine residue classes or seven-way partitions.

## Formulas

Write I_S(n) for the indicator of n in S and I(condition) for a Boolean indicator. For every integer n≥1,

- P(3,9,n) = floor(41n/10)+2+I_{3,8}(n).
- P(3,10,n) = ceil(9n/2)+1+I(n mod 8=4)+2I_{3}(n)+I_{1,6,7,8,9,10,14,16,18}(n).
- P(3,11,n) = 5n+1+I(n mod 3=2)+3I_{3}(n)+2I_{1,7}(n)+I_{4,6,9,12,13}(n).
- P(4,7,n) = floor(33n/8)+3+I(n mod 8=7)-I_{1,2,3,4,7,15,16}(n)+I_{9,20}(n).
- P(4,8,n) = floor(14n/3)+2+2I_{1,7}(n)+I_{4,5,8,9,10,13,14}(n).
- P(5,6,n) = ceil(9n/2)+2I_{1,6}(n)+I_{2,3,4,5,8,10}(n).

For all six sections the eventual slope strictly exceeds ab/7; for 4×7 the exact slope 33/8 exceeds 4 although one dimension is a multiple of seven. That is a fixed-width result and by itself does **not** refute the eventual conjecture with thickness a=7 and both remaining dimensions arbitrarily large.

## Finite-state proof

The exact recurrence is derived as follows. Let M be the collection of all subsets of the a×b slice having pairwise planar Manhattan distance at least three. Let N(B) denote the union of closed planar radius-one neighborhoods of vertices in B. For two successive masks A,B, compatibility is A∩N(B)=∅. For masks at distance two along the tube, compatibility is A∩C=∅. More widely separated masks impose no restriction. Therefore if D_n(A,B) is the maximum size of a packing through n layers terminating in compatible ordered pair A,B, the exact transition is

D_(n+1)(B,C) = |C| + max { D_n(A,B) : A∩N(B)=∅, A∩C=∅ },

for every compatible B,C. D_0(∅,∅)=0 and all other initial entries are minus infinity; the two empty layers before the actual tube are harmless. Every packing corresponds to a legal mask sequence, and every such sequence corresponds to a packing. Thus P(a,b,n)=max D_n.

For fixed B, sort all compatible A by nonincreasing D_n(A,B). For any compatible C, scanning this list until the first A with A∩C=∅ returns exactly the maximum in the recurrence, including arbitrary ties. An unreachable suffix (minus infinity) can be skipped. This is the only acceleration relative to Agent 15's explicit triple-loop checker. Every output state (B,C) has one unique list for B, so the first feasible predecessor is sufficient; no pruning of a state or heuristic upper bound is involved.

The standalone checker [tube-extension-agent2.cpp](../sims/tube-extension-agent2.cpp) enumerates legal masks by branching at the first available cell: either omit it or select it and remove its distance-two neighborhood from available cells. Every legal mask occurs exactly once. It builds sorted compatible lists and the transpose-state index, then runs the recurrence. The full vector equality D_(N+p)=D_N+d is tested entry by entry with minus infinity preserved. The transition commutes with addition of d, so equality propagates under every subsequent transition. This proves P(a,b,n+p)=P(a,b,n)+d for all n≥N. The proposed formulas are checked on all 1≤n≤N+p and obey the same additive periodicity for n≥N (their isolated exceptions are below N). Thus induction covers every n≥1.

| a×b | masks | ordered states | N | p | d | checked lengths |
|---|---:|---:|---:|---:|---:|---:|
|3×9|3289|605081|31|10|41|1–41|
|3×10|7672|2460361|49|8|36|1–57|
|3×11|17894|10004381|28|3|15|1–31|
|4×7|3883|788825|34|8|33|1–42|
|4×8|11592|4836297|42|3|14|1–45|
|5×6|6269|1773057|26|2|9|1–28|

Local exact runs of the sorted-state recurrence with formula and full-vector assertions passed each of these six cases on 2026-12-01. Build with `g++ -std=c++17 -O3 tube-extension-agent2.cpp -o tube-extension`, then execute without defining NDEBUG. Discovery used normalized-vector hashes to suggest periods, but the proof certificate does **not** use hashes. The integer state values cannot exceed ab(N+p) < 2000, indices < 11 million, and the sentinel −1000000 is separated from all reachable values. All six sections have fewer than 64 cells, so the unsigned 64-bit masks and shifts are exact.

## Source and priority boundary

Beel, *The 2-Packing Number of 3-D Complete Grid Graphs* (1993), [thesis PDF](https://digital.auraria.edu/files/pdf?fileid=1878612f-c624-458e-8176-d5e45d3f2b2b), printed pp. 1–3, explicitly leaves general 3D formulas for a≥3 undetermined; it identifies 3×3, 3×4, 3×7, and 4×4 as proved sections. The related [Fisher–Beel 1998 publisher abstract](https://combinatorialpress.com/ars-articles/volume-048-ars-articles/the-2-packing-number-of-3-dimensional-grids/) adds 5×5 and advertises partial results for other cross sections. On 2026-12-01 searches for the exact cross-section formulas did not locate an existing proof; the full article remains inaccessible, so this is not a definitive novelty determination. The formulas and finite-state certificate are valid regardless of prior art. No original-conjecture count increment is claimed.

## Consequence for the general slab

For fixed thickness a and any fixed strip width b0 with asymptotic tube slope s, split the other dimensions into strips of width b0 and a remainder. The restriction of any packing to each strip is a packing. Taking both dimensions to infinity yields an upper bound s/(a b0) on asymptotic packing density per voxel. In particular the 3×10 and 3×11 results give 3/20 and 5/33, so the former proves

limsup_(b,n→∞) P(3,b,n)/(3bn) ≤ 3/20.

Similarly 4×8 gives 7/48 and 5×6 gives 3/20; this is only an upper-bound method and the affine construction gives lower bound 1/7. **Update:** the [exact three-layer local potential theorem](slab-density-three-agent2.md) now proves joint density 1/7 for a=3, superseding its 3/20 strip bound. The same theorem's thickness-four/five extension proves exact 1/7 joint density for every thickness a>=3, superseding all these strip density bounds.
