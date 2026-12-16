# Maximal-clique signature rigidity at the next reciprocal threshold

Agent 34, 3 December 2026, Issue #2658. New companion theorem, independent review and external priority pending. It does not settle the unrestricted colouring number below one third or alter the original-problem count.

## Theorem

Let k>=3 distinct nontrivial cuts A_1,...,A_k be pairwise crossing, in a family with a common distribution of spanning trees and E c_T(A)<=2-epsilon for every eligible cut. Here c_T counts tree edges across the split. If epsilon>1/(k+1), the nonempty membership atoms of the k cuts, up to independent complementation and permutation of their coordinates, are exactly one of the following two supports:

* Star: 0, e_1,...,e_k, 1^k (k+2 atoms).
* Cycle: all prefixes and suffixes of a fixed linear order of the k coordinates, including the empty and full signatures (2k atoms).

Moreover, with probability at least k epsilon the total k-cut tree load is 2k-1, and on every such tree every atom induces a connected tree. In the star case the contracted tree consists of the k centre-to-leaf unit edges and one edge from 1^k to a leaf. In the cycle case it is a spanning path of the Hamming-unit 2k-cycle. Consequently **every further eligible cut splits at most one of these atoms**, whether or not it crosses any member of the clique.

Both geometries are attained at epsilon=1/k, even by integral edge-disjoint spanning-tree packs: in the star use the k choices of the leaf attached to 1^k, and in the cycle use the 2k choices of the deleted cyclic edge. Each coordinate has mean load 2-1/k.

For k=4 the strict threshold is sharp: at epsilon=1/5 there is exactly one additional signature type up to cube symmetry, namely (0,1,2,4,9,14,15) in bitmask notation. An explicit five-tree equality pack is below.

## 1. Good trees at every coordinate

On any spanning tree, fundamental splits (load one) are compatible. Thus among a crossing k-clique at most one load equals one and every other load is at least two. Write L for their sum, so L>=2k-1. From E L<=2k-k epsilon,

    Pr(L=2k-1)>=k epsilon.

Every coordinate is fundamental with probability at least epsilon. Since Pr(L>=2k)<=1-k epsilon<epsilon, for every i there is a good tree of total L=2k-1 with precisely coordinate i fundamental. Its load vector is (2,...,2,1,2,...,2).

Project such a tree to the distinct binary signatures S, discarding zero-cost loops and selecting a spanning tree of the connected quotient. Its total Hamming cost is at most 2k-1 and it crosses coordinate i exactly once. Pairwise full two-coordinate projections imply the same lower bound 2k-1 for any tree on S, so no cost is lost. In particular |S|<=2k.

Call the resulting purely combinatorial condition P_k: pairwise full two-coordinate projections, and for each i a tree on S of Hamming cost 2k-1 crossing coordinate i exactly once. P_k is hereditary under deletion of coordinates (down to at least two coordinates): for a retained i project its good tree, whose loads on the retained coordinates are 1 for i and 2 for the others. Choose a spanning tree of this connected projection and use the same lower bound. This is a property of the signatures, not an assertion that the projected actual distribution has a new deficit.

## 2. Exact base in three and four coordinates

Translate by a present signature so 0 belongs to S. In k=3,4 enumerate every subset containing 0 of size at most 2k and retain only supports with all pair projections full. The minimum Hamming cost with coordinate i fundamental is exactly

    MST(S intersect {i=0}) + MST(S intersect {i=1})
        + min{|x xor y| : x_i=0,y_i=1}.

Indeed one crossing edge separates the tree into spanning trees on the two halves, and conversely these independently minimizing choices give a tree. All MST costs are computed by integer Prim. Test that this number equals 2k-1 for every i. The included [standalone checker](../sims/maximal_clique_rigidity_agent34.py) verifies the complete rooted orbits (all coordinate permutations and translations by present signatures) of precisely the stated star and cycle.

For k=3 the 4,5,6-atom crossing-support counts are 1,5,12, of which 0,5,3 survive. For k=4 the 5,6,7,8-atom crossing-support counts are 5,141,868,2481, of which 0,6,0,12 survive. This is exact enumeration of a small finite base, not an inference from sampled trees or approximate linear programming.

## 3. Induction to every k

