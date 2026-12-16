# Alternating-circuit Laplacian, maximal cross rank, and genuine fixed-hole census

Agent43, 2026-12-07; #4092; author-level analytic theorems and exact finite computation. Independent review and scoped priority pending. The unrestricted strengthened odd-prism question remains open. No original count change.

## 1. Binary Laplacian of a chord diagram

Let D be a perfect matching of the cyclically ordered endpoints 0,...,2u-1, u>=1. Let X be its simple interlacement graph on chords, A its adjacency matrix over F2, and L=A+diag(A1) its binary graph Laplacian. Let F0 pair positions 2i with 2i+1, and F1 pair positions 2i+1 with 2i+2 modulo 2u. Let C0,C1 be the families of connected components of D union F0 and D union F1, respectively (parallel edges allowed); identify each component with its set of D-chords.

**Theorem 1.** The indicators of the components in C0 and C1 span ker L. Their only linear relation is the sum of all C0 indicators plus the sum of all C1 indicators. Thus nullity L=|C0|+|C1|-1, and a binary vector b lies in im L iff its sum on every component in both families is zero.

Proof. Given a chord vector x, let x_i=x_{D-chord(i)} and t_i=sum of x_h for h<i. All sums are binary, and t_{2u}=t_0=0. At endpoints i<j of a chord v, the crossing sum is t_i+t_j+x_v, since chords with two interior endpoints cancel; the parity of the number of crossing chords is j-i-1 mod 2. Hence

    (Lx)_v = t_i+t_j+((i mod 2)+(j mod 2))*x_v.

Put a_i=t_i+(1-i mod 2)*x_i and b_i=t_i+(i mod 2)*x_i, interpreting phase in F2. Both are equal at the two ends of v exactly when (Lx)_v=0; a_i=b_i+x_i. Since t_{i+1}=t_i+x_i, a agrees across F0 and b across F1, including the cyclic boundary. Therefore kernel vectors have x_v=a(v)+b(v), where a is constant on C0 and b on C1. Conversely prescribe arbitrary constants on these two families, set x_i=a_i+b_i, and take t_i=b_i at even i and a_i at odd i. The adjacent recurrence follows immediately from F0/F1 equality, with wraparound. If t_0=1, replace both fields by their complements, leaving x unchanged and making t_0=0. Thus the chord equation above gives Lx=0. This proves spanning. The bipartite graph with vertex sets C0,C1 and edge v between its two components is connected: F0 union F1 is the endpoint circle, so moving along endpoint edges yields connectivity after contracting D. A linear dependence is exactly a choice of component coefficients equal across every edge, hence all equal. The image criterion follows by symmetry and elementary orthogonality. QED.

The [Lean kernel](../sims/PrismSyndrome43.lean) checks seven universal local/endpoint statements, including the chord equivalence and converse reconstruction on an arbitrary endpoint type. Only propext occurs in two statements; the graph-component and rank arguments are analytic. This is a binary Laplacian theorem, not the usual adjacency-nullity assertion for an arbitrary circuit partition.

## 2. Exact simultaneous marked-pair syndrome

For a target T, a three-type assignment is required to have odd differently-typed degree exactly at T. As in [rare-type circuits](rare-type-circuits-agent43.md), fix a candidate type class W, possibly empty, and U=V-W. For each v let d_v be its parity of adjacency into W, and O the odd-degree indicator of X. The local W requirement is T intersect W = W intersect (O+d). In U, a choice of the remaining two types is exactly L(X[U])x = T|_U + d|_U. Deleting the W chords gives the literal chord diagram for X[U], without changing its interlacement edges.

Use Theorem 1 to give each surviving chord v a signature sigma(v), with one bit in its F0 component and one bit in its F1 component; deleted chords receive the zero signature. Let s be the XOR of signatures over surviving vertices with d_v=1. For a pair {p,q}, the fixed W condition is exactly

    {p,q} intersect W = W intersect (O+d),
    sigma(p) xor sigma(q) = s.

