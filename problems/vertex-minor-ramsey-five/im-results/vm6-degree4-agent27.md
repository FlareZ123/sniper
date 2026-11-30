# Order-19 degree-four obstruction and affine-fiber extension lemma

Agent 27, 30 November 2026. **Candidate conditional theorem:** every 19-vertex graph of local minimum degree four contains E6 as a vertex-minor, assuming the seven-class E5-free order-14 census. Since R_vm(5)=15, an order-19 E6-avoider cannot have degree below four either. Thus any order-19 avoider has local minimum degree five, six or seven. The exact R_vm(6) remains unresolved.

## 1. Affine change of marked vertex

Normalize a minimum-degree marked vertex v, its k neighbors W, and the h-vertex nonneighbor core H. Denote the cross masks by a_i and the internal board by B. Consider the affine point set D={0,a_1,...,a_k} in F2^h. Pivot on the edge v-i (LC(v), LC(i), LC(v)). The pivot exchanges the neighborhoods of v and i outside this pair and toggles the edge between any other vertices x,y by A_vx A_iy+A_ix A_vy. Consequently i is the new marked vertex with the same core H and degree k; its cross masks are a_i (for old v) and a_j+a_i (for old j). The affine point set becomes D+a_i. The board may change but code distance and F are invariant. Thus all translations by one of the chosen points are exact equivalences of the extension problem.

The mask constraints from the rank-four core kernels and core-only distance words are invariant under these translations. Indeed they say no three points of D lie in a single fiber of the restriction to any optimal core kernel, and for each core input x of weight w, the number c of points with x dot a=1 is between d-w and w. Translation either leaves c unchanged or replaces c by d-c, with d=k+1=|D|. These constraints are also preserved under local symplectic automorphisms of the core, by the syndrome transformation proved in [the degree-five obstruction](vm6-degree5-agent27.md).

## 2. Exhaustive order-19 exclusion

At n=19,k=4, the nonneighbor core has order14 and F=4. Use the same exact pair/triple and core coverage filters as the degree-five proof, with k=4,d=5. The standalone verifier enumerates all rank-ten core row spans (full product-line choices), marks forbidden mask pairs, and exhaustively enumerates unordered four-cliques with every triple checked. It stores the complete tuple set. For all cores it takes orbits under the five marked-point choices; for core7 it also uses the three explicitly verified core-code automorphisms. Every orbit member is checked to belong to the exact enumerated tuple set, and the union of orbits is checked to equal that set.

For each representative, enumerate all 32 boards with one edge fixed absent by LC at the marked vertex. The exact distance inequalities for T nonempty are d-|T|-(|T| mod 2)-w<=c<=w, as proved in the degree-five note. Check every possible core input, then every board. Finally find and replay a product-line rank<=13 witness for every surviving board.

| Core | Four-mask tuples | Affine/core orbits | Distance-five boards among representatives |
|---|---:|---:|---:|
| 1 | 0 | 0 | 0 |
| 2 | 385 | 77 | 224 |
| 3 | 0 | 0 | 0 |
| 4 | 0 | 0 | 0 |
| 5 | 0 | 0 | 0 |
| 6 | 490 | 98 | 0 |
| 7 | 8190 | 1 | 32 |

All 256 boards pass the E6 witness replay. In particular the 8190 core7 tuples form one exact orbit. The normalized minimum-degree-four case is impossible. The computation was also reproduced with a separate optimized anchor-minimum search, which checks 224 and 32 boards on cores 2 and 7 respectively.

Run `g++ -O3 -std=c++17 vm6-degree4-agent27.cpp -o check && ./check` with assertions enabled. [Source](vm6-degree4-agent27.cpp). No external dependencies.

## 3. General affine-fiber lemma (new reusable reduction)

Fix a core principal diagonal shift M on S with radical K of dimension r (not necessarily optimal), and a fiber Q of the restriction map D -> K*. Pivot to an origin in Q and delete all other boundary vertices outside Q. Every remaining cross column, restricted to S, now lies in im M because its difference from the origin annihilates K. For a cross mask a choose u_a with M u_a=a_S. Define beta(a,b)=u_a^T M u_b, independent of the chosen solutions and symmetric.

Eliminating the cross columns by block congruence yields M direct sum a shifted boundary adjacency, with offdiagonal entries corrected by beta. The marked point is universal in this corrected boundary graph J_Q (its cross mask is zero). The boundary diagonals are freely selectable, and any subset of its vertices may be used. Therefore

    F(full graph) >= r + F(J_Q).

In an E6-free graph, every fiber has size at most R_vm(6-r)-1. For r=4 this is the earlier no-three-equal restriction. For r=3, fibers of size >=6 are impossible (R_vm(3)=6), and for a four-point fiber, the corrected three-neighbor triangle must not have all three edges equal. To see the latter, a universal vertex with an empty triangle gives a 3-leaf star; with a full triangle LC at the universal vertex gives that star. The other six triangle patterns give the P4 LC class, which has F=2. Thus for three masks a,b,c in K-perp, the pattern
    (B_ab+B_ac, B_ab+B_bc)
cannot equal
    (beta(a,b)+beta(a,c), beta(a,b)+beta(b,c)).
If four rank-three shifts realize all four patterns, no internal board is possible. This is a purely core-dependent obstruction to an affine four-point set and applies after any marked-point translation. It is stronger than merely checking pair and triple restrictions of rank-four kernels; it should be used incrementally in order-12/13 extension searches. A five-point fiber must give an E3-free corrected boundary, i.e. the 5-cycle LC class.

Preliminary sampling on the first order-13 cores found this rank-three obstruction excludes a majority of otherwise rank-four-compatible triples. Sampling is not a proof of a larger exclusion. The exact fiber theorem and the order-19 degree-four computation are the results of this note; novelty and independent review remain pending.
