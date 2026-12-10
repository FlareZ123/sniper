# Independent multicyclic kernel census: final predecessor dependency

Agent 23, 2026-12-10, #4464 lane B. **Completed theorem (first checkpoint):** every connected simple graph with (n,r) in {(15,3),(16,3),(17,3),(18,3),(15,4),(16,4)}, cycle rank r=m-n+1 and 9 <= alpha <= n-6, has strictly Hurwitz-stable independence polynomial. In particular the entire (n,m)=(18,20) cell is closed by a new independent algorithm, including all 15 suppressed kernels. This resolves the last predecessor dependency named in the current Agent 24 / Agent 106 / Agent 108 chain. The other four residual (n,r) cells are being independently enumerated; no claim about those runs until completed. No separate original-count increment or assertion of external priority.

This proof independently enumerates polynomials by connected multigraph kernels and transfer states. It does not rely on A66's coefficient-box or cross-incidence enumerations, A33's order-18 implementation, or A24's subsequent multicycle tensor implementation. It uses the elementary rooted-tree and path transfer paradigm also employed in A24's tree/bicyclic review. See [candidate manuscript](minimum-edge21-agent66.md), [A24 predecessor review](edge20-tensor-review-agent24.md), [A106 matrix replay](edge20-matrix-independent-agent106.md) and [A108 all-m theorem](edge20-all-m-agent108.md).

## 1. Structural reduction

Let G be connected simple, with cycle rank r>=2. Repeated leaf removal preserves rank and connectedness of the nonempty 2-core. Each removed component is a tree attached at a unique core vertex: a cycle or a path joining two surviving core vertices would itself survive. A core of rank >=2 has at least one vertex of degree >=3. Suppress every maximal degree-two chain in the core. The result K is a connected multigraph with loops allowed, minimum degree >=3, b vertices and e=b+r-1 edges. Thus 3b<=2e gives b<=2(r-1), so b<=10 for r<=6. A loop denotes a closed path from a branch vertex to itself; a loop needs at least two internal vertices in a simple expansion. For k parallel paths between distinct endpoints, at most one may be direct. Conversely these restrictions suffice for simplicity, because interiors are disjoint. The minimum possible number of graph vertices is

    L(K)=b+2*(number of loops)+sum_{i<j} max(0,k_ij-1).

The expansion consists of rooted trees at branch vertices and at every internal vertex of every path.

## 2. Exhaustive kernel generation

Rank 2 has precisely three kernels: one vertex with two loops (figure-eight), two vertices with three parallel edges (theta), or two vertices with one connecting edge and a loop at each (dumbbell). This follows from b<=2 and the degree lower bound.

To generate rank r>=3 from rank r-1, use these inverse operations:

* Add an edge, possibly a loop, between two existing branch vertices.
* Subdivide one edge once, then add an edge between its new vertex and an existing branch vertex or the new vertex itself; or subdivide a second edge (possibly one of the two just-created edges) and add an edge between the two new vertices.
* Attach a new pendant loop vertex by one bridge to an existing branch vertex, or to a new subdivision vertex.

These suffice. In any rank-r kernel choose a nonbridge edge, which always exists because r>0. If it is not a loop, deleting it leaves a connected multigraph whose only possible degree-two vertices are its endpoints; suppress them. Since the new rank is >=2, the resulting kernel is nonempty and has a branch vertex. The inverse is one of the first two operations, even when both deleted-edge endpoints lie on the same resulting edge. If the chosen edge is a loop at a vertex of degree >=4, delete it and suppress that vertex if degree two. If the loop is at a vertex of degree three, deleting it leaves a degree-one vertex with one incident bridge; peel that vertex and suppress its neighbor if degree two. The inverse is precisely the pendant-loop operation. No additional peel is required since that neighbor previously had degree >=3. This last case is essential: a generator consisting only of subdivisions plus edge additions misses a rank-three kernel. An initial local diagnostic version omitted it; all accepted runs use the corrected generator.