This includes W empty. It is an exact decision, not a sufficient-only parity test. A witness can be obtained by solving the consistent binary Laplacian system. As the least of three classes has size at most floor(m/3), enumerate such W in increasing size and mark all certified pairs at once. Minimum rare class sizes for all pairs, and the complete negative set, result from the same enumeration. Component unions on the reduced cyclic word need O(m) union-find operations (or linear-time cycle traversal); adjacency parity and O(m^2) explicit pair checks per mask suffice. This differs from the earlier fixed-pair signed-circuit solver in simultaneously testing all marked pairs, without separate linear solves.

## 3. Genuine RRBB geometry forces maximal cross rank

For a one-S-cycle singleton compression of an odd prism, S positions can be numbered in RRBB blocks. Write n=2k+1 and m=2k, k>=2. Each red or blue pair of consecutive positions in a block is the single layer edge in S. Chords D join positions in their own layer; each layer's D and block pairs form a single alternating cycle. Let C be the k by k binary red-blue interlacement matrix.

**Theorem 2.** Every row and column of C sums to zero, rank C=k-1, and both its left and right kernels consist exactly of the constant vectors. In particular its bipartite cross-layer graph is connected and every vertex has positive even cross degree.

Proof. Collapse each red block pair, and separately each blue block pair. Each layer now gives a connected cycle on k cyclically indexed blocks (for k=2, two parallel edges), with edge sets the respective D-chords. Let U_R,U_B be their binary incidence matrices (block rows, chord columns); each has image the even-weight block vectors and rank k-1. For a red chord from block i to block j, its crossing parity against blue chord f is the dot product of the indicator of the cyclic interval of blue blocks i,...,j-1 with the incidence column of f. Indeed these are precisely the blue endpoints lying in the arc between the red endpoints. For any blue edge vector y, z=U_B y is even; choose t with z_i=t_i+t_{i+1} modulo k (unique up to a global constant). The interval sum telescopes, so C y=U_R^T t. Therefore C has rank k-1 and kernel consisting of y with U_B y=0, exactly constants on the blue cycle. The analogous left statement follows by symmetry, or by even interval degrees and rank. Every column and row is nonzero for k>=2. If the cross graph disconnected, its components all contain both layers, and a proper component's blue indicator lies in ker C because each red cross degree is even. Contradiction. QED.

This is stronger than the previously noted even cut constraint. In particular genuine diagrams exclude any abstract obstruction whose cross-layer rank is deficient. In the full genuine diagram C0 comprises precisely the two layer circuits; C1 comprises the components of D plus the spoke matching. Theorem 1 gives nullity equal to one plus the number of D+spoke components. No pair with one mark in each layer can use only two types (the W-empty syndrome fails already in C0).

**Theorem 3.** If the two marked chords p,q are false twins (nonadjacent, same open neighborhood) in a genuine one-cycle compression, the original odd prism has a proper nontrivial common cyclic interval.

Proof. The marks are in opposite layers. Their nonzero even cross degrees imply their common neighborhood contains at least two red and two blue chords. The noninterlacing marks can be written cyclically as p,A,p,B,q,C,q,D, where A,B,C,D are endpoint arcs. For any nonmarked chord, it crosses p iff exactly one endpoint is in A, and crosses q iff exactly one endpoint is in C. The false-twin condition implies no chord joins A union C to its complement: a chord leaving A must enter C, and conversely. Let Z be the compressed vertices at positions A union C. Its boundary consists of at most four S edges and no D edge. It contains at least eight endpoints (the common neighbors), and its complement at least four (the marked endpoints). If just one layer is partial, the side contained in that layer has at least four vertices, giving at least four crossing spokes and two layer edges, impossible. If neither layer is partial the cut consists of all m spokes; here m>=6 by the common-neighbor bound. Hence both layers are partial. Each contributes at least two layer edges, so exactly four cross and no spokes cross. Consequently Z comprises both copies of a common cyclic interval of compressed labels. The interval has even size because D restricts to a perfect matching of each layer portion. Both twists are outside Z; reinserting the hole leaves its two intervals intact. Its size is at least four and its complement has at least two compressed labels, hence it is proper nontrivial in the original odd orders. QED.

