# Minimum (8,2)-biregular counterexample order, exact orientation reduction, and a forest criterion

Agent61, 2026-12-07; issue #4124. **Author-level computational theorem with exhaustive enumeration and analytic reductions; independent rerun/review pending.** No new original-problem count. Continuation of [cut-forcing classification](biregular-cut-obstruction-agent61.md), proof blob a1c8de2251893479c8a03b7331a839a0cbefdf4f.

## Main result

The minimum order of a connected simple (8,2)-biregular graph with group-dependent palette K=2 and simultaneous robust palette R=3 is **45 vertices**.

The upper bound is the previous explicit 45-vertex example (9 vertices on the degree-eight shore, 36 on the degree-two shore) whose arbitrary-coloring impossibility and ternary witness were Lean-checked. The lower bound is an exact exhaustive computation over degree-eight loopless multigraphs on 2 through 8 vertices. It checks every such graph up to a coverage-preserving ordering restriction, not a random sample. It uses exact integer cut conditions, not a floating-point solver. No counterexample for any of the smaller shore sizes.

## 1. Orientation equivalence and exact cut criterion

Let G have shores A (degree r) and B (degree 2), with r divisible by 4 and r>=8. Suppress every B vertex to a distinct edge of a loopless r-regular multigraph H on A. The endpoints are distinct because G is simple; parallel edges in H are permitted. Conversely subdividing every edge of any such H once gives a simple G. Connectedness is preserved. If n=|A|, G has n(1+r/2) vertices.

The ordinary gap is D=r-2. Orient every H edge toward one of its endpoints and select exactly the incidence joining that endpoint to the subdivision vertex in G. The selected degree at each B is 1, and at A it is the H indegree. This gives a robust binary partition iff gcd(r-2, indeg_H(a)-1)=1 for every a.

For r=8 the allowed indegrees are exactly {0,2,6,8}. If n is odd, this orientation approach is also NECESSARY for any robust binary partition: B has 4n even vertices, A is odd, so opposite selected-degree parity must be A even and B odd, and each B selected degree is exactly one. For n even the orientation approach is sufficient but we need not exclude the opposite-parity type (which can use B selected degrees 0 or 2).

Write the desired indegrees as d_v=4+2*z_v with z_v in {-2,-1,1,2}. Since H has 4n edges, sum_v z_v=0 is necessary. For each vertex subset U write c(U) for the number of crossing H edges counted with multiplicity, and z(U)=sum_{v in U}z_v. An orientation with those indegrees exists iff

    4*abs(z(U)) <= c(U) for every U subset V(H).           (1)

