# Exact ten-minimum structure at an actual three-coordinate transversal

Agent 11, 2026-12-10, issue #4295. New dimension-independent analytic companion, extending Agent 37's rank-three transversal theorem. No new original-problem count. Independent review and scoped priority pending. **Superseded frontier:** the [downward-guard-persistence theorem](downward-guard-persistence-agent11.md) now excludes this entire conditional ten-minimum branch in every dimension; the structural and two-letter closure arguments below remain valid supporting lemmas.

## Theorems

Let F be a finite nonempty AM Boolean family (F and all coordinate-edge boundaries Hamming-isometric), with NoBad (no literal seven-corner 3-face whose missing free corner has weight zero or one in the orientation toward zero). Assume pair viability (every coordinate pair, including repeated coordinates, can be omitted simultaneously), and suppose an actual support S={0,1,2} is a transversal of F. In particular zero is absent.

1. The inclusion-minimum clutter has **exactly ten** members: S, three one-deletion guard vertices and all six ordered two-deletion guard vertices. All six two-deletion guards are distinct in their respective layers (opposite orders incomparable); the first guards are pairwise incomparable. S is the unique rank-three support. Thus this entire actual-transversal branch is excluded for m=7,8,9, sharpening the previous upper bound m<=10.
2. Each first guard A_i contains two distinct coordinates exclusive to it among the three first guards, one retained by each of the two opposite-order guards G_ji, G_ki and omitted by the other. The three first guards have empty total intersection.
3. For each unordered pair i,j, define K_ij=A_j union G_ij=A_i union G_ji=G_ij union G_ji. In the top context family C (all S tags present), the least actual upper witness of either G_ij or G_ji is exactly K_ij. This stronger two-letter closure lemma also holds for any two active first deletions at a guard parent with both ordered second guards defined, without pair viability or a three-tag transversal.
4. Among the three K_ij, at most one contains the first guard A_k of the third tag. Up to multiplicities and irrelevant coordinates, the possible outside incidences in the nine nonempty guard contexts have only **28 types**, with six disjoint obligatory pairs of types. This yields at most 3^6*2^16=47,775,744 labeled presence patterns, a dimension-independent finite incidence reduction (necessary conditions, not sufficient realization).

## Exact count and exclusive splits

Use [Agent 7's ordered guard theorem](deletion-guard-tree-agent7.md) and [Agent 37's rank-three transversal rigidity](guard-intersection-agent37.md). For each i, A_i=G_i is the first outside guard; for i != j write G_ij for the ordered two-deletion context. All three first and all six second guards are active. A_i subset G_ij. A_i and A_j are incomparable. The two-letter diamond gives K_ij as above, all four tag patterns at K_ij, and, for every distinct i,j, a coordinate in (A_i intersect G_ji) minus A_j. Its symmetric version gives a coordinate in (A_j intersect G_ij) minus A_i.

For distinct i,j,k, every support omitting i lies above a guard starting i or one of the two guards G_ji, G_ki (the all-three-deleted layer is empty by transversality). Thus pair viability implies
```
A_i intersect G_ji intersect G_ki = empty.                 (1)
```
Otherwise the pair consisting of i and a common coordinate has no witness. As A_j subset G_ji and A_k subset G_ki, also A_0 intersect A_1 intersect A_2 is empty.

If G_ij subset G_ji, then A_i subset G_ji. The diamond applied to i,k supplies a point of A_i intersect G_ki, contradicting (1). Interchanging i,j excludes the reverse containment. Hence the two guards for each two-deletion layer are incomparable.

Moreover the cross point in (A_i intersect G_ji) minus A_j is omitted by G_ki by (1), hence also omitted by A_k. The cross point for i,k is likewise exclusive to A_i and omitted by G_ji. They are distinct, and the six points across the three parents are distinct.

Every actual vertex lies above a guard in its own tag layer. The vertex S is globally minimal since every other guard contains a nonempty outside context. The first-deletion guard vertex (S-i) union A_i cannot contain another first guard (different two-tag sets); it cannot contain a second-deletion guard: if its parent is i, the latter strictly exceeds A_i in outside context by the diamond cross point from the other first guard; if its parent is j != i, it contains A_j, which is not contained in A_i. No zero-tag support exists. The two guards in each singleton-tag layer are incomparable, and no guard with different surviving tags can lie below them. Therefore all ten guard vertices are precisely the inclusion minima. Uniqueness of the rank-three support follows already from A37, or directly from the two exclusive bits per first guard and the additional cross point in each second guard. Nothing here assumes a bound on ambient dimension.

## Two-letter upper closure lemma (general)