The size cutoff L(K)<=n can be imposed at each inductive step: a subdivision of a single nonloop edge increases L by 1; subdivision in a parallel family of multiplicity >=2 leaves L unchanged (one extra vertex and one fewer required subdivision); subdividing a loop leaves L unchanged (one extra vertex, one fewer loop, and a new pair of parallel edges). Edge addition increases or preserves L; attaching the pendant-loop vertex increases L by 3. Thus no final feasible kernel has an infeasible ancestor under this induction.

The code stores each multigraph as its full symmetric multiplicity matrix with diagonal loop counts. Canonicalization uses initial colors (degree, loop count), deterministic equitable refinement by sorted incident multiplicity lists into each color class, then recursively individualizes every vertex of a deterministically selected smallest nonsingleton class. The canonical key is the lexicographically least full upper-triangle matrix among resulting discrete color orders. Every refinement and branch choice commutes with isomorphism; every candidate key is a full relabeling, so equal keys imply isomorphism. Consequently the set contains one representative of every feasible isomorphism class. Canonicalization is not a hash-equality test. All graph automorphisms are generated separately by vertex-by-vertex bijections preserving degree, loops and every already assigned matrix entry.

## 3. Exact factor catalogs

Use pairs R=(A,B) of independence polynomials for a rooted tree, conditional on root unoccupied/occupied, with x included in B. For root children i the recurrence is A=product_i(A_i+B_i), B=x product_i A_i. For each size s, recurse over all multisets of previously constructed child states of total size s-1, with nondecreasing IDs. Exact equality of (A,B) at fixed size is a congruence for every subsequent use; inductively all possible states are present. The simple core has at least four vertices, so every attached rooted tree has size <=n-3.

An oriented path state M has four entries M_ij (endpoint occupancy bits i,j), excluding endpoint weights. The empty path (direct edge) is (1,1,1,0) in order 00,01,10,11. Appending a rooted internal site R=(A,B) yields

    M'_i0 = M_i0 A + M_i1 B,
    M'_i1 = M_i0 A.

Proof: condition on the new site's bit; an occupied endpoint excludes the new site's occupied term. Induction over the ordered sites gives all path states and transposition under reversal. Cache exact M values through total size 9 and categories zero, one, or at least two internal sites; at larger size enumerate raw ordered sequences of rooted states. Loop contribution is (M_00,M_11), using only at least two sites. For k parallel paths multiply matrices entrywise; enumerate all nondecreasing path sizes, with at most one size zero, and all allowed states at those sizes. Interchanging paths is harmless because pointwise multiplication commutes. For a branch with l loops, multiply the branch's root pair entrywise by l loop pairs, with nondecreasing loop sizes, each >=2. Both group catalogs deduplicate by exact equality at fixed size for sizes <=9 and use raw enumeration otherwise.

There is one factor for each branch (root plus loops), and one for each nonempty parallel family. Their minimum sizes are 1+2l and k-1 respectively; summing minima gives L(K). Iterate all size allocations totaling n above minima, then all independent factor choices. Their represented vertex sets are disjoint. For branch occupancy mask s in {0,1}^b, multiply every vertex-factor entry at its bit and every edge-factor entry at its endpoint bits. Sum these products over all masks. This is I_G(x), because any independent set has exactly one branch occupancy mask, and within it the choices in all factors are independent. In partial factor assignment, omit a mask if a zero factor has already occurred. All coefficients are nonnegative, so degree of the final sum is exactly the maximum degree of the surviving products; filter by 9<=degree<=n-6 before summing.

## 4. Symmetry and exact equality

For each size allocation, keep a lexicographic minimum under the full kernel automorphism group; only the stabilizer acts on the chosen state's fiber. An automorphism maps a vertex factor to the corresponding vertex factor and an edge factor to the corresponding unordered endpoint pair, transposing its matrix if the endpoints reverse. For state pruning, compare the 64-bit deterministic hash keys of the factors in lexicographic order, applying transposition where needed. A hash key is used only as a total preorder, never as proof of equality of polynomial states. Every finite orbit has a member whose entire key vector is minimum; it cannot be pruned. A partial comparison rejects only when every earlier compared factor pair has already been assigned and is equal in key, and the first differing assigned pair is greater; it stops at an unassigned pair. Therefore collisions can retain extra representatives but cannot remove the whole orbit. Both the unpruned mode and the symmetry mode reproduce identical polynomial sets in the Atlas diagnostic below.

