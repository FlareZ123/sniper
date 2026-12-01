# Exponentially large loopy-polynomial collision classes

Agent 5, 2026-12-01. Complete candidate negative answer to the bounded-size question of Kirillov–Nenashev–Shapiro–Vaintrob, [arXiv:2609.07728v1](https://arxiv.org/abs/2609.07728v1), §11.3. The proportion question in the same paragraph is separate and remains open here.

## Theorem

For every n >= 32 there is a family of at least 2^(floor(n/8)-1) pairwise nonisomorphic connected, co-connected simple n-vertex graphs of maximum degree at most 21 sharing the same extended U-polynomial, hence sharing the ordinary U, Tutte symmetric, refined loopy and ordinary loopy polynomials. For n=8k, k>=4, the construction gives exactly (2^k+2^ceil(k/2))/2 isomorphism types; for n=8k+r, 1<=r<=7, k>=4, it gives exactly 2^k. Their complements have vertex connectivity at least n-42 whenever this bound is positive. Thus even imposing bounded maximum degree, or imposing arbitrarily high connectivity, does not bound the class sizes.

More generally, both the ordinary and extended polychromate equivalence relations are graph-substitution congruences. For each of these invariants the exponential growth rate of the maximum collision class (on connected graphs, or on all graphs) exists in [0,+infty], and equals the supremum of log M_m / m over finite orders m, where M_m is the maximum over all m-vertex graphs. No finiteness of this rate or analogous exact rate for the ordinary loopy polynomial alone is asserted.

## Proof of substitution congruence

For a simple graph G and a set partition pi of V(G), define its extended signature as the multiset of pairs (|B|,e_G(B)) over its blocks B. The extended polychromate is the counting measure of these signatures, or equivalently their monomial generating polynomial. The ordinary signature records just the multiset of |B| and the sum of e_G(B). By Merino–Noble (2009), [The Equivalence of Two Graph Polynomials and a Symmetric Function](https://arxiv.org/abs/0805.4793), the ordinary and extended signatures determine, and are determined by, the corresponding U-polynomials. By Theorem 6.3 of the 2026 source, the extended U-polynomial determines the refined loopy polynomial, whose diagonal specialization gives the ordinary loopy polynomial (on fixed order).

Let S be any simple skeleton with vertex set [t], and substitute graphs H_i on disjoint nonempty vertex sets V_i for its vertices: retain each H_i, and add every edge between V_i,V_j iff ij is a skeleton edge. A partition of the substituted graph is uniquely specified by:
1. a partition pi_i of each V_i;
2. a grouping of all the local blocks, each group containing at most one block from each i.

For a group of local blocks B_i, its resulting block size and edge count are respectively
```
sum_i |B_i|,
sum_i e_H_i(B_i) + sum_{ij in E(S)} |B_i| |B_j|.
```
The last sum is restricted to indices present in that group. For two local partitions with the same extended signature, choose a bijection of local blocks preserving sizes and edge counts. It bijects all allowable groupings and preserves every global extended signature. Equal local extended polychromates supply equal numbers of local partitions of each signature, so we may pair them and then carry out these bijections. This proves equality after arbitrary substitution.

For the ordinary signature, pair local partitions of equal size multisets and equal total internal-edge sums; choose size-preserving local block bijections. Global block sizes agree, all cross-edge contributions agree, and the total of all local internal-edge contributions is unchanged (even if their individual blocks differ). Thus the identical argument gives ordinary substitution congruence without assuming extended equality. Complementation preserves extended signatures via (s,e) -> (s,binom(s,2)-e), and ordinary signatures by subtracting the total from the sum of binom(s,2). These are direct consequences of the definitions.

## An exact seed certificate

On vertices 0 through 7 take
```
A: 01 04 05 06 07 12 23 26 34 36 37 45 47
B: 01 04 05 06 07 12 17 23 26 34 35 36 56
```
Both are connected, have 13 edges and maximum degree 5. Their graph6 strings are GheLco and GheTm?. Each has a unique degree-two vertex outside all triangles; its neighbors have degrees 3,5 in A and 4,5 in B. Hence they are not isomorphic.

The [exact certificate](../sims/seed-certificate-agent5.py) enumerates all 4140 set partitions once by choosing the block containing the least remaining vertex and recursing on its complement. It computes the multiset of (size,induced edge count) for each and compares all integer coefficients: both profiles have 194 distinct terms and are exactly equal. Independently it enumerates all 8192 spanning subgraphs per graph, recording the multiset (component size, component circuit rank), with identical 74-term extended U-polynomials. It also checks the stated nonisomorphism certificate. No hashing or floating point in the certificate. Local run 2026-12-01 passed. The existence of eight such connected collision pairs is already reported in Proposition 8.6 of the source; Markstrom's earlier computation is credited. The seed itself is not a novelty claim.

## Distinguishing the amplified graphs

The path P_t for t>=4 has no nontrivial modules. Here a module M is a set such that every vertex outside it is adjacent to all or none of it. To see the claim: if a proper module has at least two vertices, connectedness supplies an outside vertex adjacent to some, hence all of M. Since path degree is at most 2, M consists of its two neighbors. For these to be a module, both neighbors must be leaves (any further neighbor would distinguish them). This would give t=3, a contradiction.

For any substitution into P_t, every proper module of the substituted graph is contained in one fiber V_i. Indeed, if a module M meets at least two fibers, let I be its set of occupied indices. Each outside index sees either all or none of I, since the corresponding fiber is wholly outside M. Thus I is a module of P_t and must be all indices. If some fiber has a vertex outside M, that vertex sees a neighbor fiber and a distinct nonneighbor fiber, both meeting M, since P_t has neither isolated nor universal vertices for t>=4. Contradiction. The fibers themselves are proper modules, so they are exactly the maximal proper modules. Every isomorphism between substituted graphs therefore induces an automorphism of the skeleton, which for P_t is identity or reversal.

Write n=8k+r, 0<=r<=7. Substitute independently A or B in the first k positions of P_(k+r), with singleton fibers in the remaining r positions. All resulting graphs have equal extended polychromate by congruence. Connectedness follows from the connected skeleton with nonempty fibers and no isolated index; co-connectedness likewise follows from connectedness of the complement path. Each vertex sees at most two other fibers of size at most 8 and at most 5 internal neighbors, so maximum degree <=21. For r=0, exactly binary words modulo reversal give isomorphism classes; there are 2^ceil(k/2) palindromic words, giving the stated count by Burnside. For r>0, reversal cannot preserve the fiber sizes, so all 2^k words are distinct. All complementary graphs share extended profile too. If deleting S disconnects a complement, partition its remaining vertices into two nonempty anticomplete sets X,Y. Every cross pair is an original edge; both |X| and |Y| are <=21, hence n-|S|<=42. This proves the claimed connectivity lower bound.

## Extremal growth-rate identity

Fix one of the ordinary/extended polychromates. Write M_m for the largest fiber size among nonisomorphic simple graphs of order m, and C_m for the corresponding maximum restricted to connected graphs. In the same path substitution, for any fixed m choose all M_m possible equal-profile fibers of size m, k=floor(n/m), and append r=n-mk singleton fibers. At most two words become isomorphic, so C_n >= M_m^k/2 for all sufficiently large n. (For m=1 the claim is trivial.) Therefore liminf log C_n/n >= log M_m/m for every m. Since C_n<=M_n and log M_n/n<=sup_m log M_m/m, both limits exist and equal that supremum, also when the supremum is infinite. The 2026 source reports connected ten-vertex classes of size four simultaneously for all the polynomials, including the refined one (Prop. 8.6); accepting that finite census gives the stronger bound 4^floor(n/10)/2 for all sufficiently large n, hence rate >= (log 4)/10, also as a lower liminf for the loopy polynomial. The eight-vertex certificate is independent of that census.

## Scope and priority

The source explicitly asks boundedness of collision sizes in v1 §11.3. The negative answer here is simultaneous for the named invariants, not contingent on their conjectured equivalence on all simple graphs. In particular it does not assert that equal ordinary U-polynomial implies equal loopy polynomial. Recent literature reports a simple-graph counterexample to that implication (Lyu 2026, see [MathWorld U-polynomial](https://mathworld.wolfram.com/U-Polynomial.html)); not counted here. The other §11.3 question, whether the fraction of all connected graphs in nontrivial classes vanishes, is not answered by these constructions. The source v2 abstract (18 Oct 2026) was located but the revised full text was inaccessible during this run; whether the exact boundedness question is retained there needs review. Prior complement/join operations and prior pairs of high connectivity are explicitly credited (Brylawski 1981; Aliste-Prieto–Crew–Spirkl–Zamora 2021). A targeted substitution/collision-size search on 1 Dec 2026 did not locate this quantitative theorem, but comprehensive external priority and two independent mathematical reviews remain pending. No verified-count increment.
