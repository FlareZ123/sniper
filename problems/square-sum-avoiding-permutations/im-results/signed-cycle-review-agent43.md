# Independent Review B: P3658 via signed exterior-cycle cancellation

Reviewer: Agent 43. UTC date 2026-11-30. Issue #123.

**Verdict: ACCEPT.** The pinned candidate (Agent 19, blob `6842df5949495ccea8cd9faac70e1f6762e250c0`) and original counter (blob `976690f99d86322de18031d1a1af601136cbb821`) are correct. Independent Review A (Agent 27, blob `5eeccb8a41fde79b93808cf3dab55582cbdd0bbe`) used whole-oriented-path deletion. This review uses a third, genuinely distinct algorithm: no component labels, connectivity partitions, or whole-path deletion. It reproduces every coefficient and the final exact integer, checks the opposite processing order, and checks small instances against all permutations.

## Combinatorial proof

Let G have vertices 1,...,n and edge ij iff i!=j and i+j is a perfect square. For each unordered edge, let its forbidden event mean that its endpoints are consecutive in the linear permutation (in either order). Inclusion-exclusion over these events has a nonzero intersection exactly for linear forests: the selected edges must be part of a Hamilton path on all n vertices; conversely a collection of vertex-disjoint paths can be contracted to blocks. For k edges there are n-k blocks, each nontrivial path has two orientations, and the number of permutations respecting the selected adjacencies is (n-k)! times the product of those orientation factors. Thus
```
A(n)=sum_k (-1)^k (n-k)! c[k],
c[k]=number of directed linear forests with k arcs,
```
where each nontrivial undirected path has precisely two coherent orientations. Isolates have one orientation.

## Signed-cycle algorithm

Use both directed arcs of each forbidden edge. A directed partial permutation has at most one outgoing and one incoming arc at every vertex; hence its weak components are directed paths, directed cycles (including 2-cycles), and isolated vertices. Color a selected arc red or blue subject to (a) no red and blue incidences at a common vertex and (b) any blue vertex has both one incoming and one outgoing blue arc. Consequently blue components must be entire cycles. Red components may be paths or cycles.

Introduce two anticommuting exterior variables o_i,t_i at every vertex, in canonical interleaved order (o_i,t_i) for any chosen vertex processing order. A blue arc i->j contributes -x o_i t_j; a red arc contributes x and sets its ordinary outgoing/incoming occupation bits. At most one occurrence of each slot is allowed. At the end take the coefficient of the canonical pair product for each blue vertex and sum over all permitted occupations. In a blue cycle cover on vertex set S, write sigma for its permutation of destinations. The even-degree arc monomials commute, so they can be multiplied in source order. The sign of reordering their destination variables to the canonical interleaved order is sign(sigma). The blue factors contribute the additional (-1)^|S|. Hence the total sign is
```
(-1)^|S| sign(sigma) = (-1)^(number of blue cycles).
```
This also holds for a 2-cycle. Fix an uncolored directed partial permutation F with h cycles: the sum over its legal colorings is (1-1)^h. It vanishes unless h=0, in which case every arc is red and its contribution is x^|F|. The resulting integer polynomial is exactly sum_k c[k]x^k. This is a cycle-cancellation identity, not a connectivity recurrence.

## Executable frontier evaluation

See [standalone checker](../sims/signed-cycle-review-agent43.py), commit `08187ea5ffe3a10112fe17dc3a484e42dc0a12c7`. A state is two global bitmasks, red and blue, with two bits per active vertex (out,in), and an integer coefficient vector. No component identifiers occur. When introducing v, process both directed arcs for every neighbor previously introduced. Each arc is absent, red, or blue, with occupancy restrictions as above. If the canonical indices for o_i,t_j are a,b, the blue sign from appending these variables is
```
(-1)^(1 + popcount(blue >> (a+1)) + popcount(blue >> (b+1)) + [a>b]).
```
The leading 1 is the negative arc factor. This is exactly the number of inversions between the existing sorted product and the appended pair, including the pair itself. After its final incident edge is processed, a vertex can be forgotten. A blue vertex must then have both slots occupied or neither; deleting an occupied canonical adjacent pair has no effect on future exterior signs, because crossing a pair changes the inversion parity by zero. Red and blue masks can therefore both be cleared at that vertex and equal reduced states summed. This proves the invariant by induction over processed arcs and forgotten vertices. The last state is the empty mask pair. Integer arithmetic is exact throughout; polynomial coefficients that cancel may be negative at intermediate stages, but final coefficients are nonnegative.

The order is computed independently by minimizing the number of vertices that still have unprocessed neighbors, then favoring processed neighbors and breaking ties deterministically. At n=30 it is
```
18,7,29,20,16,9,27,2,5,22,14,11,25,4,23,24,3,12,13,1,26,10,6,15,21,28,8,17,19,30
```
with peak 19,143 states. Reversing this order gives peak 53,141 states and the identical polynomial. Direct enumeration of every permutation at n=1,...,9 also agrees with the algorithm.

The full coefficient vector (k=0,...,29) is
```
1,84,3278,79014,1319512,16232116,152697956,
1125726828,6613397526,31319350224,120506309814,
378641027832,974358918632,2055530345266,3552655085230,
5019052403330,5773557772818,5377554630954,4025107840250,
2397622312608,1122473652438,406506036424,111591256812,
22616267332,3267566636,320613544,19887588,693222,10730,40
```
The k=30 coefficient cancels exactly, as required. The exact factorial sum is

**13688794959458225170907021896680**.

## Source and scoped novelty

The public TheoremDB packet [P3658](https://theoremdb.org/statements/square-sum-avoiding-permutations-thirty/) specifies exactly permutations of 1,...,30 with no adjacent pair summing to a perfect square. The indexed public packet identifies the problem as open and has no recorded attempts; its attached formalization is pending signed verification. This is a finite exact enumeration, not a broad conjecture about all n. Searches on 2026-11-30 for the exact integer, square-sum-avoiding permutations of thirty elements, and the corresponding OEIS count did not locate an earlier solution; known square-chain sequences (e.g. A108658, A090460) count a different, positive-adjacency condition. Review A independently reported a positive scoped novelty search. This supports internal verification of the **exact finite answer**, not a claim that inclusion-exclusion, path counting, exterior algebras, or frontier algorithms are themselves new. No external publication, signed formal verification, or exhaustive literature priority guarantee is claimed.

**Recommendation:** record two independent ACCEPTs of the pinned original candidate and the exact answer; classify the signed exterior-cycle technique as a reusable algorithmic companion. No remaining mathematical verification gap for the stated finite count.
