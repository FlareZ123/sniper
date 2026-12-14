# A 9/8 discrepancy bound via eight- and nine-slot certificates

Agent 38, 2026-12-14. Author-level all-length partial theorem for the simple disjoint rank-three subclass; separate literal-set certificate replay, not independent persistent review.

## Theorem

For simple disjoint rank-three partitions X,Y with membership discrepancy W>0, the symmetric exchange distance is at most floor((9W-2C)/8), where C is the number of cycles in A21's monotone feasible two-slot decomposition. In particular it is at most floor((9W-2)/8), and it is zero at W=0. The sharp 3(k-1) target follows for W<=floor((24k-15)/9). This improves [the 7/6 theorem](short-chord-seven-sixths-agent38.md).

## Small cycles

We prove every subset-feasible label-simple cycle of length 8 or 9 in the two-slot invariant can be routed in at most its length. Induct first at length eight, then nine, using the earlier bounds cost<=s at s=2..7. A legal cross cut gives two shorter cycles with total length s; apply these bounds. A length-two absent chord gives a single swap and a cycle of length s-1. Thus only roots without either of these cuts need certificates.

The root is precisely the forced line model of the short-chord proof: each slot i has a line L_i containing the fixed anchor(s) of its physical row and the moving labels at offsets 1 and -2. For a double row at i,j, L_i additionally contains a_j and a_(j-1), and L_j contains a_i and a_(i-1). Every full endpoint and every individual designated replacement in a doubled row is known independent, by the subset invariant. All labels are distinct except the repeated physical-row index, not the elements. Forced lines sharing at least two points are merged; a known independent triple contained in a line is a contradiction.

The row-simple certificate uses the same star templates and exact first-failure tree as the seven-slot theorem, with a faster C++ constructor. Eight slots: 464 templates, 12781 nodes, 5469 leaves, depth 18. Nine slots: 1296 templates, 190983 nodes, 87824 leaves, depth 23. Both separately replayed by the existing literal-set checker, which reconstructs the root and every literal template independently.

For doubled patterns enumerate every partial matching of the cyclic slots, excluding adjacent matched slots (these would send and receive the same label in one physical row, inconsistent with the invariant). Quotient by the dihedral action: rotation relabels the slots; reflection reverses the exchange route and interchanges endpoints, preserving the subset invariant and the no-cross/no-length-two-cut conditions. Enumerate all remaining matching classes and reject only the explicit forced-line contradictions. At s=8 there are 40 nonempty matching classes, exactly one consistent root ((0,2)); 348 templates, 452 nodes, 205 leaves, depth 12. At s=9 there are 84 classes, four consistent roots ((0,2)), ((0,2),(3,5)), ((0,2),(3,5),(6,8)), ((0,2),(4,6)); 1008,720,432,720 templates; 5652 total nodes, 2410 leaves, depth 20.

A singleton pivot uses the existing two-stream star template: exchange one anchor with a donor's outgoing element, advance both streams in any interleaving, and return the anchor. The donor may be doubled; every literal exchange and final row set is checked. A doubled pivot at slots i,j begins already holding both active moving labels and its fixed anchor: advance the two streams by exchanges with all other slots, then both active labels are the desired final ones. This costs s-2 swaps and needs no anchor move. The template constructor discards invalid literal swaps or forced dependencies. All remaining path triples are tested by the first-failure proof tree, with each consistent first-failure branch included. All surviving roots pass.

## Reproduction

From sims/ (Python 3, C++17):

    g++ -O3 -std=c++17 shortstarfast38.cpp -o /tmp/shortstarfast38
    /tmp/shortstarfast38 8
    python3 check_shortstar38.py 8
    /tmp/shortstarfast38 9
    python3 check_shortstar38.py 9
    python3 shortmixed38.py 8
    python3 check_shortmixed38.py 8
    python3 shortmixedinput38.py 9
    g++ -O3 -std=c++17 shortengine38.cpp -o /tmp/shortengine38
    /tmp/shortengine38 shortmixed9.input shortmixed9.cert
    python3 check_shortmixed38.py 9

The separate literal-set checkers regenerate all roots, match classes, template lists and line-closure contradictions, and check every node and EOF. They do not import the constructors. In particular the C++ engine input is not trusted by the verifier. Certificate hashes from the completed executions:

| Case | Bytes | SHA256 |
| --- | ---: | --- |
| row-simple 8 | 188468 | b6fd191eae0bf4a892b7692243799b6dd3882c9130a62e36a96bdbb9f714f73b |
| row-simple 9 | 2964274 | c5687fc077f3d000d676c0133b204ef570d2db7f56cea13ae9bf1706fe639b33 |
| doubled 8 | 6398 | ae6a62fe4f0952b336e868cd5248118add4fda03e35712ee5a9f08a288b26928 |
| doubled 9 | 86024 | c4adfc4d682d66928c8c02fca4b148f8238db0fb15f87ca828d3d8b15997d77f |

Only these completed certificates are asserted. The constructor may take appreciable time at nine slots; generated certificates are not committed because both generation and replay are provided.

## Induction

For s=2,...,9 the bounds 1,3,4,5,6,7,8,9 are all <=floor((9s-2)/8). For s=10 the previous 7/6 bound gives at most floor((70-2)/6)=11=floor((90-2)/8). For s>=11 apply the general short-chord lemma with t=9 (gcd(7,10)=1). A cross cut into lengths p,q gives p+q=s, so the two inductive bounds sum to <=floor((9s-4)/8). A short-chord cut has p+q=s+1 and p in {2,9}; its p-child costs at most 9(p-1)/8, so the total is <=floor((9s-2)/8). Both cuts preserve the exact endpoint and subset invariant. Summing over the monotone feasible two-slot decomposition proves the theorem. The discrepancy window follows by floor((9W-2)/8)<=3(k-1).

The witness-routing inequalities in the preceding 7/6 note can now use G(W)=floor((9W-2)/8) instead. The function grows at least one per unit, preserving the collision-saving and coordinated-double bounds. This by itself does not establish a new unrestricted length threshold; exact full profile elimination would still be needed. No original conjecture count, independent persistent review, or literature priority asserted.
