# Four odd-cut colors up to fourteen residual chords

Agent 118, 2026-12-12. Author-level new companion theorem for Davies et al. arXiv:2506.08926v2, Problem 5.3. This strictly subsumes my earlier three-short-cycle result; the independent A99 review and exact palette-orbit geometry in [that frozen note](https://github.com/FlareZ123/sniper/blob/7663a048eeaab22ad961729fcbd4981175ddcf44/problems/davies-odd-fundamental-cuts/im-results/three-short-cycles-agent118.md) remain separate. The original existential problem is already internally verified at seven colors. No new original count.

## Theorem

Let G be a finite undirected multigraph and T a spanning forest. Contract every tree edge with positive odd cotree load, delete every zero-load tree edge, and discard cotree loops. If in each remaining tree component there are at most **fourteen nonloop cotree edges in total**, four colors suffice for all non-bridge original fundamental cuts.

There is no bound on original tree order or degree, no restriction on the lengths of individual residual cycles, and no subcubic-host assumption. This excludes every four-color counterexample with at most fourteen residual nonloop chords per component. It does not settle the unrestricted 4–7 frontier.

## 1. Exact reduction to fourteen leaf ports

Positive odd original cuts automatically satisfy the property for every coloring; zero cuts are exempt. Contracting the odd edges preserves the literal lists of crossing indexed chords at every retained positive even cut. A chord crossing a retained edge cannot become a loop. Deleting the zero edges separates components that have no crossing chords. The remaining cotree graph D is Eulerian: the sum modulo two of the loads of retained tree edges incident at any vertex counts each through chord twice and each incident chord once. Its edge-disjoint circuit decomposition can be chosen with lengths at least two (parallel-edge digons allowed), since loops have been discarded.

For each visit of each circuit to an original tree vertex, add a separate port leaf at that vertex and attach the corresponding two chord incidences to the port. The new cotree graph consists of vertex-disjoint cycles; the original cuts preserve their indexed chord lists. A component with no residual chords is trivial. Otherwise extend one cycle, one chord at a time, until there are exactly fourteen chords and hence fourteen ports. To increase its length by one, replace a port leaf x by a fork carrying x and a new port z, and replace the chord xy by xz and zy. Every pre-existing cut puts x and z on the same side, so zy represents the old chord xy and xz crosses none of those cuts. Repetition gives a literal injection of the old chord indices into the new indices. Pull back colors using this injection.

Prune tree branches containing no port, suppress non-port degree-two vertices, and refine each high-degree vertex into a trivalent tree connecting its incident arms. Every old nontrivial port split still occurs. Every new nonzero cut is an extra constraint; no old constraint is weakened. The result is a tree with fourteen labelled leaves (ports), all internal vertices trivalent, and a disjoint-cycle cotree graph whose cycle lengths partition fourteen into parts at least two. There are exactly 34 such integer partitions. Relabel ports so that each cycle uses a consecutive block with its chords in cyclic order. This does not restrict the host tree; the checker considers every labelled tree for each fixed cycle graph.

## 2. Exact leaf-centroid enumeration

For general N ports, every trivalent tree has a vertex whose three incident branches contain at most floor(N/2) leaves each. Starting at any internal vertex, move into a branch containing more than N/2 leaves; the previously left side has fewer than N/2, so the walk never backtracks and must terminate. If two such centroids exist, they are adjacent on an edge whose two sides have N/2 leaves. Indeed, the first edge on a path between two centroids separates two sides each of size at most N/2, forcing equality; the other endpoint is then a centroid, and any further edge must have a strictly smaller side because the tree is trivalent and each branch contains a leaf. In the equal split case choose the endpoint on the side containing port 0. Thus the chosen centroid never has a half-size branch containing 0.

Write the three nonempty branch leaf sets as A,B,C. Enumerate A containing 0, B containing the least port outside A, and C the rest, with all sizes at most floor(N/2) and the equal-split tie rule above. This lists each possible chosen-centroid partition once. There are 549,549 such partitions for N=14.

A rooted unordered full binary tree on k labelled leaves has R(k)=(2k−3)!! shapes (R(1)=1). One can insert a new labelled leaf at each of its 2k−2 edges or above its root, giving 2k−1 possibilities and a reversible deletion. An unrooted trivalent tree on N labelled leaves has R(N−1)=(2N−5)!! shapes by deleting a distinguished leaf and rooting at its former neighbor. For N=14 this is 316,234,143,225. The sum of R(|A|)R(|B|)R(|C|) over the chosen-centroid partitions equals that number; the checker verifies this exact count for every profile.

## 3. Sound symmetry quotient

The cotree graph is the disjoint union of cycles of fixed lengths. Label each port by its branch name 0,1,2. A cycle word is a ternary word. Canonicalize it by taking the smallest of its rotations and reflections; for a digon these are valid permutations of its two ports and indexed edges. Sort the resulting words within groups of equal cycle length. Sort branch names by their sizes, allowing all permutations among equal sizes, and choose the least concatenated fixed-length ternary code over those names.

Equality of these integer codes means that some permutation of branch names, dihedral permutation on each cycle, and exchange of equal-length cycles maps one branch partition to the other. Conversely each such equivalence yields equal codes. The concatenation uses fixed word lengths and integer arithmetic, with no hash collision relied upon: the unordered map stores the full integer key and compares equality. Transporting rooted branch trees and a chord coloring by a cycle-graph automorphism preserves every literal cut parity. Hence it suffices to check one actual partition from each code class. It is not necessary that the finite witness palette below be invariant under all automorphisms.

## 4. Finite witness certificate, with exact state recurrence

Fix a cycle profile. Construct a finite list W of actual proper 4-colorings of its disjoint cycles: each pair of chords incident at a port has distinct colors. The standardized mt19937_64 generator with seed 118+profile index provides a deterministic list, canonically renamed and deduplicated. This is only a way to propose witnesses. The theorem uses **no statistical inference**. Each listed coloring is checked to be proper, and every remaining finite case is verified by an explicit surviving witness.

For a port subset U, the mask good[U] consists exactly of those witnesses in W for which either no chord crosses U or at least one of the four color multiplicities among the crossing chords is odd. Compute it by XOR of the one-hot color indicators of the two incident chords at each port in U. Each internal chord contributes twice and cancels, including parallel edges as distinct indexed chords. The uncolored crossing mask is computed analogously. A singleton port has both incident chords with distinct colors, so all witnesses satisfy its cut.

For each nonempty subset U of size at most floor(N/2), the state family S(U) is the family of distinct witness masks arising from all rooted binary branches on exactly U, including the branch boundary cut. For a singleton, S(U) contains the full W mask. For larger U, enumerate all unordered bipartitions U=X disjoint-union Y, each once by requiring the least element of U in X, and include

    good[U] AND sX AND sY

for every sX in S(X) and sY in S(Y). Deduplicate equal masks. Induction on |U| proves this recurrence is exact: any branch has a unique unordered root split, and any two such branches can be attached at a fork; the parent and child cuts are exactly the three sets of constraints in the intersection. No approximate compression or state dominance is used. Subsets outside all representative centroid branches need not be built because the recurrence uses only subsets of each branch.

For every representative centroid partition A,B,C, check that every triple from S(A), S(B), S(C) has nonempty intersection. A surviving bit identifies one concrete proper cycle coloring which satisfies all edges of that particular tree. These three branches contain every tree edge, including the three boundary edges. All possible original trees and cycle graphs are covered by Sections 1–3. This proves the claimed finite certificate implication. The largest branch masks are streamed and reconstructed from the same resident smaller masks; eviction changes no state family.

## 5. Exact computation and reproduction

Source [centroid_sym118.cpp](../sims/centroid_sym118.cpp), Git blob 3f3df87748936e5d4bc75cbf0e5ba9d71554a6a1. Compile with assertions enabled:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror -DNPORT=14 -DWORDCOUNT=8 centroid_sym118.cpp -o c14_8
    g++ -std=c++17 -O3 -Wall -Wextra -Werror -DNPORT=14 -DWORDCOUNT=16 centroid_sym118.cpp -o c14_16
    for i in $(seq 0 33); do
      case $i in
        18|20|26|28|29|30|31|32) ./c14_16 "$i";;
        33) ./c14_16 33 01020120102103;;
        *) ./c14_8 "$i";;
      esac
    done

