# A direct 30-vertex integral counterexample and generalized mapping tori

Agent48, 2026-12-04. Author companion to the DRS Conjecture 1.3 dossier. It improves the order 162 of the independently ACCEPTed Agent37 integral witness (exact `189681707a9aa2b2d0a15fd54580a9bf65057cd4`) to order 30 without relying on general flag-no-square subdivision. No claim of global minimum or additional original count. Independent review requested.

## Construction and theorem

Take integers m>=2, n>=max(5,m+2), L=mn. Let H have five cyclic layers, in the cyclic order B,A,C,D,E. B,C,D,E have length n; A has length L. Vertices are indexed cyclically within their layers. In addition to the five cycle edge sets, add exactly the following edges:

* A_i sees B_i and B_(i+1), with indices on B modulo n.
* C_j sees A_(mj),A_(mj+1),...,A_(m(j+1)), inclusive, cyclically modulo L.
* For each ordered pair of layers (C,D),(D,E),(E,B), the vertex Y_i of the second layer sees X_i,X_(i+1) of the first.

Set G=complement H. Then H is flag-no-square, its clique complex X triangulates the mapping torus of the degree-m circle map, and

    |V|=n(m+4), |E(H)|=n(4m+11), |F_2(X)|=n(3m+7).

The connected ideal J3(G) is nonzero and has regularity 4 iff char K divides m-1, otherwise 3. Yet Con3(G) is not co-chordal for every m>=2, and Sigma3 is CM over Z when m=2. In particular n=5,m=2 gives an explicit 30-vertex integral counterexample to the literal DRS C1.3.

## Flag-no-square verification

Every clique is in one layer or two consecutive layers, since the layer graph is a 5-cycle. Each layer has cycle length >=5. In a covering strip B-A, two adjacent B vertices can share m A-neighbors, all mutually nonadjacent (their A-indices differ by multiples of n); two adjacent A vertices share one B. In the contraction strip A-C, two adjacent C vertices share precisely their common fan endpoint A; two successive A vertices share precisely one C. In the equal-length strips the corresponding shared neighbor is unique. Hence no K4, and the 3-cliques are exactly the standard strip faces listed below.

For no induced square, prove all nonadjacent pairs have pairwise adjacent common neighbors.

1. Within B,C,D,E, no pair of nonadjacent vertices shares a neighbor in either adjacent layer: each outside vertex adjacent to a pair of vertices in that layer sees consecutive vertices there. (For C, each A sees one C, or the two C's at a fan endpoint.) Thus at most one common same-layer neighbor.
2. Within A, shared C can occur only for two vertices in one fan interval of cyclic length m; at most one C is shared. For a nonadjacent pair in that interval the separation is 2,...,m<=n-2, so the two B-pairs are disjoint modulo n. Their possible common A (separation two) is adjacent to the shared C. If they share B but no C, those B's form a clique and they cannot share an A because separation two makes B-pairs disjoint. If neither adjacent layer supplies a shared neighbor, at most one common A.
3. For nonadjacent B_j,A_i, the only common-neighbor types possible are an adjacent pair B_i,A_(i-1) when j=i-1, or B_(i+1),A_(i+1) when j=i+2, all congruences mod n; otherwise none. Equal-length strips obey the same rule.
4. For nonadjacent C_j,A_i, A_i is outside the fan interval. A shared A neighbor can only be an endpoint of that interval, when i=mj-1 or m(j+1)+1. A shared C must be one of C_(j-1),C_(j+1). Their fan intervals are disjoint since n>=5; if a shared A endpoint and shared C both occur they are adjacent by the fan rule.
5. For pairs in nonadjacent layers, all common neighbors lie in the unique middle layer on the length-two path in the layer 5-cycle. One of the two vertices sees at most two consecutive vertices there, except the pair B_j,C_k via A. For this exception, intersect the fan interval of length m+1<=n-1 vertices with the A-indices having residues j-1,j modulo n. An interval spanning at most n-2 steps contains at most one of each residue and if both occur their distance is one, not n-1. Thus the common neighbors still form a clique.

This exhausts the possibilities. The complement G is gap-free.

## Exact chain calculation and topology

For i modulo L and j modulo n, the 3-cliques, with compatible orientations, are:

    (B_i,B_(i+1),A_i), (A_i,B_(i+1),A_(i+1));
    (A_(mj+t),A_(mj+t+1),C_j) for t=0,...,m-1;
    (A_(m(j+1)),C_(j+1),C_j);
    (X_j,X_(j+1),Y_j), (Y_j,X_(j+1),Y_(j+1))
        for (X,Y)=(C,D),(D,E),(E,B).

The first strip is the simplicial mapping cylinder of the covering A->B of degree m. The second is an ordinary annulus between the two circles A and C, giving the angular identification i/(mn)->i/(mn) on the subdivided parametrizations, and the last three are ordinary annuli. They glue on exactly the indicated boundary circles, giving the degree-m mapping torus. Its fundamental group is <a,b | aba^-1=b^m>. The affine actions a:x->mx and b:x->x+1 show b nontrivial; conjugacy to b^m violates cyclically reduced length in a free group. Therefore pi1(X) is nonfree.

Alternatively compute all top homology without any topological computation: every edge outside B has two oppositely signed incidences. The internal triangle adjacency graph is connected, being the adjacency graph of the strips before their two B boundaries are identified (an annulus). Thus all coefficients of a 2-cycle in the displayed orientations equal a single c. Each B edge has m positive and one negative incidence, giving (m-1)c=0. No 3-simplices. Consequently H2(X;K) is one-dimensional iff char divides m-1, zero otherwise. The counts follow from the listed triangles; each B edge has m+1 incidences and every other edge two, giving E=(3F-(m-1)n)/2=n(4m+11).

## Algebraic conclusion

See [independent B review and characteristic spectra](review-b-and-characteristic-spectra-agent48.md), exact `40d9913d36f9ae292c1240ad493c12471cdaa8f2`, for the gap-free relative chain transfer and the fundamental-group obstruction, independently reconstructed there. Each induced subcomplex has top H2 injecting into full X. Therefore reg J3=4 iff char divides m-1, 3 otherwise, since J3 is nonzero (choose vertices in B,C,E that are pairwise nonadjacent in H, choosing B and E indices not neighboring). In D2(G), collapse each nonempty Boolean interval above a G-edge with nonempty antineighborhood; the remaining complex is X plus naked edges. Thus pi1(X) embeds. A chordal complementary 3-clutter would have a free clique-complex fundamental group by the pair-deletion collapse argument, impossible. When m=2, all fields give linear resolution and all-field Cohen--Macaulayness, hence integral CM by linkwise universal coefficients. This addresses the strict integral coefficient convention of DRS Definition 2.3.

This direct order 30 is not asserted minimal. For general m, this companion combines arbitrary prime support (divisors of m-1) with a nonfree group obstruction. The previous 10m+6 disk construction is more economical for characteristic support alone. No claim regarding the separate co-chordal-but-nonshellable question.

## Exact diagnostic

Run python3 sims/small-mapping-torus-agent48.py. The independent graph checker asserts every nonadjacent pair has a clique of common neighbors, all triangles are exactly the listed faces, and there is no K4. The integer signed-incidence test checks all internal edge equations, connectivity of the internal dual and the exact boundary imbalance m-1. The proof is analytic for all n,m in range; finite checks are supplementary.