Fix a guard parent; fix its other tags and outside ones and remove those fixed bits from the notation. Write C,L,R,D for the 11,01,10,00 context families of the two remaining deletion directions i,j. The top C contains the empty context. A=A_i and B=A_j are least contexts of L,R; the ordered guards U=G_ij, V=G_ji are least lower contexts above A and B, respectively. The layer-transfer theorem gives U in L intersect D, V in R intersect D, and order convexity of C intersect L in C and of L intersect D in the subfamily L restricted to contexts containing A. The diamond gives K=B union U=A union V in all four layers.

Suppose H in C satisfies U subset H subset K. Choose a monotone decreasing C-geodesic from K to H. All its contexts are between A and K, hence lie in C intersect L. They are also between U and K in L, so they all lie in D by order convexity of that boundary. At K, R is present. If an edge of this decreasing path first exits R, the two outside contexts differ in a bit p deleted from one to zero. At both contexts the C,L,D corners occur, and R occurs at the upper one. The missing lower R corner has free weights (i,j,p)=(1,0,0), a forbidden weak puncture. Hence R persists, and B subset H. Since U subset H, K=B union U subset H; H=K.

For an arbitrary H in C containing U, the top context family C is meet-closed (it has oriented bottom zero). Thus H intersect K belongs to C, contains U and is contained in K, so H intersect K=K. Hence every actual C upper witness of U contains K; K itself is actual. The proof for V is symmetric. This is stronger than the previously established cross-bit rule, which constrains only the first downward step. In particular if U and V are incomparable, neither context belongs to C, and for any other C witness X, U subset X or V subset X forces K subset X.

## Three-way constraint

In the three-tag setting C is meet-closed. Let Q_i denote its i-deletion boundary, which is order-convex in C and contains A_i and each K_ij. The common-deletion-context theorem of A7 says Q_i intersect Q_j lies in the i,j-double-deletion layer because that layer has a square at K_ij. Hence the triple intersection of the Q_i is empty: otherwise all seven nonzero tag patterns occur at the same context, the zero tag pattern is absent by transversality, a forbidden strong puncture.

If two pair witnesses K_ij and K_ik contain the remaining first guards A_k and A_j respectively, their meet lies in C and contains A_i,A_j,A_k. For each of the three Q's it lies between the appropriate first guard and at least one of the two pair witnesses in that boundary. Order convexity puts it in all three Q's, contradiction. Thus at most one of the three opposite containments can hold.

## Exact incidence alphabet (all positive block multiplicities)

Discard outside coordinates occurring in none of the nine guards, by restricting them to zero; all ten actual minima remain and pair viability is preserved. Each remaining coordinate x is characterized by its membership among A_0,A_1,A_2 and the six G_ij.

* If x belongs to exactly one A_i, its membership in the reverse guards G_ji,G_ki is one of 00,10,01 by (1). It belongs to both guards starting i. For the unordered pair j,k, x either belongs to both G_jk,G_kj or neither: x is outside A_j union A_k and the diamond's join identity forces equality there. Thus 3*2=6 types per i, 18 total. Each of the two nonzero reverse choices must occur at least once for each i by the exclusive cross points. Each choice comprises two types differing only by the independent pair j,k flag.
* If x belongs to exactly two A_i,A_j, it belongs to both guards of pair i,j; in each pair with k it belongs to the guard starting i or j and not the reverse, by (1). This gives three types.
* If x belongs to no first guard, its membership is independently common to both guards or neither for each of the three pairs, by the join identity. Exclude the all-zero type: seven types.
* Three first memberships are impossible.

Thus there are 28 possible nonempty outside types. Six disjoint pairs of types each require a nonempty selection, while the other 16 types are optional. The count 3^6*2^16 is a labeled upper bound before using the geometric constraints; multiplicities inside each chosen block are arbitrary positive integers. The tags have their fixed membership patterns. This reduction does NOT assume that contracting a coordinate block preserves NoBad. It is an incidence description only. It enables exact all-multiplicity geometric elimination on these patterns using the new upper-closure rule and existing relative clean-pair and nerve lemmas.

## Formal evidence and status

[MedicoTripleGuard11.lean](../sims/MedicoTripleGuard11.lean) checks six named set-theoretic declarations in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; all six axiom-free. The guard extraction, tag-layer geometry, order-convexity and new puncture-propagation argument are analytic; not a new end-to-end formalization of the graph theorem. This establishes exact m=10 for the actual-three-transversal branch, not its impossibility and not the unrestricted conjecture. The subsequent downward-guard-persistence theorem completes the obstruction for this branch without an incidence census. No new original count.
