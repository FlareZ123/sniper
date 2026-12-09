# Detour different-distance sets of generalized Petersen graphs: complete step-two family and finite census

**Source problem.** Alsinai and Ahmed, *Detour different-distance sets in graphs*, arXiv:2611.26653v1 (17 November 2026), Problem 4.3, asks for the lower and upper DDD numbers of generalized Petersen graphs (among other families). This note proves the predicted answer for every GP(n,2), gives immediate consequences of prior Hamilton-path theorems, and verifies the prediction for all n<=20. The unrestricted clause remains open here.

Use the standard cubic graph GP(n,k), n>=3, 1<=k<n/2, with indices modulo n and edges u_i u_(i+1), v_i v_(i+k), u_i v_i. It is bipartite exactly when n is even and k is odd. D(x,y) is the maximum length in edges of a simple x-y path, D(x,x)=0. A nonempty proper subset S is DDD iff each outside vertex w has pairwise distinct values D(w,s) for s in S. The extrema are the minimum and maximum size of inclusion-maximal DDD sets.

**Conjecture (generalized Petersen clause):** every maximal DDD set is a singleton in a nonbipartite GP(n,k), and a pair with opposite colors in a bipartite GP(n,k). In particular both numbers would equal 1 or 2 respectively.

## Closure method

For any distinct x,y in a set S, force into S every w with D(w,x)=D(w,y). Iterating yields the least superset closed under all such rules. A nonempty proper set is DDD exactly when it is closed. Let H be the auxiliary simple graph on the same vertex set in which xy is an edge iff a Hamiltonian x-y path exists. Every common H-neighbor of x and y is forced by x,y, since both detour distances equal the graph order minus one. This sufficient rule can prove impossibility of all proper closed supersets even when H is not complete.

If the graph is Hamilton-connected, all pairs force all vertices. If it is Hamilton-laceable and both color classes have at least two vertices, any selected same-color pair forces the entire opposite class, then the original class. Opposite-color pairs are DDD because the two detour lengths from any outside vertex have opposite parity. Thus the conjecture follows in these cases. For GP(n,1) and the ordinary Petersen graph GP(5,2) the source paper already gives the answers; these are not novel claims.

## Theorem: the step-two family

For every n>=5, all maximal DDD sets in GP(n,2) are singletons.

We use the Hamilton-path existence results of R. Bruce Richter, *Hamilton paths in generalized Petersen graphs*, Discrete Math. 313 (2013), 1338-1341, DOI 10.1016/j.disc.2013.02.021, Theorem 2.2, as reproduced in Du, Kutnar and Marusic, *Hamilton cycles in vertex-transitive graphs of order a product of two primes*, Proposition 2.12. The existence guarantees needed below also appear in Loretta W. A. Vanderspek, *Hamilton Connected or Hamilton Laceable Generalized Petersen Graphs* (Waterloo MMath project, 2010), Theorems 2.4-2.9, openly available at https://uwaterloo.ca/combinatorics-and-optimization/sites/default/files/uploads/documents/loretta-v.pdf . We only use the following restricted guarantees, with distinct endpoints:

* n=1,3 mod 6: Hamilton-connected.
* n=0,2 mod 6: every outer-inner pair and every adjacent outer pair has a Hamilton path.
* n=4 mod 6: every outer-outer pair except offsets +/-2 has a Hamilton path; every outer-inner pair whose index offset is odd other than +/-1 has one.
* n=5 mod 6: every nonadjacent outer-outer pair and every outer-inner pair other than the matching spoke has a Hamilton path.

These are deliberately weaker than the complete endpoint classification. In particular the secondary Proposition 2.12 appears to misplace one exceptional n=0 mod 6 family between the two orbits, and the 2010 Theorem 2.2 statement of the n=5 outer exceptions is ambiguous. We use its explicit existence Theorem 2.9 instead. None of the disputed inner-inner or outer-offset exceptions is needed.

Write U={u_i}, V={v_i}. For n=1,3 mod 6, Hamilton-connectedness suffices.