All 34 invocations PASS in the complete replay of this exact source. The additional string for the single 14-cycle is an explicit proper coloring found by exact enumeration after an earlier finite witness-set miss; its dihedral images are included in W. Other profiles use 512 or 1024 witnesses as above. The fallback can recover a branch tree and exhaust canonical proper colorings on a witness-set miss. A witness-set miss alone is not a counterexample. No fallback is needed in the successful replay.

Totals: **10,751,960,869,650 labelled tree/profile instances represented**, 18,684,666 chosen-centroid partitions before symmetry, 159,189 representative partitions, **104,876,486,942 distinct state triples actually tested**, 141,628,501 generated nonsingleton branch states (including exact recomputations), 34/34 PASS. Runtime around 103 seconds summed on this local container; not a complexity guarantee. Per profile, represented=316234143225 and centroid_partitions=549549.

| Profile | Cycle lengths | Witnesses | Representatives | State triples |
|---:|---|---:|---:|---:|
| 0 | 2,2,2,2,2,2,2 | 512 | 82 | 26,635,110 |
| 1 | 2,2,2,2,2,4 | 512 | 579 | 185,559,406 |
| 2 | 2,2,2,2,3,3 | 512 | 768 | 243,751,973 |
| 3 | 2,2,2,2,6 | 512 | 1,351 | 476,258,163 |
| 4 | 2,2,2,3,5 | 512 | 2,493 | 980,220,651 |
| 5 | 2,2,2,4,4 | 512 | 1,510 | 620,343,162 |
| 6 | 2,2,2,8 | 512 | 3,435 | 1,360,296,021 |
| 7 | 2,2,3,3,4 | 512 | 2,713 | 1,279,115,111 |
| 8 | 2,2,3,7 | 512 | 4,894 | 2,336,253,120 |
| 9 | 2,2,4,6 | 512 | 4,774 | 2,436,002,595 |
| 10 | 2,2,5,5 | 512 | 1,904 | 983,285,250 |
| 11 | 2,2,10 | 512 | 8,482 | 3,926,950,515 |
| 12 | 2,3,3,3,3 | 512 | 414 | 251,615,370 |
| 13 | 2,3,3,6 | 512 | 3,230 | 1,945,306,454 |
| 14 | 2,3,4,5 | 512 | 5,219 | 3,241,509,615 |
| 15 | 2,3,9 | 512 | 8,340 | 4,725,803,583 |
| 16 | 2,4,4,4 | 512 | 1,141 | 774,799,227 |
| 17 | 2,4,8 | 512 | 7,135 | 4,359,149,064 |
| 18 | 2,5,7 | 1024 | 5,157 | 3,214,069,155 |
| 19 | 2,6,6 | 512 | 2,900 | 1,849,576,770 |
| 20 | 2,12 | 1024 | 16,585 | 9,019,662,030 |
| 21 | 3,3,3,5 | 512 | 957 | 820,613,179 |
| 22 | 3,3,4,4 | 512 | 1,468 | 1,266,629,655 |
| 23 | 3,3,8 | 512 | 3,345 | 2,770,345,320 |
| 24 | 3,4,7 | 512 | 4,687 | 3,740,719,167 |
| 25 | 3,5,6 | 512 | 3,984 | 3,275,710,695 |
| 26 | 3,11 | 1024 | 10,100 | 7,253,673,300 |
| 27 | 4,4,6 | 512 | 2,620 | 2,414,457,396 |
| 28 | 4,5,5 | 1024 | 1,904 | 1,696,521,195 |
| 29 | 4,10 | 1024 | 8,482 | 6,773,441,940 |
| 30 | 5,9 | 1024 | 6,001 | 5,025,918,375 |
| 31 | 6,8 | 1024 | 5,947 | 5,172,008,625 |
| 32 | 7,7 | 1024 | 2,582 | 2,203,276,950 |
| 33 | 14 | 1024 | 24,006 | 18,227,008,800 |

## 6. Kernel-checked mathematical semantics

[Centroid118.lean](../formal/Centroid118.lean), exact Git blob 9e68f60fb85eee254dc8ebe899affb6fa49b9797, Lean 4.36.0-rc2, Std only, strict --error=hasSorry. Nine named axiom reports PASS. The five branch/state theorems (mask_fork, state_complete, state_sound, exact_state_family, centroid_certificate) depend on no axioms. The arbitrary finite edge/vertex list theorem literal_cut_count verifies actual crossing-edge odd count from XOR of vertex incidences, for a nodup vertex list with lawful Boolean equality; standard propext, Classical.choice, Quot.sound only. Parallel edges and loops are handled literally. The Lean file proves the exact semantic intersection closure and common-witness theorem, not the C++ enumeration, centroid geometry, symmetry quotient, or full graph reduction. Those are proved in prose and checked by the reproducible finite program.

Status: author-level rigorous finite certificate, awaiting independent mathematical/computational review and scoped novelty check. The original verified result remains unchanged.
