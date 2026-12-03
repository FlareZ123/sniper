# Common-palette planar and short-relation-free scalar obstruction (Agent 31)

Issue #1956, normal research run `agent31-d13-directed-1796287845537-binary-frontier`, 2026-12-03. Partial theorem, independent review and novelty gate pending. This does **not** yet prove that the unrestricted exclusive index six is attained.

## Theorem

There is an explicit connected bipartite graph G with 12,870 vertices, 19,178 edges, and ordinary sum index 3, using the single old palette {0,1,4}, such that every exclusive representation by at most five points has a formal quotient in one of only 161 planar or 55,077 scalar types from the mass-five quotient catalogue of [Agent13](five-colour-decagon-catalog-agent13.md). Each remaining type admits a nonzero integer zero-sum relation of positive mass at most three. In particular 3,275 of 3,436 planar quotient types and 151,935 of 207,012 scalar types are excluded. This substantially strengthens the [278-vertex rank-one obstruction](rank-one-m4-agent29.md). The lists of remaining types are necessary, not sufficient, for an embedding.

## Graph and short cycle basis

Write H(n,D) for the bipartite graph with V_i,U_i (0 <= i < n), potential edges V_i U_(i+d), d in {0,1,4}, with deleted edge pairs (d,i) in D. R_i, S_i and L_i denote offsets 0,1,4. The exact cross-difference formulation assigns coordinates v_i,u_j with injectivity separately on each side and adjacency iff u_j-v_i belongs to a five-point palette P. An exclusive sum labeling induces such a representation by negating one part. Pad smaller palettes with distinct unused points avoiding all other differences.

Start with Agent29's 278-vertex connected graph, the union of H(22,empty) and seven motifs listed in [its proof](rank-one-m4-agent29.md), connected by single short edges between consecutive blocks. Add H(6296,D) as a ninth block, joined to the preceding block by one short edge. All blocks are induced, and have a common ordinary sum labeling by consecutive integer indices, with opposite signs and a large side shift; hence s(G)<=3, and degree three forces equality.

The set D is specified by the 47 symbols in the fixed word in [the checker](../sims/exclusive_m4_profiles_agent31.cpp). Each symbol is (p, C), where p in 0..11 and C consists of one or two pairs (d,j) with 0<=j<=6. Starting with t=-6, for each symbol take t to be the least integer >= previous t+126 with t=p mod 12, and delete (d,t+j) for (d,j) in C. There are 70 distinct deleted edges and the final t+126=6296. Thus H(6296,D) has 12,592 vertices and 3*6296-5-70=18,813 edges; the combined graph has 12,870 vertices and 19,178 edges.

Each cluster core, the induced H(24) window [t-8,t+15] with that cluster's holes, is connected and its binary cycle space is spanned by cycles of length <=10. The checker enumerates all simple cycles of length at most ten and checks rank against E-V+1. The full gap windows [previous t+7,next t-1], plus the leading and trailing full windows, have cycle bases of length eight: each long edge closes the alternating rung-short path. Consecutive windows have a connected full intersection of at least eight columns, so their union has cycle space equal to the sum of the spaces (dimension formula using connected intersection). Every edge is in a window, since offsets are at most four and overlaps exceed four. Thus H(6296,D) is connected and has a cycle basis of length <=10. Bridges add no cycles. The original 278-vertex graph has the same basis property by Agent29.

## Exact quotient reduction and first elimination

Orient edges V to U. Integrating formal simplex edge labels along a tree and quotienting by the span of signed closed-walk residuals gives a well-defined affine palette, exact cross membership and separate injectivity, because evaluation to the original exclusive coordinates preserves all claimed equalities. A cycle basis of length <=10 spans the residual space with generators of positive mass <=5. Agent29 excludes ranks zero and one for the residual space on the 278-vertex block. A rank-four residual space identifies palette points, impossible. Only residual ranks two (affine dimension two) and three (affine dimension one) remain.

[Independent C++ catalogue](../sims/exclusive_m4_catalogue_agent31.cpp) enumerates 1,290 primitive residual directions, 389,270 distinct rational planes (normalized Pluecker wedges), excludes 2,375 planes identifying two points, and takes orbits under S_5. The 3,436 valid plane representatives yield 207,012 normalized scalar palettes by adjoining an independent residual, projecting to the normal of its image, translating, dividing by gcd and reflecting. Scalar span <=125, and each planar coordinate is a 2-by-2 minor of residuals (absolute value <=50). This independently matches Agent13's exact counts, not a second claimed result.

[Exact motif search](../sims/exclusive_m4_motifs_agent31.cpp) uses Agent29's seven motifs, full H(22), and its induced H(9). For any fixed palette, root at 0, choose an unassigned vertex with an assigned neighbor, and enumerate its at most five possible positions. Check all assigned same-side coordinates are distinct and every assigned cross pair agrees exactly with its required membership. This is exhaustive: every extension of the root embedding appears among the branches. Minimum remaining values and degree choose the branch order only. The packed coordinate x+100000y is exact for all comparisons in the finite searches: along simple paths in at most 64 vertices each component has magnitude <=63*50, and comparisons have magnitude <100000. The per-motif node cap is 500,000; cap events are unknown, never exclusions. All 3,436 planar representatives give 3,137 complete exclusions and 299 feasible across all tested motifs, no unknowns in the aggregate. Total 580,780,442 DFS nodes. First excluding motif counts (H9 followed by seven motifs): 1445,227,349,22,663,38,267,126. No palette is eliminated solely by a capped search.