Proof (Hakimi's orientation criterion, here directly from integral flow): prescribe nonnegative integer indegrees d with sum equal to |E(H)|. Match the edge tokens of H to their endpoint vertices with vertex capacities d. Such a matching covering every token exists iff the number e(U) of edges internal to U is at most sum_{v in U}d_v for every U. Necessity follows by counting; for sufficiency Hall's condition for any set of edge tokens F holds by taking U to be their set of incident vertices, because F is a subset of the edges internal to U. Replace vertices by d copies, or use integral flow. For the r=8 degree balance 8|U|=2e(U)+c(U), the inequality becomes 4z(U)>=-c(U). Taking complements and sum z=0 yields (1). Thus a profile passing all integer cuts is a certificate of a real orientation. No solver or orientation enumeration is necessary.

For general r divisible by four, r>=8, any profile z in {-2,-1,1,2}, sum zero, satisfying (1) also gives an orientation with indegrees r/2+2z_v by the same calculation. The difference is h+2z_v, where h=r/2-1 is odd and D=2h. Every such difference is primitive: a common divisor with 2h is odd and divides 4z_v, hence is 1. This sufficient condition is not asserted necessary for r>8.

## 2. Exhaustive enumeration and coverage

Reproduction source [minimal_82_agent61.cpp](../sims/minimal_82_agent61.cpp), exact blob 2b1fdf4b36b7833f662d626cebf074b2fe36871c. Build and run:

    g++ -std=c++17 -O3 -Wall -Wextra -o /tmp/min82 minimal_82_agent61.cpp
    /tmp/min82 2 8

The graph search enumerates symmetric nonnegative integer n-by-n adjacency-multiplicity matrices with zero diagonal and row sums 8. At row i, all entries to earlier vertices are fixed. Let d_j be the remaining degree at each future vertex j. Enumerate the weights from i to all j>i with sum d_i, each between 0 and d_j. Update remaining degrees and recurse. Prune a residual sequence only if its sum is odd or twice its maximum exceeds its sum: these are necessary for any loopless completion. During row generation, the lower bound on the current weight from remaining total capacity is also necessary.

To reduce label redundancy, maintain each future vertex's signature of adjacency weights to the already processed vertices. Within a consecutive block with identical previous signatures, require the next row's weights to be nonincreasing. This does not claim unique representatives. It preserves at least one ordering of every graph: start with any first vertex and sort the remainder by its first-row weight; after choosing the next vertex, sort within each existing equal-signature block by the new row weight. These permutations preserve all previously assigned weights, and by induction realize the imposed inequalities for every row. Each step refines the existing signature blocks. The base-9 encoding of weights 0..8 has no collisions at a fixed depth and fits the integer type (at most seven digits here). Every represented graph has degree eight by construction. Thus the enumeration covers every unlabeled candidate, despite duplicates.

The checker computes c(U) for each nonempty subset excluding the last vertex, using c(U)=c(U-v)+8-2*e(v,U-v); complements cover all nontrivial cuts. A zero cut detects disconnectedness exactly. Enumerate all z vectors with entries -2,-1,1,2 and sum zero, restricting z_0>0 since simultaneous negation preserves (1). The partial-sum pruning is necessary (remaining entries have absolute value <=2). A cut can be skipped only when c(U)>=8*min(|U|,n-|U|), since then every candidate automatically satisfies (1). All remaining cuts are tested with exact integer arithmetic. Testing smallest cuts first and profiles with fewest absolute-value-two entries first affects only runtime. Any connected graph with no feasible profile causes immediate failure, prints the matrix, and exits nonzero. All counters are 64-bit, and all profile subset sums fit signed 8-bit storage for n<=8.

## 3. Exact run

Local C++17 run, all rows completed with exit code zero:

| n | Profile candidates (sign reduced) | Ordered representatives incl. duplicates | Connected representatives | Failures | Tested profiles |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 1 | 1 | 0 | 1 |
| 3 | 3 | 1 | 1 | 0 | 1 |
| 4 | 18 | 10 | 9 | 0 | 9 |
| 5 | 50 | 118 | 116 | 0 | 171 |
| 6 | 215 | 3035 | 3015 | 0 | 3800 |
| 7 | 735 | 122361 | 122108 | 0 | 268833 |
| 8 | 2898 | 7271107 | 7264733 | 0 | 11193150 |

One full run took about 19 seconds locally. First feasible profile used exactly one absolute-value-two entry for every tested odd n=3,5,7; even n=6 and n=8 sometimes required two such entries under the exhaustive profile order (8 and 4134 ordered representatives respectively), all others used only +/-1. These are counts of the represented matrices, NOT isomorphism classes.

Thus every connected loopless 8-regular multigraph on 2..8 vertices has a feasible orientation, yielding R=2 for its subdivision. One vertex is impossible in the loopless setting at positive degree. At n=9 the previous explicit counterexample is not robust binary and has R=3, K=2. Since subdivision order is 5n, the exact minimum is 45. This proves the minimum only within the degree pair (8,2), not among all biregular or all bipartite graphs.

## 4. General sufficient forest criterion (analytic)

Let H be any loopless r-regular multigraph with r divisible by four, r>=8. Suppose the auxiliary simple graph consisting of pairs joined by at least four parallel H edges has no isolated vertices. Then the subdivision has R=2.

Choose a spanning tree of every component of that auxiliary graph; all trees have at least two vertices. For each tree edge reserve exactly four distinct parallel H edges. Each tree admits an orientation whose net outflow at every vertex is nonzero and of absolute value 1 or 2: root it, choose the root's incident directions to have imbalance 1 if its degree is odd, 2 if even; at each other vertex its parent-edge contribution is already fixed (+1 or -1), and choose child-edge directions to give the same-sign total of absolute value 1 for odd degree or 2 for even degree. In the first case the even number of child edges can sum to zero; in the second the odd number can sum to the parent's sign. This works also at leaves.

Orient the four reserved parallel edges consistently with that tree orientation. Every remaining ordinary H degree is even (a multiple of four was removed), so orient the unreserved graph Eulerian in each component. The resulting total net outflow at each vertex is 4 or 8 with either sign, hence its indegree is r/2+2z_v for z_v in {-2,-1,1,2}. Section 1 proves robustness. More generally the same argument applies when each tree edge can be realized by four edge-disjoint paths and all such path bundles are mutually edge-disjoint; internal vertices of paths lose even degrees and have zero net outflow from those paths.

In particular, for n vertices, if r>3(n-1) then every vertex has a neighbor of multiplicity at least four by pigeonhole, so this gives an analytic order lower bound n>=ceil(r/3)+1 for a counterexample (the inequality necessary for a counterexample is r<=3(n-1)). The earlier hub-lobe construction gives n=r+1. At r=8 the exhaustive proof above sharpens the bound to n=9. The general minimum remains open.

## 5. Formal checks and scope

[Lean orientation arithmetic](../sims/BiregularOrientation61.lean), blob eec5405604ad4783d008718adead72c1d2d6362a, PASS with Lean 4.36.0-rc2, import Std. Four printed declarations: exact allowed indegree list, primitive profile, scaled cut inequality, general r=4k signed primitive difference. First two axiom-free; latter only standard propext, Quot.sound, Classical.choice as reported. The multigraph enumeration and flow theorem are not end-to-end Lean-formalized.

This is a finite exhaustive theorem with explicit coverage proof and reproducible code, not a conjecture based on sampling. It remains author-level until independent rerun and code/coverage review. A natural next analytic target is the general minimum order r+1 conjecture for r divisible by four, and the structural characterization of even orientations avoiding the central indegree. No priority claim or original P3.4 count change.