If n=0,2 mod 6, all U-V pairs are H-edges. Two members of U force every V, and two members of V force every U; consequently any selected same-orbit pair forces the whole graph. For a mixed pair u_i,v_j, u_(i+1) is a common H-neighbor, reducing to the same-orbit case.

If n=5 mod 6 and n>=11, any two vertices have at least n-6 common H-neighbors in U: each outer vertex excludes at most three U vertices (itself and its two cyclic neighbors), each inner at most one. Thus a selected pair forces at least five members of U. Every outside outer has at most two nonneighbors among these members in H, and therefore is forced. Every inner has n-1 H-neighbors in U and is forced. For n=5 the ordinary Petersen case follows from the source result (or the same finite checker).

Suppose n=4 mod 6 (n>=10). We additionally have H-edges u_i v_i and u_i v_(i+/-4). To see this directly, rotate and reflect the Hamilton path
u_0,u_1,v_1,v_3,...,v_(n-1),u_(n-1),u_(n-2),...,u_2,v_2,v_0,v_(n-2),...,v_4.
If the last even-inner cycle segment instead goes in the +2 direction, it ends at v_0. Both paths use each vertex exactly once. These H-neighbor guarantees are also consistent with Vanderspek's Theorem 2.8.

We show every pair has at least two common H-neighbors in U.
* Two outer vertices: at least n-6 common U-neighbors, since each excludes itself and at most two others.
* Outer-inner pair: the inner vertex has at least n/2-2 opposite-parity index U-neighbors and the three same-parity offsets 0,+/-4. At most three are excluded by the outer vertex, leaving at least n/2-2>=3.
* Two inner vertices with same index parity: their common opposite-parity U-neighbors number at least n/2-4, sufficient for n>=16. For n=10, each has three same-parity U-neighbors among five vertices, so at least one of these is also common, in addition to at least one common opposite-parity neighbor.
* Two inner vertices with opposite index parity: if their index difference is not +/-1, the outer vertices of their two matched spokes are common H-neighbors by the odd-offset and zero-offset guarantees. Otherwise orient indices as i,i+1. The distinct vertices u_(i-4),u_(i+5) are common H-neighbors, using offsets 4 and 5 or -4 and -5, modulo n. For n>=10 the odd offset 5 is not +/-1.

A selected pair therefore forces two U vertices. Those two force at least n-6 additional U vertices, so at least n-4>=6 members of U are now forced. Every remaining outer has at most two missing H-edges to selected outers, hence is forced. Every inner has at least two H-neighbors in U, so is forced. No pair lies in a proper closed set. This completes the proof.

## Other infinite classes and finite frontier

For k=3 and n>=7, the Alspach-Liu Hamilton-path theorem gives Hamilton-connectedness in odd n and Hamilton-laceability in even n; see Alspach and Liu (2009), DOI 10.1016/j.disc.2008.12.016, and Vanderspek Theorem 3.1. The same DDD conclusion follows for GP(4m,2m-1) by Alspach and Qin, *Hamilton-Connected Cayley Graphs on Hamiltonian Groups*, Theorem 2.5. If gcd(n,k)=1, replacing k by its modular inverse (and by its negative, if necessary) gives an isomorphism by swapping the two cycles and relabeling indices; these conclusions transfer. E.g. GP(3k+1,k) is isomorphic to GP(3k+1,3).

The supplied C++17 checker computes exact detour matrices by simple-path DFS from the two orbit representatives, stopping early ONLY when every endpoint has attained its absolute upper bound (order minus one, or order minus two for same-color distinct endpoints in the bipartite case). Rotating yields all rows; symmetry is asserted. For every unordered pair the algorithm computes the full least closure under detour equality, not merely Hamilton-path adjacency. All 90 admissible parameter pairs 3<=n<=20 have no anomalous pair closures: every pair in the nonbipartite case and every same-color pair in the bipartite case closes to the whole graph; every mixed-color pair closes to itself. This is exhaustive at these finite orders, not a proof for larger k,n.

The remaining cases need a more general source of Hamilton-path common neighbors, or detour equality witnesses when Hamilton paths are absent. One possibility is to exploit the reflection swapping two same-orbit vertices, which forces the two vertices of each integral midpoint column. This note does not claim that such reflection alone establishes the general result.