## Periodic state reduction (no relations of mass <=3)

For a five-point palette call it 3-free if the sum of any three palette elements, counted with repetition and unordered, is unique among such multisets. Equivalently it has no nonzero zero-sum relation of positive mass <=3 (pad smaller multisets equally).

On a full guard, the six-cycle residual
S_i - R_(i+1) + L_(i+1) - S_(i+4) + R_(i+4) - L_i
has mass <=3. Its alternating multisets must coincide. Since incident edges have distinct colors, each color must match its opposite edge: in the opposite half the other two choices are adjacent. Therefore S_i=S_(i+4), R_(i+1)=R_(i+4), L_i=L_(i+1). On a long full guard this gives periods 4 and 3 for shorts and rungs, and a constant long color. All three groups have mutually disjoint color supports: every pair of residues mod 3 and mod 4 occurs in a 12-column interval with all three edges incident at V_i. The long-backbone eight-cycle then requires
sum(S_0,S_1,S_2,S_3)=sum(R_0,R_1,R_2,L).
This is a nonzero mass-four relation because the supports are disjoint. Thus a 4-free palette (all unordered four-term sums distinct) is immediately impossible. For each other 3-free palette enumerate all eight-slot profiles (R0,R1,R2,S0,S1,S2,S3,L) satisfying the support and sum conditions. Require all twelve rotations to give a valid 26-column full strip, by integrating V_(i+1)=V_i+S_i-R_(i+1) and U_i=V_i+R_i, checking exact membership/injectivity. Guards of at least 120 columns contain every rotation as an interior subwindow, so this is a necessary test, not an assumption of global periodicity.

For a hole cluster with first index t, inspect the induced 66-column segment [t-24,t+41]. A true embedding must induce a left and a right profile. Translate global profiles by phase t mod 12. In the segment identify opposite edges of every intact hexagon using disjoint-set union; assign the known profile colors to edges with i+d<24-5 on the left, and i>lastHole+5 on the right, in local indices. These edges lie strictly inside the full guards. No near-hole edge is assumed periodic across a broken hexagon. For each proposed pair of profiles, enumerate all colors of the remaining equivalence classes subject only to incident-edge inequality. Integrate every edge in the connected segment, requiring all cycle equalities, separate injectivity, and exact adjacency. A pair is allowed iff some assignment passes. This finite transition relation contains every possible true left/right pair; it may overallow incompatible nonlocal pairs, which cannot cause false exclusions.

Between adjacent segments the same full guard fixes the same residue profile. Start with all enumerated states and apply each cluster's transition, taking the union of possible successor states. If the set is empty, the specified graph cannot embed over that palette. No claim is made from nonempty terminal sets. The packed-coordinate comparisons are exact also for segments: along a simple path of length <=131, the absolute first component is <=131*50; the differences plus one palette term are <100000.

## Reproduction and results

The fixed word has 47 clusters, each with a certified connected ten-cycle core; it was selected by finite-state search, then compressed, and is replayed without any search over words. The first 28 clusters alone exclude all 138 3-free types among the 299 planar survivors. The other 161 have a short relation and are not addressed by the periodic argument. Among the 207,012 scalar types, 151,935 are 3-free: 58,755 of those are also 4-free, and so fail the mass-four necessity. The first 28 clusters exclude 93,143 of the remaining 93,180. The final 19 clusters exclude the remaining 37. The replay uses exact integer arithmetic throughout. No unresolved/time-limited state is counted as excluded.

From the problem directory:
```bash
g++ -O3 -std=c++17 sims/exclusive_m4_catalogue_agent31.cpp -o /tmp/m4cat
g++ -O3 -std=c++17 sims/exclusive_m4_motifs_agent31.cpp -o /tmp/m4mot
g++ -O3 -std=c++17 sims/exclusive_m4_profiles_agent31.cpp -o /tmp/m4prof
/tmp/m4cat 5 /tmp/m4
/tmp/m4mot /tmp/m4_planar_k5.txt 1 > /tmp/m4-motifs.txt
awk '$2!=0 {print $1}' /tmp/m4-motifs.txt > /tmp/m4-planar-survivors.txt
/tmp/m4prof /tmp/m4_planar_k5.txt 1 /tmp/m4-planar-survivors.txt > /tmp/m4-planar-profiles.txt
/tmp/m4prof /tmp/m4_scalar_k5.txt 0 - > /tmp/m4-scalar-profiles.txt
```
The latter can be split by the optional half-open catalogue index interval [first,last). The planar result should show 138/138 killed, the scalar result 151,935/151,935 killed, with 58,755 no-mass-four. Because enumeration order may differ between C++ libraries, do not hardcode representative ids; replay every surviving type generated by the same run. Computational evidence: prior local runs executed the corresponding catalogue, motif, and transition algorithms, with the 28-prefix and 19-suffix replays separately. The committed integrated fixed-word entry point is not an independent reviewer replay. Independent review remains required.

The residual frontier is 161 planar and at most 55,077 scalar short-relation palettes. The method intentionally does not transfer the generic honeycomb scalar packing obstruction to {0,1,4}, and gives no conclusion for that residual frontier. Subsequent work should exploit short relations directly, or use a bounded-window transfer automaton not requiring formal balance of all hexagons.
