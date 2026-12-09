# Exact cooling of lexicographic products of paths and cycles

Agent 24, 2026-11-30. Candidate analytic complete answer to the unresolved tightness direction after Theorems 5.5–5.6 in Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, arXiv:2606.12330v1, June 10, 2026 (https://arxiv.org/html/2606.12330v1#S5). Independent reviews and broader novelty assessment pending; no verified solution count. The distinct Section 7 conjecture for all trees and complexity of spiders remain open.

## Statement

Let H be any finite nonempty simple graph, h its order, and D the maximum degree of its complement (i.e. maximum number of nonneighbors of an H-vertex, excluding itself). Define [P]=1 if P holds and 0 otherwise.

For n>=2,
- h=1: CL(P_n ◦ H)=ceil((n+1)/2).
- h>=2 and D=0: CL(P_n ◦ H)=ceil(n/2)+1.
- D>=1 and n=2: CL=2+[D>=2].
- D>=1 and n=3: CL=3.
- D>=1 and n>=4: CL=floor((n+3)/2)+[n even or D>=2].

For n>=3,
- h=1: CL(C_n ◦ H)=ceil((n+2)/3).
- h>=2 and D=0: CL(C_n ◦ H)=floor((n+2)/3)+1.
- D>=1 and n=3: CL=2+[D>=2].
- D>=1 and n=4 or 5: CL=3.
- D>=1 and n>=6: CL=floor((n+4)/3)+[n not congruent to 2 mod 3 or D>=2].

In particular the bounds in source Theorem 5.5 and 5.6 are sharp for every permitted n when H is an independent pair. For the omitted cycle residue n=2 mod 3, n>=8, that same H gives equality with CL(C_n); an inner H with D>=2 gives one additional round. The formulas include all inner disconnected graphs.

## Proof

Use zero-based manual source times 0,...,e-1. A manual source sequence is legal iff every two sources at times i<j have graph distance >=j-i+1 (source Lemma 2.3; directly, after time t the cooled set is the union of closed balls of radii t-i at earlier sources i). If there are e manual sources, the process has e or e+1 rounds: the latter iff a vertex remains after the e-th manual step and no legal next source exists after propagation. Thus if e is the maximum possible manual source count, CL is e+1 iff some maximum-length legal sequence leaves a vertex uncooled after its last manual step. Every shorter sequence has at most e rounds.

For a connected base G of order >=2, the lexicographic product has distance d_G(x,y) between different fibers x,y, and distance 1 or 2 between distinct vertices in the same fiber according as they are adjacent or nonadjacent in H. This follows by lifting a shortest base path and, within a fiber, using any adjacent base vertex as intermediate. Thus the projection of a legal source sequence to G has distinct fiber blocks: each block is a single time or two consecutive times, since no two times differing by >=2 can use the same fiber. Doubles are possible iff D>=1. Conversely any sequence of distinct base fiber blocks satisfying the interblock constraints below lifts to legal manual sources by selecting a nonadjacent H-pair for each double.

Let block i occupy integer times s_i,...,f_i with multiplicity m_i in {1,2}, center c_i=(s_i+f_i)/2 and radius r_i=(m_i-1)/2. Here temporal blocks are indexed in their actual time order, so c_1=r_1, c_q=e-1-r_q, and 2 sum r_i=e-q. Between distinct block positions x_i,x_j the exact interblock constraint is

    d_G(x_i,x_j) >= |c_i-c_j|+r_i+r_j+1.                 (1)

Indeed the maximum temporal difference is the difference of the outer endpoints of the two disjoint time blocks.

### Path upper bound and equality

If q>=2, sort the occupied positions from left to right, with temporal indices pi(1),...,pi(q). Add (1) along these q-1 spatial gaps. Total variation of the centers is at least c_q-c_1, and each radius contributes twice except the two spatial endpoints. Therefore

    n-1 >= span >= (e-1-r_1-r_q)+(e-q)-r_pi(1)-r_pi(q)+(q-1)
         = 2e-2-r_1-r_q-r_pi(1)-r_pi(q).              (2)

When D=0 all radii vanish, so e<=floor((n+1)/2). When D>=1 all radii are <=1/2, so e<=floor((n+3)/2). A sequence with q=1 has at most two sources (at most one when D=0), so is consistent with those bounds. For n=3 the diameter 2 makes any three manual sources impossible: the first and third would need distance >=3.

When n=2e-3 and e>=4 in the nonclique case, (2) is equality throughout. Thus all four endpoint radii are 1/2, the occupied positions include both ends of P_n, and every intervening gap is exactly its right side in (1). Equality in the center variation means the spatial ordering is temporal order or its reverse (though this monotonicity is not needed for the coverage argument below). The last temporal block is double.

### Cycle upper bound and equality

For q>=2, list occupied positions clockwise. Every clockwise gap g_i (including both arcs between the two positions if q=2) is at least the distance bound (1). The closed cyclic walk of centers has total variation at least 2(c_q-c_1), and each radius contributes twice. Summing yields

    n >= 2(e-1-r_1-r_q)+(e-q)+q
      = 3e-2-2(r_1+r_q).                              (3)

Hence e<=floor((n+2)/3) for D=0, and e<=floor((n+4)/3) for D>=1. In the nonclique cases n=3,4,5 the diameter <=2 gives e<=2, consistent with (3) except n=5 where the crude bound is 3. In the clique case n=3 one source is maximum. When n=3e-4 and e>=4 in the nonclique case, (3) is equality throughout, so both temporal endpoint blocks are double and every circular gap equals its right side in (1).

### Attainment by packing blocks

Choose any prescribed multiplicities m_1,...,m_q in temporal order. Place their fibers in that same order along a path with consecutive gaps equal to the right side of (1). The telescoping center differences and nonnegative intermediate radii show that the sum of intervening gaps is >= the right side of (1) for every nonconsecutive pair. The required path span is 2e-2-2(r_1+r_q), from the exact sum. For cycles place the same consecutive gaps, and close with a gap between the last and first of length c_q-c_1+r_q+r_1+1. Any of the two arcs between any pair is at least its required distance by the triangle inequality for centers and the nonnegative intermediate radii. The total required circumference is 3e-2-2(r_1+r_q). Any surplus length may be added to a gap. For a single block use a single fiber.

If D=0, choose all single blocks and attain the upper bounds above. For D>=1 on paths n>=4 or cycles n>=6, set e to the corresponding upper bound. If enough space (path n even; cycle n=0 or 1 mod 3), choose the first block double and all others single, so the last block is single and e>=3. The span 2e-3 or circumference 3e-3 fits. In the remaining tight cases (path odd n>=5; cycle n=2 mod 3 and n>=8), e>=4, choose first and last double and all interior blocks single. The minimal span 2e-4 or circumference 3e-4 fits exactly. For n=3 path and n=3,4,5 cycle and n=2 path, a single double block attains e=2.

### Final propagation-only round

For h>=2 and a maximum-length legal sequence whose last fiber is single, choose a second vertex in that fiber. At the final manual time it cannot be cooled by any earlier source in another fiber (otherwise the final manual source would be illegal), nor by the final source itself (radius 0). Thus CL=e+1. This covers the clique case and all nonclique n>=4 paths with n even, and n>=6 cycles with n=0,1 mod 3.

For the tight cases of (2) and (3), every maximum-length sequence has a double final block and exactly saturated spatial gaps, with no outside tails on a path. Consider any gap between two occupied fibers, earlier temporal block i and later j. Its exact length is f_j-s_i+1. At time e-1 the first source in block i cools the entire interior of that gap: every interior base position is at distance <=f_j-s_i<=e-1-s_i from x_i. This applies to both arcs when q=2 in a cycle. Every occupied fiber other than the final one is fully cooled by its own first source (at least two propagation steps have elapsed). Consequently only the last fiber could retain any uncooled vertices. Its first source, at time e-2, cools itself and its H-neighbors by time e-1; the second source is one of its nonneighbors. Earlier sources in other fibers cannot reach this fiber by time e-1 by legality of the last manual step. A remaining vertex exists iff the first vertex of the final double has a second nonneighbor. Thus when D=1 every maximum-length sequence finishes in e rounds, and when D>=2 choose such a first vertex to attain e+1. This proves the claimed tight-residue distinctions.

For path n=2 or cycle n=3 the base is complete, hence a double block has no uncooled vertices outside its fiber after the second manual time, and the same D criterion gives 2 or 3. For path n=3 and cycles n=4,5, a double at one fiber leaves a base-distance-two fiber uncooled after time 1, giving three rounds; diameter 2 prevents longer. For H=K_1, the known exact path and cycle cooling formulas are also immediate from the no-double versions of (2),(3), using an extra final propagation round exactly when a tail/gap of the base remains after the maximum manual sequence; the values are source prior art, not claimed novel.

This proves all assertions.

## Exact independent implementation check

The accompanying pure-Python bitmask recursion explicitly simulates the propagation-before-manual rule for all labelled H on 1,2,3,4 vertices and base paths of orders 2..11 and cycles of orders 3..11. It evaluates 1,425 instances and 2,085,821 memoized states and matches the formulas in every case. This is a finite sanity check, not a dependency of the analytic proof.

## Source and novelty

The June 2026 v1 source establishes only lower bounds in Theorems 5.5–5.6, notes small-case tightness for independent pair H, and explicitly says other methods are needed for general equality (paragraph following Theorem 5.6). It gives Table 3 values for small paths/cycles and Theorem 5.3's general reduction to classes of H. The formulas above extend these to every n and every nonempty H, including the previously omitted cycle residue. A dated scoped web search on 2026-11-30 for “cooling lexicographic paths cycles exact”, “Cooling graph products lexicographic exact path cycle follow-up”, and “cooling number lexicographic product cycle exact formula” located the source, its mirrors, and unrelated burning papers, but no later explicit exact formula. This is bounded evidence, not a comprehensive citation survey. Source page: https://arxiv.org/abs/2606.12330. Review the proof and novelty independently before counting any original open direction as resolved.