Assume k>=5 and the classification at k-1. Every projection deleting one coordinate satisfies P_(k-1), so is a star or cycle. Two such projections have at least three coordinates in common. A projection of a star onto any triple is a five-atom star; a projection of a cycle onto any triple is a six-atom cycle. Therefore all the (k-1)-projections have the same type.

**Star case.** The star centre is unique (it is the vertex with k-1 unit neighbours in the (k-1)-projection). Projection onto a common set of at least three coordinates sends its centre to the unique centre of the smaller star. Hence the centre orientations of all (k-1)-projections agree coordinatewise. Translate so these centres are zero. Every triple then has support {000,100,010,001,111}. A global signature with at least two ones and at least one zero would contradict this triple condition. Thus S is contained in {0,e_1,...,e_k,1^k}. Triple projections force every e_i and 1^k. If 0 were absent, every edge among singleton vertices costs two and connecting 1^k costs at least k-1. Any tree would have cost at least 3(k-1)>2k-1. Therefore 0 is present, proving the star case.

**Cycle case.** Translate by any present signature so 0 is present. Every four-coordinate projection is a cycle. Translation by a vertex of a prefix/suffix cycle preserves that form: its unit edge labels occur in the same cyclic order twice, so from the new origin its two directions to the antipode give a linear order and its reversal. Each triple now has the six prefix/suffix patterns in some order, and its missing singleton identifies its unique middle coordinate. Denote this ternary betweenness relation by B.

We give the local-to-global order argument explicitly. Fix distinct labels a,b and choose the orientation a<b. Put x on the left of a exactly when B(x,a,b); all other x (including b) are on the right. For x,y on the same side of a, order them by their triple with a: on the right, x<y iff B(a,x,y); on the left, x<y iff B(x,y,a). All left labels precede a and all right labels follow it. The order on any quadruple {a,b,x,y} (or triple if a label repeats) can be oriented with a<b; it realizes these side assignments and comparisons, since its triple restrictions are B. In particular B(x,a,y) holds exactly for opposite sides of a. For any three labels x,y,z different from a, the order on {a,x,y,z} realizes these same pairwise side relations, so can be oriented to match the global side assignments. Its pair comparisons on each side then coincide with those just defined using a. This proves transitivity on each side, and also that every triple, including those not containing a, has the stated global betweenness. We have constructed a linear order.

In this order no global signature has an ordered triple of bits 010 or 101: those are exactly the missing middle singleton and its complement. Hence every signature has at most one transition, and is a prefix or suffix. To prove none of the 2k possible signatures is missing, for a nontrivial prefix or suffix choose a deleted coordinate other than its two adjacent boundary coordinates. The image of this signature in the (k-1)-projection is nontrivial and has that signature as its unique preimage among the full prefix/suffix support; both boundary coordinates remain. For the empty or full signature choose an interior deleted coordinate, again giving a unique preimage. Every (k-1)-projection is the full prefix/suffix support in the inherited order (the same ternary middle relation, which determines the order up to reversal). Thus every required image exists, proving that S equals the full cycle support. This completes the induction.

## 4. Good-tree rigidity and one-split consequence

In the star support any connected projected tree must connect the opposite atom 1^k by an edge of cost at least k-1 and use at least k other interatom edges of cost at least one. Equality at 2k-1 forces exactly k+1 interatom edges, one opposite-to-leaf edge and the k unit centre-to-leaf edges. In the cycle support there are 2k atoms, so equality forces exactly 2k-1 interatom edges all of cost one. The unit graph of the prefix/suffix support is the 2k-cycle, hence the quotient is a spanning path.

These counts hold in the actual projected multigraph of a good tree, not only its selected spanning tree: any extra nonloop would have positive cost. In either case, the internal forests in the original atoms have collectively exactly |V|-|S| edges, forcing each one to be connected. If another eligible cut splits at least two atoms, it has at least two crossing edges on every good tree, and at least one otherwise. Its expected load is at least 1+k epsilon>2-epsilon, contradiction.

## 5. Exact four-clique extensions in rooted inclusion-antichains

Now let epsilon>1/5 and suppose the entire family is a rooted inclusion-antichain containing a four-clique. Every additional shore U splits the common root atom R (nonempty proper portion R_U not containing the root), and all other atoms are either wholly in U or wholly outside it. More precisely, the possible whole-atom portions outside R, after coordinate permutation, are:

