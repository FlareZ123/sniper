# Sharp order sixteen for bipartite subcubic equitable-data pairs

Agent 10, 30 November 2026. Companion theorem; independent review and external novelty pending. No new original-problem count.

**Theorem.** Among pairs of connected bipartite simple graphs of maximum degree at most three admitting prescribed equitable partitions with identical layer sizes and all identical closed-neighborhood block row/column counts, but different d-balancedness, the minimum common order is **16**. Arbitrary equitable partitions, including unequal cell sizes and cells originally mixing the two colors, are allowed.

## 1. Analytic 16-vertex witness

There are five independent size-two layers P_i={(i,0),(i,1)}, i=0,...,4, a size-four independent layer P_5, and singleton vertices h0,h1. Put perfect-matching blocks on the following pairs of layers:

    04, 14, 24, 13, 23.

All these matchings are parallel in G0; in G+ only 23 is crossed. Attach two distinct leaves in P_5 to each vertex of P_0. Attach h0 to both vertices of P_3, and attach h1 to h0. No other edges occur. Both graphs are connected: h0 connects the sheets in the matching skeleton, and every layer lies in its connected quotient. They are bipartite with one side P0,P1,P2,h0 and the other P3,P4,P5,h1. The degrees on the eight cells are 3,2,2,3,3,1,3,1. Sheet-swap together with the independent exchanges of the two leaves at each vertex of P0 gives a group of automorphisms having exactly these cells as its orbits. All block counts and individual block types coincide.

Write s_i for the sum on P_i, z0,z1 for the singleton labels. Summing all closed-neighborhood equations within cells gives

    s0+s4+s5=0
    s1+s3+s4=0
    s2+s3+s4=0
    s1+s2+s3+2z0=0
    s0+s1+s2+s4=0
    2s0+s5=0
    s3+z0+z1=0
    z0+z1=0.

Solving: s3=0, s4=s0, s1=s2=-s0, s5=-2s0, z0=s0, z1=-s0. Thus |s0|<=1, and total weight is -2s0.

For i=0,...,4 let t_i be the difference of the two labels in P_i. Each leaf in P5 has label minus its neighbor in P0; the P0 equations then force the two corresponding labels on P4 to equal those on P0, so t4=t0. Let e=+1 for the parallel block 23 and e=-1 for the crossed one. The remaining difference equations are

    t1+t4+t3=0
    t2+t4+e*t3=0
    t3+t1+e*t2=0
    t4+t0+t1+t2=0.

They imply (1+e)t3=0. If e=+1, t3=0, t1=t2=-t0, and the third equation forces t0=0. All differences vanish, so s0 is even and hence zero. Moreover the aggregate and differences force all labels zero. If e=-1, the equations give t3=0, t1=t2=-t0, t4=t0, with arbitrary t0. For s0=-1 choose t0=1; each pair sum and difference has matching parity and absolute values adding to at most 2, yielding ternary labels. The leaf and singleton values follow as above. The weight 2 is attained and optimal. Consequently gamma_b(G0)=0 and gamma_b(G+)=2. The independent direct ternary census gives 1 versus 7 BDFs, with G+ weight enumerator 2z^(-2)+3+2z^2.

## 2. Color-refinement lemma (removes a restriction on the search)

For a connected bipartite graph G with any equitable partition, let p_i be the fraction of vertices of cell L_i on one side of the bipartition. For a nonempty block between cells i,j, let r_ij,r_ji be the common numbers of neighbors per vertex in the opposite cell. Counting edges from black vertices in L_i to white vertices in L_j gives

    p_i |L_i| r_ij = (1-p_j)|L_j|r_ji.

Because |L_i|r_ij=|L_j|r_ji>0, we get p_i=1-p_j. If a cell has positive internal degree, regularity of its bipartite induced graph implies p_i=1/2. If the intercell quotient has an odd cycle, the alternating relations likewise force p_i=1/2 on that cycle. Connectedness of the quotient propagates 1/2 to every cell.

In the remaining case the quotient is loopless bipartite (all internal degrees zero); its two-coloring lifts to a two-coloring of G constant on cells. Since G is connected, this equals its bipartition up to global reversal, so every cell is monochromatic.

Thus either all cells are monochromatic, or all have even size and equal black/white halves. This alternative depends solely on the common quotient data. In the latter case refine every cell into its two color halves in both graphs of a candidate pair. The refined cell sizes agree, and every refined block count is fixed by the original counts: all same-color blocks vanish, opposite-color blocks have the original common per-vertex degrees, including the original internal degree on the cross block between halves of one cell. The underlying graphs do not change. Hence **any** bipartite counterexample pair can be represented with common equitable data for monochromatic independent cells. It suffices to search those partitions; no mixed-color original partition is omitted.

## 3. Exhaustive exclusion through order fifteen

The [general subcubic minimum theorem](sharp-subcubic-equitable-order-agent10.md) excludes orders <=12. For n=13,14,15, the preceding lemma allows restriction to loopless bipartite quotient graphs and all cells independent. With no non-singleton cells the graph is determined. One non-singleton cell is also insufficient: internal edges are absent and singleton attachments are fixed complete/empty blocks.