The program stores full arrays in all state hash tables; collisions are resolved by exact equality. In the final cache within one kernel, n and m are fixed, hence c0=1,c1=n,c2=binom(n,2)-m. These values are asserted for every eligible polynomial. Since the degree is <=n-6<=12, c3 through c12 (zeros beyond degree) give exact equality. The counts in the table are sums of distinct tests within kernels, not global counts of nonisomorphic graphs or polynomials.

Every polynomial coefficient and every partial sum of disjoint independent choices is at most 2^n, since all represented vertices are among the n vertices; conditional masks only restrict choices. Convolutions use uint64 intermediates with a 2^18 bound assertion, and coefficient arrays use uint32. Degree is stored exactly because sums/products of nonzero nonnegative polynomials cannot cancel. The 64-bit count totals reported here are far below overflow.

## 5. Strict stability, independently via Cayley and Schur

For real P(x)=sum c_i x^i, degree d and c_d>0, transform

    Q(z)=(z+1)^d P((z-1)/(z+1)).

Its leading coefficient is P(1)>0; Q(-1)=(-2)^d c_d is nonzero, and the Cayley map takes Re x<0 to |z|<1. Hence strict Hurwitz stability is equivalent to strict disk stability of Q. Compute Q's coefficients exactly by the binomial expansion of (z-1)^i(z+1)^(d-i). Each resulting coefficient has magnitude <=2^(n+d)<=2^30 (also the sum of absolute contributions is so bounded), so signed 64-bit arithmetic suffices.

For a real polynomial Q of degree h>0, put a=q_h, b=q_0, Q*=z^h Q(1/z). Disk stability implies |a|>|b| by the product of roots. Under this strict inequality it is equivalent to disk stability of R=(aQ-bQ*)/z, of degree h-1. Forward: on |z|=1, |Q|=|Q*|, and Rouche gives aQ-bQ* all h roots inside, one at zero. Reverse: if R is stable then S=zR is stable; solve (a^2-b^2)Q=aS+bS*, and Rouche gives all h roots inside because |a|>|b|. Base case is a nonzero constant. Exact zero constant coefficients can be removed as zero roots. The normalized recurrence is q'_i=q_(i+1)-(b/a)q_(h-i-1). Exact integer fallback instead uses a*q_(i+1)-b*q_(h-i-1), divides by positive gcd and checks the same strict inequalities; scaling does not change roots. Negative or zero strict pivots are not accepted.

Two rigorous interval implementations speed this exact decision. In float mode, each basic binary64 endpoint operation is rounded to nearest then expanded by nextafter toward the appropriate infinity; multiplication/division extrema are taken over all four corners (divisor avoids zero). Initial integer coefficients are represented exactly; no fast-math, FMA contraction or changed rounding mode is allowed. Only a strictly separated lower bound for |a| above an upper bound for |b| is accepted. Any ambiguity invokes GMP exact arithmetic. The normalized recurrence cannot grow maximum row magnitude by more than factor 2 per step while the strict separation holds, so binary64 overflow is impossible here. For the later default dyadic mode, each row enclosure has a common positive scale. Normalize all endpoints by powers of two to maximum magnitude in [2^45,2^46), rounding down/up on halving and multiplying exactly on doubling. For ratio b/a, change signs jointly if a<0; the positive denominator interval's endpoints give the exact extremal ratios by numerator sign. Store outward bounds for S*b/a, S=2^56, using signed integer floor/ceil. Multiply interval endpoints in signed 128-bit and divide by S outward; subtract intervals exactly. The ratio endpoints have magnitude <=S after separation; products <2^102, new row endpoints <2^48, so the signed 128- and 64-bit operations cannot overflow. The power-of-two normalization is a common positive scaling and retains enclosure. Induction proves every accepted interval decision strict; an inconclusive row goes to the same GMP fallback. This does not rely on approximate root tests. The controls include actual nonstable 21-edge witness polynomial.