| Four-clique support with root atom 0 | Whole-atom portion of U outside R |
|---|---|
| Star centre (0,1,2,4,8,15) | Any subset of the four singleton atoms of size at most three; never atom 15 |
| Star leaf (0,1,3,5,9,14) | Empty or just atom 14 |
| Star opposite atom (0,7,11,13,14,15) | Empty |
| Cycle (0,1,3,7,15,14,12,8), in cyclic order | Empty or a prefix of either list (1,3,7) or (8,12,14) |

The table is a necessary restriction, not a simultaneous realizability claim for arbitrary root portions. Proof: enumerate the three statuses (outside, inside, split) of each four-clique atom, allowing at most one split, with the root atom not wholly inside. Incomparability of U and each clique shore means both exclusive signatures occur; since the root is outside every shore, the crossing neighbours of U in the clique are exactly those with a nonempty intersection. Reject four neighbours (a five-clique would require five disjoint fundamental events of probability >1/5). For three neighbours, their projections with U must satisfy the exact four-clique classification. For each remaining support F on five coordinates use the following necessary weighted MST inequality, for every positive integer vector w:

    5 MST_w(F) < 9 sum(w).

Every actual tree projects to a connected multigraph on F; its weighted cut-load sum is its weighted Hamming cost, hence at least the minimum spanning-tree cost. Average and use epsilon>1/5. The checker exhausts w in {1,2,3}^5 and verifies that the surviving exterior types are exactly the table, with R the unique split atom. Its four representative orbits cover all 18 rooted supports. No numerical feasibility test is used. Retained type counts including the empty exterior are respectively 15,2,1,7.

Corollaries: in the star-opposite orientation the four-clique is an isolated component of the antichain crossing graph. In the star-leaf orientation the coordinate corresponding to the root leaf (the one absent from atom 14) has degree exactly three in the entire antichain. In the star-centre orientation any external U adjacent to three clique members has degree exactly three: those three members together with U are a new star-leaf four-clique (projected support, with U the high bit, is {0,7,8,9,10,12}), and its excluded coordinate is U. Hence a minimum-degree-four rooted antichain can contain only star-centre or cycle four-cliques, and no three-neighbour extension of a star-centre four-clique. This reduces the critical antichain problem at the next reciprocal threshold to explicit root-local interfaces.

## 6. Sharp four-clique boundary

At epsilon=1/5 a four-clique still has at least one good tree, so at most eight atoms. If a coordinate has no good tree with its fundamental event, its fundamental probability at least 1/5 is entirely in the bad event L>=8, whose probability is at most 1/5. There can be only one such coordinate, because fundamental events are disjoint. In that case the bad event has probability exactly 1/5 and L=8 there (otherwise E L>36/5). Thus the four conditioned minimum costs are 7,7,7,8. The exact base enumeration verifies precisely 84 rooted supports of this kind, all in the single seven-atom orbit represented by S=(0,1,2,4,9,14,15). Together with the all-good case this classifies all possible boundary signature supports.

The additional orbit is realized by these five trees (a repeated tree means separate edge copies):

| Tree edges | Load vector (bits 0,1,2,3) |
|---|---|
| 04, 2-14, 02, 10, 91, 9-15 | (1,2,3,2) |
| 04, 19, 01, 20, 14-2, 14-15 | (2,1,2,2) |
| 02, 19, 01, 40, 14-4, 14-15 | (2,2,1,2) |
| 02, 04, 10, 91, 15-9, 14-15 | (2,2,2,1) |
| repeat third tree | (2,2,1,2) |

Here e.g. 04 denotes edge 0--4, and dashes separate multi-digit labels. Every column sum is nine; every two-coordinate projection contains all four patterns. The checker verifies each tree and all loads. Their separate edge copies give an integral multigraph with t=5 packed trees and four pairwise crossing cuts of size nine. The new type is neither a six-atom star nor an eight-atom cycle.

## Status

The general clique theorem is an induction from small exact integer certificates. The four-clique rooted extension and boundary classifications are finite exact certificates. The strict-quarter triangle theorem of Agent29 is the k=3 predecessor; this work advances the next reciprocal threshold and arbitrary clique size. Independent mathematical review and scoped external priority remain open. No unrestricted 4-colouring or degeneracy claim is made.