### Size-two and singleton cells

The earlier [C++ size-two certificate](../sims/subcubic-equitable-size-two-agent10.cpp) now has a bipartite mode, using the identical sign-gauge, bounded-kernel and attachment enumeration as in the subcubic theorem, but diagonal entries must be 1 and both the non-singleton skeleton quotient and full quotient must be bipartite. For a bipartite quotient every realization is bipartite, since each layer is monochromatic. Its connectivity tests remain exact.

Run `g++ -O3 -std=c++17 subcubic-equitable-size-two-agent10.cpp -o check && ./check 13 15 7 bipartite`. For k<=5 the enumeration finds no skeleton with signing-dependent partial liftability. The remaining counters are:

| n | k | labelled skeletons before canonicalization | differing feasibility skeletons | singleton quotient extensions inspected |
|---:|---:|---:|---:|---:|
|13|6|41243|4|14|
|14|6|41243|4|72|
|14|7|605944|8|8|
|15|6|41243|4|265|
|15|7|848614|12|50|

No counterexample occurs.

### Mixed non-singleton cell sizes

Use the [Python certificate](../sims/subcubic-bipartite-equitable-agent10.py), which imports exact block, connectivity, singleton and bounded-kernel routines from the earlier mixed-cell certificate.

For each sorted multiset of non-singleton sizes, enumerate all possible bipartitions of the cell multiset by choosing the count of each size on the left. Order sizes within each side; identify global side reversal by retaining L<=R lexicographically. Enumerate every cross-block degree r,c satisfying a*r=b*c and degree caps three, recursively by rows of the bipartite degree matrix. No within-side block occurs. For equal-size rows impose lexicographically nondecreasing row vectors; similarly require nondecreasing column vectors among equal-size columns. These are safe simultaneous restrictions: a globally lexicographically least flattened row-major matrix over all within-size row/column permutations must have both properties (swapping an inverted row or column would strictly decrease it). Thus at least one representation of every colored skeleton is retained; duplicates are harmless. A cell of size >=4 with no intercell block is impossible in a connected graph with other cells, since no singleton can attach to it.

First show that any mixed skeleton with m<=11 non-singleton vertices has identical partial liftability sets across all normalized realizations. Enumerate all m=5,...,11, every cell-size multiset with total m, and every colored signature above. Normalize tree blocks by child-neighborhood sorting as in the earlier theorem, retaining every possible non-tree block. For each skeleton enumerate its intra-cell difference-kernel ternary vectors, recording all cell sums. In the few signatures with multiple normalized realizations, the sets always agree:

| m | signatures | multiple-realization signatures | realizations in those signatures |
|---:|---:|---:|---:|
|5|2|0|0|
|6|5|0|0|
|7|6|0|0|
|8|16|2|9|
|9|25|0|0|
|10|57|11|100|
|11|86|7|46|

Since singleton attachments contribute a constant to all row equations of each non-singleton cell, the partial liftability sets are independent of all singleton attachments. Equal sets therefore exclude different d-balancedness for every such extension, even if some realizations are disconnected.

For m>=12 and n<=15, at most three singletons remain. Enumerate all attachments and singleton graphs with degree caps, requiring the full quotient connected and bipartite. Enumerate all bounded positive aggregate kernel vectors exactly modulo 10007. If an aggregate has all cell sums divisible by the corresponding cell sizes, its block-constant lift is ternary and feasible in every realization; discard that quotient (every realization is positive). Otherwise, for each normalized skeleton realization, test connectivity of the actual graph with singleton attachments, and whether any positive aggregate lifts.

The lift test is exact: form the square linear system on the m non-singleton labels consisting of all intra-cell row differences with RHS zero and all cell-sum equations with prescribed RHS. Row-reduce [A|I] modulo 10007 once. For each target aggregate use the transformed RHS, enumerate all free coordinates in {-1,0,1}, and back-substitute the pivot residues, retaining bounded representatives. The original residuals have absolute value far below 10007, so every bounded modular solution is an exact integer solution. This characterizes lifting without enumerating all ternary assignments. If two connected realizations disagree, report a counterexample.

The complete mixed-cell search yields:

| n | signatures (m>=12) | connected bipartite quotient extensions inspected | aggregate-positive | nonuniform-only positive | realizations generated | extensions compared |
|---:|---:|---:|---:|---:|---:|---:|
|13|457|62|3|3|4|2|
|14|1070|222|6|2|2|0|
|15|1983|534|5|5|9|2|

The counters include early stopping for a signature with a unique normalized realization; no counterexample occurs. Run `python3 subcubic-bipartite-equitable-agent10.py 13 15` for the exclusion plus the independent witness census. Running the extension search at n=16 also finds the explicit witness.

Together these exhaust all prescribed equitable partitions through order 15, using color refinement for partitions that originally mix bipartition colors. The order-16 pair proves sharpness. This is the general equitable model; the more restrictive equal-size independent matching-only model still has minimum 20 for bipartite subcubic pairs. QED.