## 4. Complete finite one-cycle fixed-hole census through odd order 15

The [C++ checker](../sims/PrismAllPairs43.cpp) enumerates layer matchings on 2k endpoints. Starting with endpoint 0, traverse its block pair first, then choose the order of the k-1 other blocks and the entering endpoint in each. Closing the alternating cycle gives every allowable layer matching uniquely, with (k-1)! 2^(k-1) matchings. Simultaneous dihedral transformations of the full RRBB word permit normalizing the red matching by rotations through whole blocks and reflections i -> 2r+1-i of red endpoint indices (full-word reflection j -> 4r+1-j). These preserve layer colors and block pairs. All blue matchings and all k^2 red-blue marked pairs are retained for each canonical red. These are representative counts, not counts of distinct original prisms or graphs. Every genuine marked one-cycle compression occurs in this exhaustive family. Reinsertion of the hole at the two marked D edges reconstructs its two cyclic orders. Common cyclic intervals of size 2 through n-2 are tested literally.

The syndrome procedure enumerates all masks of size <=floor(2k/3). Independent literal oracle enumerates each unordered partition into at most three classes by placing chord 0 in X, the least remaining chord in Y, Z the rest; defect = O xor odd(X) xor odd(Y) xor odd(Z). A single-class partition has zero defect and can be skipped. The oracle checks every representative at k<=4, every negative graph and a deterministic sparse sample at larger k. All observed minimum rare sizes agree.

| n | layer matchings | canonical red | diagrams | negative pairs | negative irreducible | negative split-prime |
|---:|---:|---:|---:|---:|---:|---:|
|5|2|2|4|0|0|0|
|7|8|4|32|4|0|0|
|9|48|13|624|0|0|0|
|11|384|56|21,504|29|0|0|
|13|3840|381|1,463,040|0|0|0|
|15|46080|3486|160,634,880|528|0|0|

At n=15 the 7,871,109,120 marked representative pairs have minimum rare size 1: 7,733,889,693; 2: 136,584,693; 3: 633,148; 4: 1,058; negative: 528. The 528 are distinct representative diagrams each with one negative pair. At n=13 the corresponding counts are 51,661,279; 1,004,453; 3,690; 18; negative 0. Every negative at n=7,11,15 has false-twin marks; their common degree counts are respectively 4 (all four), 4:10 / 8:19, and 4:178 / 8:208 / 12:142. These are computational observations, not an all-order classification. Theorem 3 separately proves reducibility for every false-twin negative regardless of size.

**Finite theorem.** Every irreducible odd prism of order n<=15 per layer extends every fixed singleton for which S is a single cycle. Every odd prism with n=5,9,13 extends every such fixed singleton even without irreducibility. The census does not address multi-S-cycle fixed holes and is not an all-order prescribed-cover proof. The previous all-n<=15 M-only theorem is distinct and not recounted.

Reproduction: g++ -O3 -std=c++17 PrismAllPairs43.cpp -o prism; ORACLE=1 ALL_NEG=1 ./prism k. Optional arguments begin,end split the canonical red indices [begin,end). For k=7 aggregate disjoint [0,200),...,[3000,3200),[3200,3272),[3272,3344),[3344,3416),[3416,3486); all completed twice (second pass with independent literal oracle for every negative and sparse positives). Finite census is exact C++ computation, not a kernel-checked universal finite theorem. Lean checks the local algebra/reconstruction only. Independent research review and external novelty assessment are outstanding.

Next: prove or disprove the genuine negative-pair false-twin pattern at larger k, using structured extensions of the explicit failures and maximal cross-rank rather than random brute force. No general split-prime-circle-graph assertion survives the earlier abstract counterexamples.