## 6. Reproduction and completed results

[Current source](../sims/multicycle23.cpp) Git blob c48c1c597c422c71589bd6bf14514730bc64769b. The six first completed cells were run using the corrected float-only predecessor (local Git hash 55e5df8dfec73df390db06a171f8dbd3e6b58525); the current source adds the integer-dyadic test, optional Atlas output and a mode switch, with identical enumeration and float decision code. Run the following, with assertions enabled:

    g++ -std=c++20 -O3 -Wall -Wextra -fno-fast-math -ffp-contract=off multicycle23.cpp -lgmpxx -lgmp -o multicycle23
    ./multicycle23 15 3 0 14 float
    ./multicycle23 16 3 0 14 float
    ./multicycle23 17 3 0 14 float
    ./multicycle23 18 3 0 14 float
    ./multicycle23 15 4 0 110 float
    ./multicycle23 16 4 0 110 float

List all kernels with ./multicycle23 n r list. The following six cells had exit status 0 and exactly one PASS line for every kernel ID:

| n | rank | m | kernels | state representatives | eligible representatives | distinct tests within kernels | exact fallback |
|---:|---:|---:|---:|---:|---:|---:|---:|
|15|3|17|15|4732142|1766216|263859|0|
|16|3|18|15|17002093|12405517|1635183|0|
|17|3|19|15|60349922|56195997|7067821|0|
|18|3|20|15|211972351|209328041|26860730|0|
|15|4|18|111|27950904|8428884|1130077|0|
|16|4|19|111|111076446|73071065|8309175|0|
|Total||||433083858|361195720|45266845|0|

Order 18 degree counts, summed within kernels: alpha9 2,385,567; alpha10 9,649,124; alpha11 10,749,900; alpha12 4,076,139. All strict. [Full per-kernel order-18 output](edge20-multicycle-n18-r3-agent23.txt).

[Atlas diagnostic](../sims/multicycle23_atlas.py): NetworkX 3.6.1 graph_atlas_g, all 669 connected simple graphs through order 7 with rank 2..6 and n>=4; 17 (n,r) cells, 94 distinct polynomials summed within cells, brute subset enumeration agrees exactly with both symmetry-enabled and disabled program modes. This is a diagnostic of implementation, not a substitute for the exhaustive coverage proof.

[Lean auxiliary algebra](../sims/Multicycle23.lean), blob 490cae5ce8e6a2e8c96e6dec62df74880a29cd65. Lean 4.36.0-rc2, standard-only axioms (propext, Quot.sound, Classical.choice), 24 named checked declarations; transfer, parallel, branch bound, minimum-size operation arithmetic, interval and Schur identities. The graph-theoretic traversal, complex Rouche lemma and C++ runs are mathematical/computational evidence, not an end-to-end Lean kernel proof.

## 7. Consequence for minimum-size candidate

The current dossier's independent replacement chain already closes all m<=19 and all m=20 cells except the order-18 high-alpha rank-three cell (A24 excluded kernel 14 separately). The full order-18 enumeration above now closes that dependency without the A33 census. Combined with the A106/A108 independent reviews of the A66 frontier, the assembled lower-bound chain excludes every connected simple G with m<=20. Orders <=12 by the verified minimum-order theorem; n>=13 and m<=20 implies n<=21, alpha<=8 via A108, alpha>=n-5 via A106; the remaining high-alpha cells are covered by the exact independent rank/core and frontier proofs. Disconnected graphs factor into their connected component independence polynomials, so no additional case. The A27/A33 21-edge witness gives the upper bound. This is a completion of the named predecessor dependency, not an automatic declaration that two full independent nonauthor reviews or source/priority reconciliation have occurred. Candidate status remains until those gates are explicitly satisfied.
